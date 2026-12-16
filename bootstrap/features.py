"""Shared type checking and target-specific expression lowering."""

import ast
import re

TYPE = r"[A-Za-z_]\w*(?:<[\w<>, ?]+>)?\??"
SYSTEM = {
    "asset_data":"text text","host_target":"text",
    "temp_dir":"text",
    "listen":"void","json_field":"text text text",
    "join_text":"text list<text> text", "exe_dir":"text", "warn":"void text",
    "exit":"void number","absolute":"text text","decimal":"number text",
    "byte_count":"number text","read_packet":"text","send_packet":"void text",
    "fail":"void text",
    "args": "list<text>",
    "read_file": "text text",
    "write_file": "void text text",
    "file_exists": "bool text",
    "run_command": "number text",
    "is_alpha": "bool text",
    "is_digit": "bool text",
    "vec2": "vec2 number number",
    "vec3": "vec3 number number number",
}
STRINGS = {
    "split": "list<text> text",
    "trim": "text",
    "starts_with": "bool text",
    "ends_with": "bool text",
    "contains": "bool text",
    "replace": "text text text",
    "slice": "text number number",
    "char_at": "text number",
}
VECTORS = ("vec2", "vec3")


def split_types(src):
    start = depth = 0
    for i, c in enumerate(src):
        if c == "<":
            depth += 1
        if c == ">":
            depth -= 1
        if not depth and c == ",":
            yield src[start:i].strip()
            start = i + 1
    yield src[start:].strip()


def parts(t):
    return list(split_types(t[4:-1] if t.startswith("map<") else t[5:-1]))


