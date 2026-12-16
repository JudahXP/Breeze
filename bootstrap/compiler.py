#!/usr/bin/env python3
import ast, json, keyword, re
from features import Features, split_types, TYPE, SYSTEM
from pathlib import Path

ROOT = Path(__file__).resolve().parent
ID = r"[A-Za-z_][A-Za-z_0-9]*"
PATH = ID + r"(?:\." + ID + r")*"
PHYSICS = {
    "set_velocity": "void number number number",
    "apply_force": "void number number number",
    "set_gravity": "void number",
    "is_grounded": "bool",
    "body_x": "number",
    "body_y": "number",
    "body": "void number number number number",
    "platform": "void text number number number number",
}
CS = {"number": "double", "bool": "bool", "text": "string", "void": "void"}
# Each signature is a result type followed by argument types.
API = {
    **PHYSICS,
    **SYSTEM,
    "abs": "number number",
    "floor": "number number",
    "sin": "number number",
    "random": "number number number",
    "held": "bool text",
    "clear": "void text",
    "box": "void number number number number text",
    "label": "void text number number number text",
    "move": "void number number number",
    "rotate": "void number number number",
}


class Compiler(Features):
    def __init__(self, target):
        self.rs = target == "native"
        self.enums = {}
        self.narrow = {}
        self.symbols = {}
        self.cs = target == "unity"
        self.target = target
        self.globals = {}
        self.functions = {k: v.split() for k, v in API.items()}
        self.events = {}
        self.classes = {}
        self.owner = None
        self.physics = False
        self.initializers = []
        self.component = ""
        self.line = 0
        self.output = []

    def require(self, condition, message):
        if not condition:
            raise ValueError(f"line {self.line}: {message}")

    def read(self, source):
        rows = []
        for self.line, raw in enumerate(source.splitlines(), 1):
            line = re.sub(
                r'"(?:[^"\\]|\\.)*"|#.*',
                lambda m: "" if m[0].startswith("#") else m[0],
                raw,
            ).rstrip()
            if not line:
                continue
            indent = len(line) - len(line.lstrip())
            self.require(
                "\t" not in line[:indent] and indent % 4 == 0, "indent with four spaces"
            )
            rows.append((self.line, indent // 4, line.strip()))
        return rows

    def basic(self, n):
        if isinstance(n, ast.Constant):
            v = n.value
            if type(v) is bool:
                return "bool", str(v).lower()
            if type(v) in (int, float):
                self.require(abs(v) <= 1.7976931348623157e308, "number too large")
                return "number", repr(float(v))
            if self.rs and type(v) is str:
                return (
                    "text",
                    json.dumps(v, ensure_ascii=False).replace("\\u0000", r"\0")
                    + ".to_string()",
                )
            if type(v) is str:
                return "text", json.dumps(v).replace("<", r"\u003c")
        if isinstance(n, ast.Name):
            if n.id in ("true", "false"):
                return "bool", n.id
            if self.owner and n.id in ("self", "this"):
                return self.owner, "me.clone()" if self.rs else "this"
            for scope in reversed(self.scopes):
                if n.id in scope:
                    prefix = self.host() if scope is self.globals else ""
                    if self.rs:
                        code = "b_" + n.id
                        if scope is self.globals:
                            code += " .with(|v| v.borrow().as_ref().unwrap().clone())"
                        else:
                            code += ".clone()"
                        return scope[n.id], code
                    return scope[n.id], prefix + "b_" + n.id
            if self.owner:
                if n.id in self.classes[self.owner]["fields"]:
                    return self.emit(
                        ast.Attribute(value=ast.Name(id="self"), attr=n.id)
                    )
            self.require(False, "unknown variable " + n.id)
        if isinstance(n, ast.Attribute):
            t, obj = self.emit(n.value)
            fields = self.classes.get(t, {}).get("fields", {})
            self.require(n.attr in fields, f"{t} has no field {n.attr}")
            if self.rs:
                return (
                    fields[n.attr][0],
                    f"{{let tmp={obj}; let field=tmp.borrow().b_{n.attr}.clone(); field}}",
                )
            return fields[n.attr][0], obj + ".b_" + n.attr
        if isinstance(n, ast.Call) and isinstance(n.func, (ast.Name, ast.Attribute)):
            self.require(not n.keywords, "use positional arguments")
            sig = None
            if isinstance(n.func, ast.Name):
                sig = self.functions.get(n.func.id)
                if n.func.id in self.classes:
                    sig = self.classes[n.func.id]["methods"].get("init")
            else:
                owner, _ = self.emit(n.func.value)
                sig = self.classes.get(owner, {}).get("methods", {}).get(n.func.attr)
            args = [
                self.checked(a, sig[i + 1] if sig and i + 1 < len(sig) else None)
                for i, a in enumerate(n.args)
            ]
            if isinstance(n.func, ast.Attribute):
                t, obj = self.emit(n.func.value)
                name = n.func.attr
                methods = self.classes.get(t, {}).get("methods", {})
                self.require(
                    name in methods and name != "init", f"{t} has no method {name}"
                )
                if self.rs:
                    return self.call(
                        name, methods[name], f"C_{t}::f_{name}", args, [obj]
                    )
                return self.call(name, methods[name], obj + ".f_" + name, args)
            name = n.func.id
            if name in self.classes:
                sig = self.classes[name]["methods"].get("init", ["void"])
                host = ["host" if self.owner else "this"] if self.cs else []
                return self.call(
                    name,
                    [name] + sig[1:],
                    f"C_{name}::new" if self.rs else "new C_" + name,
                    args,
                    host,
                )
            if name == "str":
                self.require(
                    len(args) == 1 and args[0][0] != "void", "str requires one value"
                )
                return "text", self.show(*args[0])
            self.require(name in self.functions, "unknown function " + name)
            self.require(
                name not in ("move", "rotate") or self.cs or self.target == "check",
                name + " requires Unity",
            )
            self.require(
                self.target not in ("run", "native")
                or name not in (*PHYSICS, "box", "label", "held", "clear"),
                "use the web or unity target",
            )
            if name in PHYSICS:
                self.physics = True
            static = name in API and name not in (*PHYSICS, "move", "rotate")
            return self.call(
                name,
                self.functions[name],
                ("" if static else self.host()) + "f_" + name,
                args,
            )
        if isinstance(n, ast.UnaryOp):
            t, x = self.emit(n.operand)
            if isinstance(n.op, ast.Not) and t == "bool":
                return t, "(!" + x + ")"
            if isinstance(n.op, ast.USub) and t == "number":
                return t, "(-" + x + ")"
        if isinstance(n, ast.BoolOp):
            args = [self.emit(a) for a in n.values]
            self.require(
                all(t == "bool" for t, x in args), "logical operators require bool"
            )
            op = " && " if isinstance(n.op, ast.And) else " || "
            return "bool", "(" + op.join(x for t, x in args) + ")"
        if isinstance(n, (ast.BinOp, ast.Compare)):
            compare = isinstance(n, ast.Compare)
            self.require(not compare or len(n.ops) == 1, "use and between comparisons")
            op = {
                ast.Add: "+",
                ast.Sub: "-",
                ast.Mult: "*",
                ast.Div: "/",
                ast.Mod: "%",
                ast.Lt: "<",
                ast.Gt: ">",
                ast.LtE: "<=",
                ast.GtE: ">=",
                ast.Eq: "==",
                ast.NotEq: "!=",
            }.get(type(n.ops[0] if compare else n.op))
            a, x = self.emit(n.left)
            b, y = self.emit(n.comparators[0] if compare else n.right)
            if not compare and (a in ("vec2", "vec3") or b in ("vec2", "vec3")):
                return self.vector_op(n, a, x, b, y)
            self.require(
                op
                and a == b
                and a != "void"
                and (
                    a == "number" or op in ("==", "!=") or (a == "text" and op == "+")
                ),
                "invalid binary operation",
            )
            if self.rs and a == "text" and op == "+":
                y = "&" + y
            if self.rs and a in self.classes and compare:
                return "bool", ("!" if op == "!=" else "") + f"Rc::ptr_eq(&{x},&{y})"
            return "bool" if compare else a, f"({x} {op} {y})"
        self.require(False, "unsupported expression")

    def declare(self, name, t):
        self.require(
            not keyword.iskeyword(name)
            and name
            not in (
                "none",
                "true",
                "false",
                "delta",
                "True",
                "False",
                "None",
                "and",
                "or",
                "not",
            )
            and all(name not in s for s in self.scopes),
            "duplicate or reserved name " + name,
        )
        self.require(
            not self.owner or name not in ("self", "this"), "reserved receiver"
        )
        self.symbols[name] = t
        self.scopes[-1][name] = t

    def host(self):
        return "host." if self.cs and self.owner else ""

    def call(self, name, sig, callee, args, extra=()):
        self.require(
            sig[1:] == [t for t, x in args], f'{name} expects ({", ".join(sig[1:])})'
        )
        return sig[0], callee + "(" + ", ".join([*extra, *(x for t, x in args)]) + ")"

    def tree(self, source):
        root = []
        stack = [root]
        for self.line, d, s in self.read(source):
            while len(stack) > d + 1:
                self.require(stack.pop(), "expected indented body")
            self.require(len(stack) == d + 1, "unexpected indentation")
            children = []
            stack[-1].append((self.line, s, children))
            if s.endswith(":"):
                stack.append(children)
        self.require(len(stack) == 1 or stack[-1], "expected indented body")
        return root

    def signature(self, s):
        m = re.fullmatch(
            rf"(?:function |fn |on )?({ID})(?:\((.*)\))?(?: -> ({TYPE}))?:", s
        )
        self.require(
            m and (s.startswith("on ") or m[2] is not None), "invalid declaration"
        )
        name, raw, result = m.groups()
        args = {}
        for part in split_types(raw) if raw and raw.strip() else []:
            if (
                name == "collide"
                and s.startswith("on ")
                and re.fullmatch(ID, part.strip())
            ):
                part = part.strip() + ": text"
            a = re.fullmatch(rf"({ID}): *({TYPE})", part.strip())
            self.require(a and a[1] not in args, "expected unique name: type")
            args[a[1]] = self.typename(a[2])
        return name, args, [self.typename(result or "void", True), *args.values()]

    def scan(self, rows):
        for self.line, s, _ in rows:
            if m := re.fullmatch(rf"class ({ID}):", s):
                name = m[1]
                self.require(
                    name not in self.enums
                    and name not in self.classes
                    and name not in (*CS, *API, "string", "str"),
                    "duplicate or reserved class " + name,
                )
                self.classes[name] = {"fields": {}, "methods": {}}
        for self.line, s, children in rows:
            if s.startswith("class "):
                name = s[6:-1]
                self.require(name in self.classes, "invalid class")
                c = self.classes[name]
                for self.line, line, body in children:
                    if m := re.fullmatch(
                        rf"(?:let )?({ID}): *({TYPE})(?: *= *(.+))?", line
                    ):
                        key, t, src = m.groups()
                        self.require(key not in c["fields"], "duplicate field " + key)
                        t = self.typename(t)
                        default = {
                            "number": "0",
                            "bool": "false",
                            "text": '""',
                            "vec2": "vec2(0,0)",
                            "vec3": "vec3(0,0,0)",
                        }.get(t)
                        if t.endswith("?"):
                            default = "none"
                        if t.startswith("list<"):
                            default = "[]"
                        if t.startswith("map<"):
                            default = "{}"
                        if t in self.enums:
                            default = t + "." + self.enums[t][0]
                        self.require(
                            default is not None, "fields require a primitive type"
                        )
                        if t in ("number", "bool", "text"):
                            self.literal(src or default)
                        c["fields"][key] = self.expression(src or default, t)
                    else:
                        self.require(
                            line.startswith(("fn ", "function ", "init(")),
                            "expected field, init or method",
                        )
                        key, args, sig = self.signature(line)
                        self.require(key not in c["methods"], "duplicate method " + key)
                        self.require(
                            key != "init" or sig[0] == "void",
                            "init cannot return a value",
                        )
                        c["methods"][key] = sig
            elif s.startswith(("fn ", "function ")):
                name, args, sig = self.signature(s)
                self.require(
                    name not in (*self.functions, *self.classes, "str"),
                    "duplicate function " + name,
                )
                self.functions[name] = sig
            elif s.startswith("on "):
                name, args, sig = self.signature(s)
                self.require(sig[0] == "void", "events cannot return values")
                if name in ("start", "update", "draw", "collide"):
                    self.require(name not in self.events, "duplicate event")
                    self.require(
                        not args or (name == "collide" and sig == ["void", "text"]),
                        "invalid event parameters",
                    )
                    self.require(
                        name == "start" or self.target not in ("run", "native"),
                        "use web or unity for game events",
                    )
                if name == "collide":
                    self.physics = True
                listeners = self.events.setdefault(name, [])
                self.require(
                    not listeners or listeners[0][0] == sig, "event parameter mismatch"
                )
                listeners.append((sig, args, children))
            else:
                self.require(
                    s.startswith("let "), "expected class, let, function or event"
                )

    def literal(self, src):
        self.require(
            re.fullmatch(
                r'-?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)|true|false|"(?:[^"\\]|\\.)*"', src
            ),
            "expected literal",
        )

    def block(self, rows, result="void"):
        previous = ""
        for idx,(lineno,s,children) in enumerate(rows):
            self.line=lineno
            if s=="try:" and self.rs:
                self.require(idx+1<len(rows) and rows[idx+1][1].startswith("catch "),"expected catch")
                self.output.append("if let Err(error)=std::panic::catch_unwind(std::panic::AssertUnwindSafe(|| {")
                self.scopes.append({})
                self.block(children)
                self.scopes.pop()
                self.output.append("})) {")
                continue
            if s.startswith("catch ") and self.rs:
                k=s[6:-1]
                self.output.append("let b_"+k+"=error.downcast::<String>().map(|e|*e).unwrap_or_default();")
                self.scopes.append({k:"text"})
                self.block(children)
                self.scopes.pop()
                self.output.append("}")
                continue
            match = lambda pat: re.fullmatch(pat, s)
            inner = {}
            saved = self.narrow.copy()
            if s.startswith("let "):
                code = self.variable(s)
            elif m := match(r"(if|while) (.+):"):
                cond = self.expression(m[2], "bool")[1]
                code = m[1] + " (" + cond + ")"
                if test := re.fullmatch(rf"({PATH}) != none", m[2]):
                    self.narrow[test[1]] = self.expression(test[1])[0][:-1]
            elif s == "else:":
                self.require(previous.startswith("if "), "else requires if")
                code = "else"
                if test := re.fullmatch(rf"if ({PATH}) == none:", previous):
                    self.narrow[test[1]] = self.expression(test[1])[0][:-1]
            elif m := match(r"match (.+):"):
                self.match_block(m[1], children)
                previous = s
                continue
            elif m := match(rf"for ({ID}) in (.+):"):
                t, x = self.expression(m[2])
                self.require(t.startswith("list<"), "expected list")
                self.require(
                    m[1] not in ("true", "false", "none", "delta")
                    and not any(m[1] in scope for scope in self.scopes),
                    "invalid loop variable",
                )
                inner[m[1]] = t[5:-1]
                self.symbols.update(inner)
                k = "b_" + m[1]
                code = (
                    f"for {k} in snapshot({x})"
                    if self.rs
                    else (
                        f"foreach (var {k} in {x}.ToArray())"
                        if self.cs
                        else f"for (const {k} of Array.from({x}))"
                    )
                )
                # Iterating split("") does not need a temporary vector of owned strings.
                expr = self.parse(m[2])
                if (
                    self.rs
                    and isinstance(expr, ast.Call)
                    and isinstance(expr.func, ast.Attribute)
                    and expr.func.attr == "split"
                    and expr.args
                    and isinstance(expr.args[0], ast.Constant)
                    and expr.args[0].value == ""
                ):
                    _, source = self.emit(expr.func.value)
                    code = f"for {k} in ({source}).chars().map(|c|c.to_string())"
            elif m := match(r"(?:repeat|loop) (.+) times:"):
                count = self.expression(m[1], "number")[1]
                i = self.line
                code = f'for ({"double" if self.cs else "let"} i{i}=0, n{i}=f_floor({count}); i{i}<n{i}; ++i{i})'
                if self.rs:
                    code = f"for _ in 0..(f_floor({count}) as usize)"
            elif m := match(
                rf"(?:set (.+?) to (.+)|add (.+) to ({PATH})|remove (.+) from ({PATH})|({PATH}(?:\[.+\])?) *(=|\+=|-=) *(.+))"
            ):
                name = m[1] or m[4] or m[6] or m[7]
                op = m[8] or ("=" if m[1] else "remove" if m[6] else "add")
                code = self.assign(name, op, m[2] or m[3] or m[5] or m[9])
            elif m := match(rf"trigger ({ID})(\(.*\))?"):
                name = m[1]
                self.require(
                    name in self.events
                    and name not in ("start", "update", "draw", "collide"),
                    "unknown custom event " + name,
                )
                try:
                    call = ast.parse("fire" + (m[2] or "()"), mode="eval").body
                except SyntaxError:
                    self.require(False, "invalid event arguments")
                self.require(
                    isinstance(call, ast.Call) and not call.keywords,
                    "use positional arguments",
                )
                signature = self.events[name][0][0]
                args = [
                    self.checked(
                        a,
                        (
                            signature[i + 1]
                            if i + 1 < len(signature)
                            and (
                                signature[i + 1].endswith("?")
                                or isinstance(a, (ast.List, ast.Dict))
                            )
                            else None
                        ),
                    )
                    for i, a in enumerate(call.args)
                ]
                code = (
                    self.call(
                        name,
                        self.events[name][0][0],
                        self.host() + "event_" + name,
                        args,
                    )[1]
                    + ";"
                )
            elif s.startswith("print "):
                t, x = self.expression(s[6:])
                self.require(t != "void", "expected printable value")
                code = "log(" + self.show(t, x) + ");"
            elif s.startswith("return "):
                self.require(
                    result != "void" and rows[-1][0] == self.line,
                    "return must end a typed function",
                )
                code = "return " + self.expression(s[7:], result)[1] + ";"
            else:
                expr = self.parse(s)
                t, x = self.emit(expr)
                self.require(
                    t == "void"
                    or (
                        isinstance(expr, ast.Call)
                        and isinstance(expr.func, ast.Attribute)
                        and expr.func.attr == "pop"
                    ),
                    "expected void, got " + t,
                )
                code = x + ";"
            previous = s
            self.output.append(code + (" {" if children else ""))
            if children:
                self.scopes.append(inner)
                self.block(children)
                self.scopes.pop()
                self.output.append("}")
                self.narrow = saved
        self.require(
            result == "void" or previous.startswith("return "),
            "end typed function with return",
        )

    def routine(self, name, args, result, rows, constructor=False):
        self.scopes.append({})
        params = []
        for k, t in args.items():
            if k == "delta" and name == "event_update":
                self.scopes[-1][k] = t
            else:
                self.require(
                    k not in ("true", "false", "delta") and not keyword.iskeyword(k),
                    "invalid parameter",
                )
                self.require(
                    not self.owner or k not in ("self", "this"), "reserved receiver"
                )
                self.scopes[-1][k] = t
            params.append((self.native(t) + " " if self.cs else "") + "b_" + k)
        self.symbols.update(args)
        if self.rs:
            self.rust_routine(name, args, result, rows, constructor)
            self.scopes.pop()
            return
        if constructor:
            name = "public C_" + self.owner if self.cs else "constructor"
            if self.cs:
                params.insert(0, self.component + " context")
        elif self.cs:
            name = ("public " if self.owner else "") + self.native(result) + " " + name
        elif not self.owner:
            name = "function " + name
        self.output.append(name + "(" + ", ".join(params) + ") {")
        if constructor and self.cs:
            self.output.append("host = context;")
        self.block(rows, result)
        self.output.append("}")
        self.scopes.pop()

    def compile(self, source):
        rows = self.tree(source)
        self.scopes = [self.globals]
        # Register all signatures before checking function bodies and event calls.
        rows = self.enum_scan(rows)
        self.scan(rows)
        self.require(
            (
                "start" in self.events
                if self.target in ("native", "run")
                else (self.events or self.target == "check")
            ),
            (
                "expected on start"
                if self.target == "run"
                else "expected at least one event"
            ),
        )
        for self.line, s, _ in rows:
            if s.startswith("let "):
                self.output.append(self.variable(s, True))
        for self.line, s, children in rows:
            if s.startswith("class "):
                self.owner = s[6:-1]
                c = self.classes[self.owner]
                if self.rs:
                    fields = ", ".join(
                        f"b_{k}: {self.native(t)}" for k, (t, x) in c["fields"].items()
                    )
                    self.output.extend(
                        [
                            f"struct C_{self.owner} {{ {fields} }}",
                            f"impl C_{self.owner} {{",
                        ]
                    )
                else:
                    self.output.append(
                        ("public sealed " if self.cs else "")
                        + "class C_"
                        + self.owner
                        + " {"
                    )
                if self.cs:
                    self.output.append("public readonly " + self.component + " host;")
                for k, (t, x) in c["fields"].items():
                    if self.rs:
                        continue
                    prefix = "public " + self.native(t) + " " if self.cs else ""
                    self.output.append(f"{prefix}b_{k} = {x};")
                if "init" not in c["methods"]:
                    self.routine("", {}, "void", [], True)
                for self.line, line, body in children:
                    if body:
                        key, args, sig = self.signature(line)
                        self.routine("f_" + key, args, sig[0], body, key == "init")
                self.output.append("}")
                self.owner = None
            elif s.startswith(("fn ", "function ")):
                name, args, sig = self.signature(s)
                self.routine("f_" + name, args, sig[0], children)
        for name, listeners in self.events.items():
            for i, (sig, args, body) in enumerate(listeners):
                if name == "update":
                    args = {"delta": "number"}
                suffix = "" if len(listeners) == 1 else "_" + str(i)
                self.routine(
                    ("event_" if not suffix else "listener_") + name + suffix,
                    args,
                    "void",
                    body,
                )
            if len(listeners) > 1 and self.rs:
                params = ", ".join(
                    f"p{i}: {self.native(t)}" for i, t in enumerate(sig[1:])
                )
                self.output.append(f"fn event_{name}({params}) {{")
                for i in range(len(listeners)):
                    self.output.append(
                        f"listener_{name}_{i}("
                        + ", ".join(f"p{j}.clone()" for j in range(len(sig) - 1))
                        + ");"
                    )
                self.output.append("}")
            elif len(listeners) > 1:
                params = [
                    (self.native(t) + " " if self.cs else "") + f"p{i}"
                    for i, t in enumerate(sig[1:])
                ]
                self.output.append(
                    ("void" if self.cs else "function")
                    + f" event_{name}("
                    + ", ".join(params)
                    + ") {"
                )
                for i in range(len(listeners)):
                    self.output.append(
                        f"listener_{name}_{i}("
                        + ", ".join(f"p{j}" for j in range(len(sig) - 1))
                        + ");"
                    )
                self.output.append("}")
        # Constructors may trigger events, so the Unity component must exist first.
        if self.rs:
            self.output.extend(
                ["fn main() {", *self.initializers, "event_start();", "}"]
            )
        elif self.initializers:
            if self.cs:
                self.output.append("void Awake() {")
            self.output.extend(self.initializers)
            if self.cs:
                self.output.append("}")
        depth = int(self.cs)
        lines = []
        for line in self.output:
            if line == "}":
                depth -= 1
            lines.append("    " * depth + line)
            if line.endswith("{"):
                depth += 1
        return "\n".join(lines)