class Features:
    def typename(self, t, allow_void=False):
        t = t.replace(" ", "")
        if t.endswith("?"):
            return self.typename(t[:-1]) + "?"
        if t.startswith(("list<", "map<")) and t.endswith(">"):
            args = [self.typename(x) for x in parts(t)]
            self.require(
                len(args) == (1 if t.startswith("list") else 2),
                "wrong type argument count",
            )
            if len(args) == 2:
                self.require(
                    args[0] in ("text", "number", "bool", *self.enums),
                    "invalid map key",
                )
            return t.split("<")[0] + "<" + ",".join(args) + ">"
        if t == "string":
            t = "text"
        self.require(
            t in ("number", "bool", "text", *VECTORS, *self.classes, *self.enums)
            or (allow_void and t == "void"),
            "invalid type " + t,
        )
        return t

    def native(self, t):
        if t.endswith("?"):
            base = self.native(t[:-1])
            if self.rs:
                return f"Option<{base}>"
            return base + (
                "?" if t[:-1] in ("number", "bool", *VECTORS, *self.enums) else ""
            )
        if t.startswith(("list<", "map<")):
            args = [self.native(x) for x in parts(t)]
            if self.rs:
                if len(args) == 2 and args[0] == "f64":
                    args[0] = "NumKey"
                return (
                    ("Seq" if len(args) == 1 else "Dict") + "<" + ",".join(args) + ">"
                )
            return (
                ("List" if len(args) == 1 else "Dictionary")
                + "<"
                + ",".join(args)
                + ">"
            )
        if t in self.enums:
            return "E_" + t
        if self.rs:
            return {
                "number": "f64",
                "text": "String",
                "bool": "bool",
                "void": "()",
                "vec2": "V2",
                "vec3": "V3",
            }.get(t, "Rc<RefCell<C_" + t + ">>")
        return {
            "number": "double",
            "text": "string",
            "bool": "bool",
            "void": "void",
            "vec2": "Vector2",
            "vec3": "Vector3",
        }.get(t, "C_" + t)

    def enum_scan(self, rows):
        self.payloads={}
        rest = []
        for self.line, s, body in rows:
            if not s.startswith("enum "):
                rest.append((self.line, s, body))
                continue
            key = s[5:-1]
            self.require(
                re.fullmatch(r"[A-Za-z_]\w*", key) and key not in self.enums,
                "invalid enum",
            )
            names = []
            for self.line, name, children in body:
                name = name.rstrip(",")
                if "(" in name:
                    name,values=name[:-1].split("(",1)
                    self.payloads[key,name]=[v.split(":")[1].strip().replace("string","text") for v in split_types(values)]
                self.require(
                    re.fullmatch(r"[A-Za-z_]\w*", name)
                    and not children
                    and name not in names,
                    "invalid variant",
                )
                names.append(name)
            self.require(names, "empty enum")
            self.enums[key] = names
            items = ", ".join("v_" + v for v in names)
            if self.rs:
                if any((key,k) in self.payloads for k in names):
                    members=[]
                    for k in names:
                        args=self.payloads.get((key,k),[])
                        members.append("v_"+k+("("+",".join("Box<"+self.native(a)+">" for a in args)+")" if args else ""))
                    code="#[derive(Clone,Debug)] enum E_"+key+" {"+", ".join(members)+"}"
                else:
                    code = f"#[derive(Clone,Copy,PartialEq,Eq,Hash,Debug)] enum E_{key} {{ {items} }}"
            elif self.cs:
                code = f"public enum E_{key} {{ {items} }}"
            else:
                code = (
                    f"const E_{key} = Object.freeze({{"
                    + ",".join(f'v_{v}:"{v}"' for v in names)
                    + "});"
                )
            self.output.append(code)
        return rest

    def match_block(self, src, rows):
        t, x = self.expression(src)
        self.require(t in self.enums, "match requires enum")
        seen = set()
        var = f"match_{self.line}"
        self.output.append(("let" if not self.cs else "var") + f" {var} = {x};")
        for self.line, label, body in rows:
            key = re.sub(r"^case +", "", label[:-1])
            bindings=[]
            if "(" in key:
                key,fields=key[:-1].split("(",1)
                bindings=list(split_types(fields))
            if key.startswith(t + "."):
                key = key[len(t) + 1 :]
            self.require(
                body
                and key not in seen
                and "_" not in seen
                and (key == "_" or key in self.enums[t]),
                "invalid match case",
            )
            variant = "E_" + t + ("::" if self.rs else ".") + "v_" + key
            test = ("else " if seen else "") + (
                "" if key == "_" else f"if ({var} == {variant}) "
            )
            if self.rs and key!="_":
                test=("else " if seen else "")+"if let "+variant+("("+", ".join("p_"+k for k in bindings)+")" if bindings else "")+" = "+var+".clone() "
            self.output.append(test + "{")
            seen.add(key)
            self.scopes.append({})
            for k,typ in zip(bindings,self.payloads.get((t,key),[])):
                self.scopes[-1][k]=typ
                self.output.append("let b_"+k+" = *p_"+k+";")
            self.block(body)
            self.scopes.pop()
            self.output.append("}")
        self.require("_" in seen or seen == set(self.enums[t]), "non-exhaustive match")

    def parse(self, src):
        try:
            return ast.parse(src.strip(), mode="eval").body
        except SyntaxError:
            self.require(False, f"invalid expression {src!r}")

    def expression(self, src, want=None):
        return self.checked(self.parse(src), want)

    def checked(self, n, want):
        if want and want.endswith("?") and isinstance(n, ast.Name) and n.id == "none":
            return want, "None" if self.rs else "null"
        if isinstance(n, (ast.List, ast.Dict)):
            t, x = self.collection(n, want)
        else:
            t, x = self.emit(n)
        if want == t + "?":
            return want, f"Some({x})" if self.rs else x
        self.require(not want or t == want, f"expected {want}, got {t}")
        return t, x

    def collection(self, n, want):
        ismap = isinstance(n, ast.Dict)
        kind = "map" if ismap else "list"
        rows = list(zip(n.keys, n.values)) if ismap else [(v,) for v in n.elts]
        self.require(not want or want.startswith(kind + "<"), "expected " + str(want))
        self.require(want or rows, "empty collection needs a type")
        types = parts(want) if want else [self.emit(v)[0] for v in rows[0]]
        t = self.typename(kind + "<" + ",".join(types) + ">")
        items = []
        for row in rows:
            codes = [self.checked(v, typ)[1] for v, typ in zip(row, types)]
            if ismap:
                if self.rs and types[0] == "number":
                    codes[0] = "NumKey(" + codes[0] + ")"
                pair = ", ".join(codes)
                items.append(
                    ("(" + pair + ")")
                    if self.rs
                    else ("{" + pair + "}" if self.cs else "[" + pair + "]")
                )
            else:
                items.extend(codes)
        data = ", ".join(items)
        if self.rs:
            code = ("dict" if ismap else "seq") + "(vec![" + data + "])"
        elif self.cs:
            code = "new " + self.native(t) + " { " + data + " }"
        else:
            code = "new Map([" + data + "])" if ismap else "[" + data + "]"
        return t, code

    def show(self, t, x):
        if self.rs:
            if t in self.enums:
                return f'format!("{{:?}}",{x})[2..].to_string()'
            if t.endswith("?"):
                return (
                    f'({x}).map_or("none".to_string(),|v|'
                    + self.show(t[:-1], "v")
                    + ")"
                )
            if t in self.classes:
                return f'{{let _={x};"{t}".to_string()}}'
            if t.startswith(("list<", "map<")):
                return f'format!("{{}} items",count({x}))'
            if t in VECTORS:
                return f'format!("{{:?}}",{x})'
            return f"({x}).to_string()"
        if t.endswith("?"):
            return f"show_optional({x})"
        if self.cs and t in self.enums:
            return f"({x}).ToString().Substring(2)"
        return "show(" + x + ")"

    def emit(self, n):
        if isinstance(n,ast.Call) and isinstance(n.func,ast.Name) and n.func.id=="embed":
            from pathlib import Path
            base=Path(__file__).resolve().parent.parent / "compiler"
            return self.basic(ast.Constant(value=(base / n.args[0].value).read_text()))
        if self.rs and isinstance(n,ast.Call) and isinstance(n.func,ast.Attribute) and isinstance(n.func.value,ast.Name):
            t,key=n.func.value.id,n.func.attr
            if (t,key) in self.payloads:
                types=self.payloads[t,key]
                self.require(len(types)==len(n.args),"payload arity")
                return t,"E_"+t+"::v_"+key+"("+", ".join("Box::new("+self.checked(n,a)[1]+")" for n,a in zip(n.args,types))+")"
        if isinstance(n, (ast.List, ast.Dict)):
            return self.collection(n, None)
        if isinstance(n, (ast.Name, ast.Attribute)):
            key = ast.unparse(n)
            if key in self.narrow:
                t = self.narrow.pop(key)
                _, x = self.emit(n)
                self.narrow[key] = t
                return t, x + (
                    ".unwrap()"
                    if self.rs
                    else (
                        ".Value"
                        if self.cs and t in ("number", "bool", *VECTORS, *self.enums)
                        else ""
                    )
                )
        if (
            isinstance(n, ast.Compare)
            and len(n.ops) == 1
            and isinstance(n.comparators[0], ast.Name)
            and n.comparators[0].id == "none"
        ):
            t, x = self.emit(n.left)
            self.require(
                t.endswith("?") and isinstance(n.ops[0], (ast.Eq, ast.NotEq)),
                "expected nullable value",
            )
            eq = isinstance(n.ops[0], ast.Eq)
            if self.rs:
                return "bool", x + (".is_none()" if eq else ".is_some()")
            return "bool", f'({x} {"==" if eq else "!="} null)'
        if isinstance(n, ast.Subscript):
            typ, obj, key = self.index(n)
            if self.rs:
                return parts(typ)[-1], f"get_item({obj},{key})"
            if typ.startswith("map") and not self.cs:
                return parts(typ)[1], f"{obj}.get({key})"
            return parts(typ)[-1], f"{obj}[{key}]"
        if isinstance(n, ast.Attribute):
            if isinstance(n.value, ast.Name) and n.value.id in self.enums:
                t = n.value.id
                self.require(n.attr in self.enums[t], "unknown variant " + n.attr)
                return t, "E_" + t + ("::" if self.rs else ".") + "v_" + n.attr
            t, x = self.emit(n.value)
            if t in VECTORS and n.attr in tuple("xy" if t == "vec2" else "xyz"):
                return "number", f"({x}).{n.attr}"
            if n.attr == "length" and (t == "text" or t.startswith(("list<", "map<"))):
                if self.rs:
                    if t == "text":
                        return "number", f"(text_len(&{x}) as f64)"
                    return "number", f"(count({x}) as f64)"
                prop = (
                    ("Length" if t == "text" else "Count")
                    if self.cs
                    else ("size" if t.startswith("map") else "length")
                )
                return "number", (
                    ("((double)" + x + "." + prop + ")") if self.cs else f"{x}.{prop}"
                )
        if isinstance(n, ast.Call):
            self.require(not n.keywords, "use positional arguments")
            if isinstance(n.func, ast.Name):
                key = n.func.id
                if key in (
                    "args",
                    "read_file",
                    "write_file",
                    "file_exists",
                    "run_command",
                ):
                    self.require(self.target != "web", key + " unavailable in browsers")
            if isinstance(n.func, ast.Attribute):
                t, x = self.emit(n.func.value)
                key = n.func.attr
                if t.startswith(("list<", "map<")) or t in ("text", *VECTORS):
                    return self.member(t, x, key, n.args)
        return self.basic(n)

    def vector_op(self, n, a, x, b, y):
        op = {ast.Add: "add", ast.Sub: "sub", ast.Mult: "mul", ast.Div: "div"}.get(
            type(n.op)
        )
        if a == "number" and op == "mul":
            a, x, b, y = b, y, a, x
        self.require(
            a in VECTORS
            and op
            and (a == b or (b == "number" and op in ("mul", "div"))),
            "invalid vector operation",
        )
        if b == "number":
            op = "scale" if op == "mul" else "divide"
        return a, f"v_{op}({x},{y})"

    def member(self, t, x, key, nodes):
        if t == "text":
            methods = {k: v.split() for k, v in STRINGS.items()}
        elif t in VECTORS:
            methods = {
                "length": ["number"],
                "distance": ["number", t],
                "normalized": [t],
            }
        elif t.startswith("list"):
            elem = parts(t)[0]
            methods = {"push": ["void", elem], "pop": [elem], "remove": ["void", elem]}
        else:
            k = parts(t)[0]
            methods = {
                "keys": ["list<" + k + ">"],
                "has": ["bool", k],
                "remove": ["void", k],
            }
        self.require(key in methods, f"{t} has no method {key}")
        result, *params = methods[key]
        self.require(len(nodes) == len(params), key + " expects " + str(params))
        args = [self.checked(n, w)[1] for n, w in zip(nodes, params)]
        if self.rs and t.startswith("map<number,"):
            if args:
                args[0] = "NumKey(" + args[0] + ")"
            if key == "keys":
                key = "num_keys"
        if self.rs and t == "text":
            x = "&" + x
        if (
            self.rs
            and key == "remove"
            and t.startswith("list<")
            and parts(t)[0] in self.classes
        ):
            key = "remove_ref"
        if t.startswith("map") and key == "remove":
            key = "erase"
        return result, "m_" + key + "(" + ", ".join([x, *args]) + ")"

    def index(self, n):
        t, x = self.emit(n.value)
        self.require(t.startswith(("map<", "list<")), "index requires collection")
        seq = t.startswith("list")
        key = "number" if seq else parts(t)[0]
        idx = self.checked(n.slice, key)[1]
        if seq:
            if self.cs:
                idx = f"(int)({idx})"
            if self.rs:
                idx = f"({idx}) as usize"
        elif self.rs and key == "number":
            idx = f"NumKey({idx})"
        return t, x, idx

    def variable(self, s, global_var=False):
        m = re.fullmatch(rf"let ([A-Za-z_]\w*)(?:: *({TYPE}))? *= *(.+)", s)
        self.require(m, "invalid declaration")
        name, want, src = m.groups()
        t, x = self.expression(src, self.typename(want) if want else None)
        self.require(t != "void", "expected a value")
        self.declare(name, t)
        if self.rs:
            ty = self.native(t)
            if global_var:
                self.initializers.append(
                    f"b_{name}.with(|v| *v.borrow_mut()=Some({x}));"
                )
                return f"thread_local! {{static b_{name}: RefCell<Option<{ty}>> = RefCell::new(None);}}"
            return f"let mut b_{name}: {ty} = {x};"
        prefix = (
            ("public " if global_var else "") + self.native(t) if self.cs else "let"
        )
        if global_var:
            if t not in ("text", "number", "bool"):
                self.initializers.append(f"b_{name} = {x};")
                return f"{prefix} b_{name};"
            self.literal(src)
        return f"{prefix} b_{name} = {x};"

    def assign(self, name, op, src):
        node = self.parse(name)
        self.require(
            isinstance(node, (ast.Name, ast.Attribute, ast.Subscript))
            and name not in ("true", "false", "self", "this", "delta"),
            "invalid assignment",
        )
        self.narrow.pop(name, None)
        t, x = self.emit(node)
        if op in ("add", "remove") and t.startswith("list<"):
            return (
                self.member(
                    t, x, "push" if op == "add" else "remove", [self.parse(src)]
                )[1]
                + ";"
            )
        if op == "add":
            op = "+="
        self.require(
            op == "=" or (op in ("+=", "-=") and t in ("number", *VECTORS)),
            "invalid assignment",
        )
        y = self.expression(src, t)[1]
        if op != "=":
            if t in VECTORS:
                y = f'v_{"add" if op=="+=" else "sub"}({x},{y})'
            else:
                y = f"({x} {op[0]} {y})"
        if isinstance(node, ast.Subscript):
            typ, obj, k = self.index(node)
            if self.rs:
                return f"put_item({obj},{k},{y});"
            if not self.cs and typ.startswith("map"):
                return f"{obj}.set({k},{y});"
        if isinstance(node, ast.Attribute):
            cls, obj = self.emit(node.value)
            if cls in VECTORS:
                self.require(isinstance(node.value, ast.Name), "update a named vector")
                base = node.value.id
                self.require(
                    base not in self.globals or not self.rs,
                    "assign the whole global vector",
                )
                if self.rs:
                    return f"b_{base}.{node.attr} = {y};"
                if self.cs:
                    return f"{obj}.{node.attr} = (float)({y});"
                return f"{obj} = {{...{obj}, {node.attr}: {y}}};"
            self.require(cls in self.classes, "assign a whole value instead")
            if self.rs:
                return f"{{ let value={y}; {obj}.borrow_mut().b_{node.attr}=value; }}"
        if self.rs:
            if (
                isinstance(node, ast.Name)
                and node.id in self.globals
                and not any(node.id in s for s in self.scopes[1:])
            ):
                return f"{{let value={y}; b_{node.id}.with(|v| *v.borrow_mut()=Some(value));}}"
            if x.startswith("{"):
                return f"{{let value={y}; me.borrow_mut().b_{name}=value;}}"
            x = "b_" + name
        return x + " = " + y + ";"

    def rust_routine(self, name, args, result, rows, constructor):
        params = [f"mut b_{k}: {self.native(t)}" for k, t in args.items()]
        out = self.native(result)
        if constructor:
            name = "new"
            out = self.native(self.owner)
        elif self.owner:
            params.insert(0, "me: " + self.native(self.owner))
        self.output.append(f"fn {name}(" + ", ".join(params) + f") -> {out} {{")
        if constructor:
            fields = ", ".join(
                f"b_{k}:{v}" for k, (t, v) in self.classes[self.owner]["fields"].items()
            )
            self.output.append("let me=Rc::new(RefCell::new(Self{" + fields + "}));")
        self.block(rows, result)
        if constructor:
            self.output.append("me")
        self.output.append("}")
