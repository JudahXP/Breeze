declare ptr @rt(i32,ptr,ptr,ptr,ptr,ptr,ptr)
declare i64 @br_size(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @br_items(ptr nocapture readonly) nounwind memory(argmem: read)
declare double @br_float(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @br_num(double)
declare ptr @br_bool(i1) nounwind memory(none)
declare i1 @truth(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @root(ptr)
@br_error = external global ptr
@b_lines = global ptr null
@root_lines = private constant ptr @b_lines
@b_loaded = global ptr null
@root_loaded = private constant ptr @b_loaded
@s5 = private unnamed_addr constant [2 x i8] c"0\00"
@b_current = global ptr null
@root_current = private constant ptr @b_current
@b_at = global ptr null
@root_at = private constant ptr @b_at
@s10 = private unnamed_addr constant [7 x i8] c"native\00"
@b_target = global ptr null
@root_target = private constant ptr @b_target
@s13 = private unnamed_addr constant [1 x i8] c"\00"
@b_component = global ptr null
@root_component = private constant ptr @b_component
@b_mode = global ptr null
@root_mode = private constant ptr @b_mode
@s18 = private unnamed_addr constant [2 x i8] c"\22\00"
@b_quote = global ptr null
@root_quote = private constant ptr @b_quote
@s21 = private unnamed_addr constant [2 x i8] c"\5C\00"
@b_slash = global ptr null
@root_slash = private constant ptr @b_slash
@b_buffers = global ptr null
@root_buffers = private constant ptr @b_buffers
@b_functions = global ptr null
@root_functions = private constant ptr @b_functions
@b_fields = global ptr null
@root_fields = private constant ptr @b_fields
@b_classes = global ptr null
@root_classes = private constant ptr @b_classes
@b_enums = global ptr null
@root_enums = private constant ptr @b_enums
@b_events = global ptr null
@root_events = private constant ptr @b_events
@b_globals = global ptr null
@root_globals = private constant ptr @b_globals
@b_locals = global ptr null
@root_locals = private constant ptr @b_locals
@b_definitions = global ptr null
@root_definitions = private constant ptr @b_definitions
@b_symbols = global ptr null
@root_symbols = private constant ptr @b_symbols
@b_builtins = global ptr null
@root_builtins = private constant ptr @b_builtins
@b_output = global ptr null
@root_output = private constant ptr @b_output
@b_header = global ptr null
@root_header = private constant ptr @b_header
@b_prologue = global ptr null
@root_prologue = private constant ptr @b_prologue
@b_serial = global ptr null
@root_serial = private constant ptr @b_serial
@b_owner = global ptr null
@root_owner = private constant ptr @b_owner
@s56 = private unnamed_addr constant [5 x i8] c"void\00"
@b_return_type = global ptr null
@root_return_type = private constant ptr @b_return_type
@b_handler = global ptr null
@root_handler = private constant ptr @b_handler
@s61 = private unnamed_addr constant [6 x i8] c"false\00"
@b_physics = global ptr null
@root_physics = private constant ptr @b_physics
@b_opcodes = global ptr null
@root_opcodes = private constant ptr @b_opcodes
@s67 = private unnamed_addr constant [2 x i8] c"+\00"
@s69 = private unnamed_addr constant [5 x i8] c"fadd\00"
@s72 = private unnamed_addr constant [2 x i8] c"-\00"
@s74 = private unnamed_addr constant [5 x i8] c"fsub\00"
@s77 = private unnamed_addr constant [2 x i8] c"*\00"
@s79 = private unnamed_addr constant [5 x i8] c"fmul\00"
@s82 = private unnamed_addr constant [2 x i8] c"/\00"
@s84 = private unnamed_addr constant [5 x i8] c"fdiv\00"
@s87 = private unnamed_addr constant [2 x i8] c"%\00"
@s89 = private unnamed_addr constant [5 x i8] c"frem\00"
@s92 = private unnamed_addr constant [2 x i8] c"<\00"
@s94 = private unnamed_addr constant [9 x i8] c"fcmp olt\00"
@s97 = private unnamed_addr constant [2 x i8] c">\00"
@s99 = private unnamed_addr constant [9 x i8] c"fcmp ogt\00"
@s102 = private unnamed_addr constant [3 x i8] c"<=\00"
@s104 = private unnamed_addr constant [9 x i8] c"fcmp ole\00"
@s107 = private unnamed_addr constant [3 x i8] c">=\00"
@s109 = private unnamed_addr constant [9 x i8] c"fcmp oge\00"
@s112 = private unnamed_addr constant [3 x i8] c"==\00"
@s114 = private unnamed_addr constant [9 x i8] c"fcmp oeq\00"
@s117 = private unnamed_addr constant [3 x i8] c"!=\00"
@s119 = private unnamed_addr constant [9 x i8] c"fcmp une\00"
@b_numeric = global ptr null
@root_numeric = private constant ptr @b_numeric
@b_constants = global ptr null
@root_constants = private constant ptr @b_constants
@b_slots = global ptr null
@root_slots = private constant ptr @b_slots
@b_declaration_start = global ptr null
@root_declaration_start = private constant ptr @b_declaration_start
@s129 = private unnamed_addr constant [5 x i8] c"auto\00"
@b_machine = global ptr null
@root_machine = private constant ptr @b_machine
@s132 = private unnamed_addr constant [4 x i8] c"-O3\00"
@b_optimize = global ptr null
@root_optimize = private constant ptr @b_optimize
@s135 = private unnamed_addr constant [7 x i8] c"binary\00"
@b_emit_kind = global ptr null
@root_emit_kind = private constant ptr @b_emit_kind
@b_graphics = global ptr null
@root_graphics = private constant ptr @b_graphics
@s141 = private unnamed_addr constant [12 x i8] c"macos-arm64\00"
@s143 = private unnamed_addr constant [25 x i8] c"arm64-apple-macosx14.0.0\00"
@s146 = private unnamed_addr constant [10 x i8] c"macos-x64\00"
@s148 = private unnamed_addr constant [26 x i8] c"x86_64-apple-macosx14.0.0\00"
@s151 = private unnamed_addr constant [12 x i8] c"windows-x64\00"
@s153 = private unnamed_addr constant [23 x i8] c"x86_64-w64-windows-gnu\00"
@s156 = private unnamed_addr constant [12 x i8] c"linux-arm64\00"
@s158 = private unnamed_addr constant [26 x i8] c"aarch64-unknown-linux-gnu\00"
@s161 = private unnamed_addr constant [10 x i8] c"linux-x64\00"
@s163 = private unnamed_addr constant [25 x i8] c"x86_64-unknown-linux-gnu\00"
@b_targets = global ptr null
@root_targets = private constant ptr @b_targets
define ptr @br_init() {

  %r1 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2 = call ptr @root(ptr @b_lines)
  store ptr %r1, ptr @b_lines
  %r3 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4 = call ptr @root(ptr @b_loaded)
  store ptr %r3, ptr @b_loaded
  %r6 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7 = call ptr @root(ptr @b_current)
  store ptr %r6, ptr @b_current
  %r8 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9 = call ptr @root(ptr @b_at)
  store ptr %r8, ptr @b_at
  %r11 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r12 = call ptr @root(ptr @b_target)
  store ptr %r11, ptr @b_target
  %r14 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r15 = call ptr @root(ptr @b_component)
  store ptr %r14, ptr @b_component
  %r16 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r17 = call ptr @root(ptr @b_mode)
  store ptr %r16, ptr @b_mode
  %r19 = call ptr @rt(i32 73, ptr @s18, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r20 = call ptr @root(ptr @b_quote)
  store ptr %r19, ptr @b_quote
  %r22 = call ptr @rt(i32 73, ptr @s21, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r23 = call ptr @root(ptr @b_slash)
  store ptr %r22, ptr @b_slash
  %r24 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r25 = call ptr @root(ptr @b_buffers)
  store ptr %r24, ptr @b_buffers
  %r26 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r27 = call ptr @root(ptr @b_functions)
  store ptr %r26, ptr @b_functions
  %r28 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r29 = call ptr @root(ptr @b_fields)
  store ptr %r28, ptr @b_fields
  %r30 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r31 = call ptr @root(ptr @b_classes)
  store ptr %r30, ptr @b_classes
  %r32 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r33 = call ptr @root(ptr @b_enums)
  store ptr %r32, ptr @b_enums
  %r34 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r35 = call ptr @root(ptr @b_events)
  store ptr %r34, ptr @b_events
  %r36 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r37 = call ptr @root(ptr @b_globals)
  store ptr %r36, ptr @b_globals
  %r38 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r39 = call ptr @root(ptr @b_locals)
  store ptr %r38, ptr @b_locals
  %r40 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r41 = call ptr @root(ptr @b_definitions)
  store ptr %r40, ptr @b_definitions
  %r42 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r43 = call ptr @root(ptr @b_symbols)
  store ptr %r42, ptr @b_symbols
  %r44 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r45 = call ptr @root(ptr @b_builtins)
  store ptr %r44, ptr @b_builtins
  %r46 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r47 = call ptr @root(ptr @b_output)
  store ptr %r46, ptr @b_output
  %r48 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r49 = call ptr @root(ptr @b_header)
  store ptr %r48, ptr @b_header
  %r50 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r51 = call ptr @root(ptr @b_prologue)
  store ptr %r50, ptr @b_prologue
  %r52 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r53 = call ptr @root(ptr @b_serial)
  store ptr %r52, ptr @b_serial
  %r54 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r55 = call ptr @root(ptr @b_owner)
  store ptr %r54, ptr @b_owner
  %r57 = call ptr @rt(i32 73, ptr @s56, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r58 = call ptr @root(ptr @b_return_type)
  store ptr %r57, ptr @b_return_type
  %r59 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r60 = call ptr @root(ptr @b_handler)
  store ptr %r59, ptr @b_handler
  %r62 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r63 = call ptr @root(ptr @b_physics)
  store ptr %r62, ptr @b_physics
  %r64 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r65 = call ptr @root(ptr @b_opcodes)
  store ptr %r64, ptr @b_opcodes
  %r66 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r68 = call ptr @rt(i32 73, ptr @s67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r70 = call ptr @rt(i32 73, ptr @s69, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r71 = call ptr @rt(i32 56, ptr %r66, ptr %r68, ptr %r70, ptr null, ptr null, ptr null)
  %r73 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r75 = call ptr @rt(i32 73, ptr @s74, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r76 = call ptr @rt(i32 56, ptr %r66, ptr %r73, ptr %r75, ptr null, ptr null, ptr null)
  %r78 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r80 = call ptr @rt(i32 73, ptr @s79, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r81 = call ptr @rt(i32 56, ptr %r66, ptr %r78, ptr %r80, ptr null, ptr null, ptr null)
  %r83 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r85 = call ptr @rt(i32 73, ptr @s84, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r86 = call ptr @rt(i32 56, ptr %r66, ptr %r83, ptr %r85, ptr null, ptr null, ptr null)
  %r88 = call ptr @rt(i32 73, ptr @s87, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r90 = call ptr @rt(i32 73, ptr @s89, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r91 = call ptr @rt(i32 56, ptr %r66, ptr %r88, ptr %r90, ptr null, ptr null, ptr null)
  %r93 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r95 = call ptr @rt(i32 73, ptr @s94, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r96 = call ptr @rt(i32 56, ptr %r66, ptr %r93, ptr %r95, ptr null, ptr null, ptr null)
  %r98 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r100 = call ptr @rt(i32 73, ptr @s99, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r101 = call ptr @rt(i32 56, ptr %r66, ptr %r98, ptr %r100, ptr null, ptr null, ptr null)
  %r103 = call ptr @rt(i32 73, ptr @s102, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r105 = call ptr @rt(i32 73, ptr @s104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r106 = call ptr @rt(i32 56, ptr %r66, ptr %r103, ptr %r105, ptr null, ptr null, ptr null)
  %r108 = call ptr @rt(i32 73, ptr @s107, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r110 = call ptr @rt(i32 73, ptr @s109, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r111 = call ptr @rt(i32 56, ptr %r66, ptr %r108, ptr %r110, ptr null, ptr null, ptr null)
  %r113 = call ptr @rt(i32 73, ptr @s112, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r115 = call ptr @rt(i32 73, ptr @s114, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r116 = call ptr @rt(i32 56, ptr %r66, ptr %r113, ptr %r115, ptr null, ptr null, ptr null)
  %r118 = call ptr @rt(i32 73, ptr @s117, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r120 = call ptr @rt(i32 73, ptr @s119, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r121 = call ptr @rt(i32 56, ptr %r66, ptr %r118, ptr %r120, ptr null, ptr null, ptr null)
  %r122 = call ptr @root(ptr @b_numeric)
  store ptr %r66, ptr @b_numeric
  %r123 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r124 = call ptr @root(ptr @b_constants)
  store ptr %r123, ptr @b_constants
  %r125 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r126 = call ptr @root(ptr @b_slots)
  store ptr %r125, ptr @b_slots
  %r127 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r128 = call ptr @root(ptr @b_declaration_start)
  store ptr %r127, ptr @b_declaration_start
  %r130 = call ptr @rt(i32 73, ptr @s129, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r131 = call ptr @root(ptr @b_machine)
  store ptr %r130, ptr @b_machine
  %r133 = call ptr @rt(i32 73, ptr @s132, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r134 = call ptr @root(ptr @b_optimize)
  store ptr %r133, ptr @b_optimize
  %r136 = call ptr @rt(i32 73, ptr @s135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r137 = call ptr @root(ptr @b_emit_kind)
  store ptr %r136, ptr @b_emit_kind
  %r138 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r139 = call ptr @root(ptr @b_graphics)
  store ptr %r138, ptr @b_graphics
  %r140 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r142 = call ptr @rt(i32 73, ptr @s141, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r144 = call ptr @rt(i32 73, ptr @s143, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r145 = call ptr @rt(i32 56, ptr %r140, ptr %r142, ptr %r144, ptr null, ptr null, ptr null)
  %r147 = call ptr @rt(i32 73, ptr @s146, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r149 = call ptr @rt(i32 73, ptr @s148, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r150 = call ptr @rt(i32 56, ptr %r140, ptr %r147, ptr %r149, ptr null, ptr null, ptr null)
  %r152 = call ptr @rt(i32 73, ptr @s151, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r154 = call ptr @rt(i32 73, ptr @s153, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r155 = call ptr @rt(i32 56, ptr %r140, ptr %r152, ptr %r154, ptr null, ptr null, ptr null)
  %r157 = call ptr @rt(i32 73, ptr @s156, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r159 = call ptr @rt(i32 73, ptr @s158, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r160 = call ptr @rt(i32 56, ptr %r140, ptr %r157, ptr %r159, ptr null, ptr null, ptr null)
  %r162 = call ptr @rt(i32 73, ptr @s161, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r164 = call ptr @rt(i32 73, ptr @s163, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r165 = call ptr @rt(i32 56, ptr %r140, ptr %r162, ptr %r164, ptr null, ptr null, ptr null)
  %r166 = call ptr @root(ptr @b_targets)
  store ptr %r140, ptr @b_targets
  ret ptr null
error:
  ret ptr null
}
@s170 = private unnamed_addr constant [5 x i8] c"file\00"
@s175 = private unnamed_addr constant [4 x i8] c"row\00"
@s180 = private unnamed_addr constant [6 x i8] c"depth\00"
@s185 = private unnamed_addr constant [6 x i8] c"words\00"
define ptr @f_Line() {
  %b_self = alloca ptr
  %r167 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r167, ptr %b_self
  %r168 = load ptr, ptr %b_self
  %r169 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r171 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r172 = call ptr @rt(i32 31, ptr %r168, ptr %r171, ptr null, ptr null, ptr null, ptr null)
  %r173 = call ptr @rt(i32 56, ptr %r168, ptr %r171, ptr %r169, ptr null, ptr null, ptr null)
  %r174 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r176 = call ptr @rt(i32 73, ptr @s175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r177 = call ptr @rt(i32 31, ptr %r168, ptr %r176, ptr null, ptr null, ptr null, ptr null)
  %r178 = call ptr @rt(i32 56, ptr %r168, ptr %r176, ptr %r174, ptr null, ptr null, ptr null)
  %r179 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r181 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r182 = call ptr @rt(i32 31, ptr %r168, ptr %r181, ptr null, ptr null, ptr null, ptr null)
  %r183 = call ptr @rt(i32 56, ptr %r168, ptr %r181, ptr %r179, ptr null, ptr null, ptr null)
  %r184 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r186 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r187 = call ptr @rt(i32 31, ptr %r168, ptr %r186, ptr null, ptr null, ptr null, ptr null)
  %r188 = call ptr @rt(i32 56, ptr %r168, ptr %r186, ptr %r184, ptr null, ptr null, ptr null)
  ret ptr %r168
error:
  ret ptr null
}
@s210 = private unnamed_addr constant [8 x i8] c": line \00"
@s218 = private unnamed_addr constant [3 x i8] c": \00"
define ptr @f_check(ptr %p0, ptr %p1) {
  %b_ok = alloca ptr
  %b_reason = alloca ptr
  %b_where = alloca ptr
  %b_line = alloca ptr
  store ptr %p0, ptr %b_ok
  store ptr %p1, ptr %b_reason
  %r190 = load ptr, ptr %b_ok
  %r191 = call ptr @rt(i32 50, ptr %r190, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r192 = call i1 @truth(ptr %r191)
  br i1 %r192, label %yes189, label %no189
yes189:
  %r193 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r193, ptr %b_where
  %r195 = load ptr, ptr @b_current
  %r196 = load ptr, ptr @b_lines
  %r197 = call ptr @rt(i32 44, ptr %r196, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r198 = call double @br_float(ptr %r195)
  %r199 = call double @br_float(ptr %r197)
  %r200 = fcmp olt double %r198, %r199
  %r201 = call ptr @br_bool(i1 %r200)
  %r202 = call i1 @truth(ptr %r201)
  br i1 %r202, label %yes194, label %no194
yes194:
  %r203 = load ptr, ptr @b_lines
  %r204 = load ptr, ptr @b_current
  %r205 = call ptr @rt(i32 31, ptr %r203, ptr %r204, ptr null, ptr null, ptr null, ptr null)
  store ptr %r205, ptr %b_line
  %r206 = load ptr, ptr %b_where
  %r207 = load ptr, ptr %b_line
  %r208 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r209 = call ptr @rt(i32 31, ptr %r207, ptr %r208, ptr null, ptr null, ptr null, ptr null)
  %r211 = call ptr @rt(i32 73, ptr @s210, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r212 = call ptr @rt(i32 3, ptr %r209, ptr %r211, ptr null, ptr null, ptr null, ptr null)
  %r213 = load ptr, ptr %b_line
  %r214 = call ptr @rt(i32 73, ptr @s175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r215 = call ptr @rt(i32 31, ptr %r213, ptr %r214, ptr null, ptr null, ptr null, ptr null)
  %r216 = call ptr @rt(i32 71, ptr %r215, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r217 = call ptr @rt(i32 3, ptr %r212, ptr %r216, ptr null, ptr null, ptr null, ptr null)
  %r219 = call ptr @rt(i32 73, ptr @s218, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r220 = call ptr @rt(i32 3, ptr %r217, ptr %r219, ptr null, ptr null, ptr null, ptr null)
  store ptr %r220, ptr %b_where
  br label %done194
no194:
  br label %done194
done194:
  %r221 = load ptr, ptr %b_where
  %r222 = load ptr, ptr %b_reason
  %r223 = call ptr @rt(i32 3, ptr %r221, ptr %r222, ptr null, ptr null, ptr null, ptr null)
  %r224 = call ptr @rt(i32 30, ptr %r223, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r226 = load ptr, ptr @br_error
  %r227 = icmp ne ptr %r226, null
  br i1 %r227, label %error, label %ok225
ok225:
  br label %done189
no189:
  br label %done189
done189:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_word(ptr %p0) {
  %b_pos = alloca ptr
  %b_result = alloca ptr
  %b_row = alloca ptr
  %b_short_248 = alloca ptr
  store ptr %p0, ptr %b_pos
  %r228 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r228, ptr %b_result
  %r230 = load ptr, ptr @b_current
  %r231 = load ptr, ptr @b_lines
  %r232 = call ptr @rt(i32 44, ptr %r231, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r233 = call double @br_float(ptr %r230)
  %r234 = call double @br_float(ptr %r232)
  %r235 = fcmp olt double %r233, %r234
  %r236 = call ptr @br_bool(i1 %r235)
  %r237 = call i1 @truth(ptr %r236)
  br i1 %r237, label %yes229, label %no229
yes229:
  %r238 = load ptr, ptr @b_lines
  %r239 = load ptr, ptr @b_current
  %r240 = call ptr @rt(i32 31, ptr %r238, ptr %r239, ptr null, ptr null, ptr null, ptr null)
  store ptr %r240, ptr %b_row
  %r242 = load ptr, ptr %b_pos
  %r243 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r244 = call double @br_float(ptr %r242)
  %r245 = call double @br_float(ptr %r243)
  %r246 = fcmp oge double %r244, %r245
  %r247 = call ptr @br_bool(i1 %r246)
  store ptr %r247, ptr %b_short_248
  %r249 = call i1 @truth(ptr %r247)
  br i1 %r249, label %rhs248, label %end248
rhs248:
  %r250 = load ptr, ptr %b_pos
  %r251 = load ptr, ptr %b_row
  %r252 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r253 = call ptr @rt(i32 31, ptr %r251, ptr %r252, ptr null, ptr null, ptr null, ptr null)
  %r254 = call ptr @rt(i32 44, ptr %r253, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r255 = call double @br_float(ptr %r250)
  %r256 = call double @br_float(ptr %r254)
  %r257 = fcmp olt double %r255, %r256
  %r258 = call ptr @br_bool(i1 %r257)
  store ptr %r258, ptr %b_short_248
  br label %end248
end248:
  %r259 = load ptr, ptr %b_short_248
  %r260 = call i1 @truth(ptr %r259)
  br i1 %r260, label %yes241, label %no241
yes241:
  %r261 = load ptr, ptr %b_result
  %r262 = load ptr, ptr %b_row
  %r263 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r264 = call ptr @rt(i32 31, ptr %r262, ptr %r263, ptr null, ptr null, ptr null, ptr null)
  %r265 = load ptr, ptr %b_pos
  %r266 = call ptr @rt(i32 31, ptr %r264, ptr %r265, ptr null, ptr null, ptr null, ptr null)
  store ptr %r266, ptr %b_result
  br label %done241
no241:
  br label %done241
done241:
  br label %done229
no229:
  br label %done229
done229:
  %r267 = load ptr, ptr %b_result
  ret ptr %r267
after268:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_peek() {

  %r269 = load ptr, ptr @b_at
  %r270 = call ptr @f_word(ptr %r269)
  %r272 = load ptr, ptr @br_error
  %r273 = icmp ne ptr %r272, null
  br i1 %r273, label %error, label %ok271
ok271:
  ret ptr %r270
after274:
  ret ptr null
error:
  ret ptr null
}
@s282 = private unnamed_addr constant [23 x i8] c"unexpected end of line\00"
@s289 = private unnamed_addr constant [2 x i8] c"1\00"
define ptr @f_take() {
  %b_result = alloca ptr
  %r275 = call ptr @f_peek()
  %r277 = load ptr, ptr @br_error
  %r278 = icmp ne ptr %r277, null
  br i1 %r278, label %error, label %ok276
ok276:
  store ptr %r275, ptr %b_result
  %r279 = load ptr, ptr %b_result
  %r280 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r281 = call ptr @rt(i32 0, ptr %r279, ptr %r280, ptr null, ptr null, ptr null, ptr null)
  %r283 = call ptr @rt(i32 73, ptr @s282, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r284 = call ptr @f_check(ptr %r281, ptr %r283)
  %r286 = load ptr, ptr @br_error
  %r287 = icmp ne ptr %r286, null
  br i1 %r287, label %error, label %ok285
ok285:
  %r288 = load ptr, ptr @b_at
  %r290 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r291 = call double @br_float(ptr %r288)
  %r292 = call double @br_float(ptr %r290)
  %r293 = fadd double %r291, %r292
  %r294 = call ptr @br_num(double %r293)
  store ptr %r294, ptr @b_at
  %r295 = load ptr, ptr %b_result
  ret ptr %r295
after296:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_eat(ptr %p0) {
  %b_value = alloca ptr
  %b_result = alloca ptr
  store ptr %p0, ptr %b_value
  %r297 = call ptr @f_peek()
  %r299 = load ptr, ptr @br_error
  %r300 = icmp ne ptr %r299, null
  br i1 %r300, label %error, label %ok298
ok298:
  %r301 = load ptr, ptr %b_value
  %r302 = call ptr @rt(i32 8, ptr %r297, ptr %r301, ptr null, ptr null, ptr null, ptr null)
  store ptr %r302, ptr %b_result
  %r304 = load ptr, ptr %b_result
  %r305 = call i1 @truth(ptr %r304)
  br i1 %r305, label %yes303, label %no303
yes303:
  %r306 = load ptr, ptr @b_at
  %r307 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r308 = call double @br_float(ptr %r306)
  %r309 = call double @br_float(ptr %r307)
  %r310 = fadd double %r308, %r309
  %r311 = call ptr @br_num(double %r310)
  store ptr %r311, ptr @b_at
  br label %done303
no303:
  br label %done303
done303:
  %r312 = load ptr, ptr %b_result
  ret ptr %r312
after313:
  ret ptr null
error:
  ret ptr null
}
@s319 = private unnamed_addr constant [10 x i8] c"expected \00"
@s323 = private unnamed_addr constant [9 x i8] c", found \00"
define ptr @f_need(ptr %p0) {
  %b_value = alloca ptr
  store ptr %p0, ptr %b_value
  %r314 = load ptr, ptr %b_value
  %r315 = call ptr @f_eat(ptr %r314)
  %r317 = load ptr, ptr @br_error
  %r318 = icmp ne ptr %r317, null
  br i1 %r318, label %error, label %ok316
ok316:
  %r320 = call ptr @rt(i32 73, ptr @s319, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r321 = load ptr, ptr %b_value
  %r322 = call ptr @rt(i32 3, ptr %r320, ptr %r321, ptr null, ptr null, ptr null, ptr null)
  %r324 = call ptr @rt(i32 73, ptr @s323, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r325 = call ptr @rt(i32 3, ptr %r322, ptr %r324, ptr null, ptr null, ptr null, ptr null)
  %r326 = call ptr @f_peek()
  %r328 = load ptr, ptr @br_error
  %r329 = icmp ne ptr %r328, null
  br i1 %r329, label %error, label %ok327
ok327:
  %r330 = call ptr @rt(i32 3, ptr %r325, ptr %r326, ptr null, ptr null, ptr null, ptr null)
  %r331 = call ptr @f_check(ptr %r315, ptr %r330)
  %r333 = load ptr, ptr @br_error
  %r334 = icmp ne ptr %r333, null
  br i1 %r334, label %error, label %ok332
ok332:
  ret ptr null
error:
  ret ptr null
}
@s346 = private unnamed_addr constant [2 x i8] c"_\00"
@s350 = private unnamed_addr constant [20 x i8] c"expected identifier\00"
define ptr @f_ident() {
  %b_result = alloca ptr
  %b_short_343 = alloca ptr
  %r335 = call ptr @f_take()
  %r337 = load ptr, ptr @br_error
  %r338 = icmp ne ptr %r337, null
  br i1 %r338, label %error, label %ok336
ok336:
  store ptr %r335, ptr %b_result
  %r339 = load ptr, ptr %b_result
  %r340 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r341 = call ptr @rt(i32 21, ptr %r339, ptr %r340, ptr null, ptr null, ptr null, ptr null)
  %r342 = call ptr @rt(i32 37, ptr %r341, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r342, ptr %b_short_343
  %r344 = call i1 @truth(ptr %r342)
  br i1 %r344, label %end343, label %rhs343
rhs343:
  %r345 = load ptr, ptr %b_result
  %r347 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r348 = call ptr @rt(i32 70, ptr %r345, ptr %r347, ptr null, ptr null, ptr null, ptr null)
  store ptr %r348, ptr %b_short_343
  br label %end343
end343:
  %r349 = load ptr, ptr %b_short_343
  %r351 = call ptr @rt(i32 73, ptr @s350, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r352 = call ptr @f_check(ptr %r349, ptr %r351)
  %r354 = load ptr, ptr @br_error
  %r355 = icmp ne ptr %r354, null
  br i1 %r355, label %error, label %ok353
ok353:
  %r356 = load ptr, ptr %b_result
  ret ptr %r356
after357:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_depth() {
  %b_result = alloca ptr
  %r358 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r359 = call ptr @rt(i32 48, ptr %r358, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r359, ptr %b_result
  %r361 = load ptr, ptr @b_current
  %r362 = load ptr, ptr @b_lines
  %r363 = call ptr @rt(i32 44, ptr %r362, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r364 = call double @br_float(ptr %r361)
  %r365 = call double @br_float(ptr %r363)
  %r366 = fcmp olt double %r364, %r365
  %r367 = call ptr @br_bool(i1 %r366)
  %r368 = call i1 @truth(ptr %r367)
  br i1 %r368, label %yes360, label %no360
yes360:
  %r369 = load ptr, ptr %b_result
  %r370 = load ptr, ptr @b_lines
  %r371 = load ptr, ptr @b_current
  %r372 = call ptr @rt(i32 31, ptr %r370, ptr %r371, ptr null, ptr null, ptr null, ptr null)
  %r373 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r374 = call ptr @rt(i32 31, ptr %r372, ptr %r373, ptr null, ptr null, ptr null, ptr null)
  store ptr %r374, ptr %b_result
  br label %done360
no360:
  br label %done360
done360:
  %r375 = load ptr, ptr %b_result
  ret ptr %r375
after376:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_go(ptr %p0) {
  %b_pos = alloca ptr
  store ptr %p0, ptr %b_pos
  %r377 = load ptr, ptr @b_current
  %r378 = load ptr, ptr %b_pos
  store ptr %r378, ptr @b_current
  %r379 = load ptr, ptr @b_at
  %r380 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r380, ptr @b_at
  ret ptr null
error:
  ret ptr null
}
define ptr @f_advance() {

  %r381 = load ptr, ptr @b_current
  %r382 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r383 = call double @br_float(ptr %r381)
  %r384 = call double @br_float(ptr %r382)
  %r385 = fadd double %r383, %r384
  %r386 = call ptr @br_num(double %r385)
  %r387 = call ptr @f_go(ptr %r386)
  %r389 = load ptr, ptr @br_error
  %r390 = icmp ne ptr %r389, null
  br i1 %r390, label %error, label %ok388
ok388:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_directory(ptr %p0) {
  %b_path = alloca ptr
  %b_parts = alloca ptr
  %b_last = alloca ptr
  store ptr %p0, ptr %b_path
  %r391 = load ptr, ptr %b_path
  %r392 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r393 = call ptr @rt(i32 69, ptr %r391, ptr %r392, ptr null, ptr null, ptr null, ptr null)
  store ptr %r393, ptr %b_parts
  %r394 = load ptr, ptr %b_parts
  %r395 = call ptr @rt(i32 53, ptr %r394, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r397 = load ptr, ptr @br_error
  %r398 = icmp ne ptr %r397, null
  br i1 %r398, label %error, label %ok396
ok396:
  store ptr %r395, ptr %b_last
  %r399 = load ptr, ptr %b_path
  %r400 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r401 = load ptr, ptr %b_path
  %r402 = call ptr @rt(i32 44, ptr %r401, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r403 = load ptr, ptr %b_last
  %r404 = call ptr @rt(i32 44, ptr %r403, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r405 = call double @br_float(ptr %r402)
  %r406 = call double @br_float(ptr %r404)
  %r407 = fsub double %r405, %r406
  %r408 = call ptr @br_num(double %r407)
  %r409 = call ptr @rt(i32 67, ptr %r399, ptr %r400, ptr %r408, ptr null, ptr null, ptr null)
  %r411 = load ptr, ptr @br_error
  %r412 = icmp ne ptr %r411, null
  br i1 %r412, label %error, label %ok410
ok410:
  ret ptr %r409
after413:
  ret ptr null
error:
  ret ptr null
}
@s426 = private unnamed_addr constant [2 x i8] c"\0A\00"
@s428 = private unnamed_addr constant [3 x i8] c"\5Cn\00"
@s431 = private unnamed_addr constant [2 x i8] c"\0D\00"
@s433 = private unnamed_addr constant [3 x i8] c"\5Cr\00"
@s436 = private unnamed_addr constant [2 x i8] c"\09\00"
@s438 = private unnamed_addr constant [3 x i8] c"\5Ct\00"
define ptr @f_quoted(ptr %p0) {
  %b_s = alloca ptr
  store ptr %p0, ptr %b_s
  %r414 = load ptr, ptr @b_quote
  %r415 = load ptr, ptr %b_s
  %r416 = load ptr, ptr @b_slash
  %r417 = load ptr, ptr @b_slash
  %r418 = load ptr, ptr @b_slash
  %r419 = call ptr @rt(i32 3, ptr %r417, ptr %r418, ptr null, ptr null, ptr null, ptr null)
  %r420 = call ptr @rt(i32 61, ptr %r415, ptr %r416, ptr %r419, ptr null, ptr null, ptr null)
  %r421 = load ptr, ptr @b_quote
  %r422 = load ptr, ptr @b_slash
  %r423 = load ptr, ptr @b_quote
  %r424 = call ptr @rt(i32 3, ptr %r422, ptr %r423, ptr null, ptr null, ptr null, ptr null)
  %r425 = call ptr @rt(i32 61, ptr %r420, ptr %r421, ptr %r424, ptr null, ptr null, ptr null)
  %r427 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r429 = call ptr @rt(i32 73, ptr @s428, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r430 = call ptr @rt(i32 61, ptr %r425, ptr %r427, ptr %r429, ptr null, ptr null, ptr null)
  %r432 = call ptr @rt(i32 73, ptr @s431, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r434 = call ptr @rt(i32 73, ptr @s433, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r435 = call ptr @rt(i32 61, ptr %r430, ptr %r432, ptr %r434, ptr null, ptr null, ptr null)
  %r437 = call ptr @rt(i32 73, ptr @s436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r439 = call ptr @rt(i32 73, ptr @s438, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r440 = call ptr @rt(i32 61, ptr %r435, ptr %r437, ptr %r439, ptr null, ptr null, ptr null)
  %r441 = call ptr @rt(i32 3, ptr %r414, ptr %r440, ptr null, ptr null, ptr null, ptr null)
  %r442 = load ptr, ptr @b_quote
  %r443 = call ptr @rt(i32 3, ptr %r441, ptr %r442, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r443
after444:
  ret ptr null
error:
  ret ptr null
}
@s476 = private unnamed_addr constant [2 x i8] c"n\00"
@s484 = private unnamed_addr constant [2 x i8] c"t\00"
@s492 = private unnamed_addr constant [2 x i8] c"r\00"
@s510 = private unnamed_addr constant [5 x i8] c"true\00"
define ptr @f_decode(ptr %p0) {
  %b_s = alloca ptr
  %b_result = alloca ptr
  %b_escaped = alloca ptr
  %index447 = alloca i64
  %b_ch = alloca ptr
  %b_part = alloca ptr
  store ptr %p0, ptr %b_s
  %r445 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r445, ptr %b_result
  %r446 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r446, ptr %b_escaped
  %r448 = load ptr, ptr %b_s
  %r449 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r450 = load ptr, ptr %b_s
  %r451 = call ptr @rt(i32 44, ptr %r450, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r452 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r453 = call double @br_float(ptr %r451)
  %r454 = call double @br_float(ptr %r452)
  %r455 = fsub double %r453, %r454
  %r456 = call ptr @br_num(double %r455)
  %r457 = call ptr @rt(i32 67, ptr %r448, ptr %r449, ptr %r456, ptr null, ptr null, ptr null)
  %r459 = load ptr, ptr @br_error
  %r460 = icmp ne ptr %r459, null
  br i1 %r460, label %error, label %ok458
ok458:
  %r461 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r462 = call ptr @rt(i32 69, ptr %r457, ptr %r461, ptr null, ptr null, ptr null, ptr null)
  %r463 = call ptr @rt(i32 68, ptr %r462, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r464 = call i64 @br_size(ptr %r463)
  %r465 = call ptr @br_items(ptr %r463)
  store i64 0, ptr %index447
  br label %test447
test447:
  %r466 = load i64, ptr %index447
  %r467 = icmp ult i64 %r466, %r464
  br i1 %r467, label %loop447, label %exit447
loop447:
  %r468 = getelementptr inbounds ptr, ptr %r465, i64 %r466
  %r469 = load ptr, ptr %r468
  store ptr %r469, ptr %b_ch
  %r471 = load ptr, ptr %b_escaped
  %r472 = call i1 @truth(ptr %r471)
  br i1 %r472, label %yes470, label %no470
yes470:
  %r473 = load ptr, ptr %b_ch
  store ptr %r473, ptr %b_part
  %r475 = load ptr, ptr %b_ch
  %r477 = call ptr @rt(i32 73, ptr @s476, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r478 = call ptr @rt(i32 8, ptr %r475, ptr %r477, ptr null, ptr null, ptr null, ptr null)
  %r479 = call i1 @truth(ptr %r478)
  br i1 %r479, label %yes474, label %no474
yes474:
  %r480 = load ptr, ptr %b_part
  %r481 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r481, ptr %b_part
  br label %done474
no474:
  br label %done474
done474:
  %r483 = load ptr, ptr %b_ch
  %r485 = call ptr @rt(i32 73, ptr @s484, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r486 = call ptr @rt(i32 8, ptr %r483, ptr %r485, ptr null, ptr null, ptr null, ptr null)
  %r487 = call i1 @truth(ptr %r486)
  br i1 %r487, label %yes482, label %no482
yes482:
  %r488 = load ptr, ptr %b_part
  %r489 = call ptr @rt(i32 73, ptr @s436, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r489, ptr %b_part
  br label %done482
no482:
  br label %done482
done482:
  %r491 = load ptr, ptr %b_ch
  %r493 = call ptr @rt(i32 73, ptr @s492, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r494 = call ptr @rt(i32 8, ptr %r491, ptr %r493, ptr null, ptr null, ptr null, ptr null)
  %r495 = call i1 @truth(ptr %r494)
  br i1 %r495, label %yes490, label %no490
yes490:
  %r496 = load ptr, ptr %b_part
  %r497 = call ptr @rt(i32 73, ptr @s431, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r497, ptr %b_part
  br label %done490
no490:
  br label %done490
done490:
  %r498 = load ptr, ptr %b_result
  %r499 = load ptr, ptr %b_result
  %r500 = load ptr, ptr %b_part
  %r501 = call ptr @rt(i32 3, ptr %r499, ptr %r500, ptr null, ptr null, ptr null, ptr null)
  store ptr %r501, ptr %b_result
  %r502 = load ptr, ptr %b_escaped
  %r503 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r503, ptr %b_escaped
  br label %done470
no470:
  %r505 = load ptr, ptr %b_ch
  %r506 = load ptr, ptr @b_slash
  %r507 = call ptr @rt(i32 8, ptr %r505, ptr %r506, ptr null, ptr null, ptr null, ptr null)
  %r508 = call i1 @truth(ptr %r507)
  br i1 %r508, label %yes504, label %no504
yes504:
  %r509 = load ptr, ptr %b_escaped
  %r511 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r511, ptr %b_escaped
  br label %done504
no504:
  %r512 = load ptr, ptr %b_result
  %r513 = load ptr, ptr %b_result
  %r514 = load ptr, ptr %b_ch
  %r515 = call ptr @rt(i32 3, ptr %r513, ptr %r514, ptr null, ptr null, ptr null, ptr null)
  store ptr %r515, ptr %b_result
  br label %done504
done504:
  br label %done470
done470:
  %r516 = load i64, ptr %index447
  %r517 = add nuw i64 %r516, 1
  store i64 %r517, ptr %index447
  br label %test447
exit447:
  %r518 = load ptr, ptr %b_result
  ret ptr %r518
after519:
  ret ptr null
error:
  ret ptr null
}
@s539 = private unnamed_addr constant [2 x i8] c" \00"
@s553 = private unnamed_addr constant [2 x i8] c"4\00"
@s581 = private unnamed_addr constant [2 x i8] c"#\00"
@s650 = private unnamed_addr constant [22 x i8] c": unterminated string\00"
@s706 = private unnamed_addr constant [2 x i8] c".\00"
@s742 = private unnamed_addr constant [2 x i8] c"=\00"
@s747 = private unnamed_addr constant [7 x i8] c"=!<>+-\00"
@s821 = private unnamed_addr constant [26 x i8] c": indent with four spaces\00"
define ptr @f_tokenize(ptr %p0, ptr %p1, ptr %p2) {
  %b_raw = alloca ptr
  %b_path = alloca ptr
  %b_row = alloca ptr
  %b_line = alloca ptr
  %b_col = alloca ptr
  %b_start = alloca ptr
  %b_ch = alloca ptr
  %b_short_607 = alloca ptr
  %b_short_666 = alloca ptr
  %b_short_678 = alloca ptr
  %b_short_685 = alloca ptr
  %b_short_703 = alloca ptr
  %b_short_709 = alloca ptr
  %b_short_723 = alloca ptr
  %b_short_745 = alloca ptr
  %b_short_752 = alloca ptr
  %b_short_757 = alloca ptr
  %b_short_794 = alloca ptr
  %b_short_807 = alloca ptr
  store ptr %p0, ptr %b_raw
  store ptr %p1, ptr %b_path
  store ptr %p2, ptr %b_row
  %r520 = call ptr @f_Line()
  %r522 = load ptr, ptr @br_error
  %r523 = icmp ne ptr %r522, null
  br i1 %r523, label %error, label %ok521
ok521:
  store ptr %r520, ptr %b_line
  %r524 = load ptr, ptr %b_line
  %r525 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r526 = call ptr @rt(i32 31, ptr %r524, ptr %r525, ptr null, ptr null, ptr null, ptr null)
  %r527 = load ptr, ptr %b_path
  %r528 = call ptr @rt(i32 56, ptr %r524, ptr %r525, ptr %r527, ptr null, ptr null, ptr null)
  %r529 = load ptr, ptr %b_line
  %r530 = call ptr @rt(i32 73, ptr @s175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r531 = call ptr @rt(i32 31, ptr %r529, ptr %r530, ptr null, ptr null, ptr null, ptr null)
  %r532 = load ptr, ptr %b_row
  %r533 = call ptr @rt(i32 56, ptr %r529, ptr %r530, ptr %r532, ptr null, ptr null, ptr null)
  %r534 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r534, ptr %b_col
  br label %test535
test535:
  %r536 = load ptr, ptr %b_raw
  %r537 = load ptr, ptr %b_col
  %r538 = call ptr @rt(i32 21, ptr %r536, ptr %r537, ptr null, ptr null, ptr null, ptr null)
  %r540 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r541 = call ptr @rt(i32 8, ptr %r538, ptr %r540, ptr null, ptr null, ptr null, ptr null)
  %r542 = call i1 @truth(ptr %r541)
  br i1 %r542, label %loop535, label %exit535
loop535:
  %r543 = load ptr, ptr %b_col
  %r544 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r545 = call double @br_float(ptr %r543)
  %r546 = call double @br_float(ptr %r544)
  %r547 = fadd double %r545, %r546
  %r548 = call ptr @br_num(double %r547)
  store ptr %r548, ptr %b_col
  br label %test535
exit535:
  %r549 = load ptr, ptr %b_line
  %r550 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r551 = call ptr @rt(i32 31, ptr %r549, ptr %r550, ptr null, ptr null, ptr null, ptr null)
  %r552 = load ptr, ptr %b_col
  %r554 = call ptr @rt(i32 51, ptr @s553, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r555 = call double @br_float(ptr %r552)
  %r556 = call double @br_float(ptr %r554)
  %r557 = fdiv double %r555, %r556
  %r558 = call ptr @br_num(double %r557)
  %r559 = call ptr @rt(i32 56, ptr %r549, ptr %r550, ptr %r558, ptr null, ptr null, ptr null)
  br label %test560
test560:
  %r561 = load ptr, ptr %b_col
  %r562 = load ptr, ptr %b_raw
  %r563 = call ptr @rt(i32 44, ptr %r562, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r564 = call double @br_float(ptr %r561)
  %r565 = call double @br_float(ptr %r563)
  %r566 = fcmp olt double %r564, %r565
  %r567 = call ptr @br_bool(i1 %r566)
  %r568 = call i1 @truth(ptr %r567)
  br i1 %r568, label %loop560, label %exit560
loop560:
  %r569 = load ptr, ptr %b_col
  store ptr %r569, ptr %b_start
  %r570 = load ptr, ptr %b_raw
  %r571 = load ptr, ptr %b_col
  %r572 = call ptr @rt(i32 21, ptr %r570, ptr %r571, ptr null, ptr null, ptr null, ptr null)
  store ptr %r572, ptr %b_ch
  %r573 = load ptr, ptr %b_col
  %r574 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r575 = call double @br_float(ptr %r573)
  %r576 = call double @br_float(ptr %r574)
  %r577 = fadd double %r575, %r576
  %r578 = call ptr @br_num(double %r577)
  store ptr %r578, ptr %b_col
  %r580 = load ptr, ptr %b_ch
  %r582 = call ptr @rt(i32 73, ptr @s581, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r583 = call ptr @rt(i32 8, ptr %r580, ptr %r582, ptr null, ptr null, ptr null, ptr null)
  %r584 = call i1 @truth(ptr %r583)
  br i1 %r584, label %yes579, label %no579
yes579:
  %r585 = load ptr, ptr %b_col
  %r586 = load ptr, ptr %b_raw
  %r587 = call ptr @rt(i32 44, ptr %r586, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r587, ptr %b_col
  br label %done579
no579:
  %r589 = load ptr, ptr %b_ch
  %r590 = call ptr @rt(i32 74, ptr %r589, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r591 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r592 = call ptr @rt(i32 0, ptr %r590, ptr %r591, ptr null, ptr null, ptr null, ptr null)
  %r593 = call i1 @truth(ptr %r592)
  br i1 %r593, label %yes588, label %no588
yes588:
  %r595 = load ptr, ptr %b_ch
  %r596 = load ptr, ptr @b_quote
  %r597 = call ptr @rt(i32 8, ptr %r595, ptr %r596, ptr null, ptr null, ptr null, ptr null)
  %r598 = call i1 @truth(ptr %r597)
  br i1 %r598, label %yes594, label %no594
yes594:
  br label %test599
test599:
  %r600 = load ptr, ptr %b_col
  %r601 = load ptr, ptr %b_raw
  %r602 = call ptr @rt(i32 44, ptr %r601, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r603 = call double @br_float(ptr %r600)
  %r604 = call double @br_float(ptr %r602)
  %r605 = fcmp olt double %r603, %r604
  %r606 = call ptr @br_bool(i1 %r605)
  store ptr %r606, ptr %b_short_607
  %r608 = call i1 @truth(ptr %r606)
  br i1 %r608, label %rhs607, label %end607
rhs607:
  %r609 = load ptr, ptr %b_raw
  %r610 = load ptr, ptr %b_col
  %r611 = call ptr @rt(i32 21, ptr %r609, ptr %r610, ptr null, ptr null, ptr null, ptr null)
  %r612 = load ptr, ptr @b_quote
  %r613 = call ptr @rt(i32 0, ptr %r611, ptr %r612, ptr null, ptr null, ptr null, ptr null)
  store ptr %r613, ptr %b_short_607
  br label %end607
end607:
  %r614 = load ptr, ptr %b_short_607
  %r615 = call i1 @truth(ptr %r614)
  br i1 %r615, label %loop599, label %exit599
loop599:
  %r617 = load ptr, ptr %b_raw
  %r618 = load ptr, ptr %b_col
  %r619 = call ptr @rt(i32 21, ptr %r617, ptr %r618, ptr null, ptr null, ptr null, ptr null)
  %r620 = load ptr, ptr @b_slash
  %r621 = call ptr @rt(i32 8, ptr %r619, ptr %r620, ptr null, ptr null, ptr null, ptr null)
  %r622 = call i1 @truth(ptr %r621)
  br i1 %r622, label %yes616, label %no616
yes616:
  %r623 = load ptr, ptr %b_col
  %r624 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r625 = call double @br_float(ptr %r623)
  %r626 = call double @br_float(ptr %r624)
  %r627 = fadd double %r625, %r626
  %r628 = call ptr @br_num(double %r627)
  store ptr %r628, ptr %b_col
  br label %done616
no616:
  br label %done616
done616:
  %r629 = load ptr, ptr %b_col
  %r630 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r631 = call double @br_float(ptr %r629)
  %r632 = call double @br_float(ptr %r630)
  %r633 = fadd double %r631, %r632
  %r634 = call ptr @br_num(double %r633)
  store ptr %r634, ptr %b_col
  br label %test599
exit599:
  %r636 = load ptr, ptr %b_col
  %r637 = load ptr, ptr %b_raw
  %r638 = call ptr @rt(i32 44, ptr %r637, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r639 = call double @br_float(ptr %r636)
  %r640 = call double @br_float(ptr %r638)
  %r641 = fcmp oge double %r639, %r640
  %r642 = call ptr @br_bool(i1 %r641)
  %r643 = call i1 @truth(ptr %r642)
  br i1 %r643, label %yes635, label %no635
yes635:
  %r644 = load ptr, ptr %b_path
  %r645 = call ptr @rt(i32 73, ptr @s210, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r646 = call ptr @rt(i32 3, ptr %r644, ptr %r645, ptr null, ptr null, ptr null, ptr null)
  %r647 = load ptr, ptr %b_row
  %r648 = call ptr @rt(i32 71, ptr %r647, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r649 = call ptr @rt(i32 3, ptr %r646, ptr %r648, ptr null, ptr null, ptr null, ptr null)
  %r651 = call ptr @rt(i32 73, ptr @s650, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r652 = call ptr @rt(i32 3, ptr %r649, ptr %r651, ptr null, ptr null, ptr null, ptr null)
  %r653 = call ptr @rt(i32 30, ptr %r652, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r655 = load ptr, ptr @br_error
  %r656 = icmp ne ptr %r655, null
  br i1 %r656, label %error, label %ok654
ok654:
  br label %done635
no635:
  br label %done635
done635:
  %r657 = load ptr, ptr %b_col
  %r658 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r659 = call double @br_float(ptr %r657)
  %r660 = call double @br_float(ptr %r658)
  %r661 = fadd double %r659, %r660
  %r662 = call ptr @br_num(double %r661)
  store ptr %r662, ptr %b_col
  br label %done594
no594:
  br label %done594
done594:
  %r664 = load ptr, ptr %b_ch
  %r665 = call ptr @rt(i32 37, ptr %r664, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r665, ptr %b_short_666
  %r667 = call i1 @truth(ptr %r665)
  br i1 %r667, label %end666, label %rhs666
rhs666:
  %r668 = load ptr, ptr %b_ch
  %r669 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r670 = call ptr @rt(i32 8, ptr %r668, ptr %r669, ptr null, ptr null, ptr null, ptr null)
  store ptr %r670, ptr %b_short_666
  br label %end666
end666:
  %r671 = load ptr, ptr %b_short_666
  %r672 = call i1 @truth(ptr %r671)
  br i1 %r672, label %yes663, label %no663
yes663:
  br label %test673
test673:
  %r674 = load ptr, ptr %b_raw
  %r675 = load ptr, ptr %b_col
  %r676 = call ptr @rt(i32 21, ptr %r674, ptr %r675, ptr null, ptr null, ptr null, ptr null)
  %r677 = call ptr @rt(i32 37, ptr %r676, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r677, ptr %b_short_678
  %r679 = call i1 @truth(ptr %r677)
  br i1 %r679, label %end678, label %rhs678
rhs678:
  %r680 = load ptr, ptr %b_raw
  %r681 = load ptr, ptr %b_col
  %r682 = call ptr @rt(i32 21, ptr %r680, ptr %r681, ptr null, ptr null, ptr null, ptr null)
  %r683 = call ptr @rt(i32 38, ptr %r682, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r683, ptr %b_short_678
  br label %end678
end678:
  %r684 = load ptr, ptr %b_short_678
  store ptr %r684, ptr %b_short_685
  %r686 = call i1 @truth(ptr %r684)
  br i1 %r686, label %end685, label %rhs685
rhs685:
  %r687 = load ptr, ptr %b_raw
  %r688 = load ptr, ptr %b_col
  %r689 = call ptr @rt(i32 21, ptr %r687, ptr %r688, ptr null, ptr null, ptr null, ptr null)
  %r690 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r691 = call ptr @rt(i32 8, ptr %r689, ptr %r690, ptr null, ptr null, ptr null, ptr null)
  store ptr %r691, ptr %b_short_685
  br label %end685
end685:
  %r692 = load ptr, ptr %b_short_685
  %r693 = call i1 @truth(ptr %r692)
  br i1 %r693, label %loop673, label %exit673
loop673:
  %r694 = load ptr, ptr %b_col
  %r695 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r696 = call double @br_float(ptr %r694)
  %r697 = call double @br_float(ptr %r695)
  %r698 = fadd double %r696, %r697
  %r699 = call ptr @br_num(double %r698)
  store ptr %r699, ptr %b_col
  br label %test673
exit673:
  br label %done663
no663:
  br label %done663
done663:
  %r701 = load ptr, ptr %b_ch
  %r702 = call ptr @rt(i32 38, ptr %r701, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r702, ptr %b_short_703
  %r704 = call i1 @truth(ptr %r702)
  br i1 %r704, label %end703, label %rhs703
rhs703:
  %r705 = load ptr, ptr %b_ch
  %r707 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r708 = call ptr @rt(i32 8, ptr %r705, ptr %r707, ptr null, ptr null, ptr null, ptr null)
  store ptr %r708, ptr %b_short_709
  %r710 = call i1 @truth(ptr %r708)
  br i1 %r710, label %rhs709, label %end709
rhs709:
  %r711 = load ptr, ptr %b_raw
  %r712 = load ptr, ptr %b_col
  %r713 = call ptr @rt(i32 21, ptr %r711, ptr %r712, ptr null, ptr null, ptr null, ptr null)
  %r714 = call ptr @rt(i32 38, ptr %r713, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r714, ptr %b_short_709
  br label %end709
end709:
  %r715 = load ptr, ptr %b_short_709
  store ptr %r715, ptr %b_short_703
  br label %end703
end703:
  %r716 = load ptr, ptr %b_short_703
  %r717 = call i1 @truth(ptr %r716)
  br i1 %r717, label %yes700, label %no700
yes700:
  br label %test718
test718:
  %r719 = load ptr, ptr %b_raw
  %r720 = load ptr, ptr %b_col
  %r721 = call ptr @rt(i32 21, ptr %r719, ptr %r720, ptr null, ptr null, ptr null, ptr null)
  %r722 = call ptr @rt(i32 38, ptr %r721, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r722, ptr %b_short_723
  %r724 = call i1 @truth(ptr %r722)
  br i1 %r724, label %end723, label %rhs723
rhs723:
  %r725 = load ptr, ptr %b_raw
  %r726 = load ptr, ptr %b_col
  %r727 = call ptr @rt(i32 21, ptr %r725, ptr %r726, ptr null, ptr null, ptr null, ptr null)
  %r728 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r729 = call ptr @rt(i32 8, ptr %r727, ptr %r728, ptr null, ptr null, ptr null, ptr null)
  store ptr %r729, ptr %b_short_723
  br label %end723
end723:
  %r730 = load ptr, ptr %b_short_723
  %r731 = call i1 @truth(ptr %r730)
  br i1 %r731, label %loop718, label %exit718
loop718:
  %r732 = load ptr, ptr %b_col
  %r733 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r734 = call double @br_float(ptr %r732)
  %r735 = call double @br_float(ptr %r733)
  %r736 = fadd double %r734, %r735
  %r737 = call ptr @br_num(double %r736)
  store ptr %r737, ptr %b_col
  br label %test718
exit718:
  br label %done700
no700:
  br label %done700
done700:
  %r739 = load ptr, ptr %b_raw
  %r740 = load ptr, ptr %b_col
  %r741 = call ptr @rt(i32 21, ptr %r739, ptr %r740, ptr null, ptr null, ptr null, ptr null)
  %r743 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r744 = call ptr @rt(i32 8, ptr %r741, ptr %r743, ptr null, ptr null, ptr null, ptr null)
  store ptr %r744, ptr %b_short_745
  %r746 = call i1 @truth(ptr %r744)
  br i1 %r746, label %rhs745, label %end745
rhs745:
  %r748 = call ptr @rt(i32 73, ptr @s747, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r749 = load ptr, ptr %b_ch
  %r750 = call ptr @rt(i32 23, ptr %r748, ptr %r749, ptr null, ptr null, ptr null, ptr null)
  store ptr %r750, ptr %b_short_745
  br label %end745
end745:
  %r751 = load ptr, ptr %b_short_745
  store ptr %r751, ptr %b_short_752
  %r753 = call i1 @truth(ptr %r751)
  br i1 %r753, label %end752, label %rhs752
rhs752:
  %r754 = load ptr, ptr %b_ch
  %r755 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r756 = call ptr @rt(i32 8, ptr %r754, ptr %r755, ptr null, ptr null, ptr null, ptr null)
  store ptr %r756, ptr %b_short_757
  %r758 = call i1 @truth(ptr %r756)
  br i1 %r758, label %rhs757, label %end757
rhs757:
  %r759 = load ptr, ptr %b_raw
  %r760 = load ptr, ptr %b_col
  %r761 = call ptr @rt(i32 21, ptr %r759, ptr %r760, ptr null, ptr null, ptr null, ptr null)
  %r762 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r763 = call ptr @rt(i32 8, ptr %r761, ptr %r762, ptr null, ptr null, ptr null, ptr null)
  store ptr %r763, ptr %b_short_757
  br label %end757
end757:
  %r764 = load ptr, ptr %b_short_757
  store ptr %r764, ptr %b_short_752
  br label %end752
end752:
  %r765 = load ptr, ptr %b_short_752
  %r766 = call i1 @truth(ptr %r765)
  br i1 %r766, label %yes738, label %no738
yes738:
  %r767 = load ptr, ptr %b_col
  %r768 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r769 = call double @br_float(ptr %r767)
  %r770 = call double @br_float(ptr %r768)
  %r771 = fadd double %r769, %r770
  %r772 = call ptr @br_num(double %r771)
  store ptr %r772, ptr %b_col
  br label %done738
no738:
  br label %done738
done738:
  %r773 = load ptr, ptr %b_line
  %r774 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r775 = call ptr @rt(i32 31, ptr %r773, ptr %r774, ptr null, ptr null, ptr null, ptr null)
  %r776 = load ptr, ptr %b_raw
  %r777 = load ptr, ptr %b_start
  %r778 = load ptr, ptr %b_col
  %r779 = call ptr @rt(i32 67, ptr %r776, ptr %r777, ptr %r778, ptr null, ptr null, ptr null)
  %r781 = load ptr, ptr @br_error
  %r782 = icmp ne ptr %r781, null
  br i1 %r782, label %error, label %ok780
ok780:
  %r783 = call ptr @rt(i32 55, ptr %r775, ptr %r779, ptr null, ptr null, ptr null, ptr null)
  br label %done588
no588:
  br label %done588
done588:
  br label %done579
done579:
  br label %test560
exit560:
  %r785 = load ptr, ptr %b_line
  %r786 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r787 = call ptr @rt(i32 31, ptr %r785, ptr %r786, ptr null, ptr null, ptr null, ptr null)
  %r788 = call ptr @rt(i32 44, ptr %r787, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r789 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r790 = call double @br_float(ptr %r788)
  %r791 = call double @br_float(ptr %r789)
  %r792 = fcmp ogt double %r790, %r791
  %r793 = call ptr @br_bool(i1 %r792)
  store ptr %r793, ptr %b_short_794
  %r795 = call i1 @truth(ptr %r793)
  br i1 %r795, label %rhs794, label %end794
rhs794:
  %r796 = load ptr, ptr %b_line
  %r797 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r798 = call ptr @rt(i32 31, ptr %r796, ptr %r797, ptr null, ptr null, ptr null, ptr null)
  %r799 = load ptr, ptr %b_line
  %r800 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r801 = call ptr @rt(i32 31, ptr %r799, ptr %r800, ptr null, ptr null, ptr null, ptr null)
  %r802 = call ptr @rt(i32 33, ptr %r801, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r803 = call double @br_float(ptr %r798)
  %r804 = call double @br_float(ptr %r802)
  %r805 = fcmp une double %r803, %r804
  %r806 = call ptr @br_bool(i1 %r805)
  store ptr %r806, ptr %b_short_807
  %r808 = call i1 @truth(ptr %r806)
  br i1 %r808, label %end807, label %rhs807
rhs807:
  %r809 = load ptr, ptr %b_raw
  %r810 = call ptr @rt(i32 73, ptr @s436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r811 = call ptr @rt(i32 70, ptr %r809, ptr %r810, ptr null, ptr null, ptr null, ptr null)
  store ptr %r811, ptr %b_short_807
  br label %end807
end807:
  %r812 = load ptr, ptr %b_short_807
  store ptr %r812, ptr %b_short_794
  br label %end794
end794:
  %r813 = load ptr, ptr %b_short_794
  %r814 = call i1 @truth(ptr %r813)
  br i1 %r814, label %yes784, label %no784
yes784:
  %r815 = load ptr, ptr %b_path
  %r816 = call ptr @rt(i32 73, ptr @s210, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r817 = call ptr @rt(i32 3, ptr %r815, ptr %r816, ptr null, ptr null, ptr null, ptr null)
  %r818 = load ptr, ptr %b_row
  %r819 = call ptr @rt(i32 71, ptr %r818, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r820 = call ptr @rt(i32 3, ptr %r817, ptr %r819, ptr null, ptr null, ptr null, ptr null)
  %r822 = call ptr @rt(i32 73, ptr @s821, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r823 = call ptr @rt(i32 3, ptr %r820, ptr %r822, ptr null, ptr null, ptr null, ptr null)
  %r824 = call ptr @rt(i32 30, ptr %r823, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r826 = load ptr, ptr @br_error
  %r827 = icmp ne ptr %r826, null
  br i1 %r827, label %error, label %ok825
ok825:
  br label %done784
no784:
  br label %done784
done784:
  %r828 = load ptr, ptr %b_line
  ret ptr %r828
after829:
  ret ptr null
error:
  ret ptr null
}
@s840 = private unnamed_addr constant [15 x i8] c"import cycle: \00"
@s865 = private unnamed_addr constant [13 x i8] c"cannot open \00"
@s921 = private unnamed_addr constant [7 x i8] c"import\00"
@s929 = private unnamed_addr constant [2 x i8] c"2\00"
@s945 = private unnamed_addr constant [15 x i8] c"invalid import\00"
define ptr @f_load_file(ptr %p0) {
  %b_input_path = alloca ptr
  %b_path = alloca ptr
  %b_content = alloca ptr
  %b_index = alloca ptr
  %index880 = alloca i64
  %b_raw = alloca ptr
  %b_line = alloca ptr
  %b_short_935 = alloca ptr
  store ptr %p0, ptr %b_input_path
  %r830 = load ptr, ptr %b_input_path
  %r831 = call ptr @rt(i32 12, ptr %r830, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r831, ptr %b_path
  %r833 = load ptr, ptr @b_loaded
  %r834 = load ptr, ptr %b_path
  %r835 = call ptr @rt(i32 35, ptr %r833, ptr %r834, ptr null, ptr null, ptr null, ptr null)
  %r836 = call i1 @truth(ptr %r835)
  br i1 %r836, label %yes832, label %no832
yes832:
  %r837 = load ptr, ptr @b_loaded
  %r838 = load ptr, ptr %b_path
  %r839 = call ptr @rt(i32 31, ptr %r837, ptr %r838, ptr null, ptr null, ptr null, ptr null)
  %r841 = call ptr @rt(i32 73, ptr @s840, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r842 = load ptr, ptr %b_path
  %r843 = call ptr @rt(i32 3, ptr %r841, ptr %r842, ptr null, ptr null, ptr null, ptr null)
  %r844 = call ptr @f_check(ptr %r839, ptr %r843)
  %r846 = load ptr, ptr @br_error
  %r847 = icmp ne ptr %r846, null
  br i1 %r847, label %error, label %ok845
ok845:
  br label %done832
no832:
  %r848 = load ptr, ptr @b_loaded
  %r849 = load ptr, ptr %b_path
  %r850 = call ptr @rt(i32 31, ptr %r848, ptr %r849, ptr null, ptr null, ptr null, ptr null)
  %r851 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r852 = call ptr @rt(i32 56, ptr %r848, ptr %r849, ptr %r851, ptr null, ptr null, ptr null)
  %r853 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r853, ptr %b_content
  %r855 = load ptr, ptr @b_buffers
  %r856 = load ptr, ptr %b_path
  %r857 = call ptr @rt(i32 35, ptr %r855, ptr %r856, ptr null, ptr null, ptr null, ptr null)
  %r858 = call i1 @truth(ptr %r857)
  br i1 %r858, label %yes854, label %no854
yes854:
  %r859 = load ptr, ptr %b_content
  %r860 = load ptr, ptr @b_buffers
  %r861 = load ptr, ptr %b_path
  %r862 = call ptr @rt(i32 31, ptr %r860, ptr %r861, ptr null, ptr null, ptr null, ptr null)
  store ptr %r862, ptr %b_content
  br label %done854
no854:
  %r863 = load ptr, ptr %b_path
  %r864 = call ptr @rt(i32 32, ptr %r863, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r866 = call ptr @rt(i32 73, ptr @s865, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r867 = load ptr, ptr %b_path
  %r868 = call ptr @rt(i32 3, ptr %r866, ptr %r867, ptr null, ptr null, ptr null, ptr null)
  %r869 = call ptr @f_check(ptr %r864, ptr %r868)
  %r871 = load ptr, ptr @br_error
  %r872 = icmp ne ptr %r871, null
  br i1 %r872, label %error, label %ok870
ok870:
  %r873 = load ptr, ptr %b_content
  %r874 = load ptr, ptr %b_path
  %r875 = call ptr @rt(i32 58, ptr %r874, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r877 = load ptr, ptr @br_error
  %r878 = icmp ne ptr %r877, null
  br i1 %r878, label %error, label %ok876
ok876:
  store ptr %r875, ptr %b_content
  br label %done854
done854:
  %r879 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r879, ptr %b_index
  %r881 = load ptr, ptr %b_content
  %r882 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r883 = call ptr @rt(i32 69, ptr %r881, ptr %r882, ptr null, ptr null, ptr null, ptr null)
  %r884 = call ptr @rt(i32 68, ptr %r883, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r885 = call i64 @br_size(ptr %r884)
  %r886 = call ptr @br_items(ptr %r884)
  store i64 0, ptr %index880
  br label %test880
test880:
  %r887 = load i64, ptr %index880
  %r888 = icmp ult i64 %r887, %r885
  br i1 %r888, label %loop880, label %exit880
loop880:
  %r889 = getelementptr inbounds ptr, ptr %r886, i64 %r887
  %r890 = load ptr, ptr %r889
  store ptr %r890, ptr %b_raw
  %r891 = load ptr, ptr %b_index
  %r892 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r893 = call double @br_float(ptr %r891)
  %r894 = call double @br_float(ptr %r892)
  %r895 = fadd double %r893, %r894
  %r896 = call ptr @br_num(double %r895)
  store ptr %r896, ptr %b_index
  %r897 = load ptr, ptr %b_raw
  %r898 = load ptr, ptr %b_path
  %r899 = load ptr, ptr %b_index
  %r900 = call ptr @f_tokenize(ptr %r897, ptr %r898, ptr %r899)
  %r902 = load ptr, ptr @br_error
  %r903 = icmp ne ptr %r902, null
  br i1 %r903, label %error, label %ok901
ok901:
  store ptr %r900, ptr %b_line
  %r905 = load ptr, ptr %b_line
  %r906 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r907 = call ptr @rt(i32 31, ptr %r905, ptr %r906, ptr null, ptr null, ptr null, ptr null)
  %r908 = call ptr @rt(i32 44, ptr %r907, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r909 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r910 = call double @br_float(ptr %r908)
  %r911 = call double @br_float(ptr %r909)
  %r912 = fcmp ogt double %r910, %r911
  %r913 = call ptr @br_bool(i1 %r912)
  %r914 = call i1 @truth(ptr %r913)
  br i1 %r914, label %yes904, label %no904
yes904:
  %r916 = load ptr, ptr %b_line
  %r917 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r918 = call ptr @rt(i32 31, ptr %r916, ptr %r917, ptr null, ptr null, ptr null, ptr null)
  %r919 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r920 = call ptr @rt(i32 31, ptr %r918, ptr %r919, ptr null, ptr null, ptr null, ptr null)
  %r922 = call ptr @rt(i32 73, ptr @s921, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r923 = call ptr @rt(i32 8, ptr %r920, ptr %r922, ptr null, ptr null, ptr null, ptr null)
  %r924 = call i1 @truth(ptr %r923)
  br i1 %r924, label %yes915, label %no915
yes915:
  %r925 = load ptr, ptr %b_line
  %r926 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r927 = call ptr @rt(i32 31, ptr %r925, ptr %r926, ptr null, ptr null, ptr null, ptr null)
  %r928 = call ptr @rt(i32 44, ptr %r927, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r930 = call ptr @rt(i32 51, ptr @s929, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r931 = call double @br_float(ptr %r928)
  %r932 = call double @br_float(ptr %r930)
  %r933 = fcmp oeq double %r931, %r932
  %r934 = call ptr @br_bool(i1 %r933)
  store ptr %r934, ptr %b_short_935
  %r936 = call i1 @truth(ptr %r934)
  br i1 %r936, label %rhs935, label %end935
rhs935:
  %r937 = load ptr, ptr %b_line
  %r938 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r939 = call ptr @rt(i32 31, ptr %r937, ptr %r938, ptr null, ptr null, ptr null, ptr null)
  %r940 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r941 = call ptr @rt(i32 31, ptr %r939, ptr %r940, ptr null, ptr null, ptr null, ptr null)
  %r942 = load ptr, ptr @b_quote
  %r943 = call ptr @rt(i32 70, ptr %r941, ptr %r942, ptr null, ptr null, ptr null, ptr null)
  store ptr %r943, ptr %b_short_935
  br label %end935
end935:
  %r944 = load ptr, ptr %b_short_935
  %r946 = call ptr @rt(i32 73, ptr @s945, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r947 = call ptr @f_check(ptr %r944, ptr %r946)
  %r949 = load ptr, ptr @br_error
  %r950 = icmp ne ptr %r949, null
  br i1 %r950, label %error, label %ok948
ok948:
  %r951 = load ptr, ptr %b_path
  %r952 = call ptr @f_directory(ptr %r951)
  %r954 = load ptr, ptr @br_error
  %r955 = icmp ne ptr %r954, null
  br i1 %r955, label %error, label %ok953
ok953:
  %r956 = load ptr, ptr %b_line
  %r957 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r958 = call ptr @rt(i32 31, ptr %r956, ptr %r957, ptr null, ptr null, ptr null, ptr null)
  %r959 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r960 = call ptr @rt(i32 31, ptr %r958, ptr %r959, ptr null, ptr null, ptr null, ptr null)
  %r961 = call ptr @f_decode(ptr %r960)
  %r963 = load ptr, ptr @br_error
  %r964 = icmp ne ptr %r963, null
  br i1 %r964, label %error, label %ok962
ok962:
  %r965 = call ptr @rt(i32 3, ptr %r952, ptr %r961, ptr null, ptr null, ptr null, ptr null)
  %r966 = call ptr @f_load_file(ptr %r965)
  %r968 = load ptr, ptr @br_error
  %r969 = icmp ne ptr %r968, null
  br i1 %r969, label %error, label %ok967
ok967:
  br label %done915
no915:
  %r970 = load ptr, ptr @b_lines
  %r971 = load ptr, ptr %b_line
  %r972 = call ptr @rt(i32 55, ptr %r970, ptr %r971, ptr null, ptr null, ptr null, ptr null)
  br label %done915
done915:
  br label %done904
no904:
  br label %done904
done904:
  %r973 = load i64, ptr %index880
  %r974 = add nuw i64 %r973, 1
  store i64 %r974, ptr %index880
  br label %test880
exit880:
  %r975 = load ptr, ptr @b_loaded
  %r976 = load ptr, ptr %b_path
  %r977 = call ptr @rt(i32 31, ptr %r975, ptr %r976, ptr null, ptr null, ptr null, ptr null)
  %r978 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r979 = call ptr @rt(i32 56, ptr %r975, ptr %r976, ptr %r978, ptr null, ptr null, ptr null)
  br label %done832
done832:
  ret ptr null
error:
  ret ptr null
}
@s983 = private unnamed_addr constant [5 x i8] c"kind\00"
@s988 = private unnamed_addr constant [5 x i8] c"code\00"
@s993 = private unnamed_addr constant [6 x i8] c"place\00"
@s998 = private unnamed_addr constant [5 x i8] c"base\00"
@s1003 = private unnamed_addr constant [4 x i8] c"key\00"
define ptr @f_Value(ptr %p0, ptr %p1) {
  %b_ty = alloca ptr
  %b_value = alloca ptr
  %b_self = alloca ptr
  store ptr %p0, ptr %b_ty
  store ptr %p1, ptr %b_value
  %r980 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r980, ptr %b_self
  %r981 = load ptr, ptr %b_self
  %r982 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r984 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r985 = call ptr @rt(i32 31, ptr %r981, ptr %r984, ptr null, ptr null, ptr null, ptr null)
  %r986 = call ptr @rt(i32 56, ptr %r981, ptr %r984, ptr %r982, ptr null, ptr null, ptr null)
  %r987 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r989 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r990 = call ptr @rt(i32 31, ptr %r981, ptr %r989, ptr null, ptr null, ptr null, ptr null)
  %r991 = call ptr @rt(i32 56, ptr %r981, ptr %r989, ptr %r987, ptr null, ptr null, ptr null)
  %r992 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r994 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r995 = call ptr @rt(i32 31, ptr %r981, ptr %r994, ptr null, ptr null, ptr null, ptr null)
  %r996 = call ptr @rt(i32 56, ptr %r981, ptr %r994, ptr %r992, ptr null, ptr null, ptr null)
  %r997 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r999 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1000 = call ptr @rt(i32 31, ptr %r981, ptr %r999, ptr null, ptr null, ptr null, ptr null)
  %r1001 = call ptr @rt(i32 56, ptr %r981, ptr %r999, ptr %r997, ptr null, ptr null, ptr null)
  %r1002 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1004 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1005 = call ptr @rt(i32 31, ptr %r981, ptr %r1004, ptr null, ptr null, ptr null, ptr null)
  %r1006 = call ptr @rt(i32 56, ptr %r981, ptr %r1004, ptr %r1002, ptr null, ptr null, ptr null)
  %r1007 = load ptr, ptr %b_self
  %r1008 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1009 = call ptr @rt(i32 31, ptr %r1007, ptr %r1008, ptr null, ptr null, ptr null, ptr null)
  %r1010 = load ptr, ptr %b_ty
  %r1011 = call ptr @rt(i32 56, ptr %r1007, ptr %r1008, ptr %r1010, ptr null, ptr null, ptr null)
  %r1012 = load ptr, ptr %b_self
  %r1013 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1014 = call ptr @rt(i32 31, ptr %r1012, ptr %r1013, ptr null, ptr null, ptr null, ptr null)
  %r1015 = load ptr, ptr %b_value
  %r1016 = call ptr @rt(i32 56, ptr %r1012, ptr %r1013, ptr %r1015, ptr null, ptr null, ptr null)
  ret ptr %r981
error:
  ret ptr null
}
@s1020 = private unnamed_addr constant [6 x i8] c"names\00"
@s1025 = private unnamed_addr constant [6 x i8] c"types\00"
@s1030 = private unnamed_addr constant [7 x i8] c"result\00"
@s1036 = private unnamed_addr constant [6 x i8] c"index\00"
@s1041 = private unnamed_addr constant [6 x i8] c"owner\00"
define ptr @f_Signature() {
  %b_self = alloca ptr
  %r1017 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1017, ptr %b_self
  %r1018 = load ptr, ptr %b_self
  %r1019 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1021 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1022 = call ptr @rt(i32 31, ptr %r1018, ptr %r1021, ptr null, ptr null, ptr null, ptr null)
  %r1023 = call ptr @rt(i32 56, ptr %r1018, ptr %r1021, ptr %r1019, ptr null, ptr null, ptr null)
  %r1024 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1026 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1027 = call ptr @rt(i32 31, ptr %r1018, ptr %r1026, ptr null, ptr null, ptr null, ptr null)
  %r1028 = call ptr @rt(i32 56, ptr %r1018, ptr %r1026, ptr %r1024, ptr null, ptr null, ptr null)
  %r1029 = call ptr @rt(i32 73, ptr @s56, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1031 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1032 = call ptr @rt(i32 31, ptr %r1018, ptr %r1031, ptr null, ptr null, ptr null, ptr null)
  %r1033 = call ptr @rt(i32 56, ptr %r1018, ptr %r1031, ptr %r1029, ptr null, ptr null, ptr null)
  %r1034 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1035 = call ptr @rt(i32 48, ptr %r1034, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1037 = call ptr @rt(i32 73, ptr @s1036, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1038 = call ptr @rt(i32 31, ptr %r1018, ptr %r1037, ptr null, ptr null, ptr null, ptr null)
  %r1039 = call ptr @rt(i32 56, ptr %r1018, ptr %r1037, ptr %r1035, ptr null, ptr null, ptr null)
  %r1040 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1042 = call ptr @rt(i32 73, ptr @s1041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1043 = call ptr @rt(i32 31, ptr %r1018, ptr %r1042, ptr null, ptr null, ptr null, ptr null)
  %r1044 = call ptr @rt(i32 56, ptr %r1018, ptr %r1042, ptr %r1040, ptr null, ptr null, ptr null)
  ret ptr %r1018
error:
  ret ptr null
}
define ptr @f_unique() {

  %r1045 = load ptr, ptr @b_serial
  %r1046 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1047 = call double @br_float(ptr %r1045)
  %r1048 = call double @br_float(ptr %r1046)
  %r1049 = fadd double %r1047, %r1048
  %r1050 = call ptr @br_num(double %r1049)
  store ptr %r1050, ptr @b_serial
  %r1051 = load ptr, ptr @b_serial
  %r1052 = call ptr @rt(i32 71, ptr %r1051, ptr null, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r1052
after1053:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_emit(ptr %p0) {
  %b_s = alloca ptr
  store ptr %p0, ptr %b_s
  %r1054 = load ptr, ptr @b_output
  %r1055 = load ptr, ptr %b_s
  %r1056 = call ptr @rt(i32 55, ptr %r1054, ptr %r1055, ptr null, ptr null, ptr null, ptr null)
  ret ptr null
error:
  ret ptr null
}
define ptr @f_choose(ptr %p0, ptr %p1, ptr %p2) {
  %b_condition = alloca ptr
  %b_yes = alloca ptr
  %b_no = alloca ptr
  %b_result = alloca ptr
  store ptr %p0, ptr %b_condition
  store ptr %p1, ptr %b_yes
  store ptr %p2, ptr %b_no
  %r1057 = load ptr, ptr %b_no
  store ptr %r1057, ptr %b_result
  %r1059 = load ptr, ptr %b_condition
  %r1060 = call i1 @truth(ptr %r1059)
  br i1 %r1060, label %yes1058, label %no1058
yes1058:
  %r1061 = load ptr, ptr %b_result
  %r1062 = load ptr, ptr %b_yes
  store ptr %r1062, ptr %b_result
  br label %done1058
no1058:
  br label %done1058
done1058:
  %r1063 = load ptr, ptr %b_result
  ret ptr %r1063
after1064:
  ret ptr null
error:
  ret ptr null
}
@s1067 = private unnamed_addr constant [2 x i8] c";\00"
@s1078 = private unnamed_addr constant [2 x i8] c":\00"
define ptr @f_register(ptr %p0) {
  %b_api = alloca ptr
  %index1065 = alloca i64
  %b_spec = alloca ptr
  %b_info = alloca ptr
  store ptr %p0, ptr %b_api
  %r1066 = load ptr, ptr %b_api
  %r1068 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1069 = call ptr @rt(i32 69, ptr %r1066, ptr %r1068, ptr null, ptr null, ptr null, ptr null)
  %r1070 = call ptr @rt(i32 68, ptr %r1069, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1071 = call i64 @br_size(ptr %r1070)
  %r1072 = call ptr @br_items(ptr %r1070)
  store i64 0, ptr %index1065
  br label %test1065
test1065:
  %r1073 = load i64, ptr %index1065
  %r1074 = icmp ult i64 %r1073, %r1071
  br i1 %r1074, label %loop1065, label %exit1065
loop1065:
  %r1075 = getelementptr inbounds ptr, ptr %r1072, i64 %r1073
  %r1076 = load ptr, ptr %r1075
  store ptr %r1076, ptr %b_spec
  %r1077 = load ptr, ptr %b_spec
  %r1079 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1080 = call ptr @rt(i32 69, ptr %r1077, ptr %r1079, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1080, ptr %b_info
  %r1081 = load ptr, ptr @b_builtins
  %r1082 = load ptr, ptr %b_info
  %r1083 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1084 = call ptr @rt(i32 31, ptr %r1082, ptr %r1083, ptr null, ptr null, ptr null, ptr null)
  %r1085 = call ptr @rt(i32 31, ptr %r1081, ptr %r1084, ptr null, ptr null, ptr null, ptr null)
  %r1086 = load ptr, ptr %b_info
  %r1087 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1088 = call ptr @rt(i32 31, ptr %r1086, ptr %r1087, ptr null, ptr null, ptr null, ptr null)
  %r1089 = call ptr @rt(i32 56, ptr %r1081, ptr %r1084, ptr %r1088, ptr null, ptr null, ptr null)
  %r1090 = load i64, ptr %index1065
  %r1091 = add nuw i64 %r1090, 1
  store i64 %r1091, ptr %index1065
  br label %test1065
exit1065:
  ret ptr null
error:
  ret ptr null
}
@s1092 = private unnamed_addr constant [179 x i8] c"host_target:text;asset_data:text text;seconds:number;load_texture:text text;draw_sprite:void text number number number number number;draw_text:void text number number number text\00"
@s1098 = private unnamed_addr constant [206 x i8] c"set_camera_3d:void vec3 vec3 number;set_light_dir:void vec3;draw_cube:void vec3 vec3 vec3 text;draw_plane:void vec3 vec2 text;draw_sphere:void vec3 number text;draw_mesh:void list<vec3> vec3 vec3 vec3 text\00"
@s1104 = private unnamed_addr constant [276 x i8] c"str:text any;abs:number number;floor:number number;sin:number number;random:number number number;held:bool text;clear:void text;box:void number number number number text;label:void text number number number text;move:void number number number;rotate:void number number number\00"
@s1110 = private unnamed_addr constant [231 x i8] c"body:void number number number number;body_x:number;body_y:number;set_gravity:void number;set_velocity:void number number number;apply_force:void number number number;is_grounded:bool;platform:void text number number number number\00"
@s1116 = private unnamed_addr constant [201 x i8] c"args:list<text>;read_file:text text;write_file:void text text;file_exists:bool text;run_command:number text;is_digit:bool text;is_alpha:bool text;vec2:vec2 number number;vec3:vec3 number number number\00"
@s1122 = private unnamed_addr constant [244 x i8] c"temp_dir:text;listen:void;json_field:text text text;decimal:number text;join_text:text list<text> text;exit:void number;absolute:text text;exe_dir:text;byte_count:number text;warn:void text;fail:void text;read_packet:text;send_packet:void text\00"
@s1128 = private unnamed_addr constant [161 x i8] c"trim:text;split:list<text> text;replace:text text text;contains:bool text;starts_with:bool text;ends_with:bool text;char_at:text number;slice:text number number\00"
define ptr @f_library() {

  %r1093 = call ptr @rt(i32 73, ptr @s1092, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1094 = call ptr @f_register(ptr %r1093)
  %r1096 = load ptr, ptr @br_error
  %r1097 = icmp ne ptr %r1096, null
  br i1 %r1097, label %error, label %ok1095
ok1095:
  %r1099 = call ptr @rt(i32 73, ptr @s1098, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1100 = call ptr @f_register(ptr %r1099)
  %r1102 = load ptr, ptr @br_error
  %r1103 = icmp ne ptr %r1102, null
  br i1 %r1103, label %error, label %ok1101
ok1101:
  %r1105 = call ptr @rt(i32 73, ptr @s1104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1106 = call ptr @f_register(ptr %r1105)
  %r1108 = load ptr, ptr @br_error
  %r1109 = icmp ne ptr %r1108, null
  br i1 %r1109, label %error, label %ok1107
ok1107:
  %r1111 = call ptr @rt(i32 73, ptr @s1110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1112 = call ptr @f_register(ptr %r1111)
  %r1114 = load ptr, ptr @br_error
  %r1115 = icmp ne ptr %r1114, null
  br i1 %r1115, label %error, label %ok1113
ok1113:
  %r1117 = call ptr @rt(i32 73, ptr @s1116, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1118 = call ptr @f_register(ptr %r1117)
  %r1120 = load ptr, ptr @br_error
  %r1121 = icmp ne ptr %r1120, null
  br i1 %r1121, label %error, label %ok1119
ok1119:
  %r1123 = call ptr @rt(i32 73, ptr @s1122, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1124 = call ptr @f_register(ptr %r1123)
  %r1126 = load ptr, ptr @br_error
  %r1127 = icmp ne ptr %r1126, null
  br i1 %r1127, label %error, label %ok1125
ok1125:
  %r1129 = call ptr @rt(i32 73, ptr @s1128, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1130 = call ptr @f_register(ptr %r1129)
  %r1132 = load ptr, ptr @br_error
  %r1133 = icmp ne ptr %r1132, null
  br i1 %r1133, label %error, label %ok1131
ok1131:
  ret ptr null
error:
  ret ptr null
}
@s1140 = private unnamed_addr constant [7 x i8] c"string\00"
@s1145 = private unnamed_addr constant [5 x i8] c"text\00"
@s1159 = private unnamed_addr constant [2 x i8] c",\00"
@s1189 = private unnamed_addr constant [2 x i8] c"?\00"
define ptr @f_typename() {
  %b_ty = alloca ptr
  %b_element = alloca ptr
  %r1134 = call ptr @f_ident()
  %r1136 = load ptr, ptr @br_error
  %r1137 = icmp ne ptr %r1136, null
  br i1 %r1137, label %error, label %ok1135
ok1135:
  store ptr %r1134, ptr %b_ty
  %r1139 = load ptr, ptr %b_ty
  %r1141 = call ptr @rt(i32 73, ptr @s1140, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1142 = call ptr @rt(i32 8, ptr %r1139, ptr %r1141, ptr null, ptr null, ptr null, ptr null)
  %r1143 = call i1 @truth(ptr %r1142)
  br i1 %r1143, label %yes1138, label %no1138
yes1138:
  %r1144 = load ptr, ptr %b_ty
  %r1146 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1146, ptr %b_ty
  br label %done1138
no1138:
  br label %done1138
done1138:
  %r1148 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1149 = call ptr @f_eat(ptr %r1148)
  %r1151 = load ptr, ptr @br_error
  %r1152 = icmp ne ptr %r1151, null
  br i1 %r1152, label %error, label %ok1150
ok1150:
  %r1153 = call i1 @truth(ptr %r1149)
  br i1 %r1153, label %yes1147, label %no1147
yes1147:
  %r1154 = call ptr @f_typename()
  %r1156 = load ptr, ptr @br_error
  %r1157 = icmp ne ptr %r1156, null
  br i1 %r1157, label %error, label %ok1155
ok1155:
  store ptr %r1154, ptr %b_element
  %r1160 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1161 = call ptr @f_eat(ptr %r1160)
  %r1163 = load ptr, ptr @br_error
  %r1164 = icmp ne ptr %r1163, null
  br i1 %r1164, label %error, label %ok1162
ok1162:
  %r1165 = call i1 @truth(ptr %r1161)
  br i1 %r1165, label %yes1158, label %no1158
yes1158:
  %r1166 = load ptr, ptr %b_element
  %r1167 = load ptr, ptr %b_element
  %r1168 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1169 = call ptr @rt(i32 3, ptr %r1167, ptr %r1168, ptr null, ptr null, ptr null, ptr null)
  %r1170 = call ptr @f_typename()
  %r1172 = load ptr, ptr @br_error
  %r1173 = icmp ne ptr %r1172, null
  br i1 %r1173, label %error, label %ok1171
ok1171:
  %r1174 = call ptr @rt(i32 3, ptr %r1169, ptr %r1170, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1174, ptr %b_element
  br label %done1158
no1158:
  br label %done1158
done1158:
  %r1175 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1176 = call ptr @f_need(ptr %r1175)
  %r1178 = load ptr, ptr @br_error
  %r1179 = icmp ne ptr %r1178, null
  br i1 %r1179, label %error, label %ok1177
ok1177:
  %r1180 = load ptr, ptr %b_ty
  %r1181 = load ptr, ptr %b_ty
  %r1182 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1183 = call ptr @rt(i32 3, ptr %r1181, ptr %r1182, ptr null, ptr null, ptr null, ptr null)
  %r1184 = load ptr, ptr %b_element
  %r1185 = call ptr @rt(i32 3, ptr %r1183, ptr %r1184, ptr null, ptr null, ptr null, ptr null)
  %r1186 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1187 = call ptr @rt(i32 3, ptr %r1185, ptr %r1186, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1187, ptr %b_ty
  br label %done1147
no1147:
  br label %done1147
done1147:
  %r1190 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1191 = call ptr @f_eat(ptr %r1190)
  %r1193 = load ptr, ptr @br_error
  %r1194 = icmp ne ptr %r1193, null
  br i1 %r1194, label %error, label %ok1192
ok1192:
  %r1195 = call i1 @truth(ptr %r1191)
  br i1 %r1195, label %yes1188, label %no1188
yes1188:
  %r1196 = load ptr, ptr %b_ty
  %r1197 = load ptr, ptr %b_ty
  %r1198 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1199 = call ptr @rt(i32 3, ptr %r1197, ptr %r1198, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1199, ptr %b_ty
  br label %done1188
no1188:
  br label %done1188
done1188:
  %r1200 = load ptr, ptr %b_ty
  ret ptr %r1200
after1201:
  ret ptr null
error:
  ret ptr null
}
@s1202 = private unnamed_addr constant [2 x i8] c"5\00"
@s1206 = private unnamed_addr constant [5 x i8] c"map<\00"
define ptr @f_element_of(ptr %p0) {
  %b_ty = alloca ptr
  %b_start = alloca ptr
  store ptr %p0, ptr %b_ty
  %r1203 = call ptr @rt(i32 51, ptr @s1202, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1203, ptr %b_start
  %r1205 = load ptr, ptr %b_ty
  %r1207 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1208 = call ptr @rt(i32 70, ptr %r1205, ptr %r1207, ptr null, ptr null, ptr null, ptr null)
  %r1209 = call i1 @truth(ptr %r1208)
  br i1 %r1209, label %yes1204, label %no1204
yes1204:
  %r1210 = load ptr, ptr %b_start
  %r1211 = load ptr, ptr %b_ty
  %r1212 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1213 = call ptr @rt(i32 69, ptr %r1211, ptr %r1212, ptr null, ptr null, ptr null, ptr null)
  %r1214 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1215 = call ptr @rt(i32 31, ptr %r1213, ptr %r1214, ptr null, ptr null, ptr null, ptr null)
  %r1216 = call ptr @rt(i32 44, ptr %r1215, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1217 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1218 = call double @br_float(ptr %r1216)
  %r1219 = call double @br_float(ptr %r1217)
  %r1220 = fadd double %r1218, %r1219
  %r1221 = call ptr @br_num(double %r1220)
  store ptr %r1221, ptr %b_start
  br label %done1204
no1204:
  br label %done1204
done1204:
  %r1222 = load ptr, ptr %b_ty
  %r1223 = load ptr, ptr %b_start
  %r1224 = load ptr, ptr %b_ty
  %r1225 = call ptr @rt(i32 44, ptr %r1224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1226 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1227 = call double @br_float(ptr %r1225)
  %r1228 = call double @br_float(ptr %r1226)
  %r1229 = fsub double %r1227, %r1228
  %r1230 = call ptr @br_num(double %r1229)
  %r1231 = call ptr @rt(i32 67, ptr %r1222, ptr %r1223, ptr %r1230, ptr null, ptr null, ptr null)
  %r1233 = load ptr, ptr @br_error
  %r1234 = icmp ne ptr %r1233, null
  br i1 %r1234, label %error, label %ok1232
ok1232:
  ret ptr %r1231
after1235:
  ret ptr null
error:
  ret ptr null
}
@s1236 = private unnamed_addr constant [7 x i8] c"number\00"
define ptr @f_key_of(ptr %p0) {
  %b_ty = alloca ptr
  %b_result = alloca ptr
  store ptr %p0, ptr %b_ty
  %r1237 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1237, ptr %b_result
  %r1239 = load ptr, ptr %b_ty
  %r1240 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1241 = call ptr @rt(i32 70, ptr %r1239, ptr %r1240, ptr null, ptr null, ptr null, ptr null)
  %r1242 = call i1 @truth(ptr %r1241)
  br i1 %r1242, label %yes1238, label %no1238
yes1238:
  %r1243 = load ptr, ptr %b_result
  %r1244 = load ptr, ptr %b_ty
  %r1245 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1246 = call ptr @rt(i32 69, ptr %r1244, ptr %r1245, ptr null, ptr null, ptr null, ptr null)
  %r1247 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1248 = call ptr @rt(i32 31, ptr %r1246, ptr %r1247, ptr null, ptr null, ptr null, ptr null)
  %r1249 = call ptr @rt(i32 51, ptr @s553, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1250 = load ptr, ptr %b_ty
  %r1251 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1252 = call ptr @rt(i32 69, ptr %r1250, ptr %r1251, ptr null, ptr null, ptr null, ptr null)
  %r1253 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1254 = call ptr @rt(i32 31, ptr %r1252, ptr %r1253, ptr null, ptr null, ptr null, ptr null)
  %r1255 = call ptr @rt(i32 44, ptr %r1254, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1256 = call ptr @rt(i32 67, ptr %r1248, ptr %r1249, ptr %r1255, ptr null, ptr null, ptr null)
  %r1258 = load ptr, ptr @br_error
  %r1259 = icmp ne ptr %r1258, null
  br i1 %r1259, label %error, label %ok1257
ok1257:
  store ptr %r1256, ptr %b_result
  br label %done1238
no1238:
  br label %done1238
done1238:
  %r1260 = load ptr, ptr %b_result
  ret ptr %r1260
after1261:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_optional(ptr %p0) {
  %b_ty = alloca ptr
  %b_result = alloca ptr
  store ptr %p0, ptr %b_ty
  %r1262 = load ptr, ptr %b_ty
  store ptr %r1262, ptr %b_result
  %r1264 = load ptr, ptr %b_ty
  %r1265 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1266 = call ptr @rt(i32 26, ptr %r1264, ptr %r1265, ptr null, ptr null, ptr null, ptr null)
  %r1267 = call i1 @truth(ptr %r1266)
  br i1 %r1267, label %yes1263, label %no1263
yes1263:
  %r1268 = load ptr, ptr %b_result
  %r1269 = load ptr, ptr %b_ty
  %r1270 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1271 = load ptr, ptr %b_ty
  %r1272 = call ptr @rt(i32 44, ptr %r1271, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1273 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1274 = call double @br_float(ptr %r1272)
  %r1275 = call double @br_float(ptr %r1273)
  %r1276 = fsub double %r1274, %r1275
  %r1277 = call ptr @br_num(double %r1276)
  %r1278 = call ptr @rt(i32 67, ptr %r1269, ptr %r1270, ptr %r1277, ptr null, ptr null, ptr null)
  %r1280 = load ptr, ptr @br_error
  %r1281 = icmp ne ptr %r1280, null
  br i1 %r1281, label %error, label %ok1279
ok1279:
  store ptr %r1278, ptr %b_result
  br label %done1263
no1263:
  br label %done1263
done1263:
  %r1282 = load ptr, ptr %b_result
  ret ptr %r1282
after1283:
  ret ptr null
error:
  ret ptr null
}
@s1290 = private unnamed_addr constant [4 x i8] c"any\00"
@s1308 = private unnamed_addr constant [5 x i8] c"none\00"
@s1326 = private unnamed_addr constant [7 x i8] c", got \00"
define ptr @f_verify(ptr %p0, ptr %p1) {
  %b_want = alloca ptr
  %b_got = alloca ptr
  %b_short_1287 = alloca ptr
  %b_short_1294 = alloca ptr
  %b_short_1300 = alloca ptr
  %b_short_1305 = alloca ptr
  %b_short_1311 = alloca ptr
  store ptr %p0, ptr %b_want
  store ptr %p1, ptr %b_got
  %r1284 = load ptr, ptr %b_want
  %r1285 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1286 = call ptr @rt(i32 8, ptr %r1284, ptr %r1285, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1286, ptr %b_short_1287
  %r1288 = call i1 @truth(ptr %r1286)
  br i1 %r1288, label %end1287, label %rhs1287
rhs1287:
  %r1289 = load ptr, ptr %b_want
  %r1291 = call ptr @rt(i32 73, ptr @s1290, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1292 = call ptr @rt(i32 8, ptr %r1289, ptr %r1291, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1292, ptr %b_short_1287
  br label %end1287
end1287:
  %r1293 = load ptr, ptr %b_short_1287
  store ptr %r1293, ptr %b_short_1294
  %r1295 = call i1 @truth(ptr %r1293)
  br i1 %r1295, label %end1294, label %rhs1294
rhs1294:
  %r1296 = load ptr, ptr %b_want
  %r1297 = load ptr, ptr %b_got
  %r1298 = call ptr @rt(i32 8, ptr %r1296, ptr %r1297, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1298, ptr %b_short_1294
  br label %end1294
end1294:
  %r1299 = load ptr, ptr %b_short_1294
  store ptr %r1299, ptr %b_short_1300
  %r1301 = call i1 @truth(ptr %r1299)
  br i1 %r1301, label %end1300, label %rhs1300
rhs1300:
  %r1302 = load ptr, ptr %b_want
  %r1303 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1304 = call ptr @rt(i32 26, ptr %r1302, ptr %r1303, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1304, ptr %b_short_1305
  %r1306 = call i1 @truth(ptr %r1304)
  br i1 %r1306, label %rhs1305, label %end1305
rhs1305:
  %r1307 = load ptr, ptr %b_got
  %r1309 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1310 = call ptr @rt(i32 8, ptr %r1307, ptr %r1309, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1310, ptr %b_short_1311
  %r1312 = call i1 @truth(ptr %r1310)
  br i1 %r1312, label %end1311, label %rhs1311
rhs1311:
  %r1313 = load ptr, ptr %b_got
  %r1314 = load ptr, ptr %b_want
  %r1315 = call ptr @f_optional(ptr %r1314)
  %r1317 = load ptr, ptr @br_error
  %r1318 = icmp ne ptr %r1317, null
  br i1 %r1318, label %error, label %ok1316
ok1316:
  %r1319 = call ptr @rt(i32 8, ptr %r1313, ptr %r1315, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1319, ptr %b_short_1311
  br label %end1311
end1311:
  %r1320 = load ptr, ptr %b_short_1311
  store ptr %r1320, ptr %b_short_1305
  br label %end1305
end1305:
  %r1321 = load ptr, ptr %b_short_1305
  store ptr %r1321, ptr %b_short_1300
  br label %end1300
end1300:
  %r1322 = load ptr, ptr %b_short_1300
  %r1323 = call ptr @rt(i32 73, ptr @s319, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1324 = load ptr, ptr %b_want
  %r1325 = call ptr @rt(i32 3, ptr %r1323, ptr %r1324, ptr null, ptr null, ptr null, ptr null)
  %r1327 = call ptr @rt(i32 73, ptr @s1326, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1328 = call ptr @rt(i32 3, ptr %r1325, ptr %r1327, ptr null, ptr null, ptr null, ptr null)
  %r1329 = load ptr, ptr %b_got
  %r1330 = call ptr @rt(i32 3, ptr %r1328, ptr %r1329, ptr null, ptr null, ptr null, ptr null)
  %r1331 = call ptr @f_check(ptr %r1322, ptr %r1330)
  %r1333 = load ptr, ptr @br_error
  %r1334 = icmp ne ptr %r1333, null
  br i1 %r1334, label %error, label %ok1332
ok1332:
  ret ptr null
error:
  ret ptr null
}
@s1345 = private unnamed_addr constant [2 x i8] c"(\00"
@s1357 = private unnamed_addr constant [2 x i8] c")\00"
@s1407 = private unnamed_addr constant [3 x i8] c"->\00"
define ptr @f_signature() {
  %b_sig = alloca ptr
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %r1335 = call ptr @f_Signature()
  %r1337 = load ptr, ptr @br_error
  %r1338 = icmp ne ptr %r1337, null
  br i1 %r1338, label %error, label %ok1336
ok1336:
  store ptr %r1335, ptr %b_sig
  %r1339 = load ptr, ptr %b_sig
  %r1340 = call ptr @rt(i32 73, ptr @s1036, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1341 = call ptr @rt(i32 31, ptr %r1339, ptr %r1340, ptr null, ptr null, ptr null, ptr null)
  %r1342 = load ptr, ptr @b_current
  %r1343 = call ptr @rt(i32 56, ptr %r1339, ptr %r1340, ptr %r1342, ptr null, ptr null, ptr null)
  %r1346 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1347 = call ptr @f_eat(ptr %r1346)
  %r1349 = load ptr, ptr @br_error
  %r1350 = icmp ne ptr %r1349, null
  br i1 %r1350, label %error, label %ok1348
ok1348:
  %r1351 = call i1 @truth(ptr %r1347)
  br i1 %r1351, label %yes1344, label %no1344
yes1344:
  br label %test1352
test1352:
  %r1353 = call ptr @f_peek()
  %r1355 = load ptr, ptr @br_error
  %r1356 = icmp ne ptr %r1355, null
  br i1 %r1356, label %error, label %ok1354
ok1354:
  %r1358 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1359 = call ptr @rt(i32 0, ptr %r1353, ptr %r1358, ptr null, ptr null, ptr null, ptr null)
  %r1360 = call i1 @truth(ptr %r1359)
  br i1 %r1360, label %loop1352, label %exit1352
loop1352:
  %r1361 = call ptr @f_ident()
  %r1363 = load ptr, ptr @br_error
  %r1364 = icmp ne ptr %r1363, null
  br i1 %r1364, label %error, label %ok1362
ok1362:
  store ptr %r1361, ptr %b_name
  %r1365 = load ptr, ptr %b_sig
  %r1366 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1367 = call ptr @rt(i32 31, ptr %r1365, ptr %r1366, ptr null, ptr null, ptr null, ptr null)
  %r1368 = load ptr, ptr %b_name
  %r1369 = call ptr @rt(i32 55, ptr %r1367, ptr %r1368, ptr null, ptr null, ptr null, ptr null)
  %r1370 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1370, ptr %b_ty
  %r1372 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1373 = call ptr @f_eat(ptr %r1372)
  %r1375 = load ptr, ptr @br_error
  %r1376 = icmp ne ptr %r1375, null
  br i1 %r1376, label %error, label %ok1374
ok1374:
  %r1377 = call i1 @truth(ptr %r1373)
  br i1 %r1377, label %yes1371, label %no1371
yes1371:
  %r1378 = load ptr, ptr %b_ty
  %r1379 = call ptr @f_typename()
  %r1381 = load ptr, ptr @br_error
  %r1382 = icmp ne ptr %r1381, null
  br i1 %r1382, label %error, label %ok1380
ok1380:
  store ptr %r1379, ptr %b_ty
  br label %done1371
no1371:
  br label %done1371
done1371:
  %r1383 = load ptr, ptr %b_sig
  %r1384 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1385 = call ptr @rt(i32 31, ptr %r1383, ptr %r1384, ptr null, ptr null, ptr null, ptr null)
  %r1386 = load ptr, ptr %b_ty
  %r1387 = call ptr @rt(i32 55, ptr %r1385, ptr %r1386, ptr null, ptr null, ptr null, ptr null)
  %r1389 = call ptr @f_peek()
  %r1391 = load ptr, ptr @br_error
  %r1392 = icmp ne ptr %r1391, null
  br i1 %r1392, label %error, label %ok1390
ok1390:
  %r1393 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1394 = call ptr @rt(i32 0, ptr %r1389, ptr %r1393, ptr null, ptr null, ptr null, ptr null)
  %r1395 = call i1 @truth(ptr %r1394)
  br i1 %r1395, label %yes1388, label %no1388
yes1388:
  %r1396 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1397 = call ptr @f_need(ptr %r1396)
  %r1399 = load ptr, ptr @br_error
  %r1400 = icmp ne ptr %r1399, null
  br i1 %r1400, label %error, label %ok1398
ok1398:
  br label %done1388
no1388:
  br label %done1388
done1388:
  br label %test1352
exit1352:
  %r1401 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1402 = call ptr @f_need(ptr %r1401)
  %r1404 = load ptr, ptr @br_error
  %r1405 = icmp ne ptr %r1404, null
  br i1 %r1405, label %error, label %ok1403
ok1403:
  br label %done1344
no1344:
  br label %done1344
done1344:
  %r1408 = call ptr @rt(i32 73, ptr @s1407, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1409 = call ptr @f_eat(ptr %r1408)
  %r1411 = load ptr, ptr @br_error
  %r1412 = icmp ne ptr %r1411, null
  br i1 %r1412, label %error, label %ok1410
ok1410:
  %r1413 = call i1 @truth(ptr %r1409)
  br i1 %r1413, label %yes1406, label %no1406
yes1406:
  %r1414 = load ptr, ptr %b_sig
  %r1415 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1416 = call ptr @rt(i32 31, ptr %r1414, ptr %r1415, ptr null, ptr null, ptr null, ptr null)
  %r1417 = call ptr @f_typename()
  %r1419 = load ptr, ptr @br_error
  %r1420 = icmp ne ptr %r1419, null
  br i1 %r1420, label %error, label %ok1418
ok1418:
  %r1421 = call ptr @rt(i32 56, ptr %r1414, ptr %r1415, ptr %r1417, ptr null, ptr null, ptr null)
  br label %done1406
no1406:
  br label %done1406
done1406:
  %r1422 = load ptr, ptr %b_sig
  ret ptr %r1422
after1423:
  ret ptr null
error:
  ret ptr null
}
@s1467 = private unnamed_addr constant [6 x i8] c"class\00"
@s1473 = private unnamed_addr constant [5 x i8] c"enum\00"
@s1489 = private unnamed_addr constant [16 x i8] c"duplicate type \00"
@s1532 = private unnamed_addr constant [3 x i8] c"fn\00"
@s1538 = private unnamed_addr constant [9 x i8] c"function\00"
@s1554 = private unnamed_addr constant [20 x i8] c"duplicate function \00"
@s1572 = private unnamed_addr constant [3 x i8] c"on\00"
@s1582 = private unnamed_addr constant [7 x i8] c"update\00"
@s1589 = private unnamed_addr constant [6 x i8] c"delta\00"
@s1599 = private unnamed_addr constant [8 x i8] c"collide\00"
@s1625 = private unnamed_addr constant [6 x i8] c"other\00"
@s1645 = private unnamed_addr constant [7 x i8] c"event_\00"
@s1681 = private unnamed_addr constant [4 x i8] c"let\00"
@s1714 = private unnamed_addr constant [20 x i8] c"invalid declaration\00"
@s1754 = private unnamed_addr constant [18 x i8] c"duplicate variant\00"
@s1794 = private unnamed_addr constant [5 x i8] c"init\00"
define ptr @f_scan() {
  %b_parent = alloca ptr
  %b_keyword = alloca ptr
  %b_name = alloca ptr
  %b_short_1470 = alloca ptr
  %b_short_1482 = alloca ptr
  %b_variants = alloca ptr
  %b_short_1535 = alloca ptr
  %b_short_1547 = alloca ptr
  %b_sig = alloca ptr
  %b_short_1609 = alloca ptr
  %b_listeners = alloca ptr
  %b_entry = alloca ptr
  %b_short_1684 = alloca ptr
  %b_short_1690 = alloca ptr
  %b_short_1696 = alloca ptr
  %b_short_1702 = alloca ptr
  %b_short_1708 = alloca ptr
  %b_short_1730 = alloca ptr
  %b_variant = alloca ptr
  %b_keyword2 = alloca ptr
  %b_short_1785 = alloca ptr
  %b_short_1791 = alloca ptr
  %b_key = alloca ptr
  %b_method = alloca ptr
  %b_skip = alloca ptr
  %b_field = alloca ptr
  %r1424 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1424, ptr %b_parent
  %r1425 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1426 = call ptr @f_go(ptr %r1425)
  %r1428 = load ptr, ptr @br_error
  %r1429 = icmp ne ptr %r1428, null
  br i1 %r1429, label %error, label %ok1427
ok1427:
  br label %test1430
test1430:
  %r1431 = load ptr, ptr @b_current
  %r1432 = load ptr, ptr @b_lines
  %r1433 = call ptr @rt(i32 44, ptr %r1432, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1434 = call double @br_float(ptr %r1431)
  %r1435 = call double @br_float(ptr %r1433)
  %r1436 = fcmp olt double %r1434, %r1435
  %r1437 = call ptr @br_bool(i1 %r1436)
  %r1438 = call i1 @truth(ptr %r1437)
  br i1 %r1438, label %loop1430, label %exit1430
loop1430:
  %r1440 = call ptr @f_depth()
  %r1442 = load ptr, ptr @br_error
  %r1443 = icmp ne ptr %r1442, null
  br i1 %r1443, label %error, label %ok1441
ok1441:
  %r1444 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1445 = call double @br_float(ptr %r1440)
  %r1446 = call double @br_float(ptr %r1444)
  %r1447 = fcmp oeq double %r1445, %r1446
  %r1448 = call ptr @br_bool(i1 %r1447)
  %r1449 = call i1 @truth(ptr %r1448)
  br i1 %r1449, label %yes1439, label %no1439
yes1439:
  %r1450 = load ptr, ptr %b_parent
  %r1451 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1451, ptr %b_parent
  %r1452 = call ptr @f_take()
  %r1454 = load ptr, ptr @br_error
  %r1455 = icmp ne ptr %r1454, null
  br i1 %r1455, label %error, label %ok1453
ok1453:
  store ptr %r1452, ptr %b_keyword
  %r1456 = call ptr @f_ident()
  %r1458 = load ptr, ptr @br_error
  %r1459 = icmp ne ptr %r1458, null
  br i1 %r1459, label %error, label %ok1457
ok1457:
  store ptr %r1456, ptr %b_name
  %r1460 = load ptr, ptr @b_definitions
  %r1461 = load ptr, ptr %b_name
  %r1462 = call ptr @rt(i32 31, ptr %r1460, ptr %r1461, ptr null, ptr null, ptr null, ptr null)
  %r1463 = load ptr, ptr @b_current
  %r1464 = call ptr @rt(i32 56, ptr %r1460, ptr %r1461, ptr %r1463, ptr null, ptr null, ptr null)
  %r1466 = load ptr, ptr %b_keyword
  %r1468 = call ptr @rt(i32 73, ptr @s1467, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1469 = call ptr @rt(i32 8, ptr %r1466, ptr %r1468, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1469, ptr %b_short_1470
  %r1471 = call i1 @truth(ptr %r1469)
  br i1 %r1471, label %end1470, label %rhs1470
rhs1470:
  %r1472 = load ptr, ptr %b_keyword
  %r1474 = call ptr @rt(i32 73, ptr @s1473, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1475 = call ptr @rt(i32 8, ptr %r1472, ptr %r1474, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1475, ptr %b_short_1470
  br label %end1470
end1470:
  %r1476 = load ptr, ptr %b_short_1470
  %r1477 = call i1 @truth(ptr %r1476)
  br i1 %r1477, label %yes1465, label %no1465
yes1465:
  %r1478 = load ptr, ptr @b_enums
  %r1479 = load ptr, ptr %b_name
  %r1480 = call ptr @rt(i32 35, ptr %r1478, ptr %r1479, ptr null, ptr null, ptr null, ptr null)
  %r1481 = call ptr @rt(i32 50, ptr %r1480, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1481, ptr %b_short_1482
  %r1483 = call i1 @truth(ptr %r1481)
  br i1 %r1483, label %rhs1482, label %end1482
rhs1482:
  %r1484 = load ptr, ptr @b_classes
  %r1485 = load ptr, ptr %b_name
  %r1486 = call ptr @rt(i32 35, ptr %r1484, ptr %r1485, ptr null, ptr null, ptr null, ptr null)
  %r1487 = call ptr @rt(i32 50, ptr %r1486, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1487, ptr %b_short_1482
  br label %end1482
end1482:
  %r1488 = load ptr, ptr %b_short_1482
  %r1490 = call ptr @rt(i32 73, ptr @s1489, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1491 = load ptr, ptr %b_name
  %r1492 = call ptr @rt(i32 3, ptr %r1490, ptr %r1491, ptr null, ptr null, ptr null, ptr null)
  %r1493 = call ptr @f_check(ptr %r1488, ptr %r1492)
  %r1495 = load ptr, ptr @br_error
  %r1496 = icmp ne ptr %r1495, null
  br i1 %r1496, label %error, label %ok1494
ok1494:
  br label %done1465
no1465:
  br label %done1465
done1465:
  %r1498 = load ptr, ptr %b_keyword
  %r1499 = call ptr @rt(i32 73, ptr @s1467, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1500 = call ptr @rt(i32 8, ptr %r1498, ptr %r1499, ptr null, ptr null, ptr null, ptr null)
  %r1501 = call i1 @truth(ptr %r1500)
  br i1 %r1501, label %yes1497, label %no1497
yes1497:
  %r1502 = load ptr, ptr %b_parent
  %r1503 = load ptr, ptr %b_name
  store ptr %r1503, ptr %b_parent
  %r1504 = load ptr, ptr @b_classes
  %r1505 = load ptr, ptr %b_name
  %r1506 = call ptr @rt(i32 31, ptr %r1504, ptr %r1505, ptr null, ptr null, ptr null, ptr null)
  %r1507 = load ptr, ptr @b_current
  %r1508 = call ptr @rt(i32 56, ptr %r1504, ptr %r1505, ptr %r1507, ptr null, ptr null, ptr null)
  %r1509 = load ptr, ptr @b_functions
  %r1510 = load ptr, ptr %b_name
  %r1511 = call ptr @rt(i32 31, ptr %r1509, ptr %r1510, ptr null, ptr null, ptr null, ptr null)
  %r1512 = call ptr @f_Signature()
  %r1514 = load ptr, ptr @br_error
  %r1515 = icmp ne ptr %r1514, null
  br i1 %r1515, label %error, label %ok1513
ok1513:
  %r1516 = call ptr @rt(i32 56, ptr %r1509, ptr %r1510, ptr %r1512, ptr null, ptr null, ptr null)
  br label %done1497
no1497:
  br label %done1497
done1497:
  %r1518 = load ptr, ptr %b_keyword
  %r1519 = call ptr @rt(i32 73, ptr @s1473, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1520 = call ptr @rt(i32 8, ptr %r1518, ptr %r1519, ptr null, ptr null, ptr null, ptr null)
  %r1521 = call i1 @truth(ptr %r1520)
  br i1 %r1521, label %yes1517, label %no1517
yes1517:
  %r1522 = load ptr, ptr %b_parent
  %r1523 = load ptr, ptr %b_name
  store ptr %r1523, ptr %b_parent
  %r1524 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1524, ptr %b_variants
  %r1525 = load ptr, ptr @b_enums
  %r1526 = load ptr, ptr %b_name
  %r1527 = call ptr @rt(i32 31, ptr %r1525, ptr %r1526, ptr null, ptr null, ptr null, ptr null)
  %r1528 = load ptr, ptr %b_variants
  %r1529 = call ptr @rt(i32 56, ptr %r1525, ptr %r1526, ptr %r1528, ptr null, ptr null, ptr null)
  br label %done1517
no1517:
  br label %done1517
done1517:
  %r1531 = load ptr, ptr %b_keyword
  %r1533 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1534 = call ptr @rt(i32 8, ptr %r1531, ptr %r1533, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1534, ptr %b_short_1535
  %r1536 = call i1 @truth(ptr %r1534)
  br i1 %r1536, label %end1535, label %rhs1535
rhs1535:
  %r1537 = load ptr, ptr %b_keyword
  %r1539 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1540 = call ptr @rt(i32 8, ptr %r1537, ptr %r1539, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1540, ptr %b_short_1535
  br label %end1535
end1535:
  %r1541 = load ptr, ptr %b_short_1535
  %r1542 = call i1 @truth(ptr %r1541)
  br i1 %r1542, label %yes1530, label %no1530
yes1530:
  %r1543 = load ptr, ptr @b_functions
  %r1544 = load ptr, ptr %b_name
  %r1545 = call ptr @rt(i32 35, ptr %r1543, ptr %r1544, ptr null, ptr null, ptr null, ptr null)
  %r1546 = call ptr @rt(i32 50, ptr %r1545, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1546, ptr %b_short_1547
  %r1548 = call i1 @truth(ptr %r1546)
  br i1 %r1548, label %rhs1547, label %end1547
rhs1547:
  %r1549 = load ptr, ptr @b_builtins
  %r1550 = load ptr, ptr %b_name
  %r1551 = call ptr @rt(i32 35, ptr %r1549, ptr %r1550, ptr null, ptr null, ptr null, ptr null)
  %r1552 = call ptr @rt(i32 50, ptr %r1551, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1552, ptr %b_short_1547
  br label %end1547
end1547:
  %r1553 = load ptr, ptr %b_short_1547
  %r1555 = call ptr @rt(i32 73, ptr @s1554, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1556 = load ptr, ptr %b_name
  %r1557 = call ptr @rt(i32 3, ptr %r1555, ptr %r1556, ptr null, ptr null, ptr null, ptr null)
  %r1558 = call ptr @f_check(ptr %r1553, ptr %r1557)
  %r1560 = load ptr, ptr @br_error
  %r1561 = icmp ne ptr %r1560, null
  br i1 %r1561, label %error, label %ok1559
ok1559:
  %r1562 = load ptr, ptr @b_functions
  %r1563 = load ptr, ptr %b_name
  %r1564 = call ptr @rt(i32 31, ptr %r1562, ptr %r1563, ptr null, ptr null, ptr null, ptr null)
  %r1565 = call ptr @f_signature()
  %r1567 = load ptr, ptr @br_error
  %r1568 = icmp ne ptr %r1567, null
  br i1 %r1568, label %error, label %ok1566
ok1566:
  %r1569 = call ptr @rt(i32 56, ptr %r1562, ptr %r1563, ptr %r1565, ptr null, ptr null, ptr null)
  br label %done1530
no1530:
  br label %done1530
done1530:
  %r1571 = load ptr, ptr %b_keyword
  %r1573 = call ptr @rt(i32 73, ptr @s1572, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1574 = call ptr @rt(i32 8, ptr %r1571, ptr %r1573, ptr null, ptr null, ptr null, ptr null)
  %r1575 = call i1 @truth(ptr %r1574)
  br i1 %r1575, label %yes1570, label %no1570
yes1570:
  %r1576 = call ptr @f_signature()
  %r1578 = load ptr, ptr @br_error
  %r1579 = icmp ne ptr %r1578, null
  br i1 %r1579, label %error, label %ok1577
ok1577:
  store ptr %r1576, ptr %b_sig
  %r1581 = load ptr, ptr %b_name
  %r1583 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1584 = call ptr @rt(i32 8, ptr %r1581, ptr %r1583, ptr null, ptr null, ptr null, ptr null)
  %r1585 = call i1 @truth(ptr %r1584)
  br i1 %r1585, label %yes1580, label %no1580
yes1580:
  %r1586 = load ptr, ptr %b_sig
  %r1587 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1588 = call ptr @rt(i32 31, ptr %r1586, ptr %r1587, ptr null, ptr null, ptr null, ptr null)
  %r1590 = call ptr @rt(i32 73, ptr @s1589, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1591 = call ptr @rt(i32 55, ptr %r1588, ptr %r1590, ptr null, ptr null, ptr null, ptr null)
  %r1592 = load ptr, ptr %b_sig
  %r1593 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1594 = call ptr @rt(i32 31, ptr %r1592, ptr %r1593, ptr null, ptr null, ptr null, ptr null)
  %r1595 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1596 = call ptr @rt(i32 55, ptr %r1594, ptr %r1595, ptr null, ptr null, ptr null, ptr null)
  br label %done1580
no1580:
  br label %done1580
done1580:
  %r1598 = load ptr, ptr %b_name
  %r1600 = call ptr @rt(i32 73, ptr @s1599, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1601 = call ptr @rt(i32 8, ptr %r1598, ptr %r1600, ptr null, ptr null, ptr null, ptr null)
  %r1602 = call i1 @truth(ptr %r1601)
  br i1 %r1602, label %yes1597, label %no1597
yes1597:
  %r1603 = load ptr, ptr @b_physics
  %r1604 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1604, ptr @b_physics
  %r1606 = load ptr, ptr @b_target
  %r1607 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1608 = call ptr @rt(i32 8, ptr %r1606, ptr %r1607, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1608, ptr %b_short_1609
  %r1610 = call i1 @truth(ptr %r1608)
  br i1 %r1610, label %rhs1609, label %end1609
rhs1609:
  %r1611 = load ptr, ptr %b_sig
  %r1612 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1613 = call ptr @rt(i32 31, ptr %r1611, ptr %r1612, ptr null, ptr null, ptr null, ptr null)
  %r1614 = call ptr @rt(i32 44, ptr %r1613, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1615 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1616 = call double @br_float(ptr %r1614)
  %r1617 = call double @br_float(ptr %r1615)
  %r1618 = fcmp oeq double %r1616, %r1617
  %r1619 = call ptr @br_bool(i1 %r1618)
  store ptr %r1619, ptr %b_short_1609
  br label %end1609
end1609:
  %r1620 = load ptr, ptr %b_short_1609
  %r1621 = call i1 @truth(ptr %r1620)
  br i1 %r1621, label %yes1605, label %no1605
yes1605:
  %r1622 = load ptr, ptr %b_sig
  %r1623 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1624 = call ptr @rt(i32 31, ptr %r1622, ptr %r1623, ptr null, ptr null, ptr null, ptr null)
  %r1626 = call ptr @rt(i32 73, ptr @s1625, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1627 = call ptr @rt(i32 55, ptr %r1624, ptr %r1626, ptr null, ptr null, ptr null, ptr null)
  %r1628 = load ptr, ptr %b_sig
  %r1629 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1630 = call ptr @rt(i32 31, ptr %r1628, ptr %r1629, ptr null, ptr null, ptr null, ptr null)
  %r1631 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1632 = call ptr @rt(i32 55, ptr %r1630, ptr %r1631, ptr null, ptr null, ptr null, ptr null)
  br label %done1605
no1605:
  br label %done1605
done1605:
  br label %done1597
no1597:
  br label %done1597
done1597:
  %r1634 = load ptr, ptr @b_events
  %r1635 = load ptr, ptr %b_name
  %r1636 = call ptr @rt(i32 35, ptr %r1634, ptr %r1635, ptr null, ptr null, ptr null, ptr null)
  %r1637 = call ptr @rt(i32 50, ptr %r1636, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1638 = call i1 @truth(ptr %r1637)
  br i1 %r1638, label %yes1633, label %no1633
yes1633:
  %r1639 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1639, ptr %b_listeners
  %r1640 = load ptr, ptr @b_events
  %r1641 = load ptr, ptr %b_name
  %r1642 = call ptr @rt(i32 31, ptr %r1640, ptr %r1641, ptr null, ptr null, ptr null, ptr null)
  %r1643 = load ptr, ptr %b_listeners
  %r1644 = call ptr @rt(i32 56, ptr %r1640, ptr %r1641, ptr %r1643, ptr null, ptr null, ptr null)
  br label %done1633
no1633:
  br label %done1633
done1633:
  %r1646 = call ptr @rt(i32 73, ptr @s1645, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1647 = load ptr, ptr %b_name
  %r1648 = call ptr @rt(i32 3, ptr %r1646, ptr %r1647, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1648, ptr %b_entry
  %r1650 = load ptr, ptr @b_events
  %r1651 = load ptr, ptr %b_name
  %r1652 = call ptr @rt(i32 31, ptr %r1650, ptr %r1651, ptr null, ptr null, ptr null, ptr null)
  %r1653 = call ptr @rt(i32 44, ptr %r1652, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1654 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1655 = call double @br_float(ptr %r1653)
  %r1656 = call double @br_float(ptr %r1654)
  %r1657 = fcmp ogt double %r1655, %r1656
  %r1658 = call ptr @br_bool(i1 %r1657)
  %r1659 = call i1 @truth(ptr %r1658)
  br i1 %r1659, label %yes1649, label %no1649
yes1649:
  %r1660 = load ptr, ptr %b_entry
  %r1661 = load ptr, ptr %b_entry
  %r1662 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1663 = call ptr @rt(i32 3, ptr %r1661, ptr %r1662, ptr null, ptr null, ptr null, ptr null)
  %r1664 = load ptr, ptr @b_events
  %r1665 = load ptr, ptr %b_name
  %r1666 = call ptr @rt(i32 31, ptr %r1664, ptr %r1665, ptr null, ptr null, ptr null, ptr null)
  %r1667 = call ptr @rt(i32 44, ptr %r1666, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1668 = call ptr @rt(i32 71, ptr %r1667, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1669 = call ptr @rt(i32 3, ptr %r1663, ptr %r1668, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1669, ptr %b_entry
  br label %done1649
no1649:
  br label %done1649
done1649:
  %r1670 = load ptr, ptr @b_events
  %r1671 = load ptr, ptr %b_name
  %r1672 = call ptr @rt(i32 31, ptr %r1670, ptr %r1671, ptr null, ptr null, ptr null, ptr null)
  %r1673 = load ptr, ptr %b_entry
  %r1674 = call ptr @rt(i32 55, ptr %r1672, ptr %r1673, ptr null, ptr null, ptr null, ptr null)
  %r1675 = load ptr, ptr @b_functions
  %r1676 = load ptr, ptr %b_entry
  %r1677 = call ptr @rt(i32 31, ptr %r1675, ptr %r1676, ptr null, ptr null, ptr null, ptr null)
  %r1678 = load ptr, ptr %b_sig
  %r1679 = call ptr @rt(i32 56, ptr %r1675, ptr %r1676, ptr %r1678, ptr null, ptr null, ptr null)
  br label %done1570
no1570:
  br label %done1570
done1570:
  %r1680 = load ptr, ptr %b_keyword
  %r1682 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1683 = call ptr @rt(i32 8, ptr %r1680, ptr %r1682, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1683, ptr %b_short_1684
  %r1685 = call i1 @truth(ptr %r1683)
  br i1 %r1685, label %end1684, label %rhs1684
rhs1684:
  %r1686 = load ptr, ptr %b_keyword
  %r1687 = call ptr @rt(i32 73, ptr @s1467, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1688 = call ptr @rt(i32 8, ptr %r1686, ptr %r1687, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1688, ptr %b_short_1684
  br label %end1684
end1684:
  %r1689 = load ptr, ptr %b_short_1684
  store ptr %r1689, ptr %b_short_1690
  %r1691 = call i1 @truth(ptr %r1689)
  br i1 %r1691, label %end1690, label %rhs1690
rhs1690:
  %r1692 = load ptr, ptr %b_keyword
  %r1693 = call ptr @rt(i32 73, ptr @s1473, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1694 = call ptr @rt(i32 8, ptr %r1692, ptr %r1693, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1694, ptr %b_short_1690
  br label %end1690
end1690:
  %r1695 = load ptr, ptr %b_short_1690
  store ptr %r1695, ptr %b_short_1696
  %r1697 = call i1 @truth(ptr %r1695)
  br i1 %r1697, label %end1696, label %rhs1696
rhs1696:
  %r1698 = load ptr, ptr %b_keyword
  %r1699 = call ptr @rt(i32 73, ptr @s1572, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1700 = call ptr @rt(i32 8, ptr %r1698, ptr %r1699, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1700, ptr %b_short_1696
  br label %end1696
end1696:
  %r1701 = load ptr, ptr %b_short_1696
  store ptr %r1701, ptr %b_short_1702
  %r1703 = call i1 @truth(ptr %r1701)
  br i1 %r1703, label %end1702, label %rhs1702
rhs1702:
  %r1704 = load ptr, ptr %b_keyword
  %r1705 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1706 = call ptr @rt(i32 8, ptr %r1704, ptr %r1705, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1706, ptr %b_short_1702
  br label %end1702
end1702:
  %r1707 = load ptr, ptr %b_short_1702
  store ptr %r1707, ptr %b_short_1708
  %r1709 = call i1 @truth(ptr %r1707)
  br i1 %r1709, label %end1708, label %rhs1708
rhs1708:
  %r1710 = load ptr, ptr %b_keyword
  %r1711 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1712 = call ptr @rt(i32 8, ptr %r1710, ptr %r1711, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1712, ptr %b_short_1708
  br label %end1708
end1708:
  %r1713 = load ptr, ptr %b_short_1708
  %r1715 = call ptr @rt(i32 73, ptr @s1714, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1716 = call ptr @f_check(ptr %r1713, ptr %r1715)
  %r1718 = load ptr, ptr @br_error
  %r1719 = icmp ne ptr %r1718, null
  br i1 %r1719, label %error, label %ok1717
ok1717:
  br label %done1439
no1439:
  %r1721 = call ptr @f_depth()
  %r1723 = load ptr, ptr @br_error
  %r1724 = icmp ne ptr %r1723, null
  br i1 %r1724, label %error, label %ok1722
ok1722:
  %r1725 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1726 = call double @br_float(ptr %r1721)
  %r1727 = call double @br_float(ptr %r1725)
  %r1728 = fcmp oeq double %r1726, %r1727
  %r1729 = call ptr @br_bool(i1 %r1728)
  store ptr %r1729, ptr %b_short_1730
  %r1731 = call i1 @truth(ptr %r1729)
  br i1 %r1731, label %rhs1730, label %end1730
rhs1730:
  %r1732 = load ptr, ptr %b_parent
  %r1733 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1734 = call ptr @rt(i32 0, ptr %r1732, ptr %r1733, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1734, ptr %b_short_1730
  br label %end1730
end1730:
  %r1735 = load ptr, ptr %b_short_1730
  %r1736 = call i1 @truth(ptr %r1735)
  br i1 %r1736, label %yes1720, label %no1720
yes1720:
  %r1738 = load ptr, ptr @b_enums
  %r1739 = load ptr, ptr %b_parent
  %r1740 = call ptr @rt(i32 35, ptr %r1738, ptr %r1739, ptr null, ptr null, ptr null, ptr null)
  %r1741 = call i1 @truth(ptr %r1740)
  br i1 %r1741, label %yes1737, label %no1737
yes1737:
  %r1742 = call ptr @f_ident()
  %r1744 = load ptr, ptr @br_error
  %r1745 = icmp ne ptr %r1744, null
  br i1 %r1745, label %error, label %ok1743
ok1743:
  store ptr %r1742, ptr %b_variant
  %r1746 = load ptr, ptr @b_functions
  %r1747 = load ptr, ptr %b_parent
  %r1748 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1749 = call ptr @rt(i32 3, ptr %r1747, ptr %r1748, ptr null, ptr null, ptr null, ptr null)
  %r1750 = load ptr, ptr %b_variant
  %r1751 = call ptr @rt(i32 3, ptr %r1749, ptr %r1750, ptr null, ptr null, ptr null, ptr null)
  %r1752 = call ptr @rt(i32 35, ptr %r1746, ptr %r1751, ptr null, ptr null, ptr null, ptr null)
  %r1753 = call ptr @rt(i32 50, ptr %r1752, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1755 = call ptr @rt(i32 73, ptr @s1754, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1756 = call ptr @f_check(ptr %r1753, ptr %r1755)
  %r1758 = load ptr, ptr @br_error
  %r1759 = icmp ne ptr %r1758, null
  br i1 %r1759, label %error, label %ok1757
ok1757:
  %r1760 = load ptr, ptr @b_enums
  %r1761 = load ptr, ptr %b_parent
  %r1762 = call ptr @rt(i32 31, ptr %r1760, ptr %r1761, ptr null, ptr null, ptr null, ptr null)
  %r1763 = load ptr, ptr %b_variant
  %r1764 = call ptr @rt(i32 55, ptr %r1762, ptr %r1763, ptr null, ptr null, ptr null, ptr null)
  %r1765 = load ptr, ptr @b_functions
  %r1766 = load ptr, ptr %b_parent
  %r1767 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1768 = call ptr @rt(i32 3, ptr %r1766, ptr %r1767, ptr null, ptr null, ptr null, ptr null)
  %r1769 = load ptr, ptr %b_variant
  %r1770 = call ptr @rt(i32 3, ptr %r1768, ptr %r1769, ptr null, ptr null, ptr null, ptr null)
  %r1771 = call ptr @rt(i32 31, ptr %r1765, ptr %r1770, ptr null, ptr null, ptr null, ptr null)
  %r1772 = call ptr @f_signature()
  %r1774 = load ptr, ptr @br_error
  %r1775 = icmp ne ptr %r1774, null
  br i1 %r1775, label %error, label %ok1773
ok1773:
  %r1776 = call ptr @rt(i32 56, ptr %r1765, ptr %r1770, ptr %r1772, ptr null, ptr null, ptr null)
  br label %done1737
no1737:
  %r1777 = call ptr @f_peek()
  %r1779 = load ptr, ptr @br_error
  %r1780 = icmp ne ptr %r1779, null
  br i1 %r1780, label %error, label %ok1778
ok1778:
  store ptr %r1777, ptr %b_keyword2
  %r1782 = load ptr, ptr %b_keyword2
  %r1783 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1784 = call ptr @rt(i32 8, ptr %r1782, ptr %r1783, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1784, ptr %b_short_1785
  %r1786 = call i1 @truth(ptr %r1784)
  br i1 %r1786, label %end1785, label %rhs1785
rhs1785:
  %r1787 = load ptr, ptr %b_keyword2
  %r1788 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1789 = call ptr @rt(i32 8, ptr %r1787, ptr %r1788, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1789, ptr %b_short_1785
  br label %end1785
end1785:
  %r1790 = load ptr, ptr %b_short_1785
  store ptr %r1790, ptr %b_short_1791
  %r1792 = call i1 @truth(ptr %r1790)
  br i1 %r1792, label %end1791, label %rhs1791
rhs1791:
  %r1793 = load ptr, ptr %b_keyword2
  %r1795 = call ptr @rt(i32 73, ptr @s1794, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1796 = call ptr @rt(i32 8, ptr %r1793, ptr %r1795, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1796, ptr %b_short_1791
  br label %end1791
end1791:
  %r1797 = load ptr, ptr %b_short_1791
  %r1798 = call i1 @truth(ptr %r1797)
  br i1 %r1798, label %yes1781, label %no1781
yes1781:
  %r1799 = load ptr, ptr %b_parent
  store ptr %r1799, ptr %b_key
  %r1801 = load ptr, ptr %b_keyword2
  %r1802 = call ptr @rt(i32 73, ptr @s1794, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1803 = call ptr @rt(i32 0, ptr %r1801, ptr %r1802, ptr null, ptr null, ptr null, ptr null)
  %r1804 = call i1 @truth(ptr %r1803)
  br i1 %r1804, label %yes1800, label %no1800
yes1800:
  %r1805 = load ptr, ptr @b_at
  %r1806 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1807 = call double @br_float(ptr %r1805)
  %r1808 = call double @br_float(ptr %r1806)
  %r1809 = fadd double %r1807, %r1808
  %r1810 = call ptr @br_num(double %r1809)
  store ptr %r1810, ptr @b_at
  %r1811 = load ptr, ptr %b_key
  %r1812 = load ptr, ptr %b_parent
  %r1813 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1814 = call ptr @rt(i32 3, ptr %r1812, ptr %r1813, ptr null, ptr null, ptr null, ptr null)
  %r1815 = call ptr @f_ident()
  %r1817 = load ptr, ptr @br_error
  %r1818 = icmp ne ptr %r1817, null
  br i1 %r1818, label %error, label %ok1816
ok1816:
  %r1819 = call ptr @rt(i32 3, ptr %r1814, ptr %r1815, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1819, ptr %b_key
  br label %done1800
no1800:
  %r1820 = load ptr, ptr @b_at
  %r1821 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1822 = call double @br_float(ptr %r1820)
  %r1823 = call double @br_float(ptr %r1821)
  %r1824 = fadd double %r1822, %r1823
  %r1825 = call ptr @br_num(double %r1824)
  store ptr %r1825, ptr @b_at
  br label %done1800
done1800:
  %r1826 = call ptr @f_signature()
  %r1828 = load ptr, ptr @br_error
  %r1829 = icmp ne ptr %r1828, null
  br i1 %r1829, label %error, label %ok1827
ok1827:
  store ptr %r1826, ptr %b_method
  %r1830 = load ptr, ptr %b_method
  %r1831 = call ptr @rt(i32 73, ptr @s1041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1832 = call ptr @rt(i32 31, ptr %r1830, ptr %r1831, ptr null, ptr null, ptr null, ptr null)
  %r1833 = load ptr, ptr %b_parent
  %r1834 = call ptr @rt(i32 56, ptr %r1830, ptr %r1831, ptr %r1833, ptr null, ptr null, ptr null)
  %r1835 = load ptr, ptr @b_functions
  %r1836 = load ptr, ptr %b_key
  %r1837 = call ptr @rt(i32 31, ptr %r1835, ptr %r1836, ptr null, ptr null, ptr null, ptr null)
  %r1838 = load ptr, ptr %b_method
  %r1839 = call ptr @rt(i32 56, ptr %r1835, ptr %r1836, ptr %r1838, ptr null, ptr null, ptr null)
  %r1840 = load ptr, ptr @b_definitions
  %r1841 = load ptr, ptr %b_key
  %r1842 = call ptr @rt(i32 31, ptr %r1840, ptr %r1841, ptr null, ptr null, ptr null, ptr null)
  %r1843 = load ptr, ptr @b_current
  %r1844 = call ptr @rt(i32 56, ptr %r1840, ptr %r1841, ptr %r1843, ptr null, ptr null, ptr null)
  br label %done1781
no1781:
  %r1845 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1846 = call ptr @f_eat(ptr %r1845)
  %r1848 = load ptr, ptr @br_error
  %r1849 = icmp ne ptr %r1848, null
  br i1 %r1849, label %error, label %ok1847
ok1847:
  store ptr %r1846, ptr %b_skip
  %r1850 = load ptr, ptr %b_parent
  %r1851 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1852 = call ptr @rt(i32 3, ptr %r1850, ptr %r1851, ptr null, ptr null, ptr null, ptr null)
  %r1853 = call ptr @f_ident()
  %r1855 = load ptr, ptr @br_error
  %r1856 = icmp ne ptr %r1855, null
  br i1 %r1856, label %error, label %ok1854
ok1854:
  %r1857 = call ptr @rt(i32 3, ptr %r1852, ptr %r1853, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1857, ptr %b_field
  %r1858 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1859 = call ptr @f_need(ptr %r1858)
  %r1861 = load ptr, ptr @br_error
  %r1862 = icmp ne ptr %r1861, null
  br i1 %r1862, label %error, label %ok1860
ok1860:
  %r1863 = load ptr, ptr @b_fields
  %r1864 = load ptr, ptr %b_field
  %r1865 = call ptr @rt(i32 31, ptr %r1863, ptr %r1864, ptr null, ptr null, ptr null, ptr null)
  %r1866 = call ptr @f_typename()
  %r1868 = load ptr, ptr @br_error
  %r1869 = icmp ne ptr %r1868, null
  br i1 %r1869, label %error, label %ok1867
ok1867:
  %r1870 = call ptr @rt(i32 56, ptr %r1863, ptr %r1864, ptr %r1866, ptr null, ptr null, ptr null)
  %r1871 = load ptr, ptr @b_definitions
  %r1872 = load ptr, ptr %b_field
  %r1873 = call ptr @rt(i32 31, ptr %r1871, ptr %r1872, ptr null, ptr null, ptr null, ptr null)
  %r1874 = load ptr, ptr @b_current
  %r1875 = call ptr @rt(i32 56, ptr %r1871, ptr %r1872, ptr %r1874, ptr null, ptr null, ptr null)
  br label %done1781
done1781:
  br label %done1737
done1737:
  br label %done1720
no1720:
  br label %done1720
done1720:
  br label %done1439
done1439:
  %r1876 = call ptr @f_advance()
  %r1878 = load ptr, ptr @br_error
  %r1879 = icmp ne ptr %r1878, null
  br i1 %r1879, label %error, label %ok1877
ok1877:
  br label %test1430
exit1430:
  ret ptr null
error:
  ret ptr null
}
@s1881 = private unnamed_addr constant [2307 x i8] c"OP(BR_unequal, \22!=\22)\0AOP(BR_modulo, \22%\22)\0AOP(BR_multiply, \22*\22)\0AOP(BR_add, \22+\22)\0AOP(BR_subtract, \22-\22)\0AOP(BR_divide, \22/\22)\0AOP(BR_less, \22<\22)\0AOP(BR_le, \22<=\22)\0AOP(BR_equal, \22==\22)\0AOP(BR_greater, \22>\22)\0AOP(BR_ge, \22>=\22)\0AOP(BR_abs, \22abs\22)\0AOP(BR_absolute, \22absolute\22)\0AOP(BR_apply_force, \22apply_force\22)\0AOP(BR_args, \22args\22)\0AOP(BR_body, \22body\22)\0AOP(BR_body_x, \22body_x\22)\0AOP(BR_body_y, \22body_y\22)\0AOP(BR_bool, \22bool\22)\0AOP(BR_box, \22box\22)\0AOP(BR_byte_count, \22byte_count\22)\0AOP(BR_char_at, \22char_at\22)\0AOP(BR_clear, \22clear\22)\0AOP(BR_contains, \22contains\22)\0AOP(BR_decimal, \22decimal\22)\0AOP(BR_distance, \22distance\22)\0AOP(BR_ends_with, \22ends_with\22)\0AOP(BR_erase, \22erase\22)\0AOP(BR_exe_dir, \22exe_dir\22)\0AOP(BR_exit, \22exit\22)\0AOP(BR_fail, \22fail\22)\0AOP(BR_field, \22field\22)\0AOP(BR_file_exists, \22file_exists\22)\0AOP(BR_floor, \22floor\22)\0AOP(BR_get, \22get\22)\0AOP(BR_has, \22has\22)\0AOP(BR_held, \22held\22)\0AOP(BR_is_alpha, \22is_alpha\22)\0AOP(BR_is_digit, \22is_digit\22)\0AOP(BR_is_grounded, \22is_grounded\22)\0AOP(BR_join_text, \22join_text\22)\0AOP(BR_json_field, \22json_field\22)\0AOP(BR_keys, \22keys\22)\0AOP(BR_label, \22label\22)\0AOP(BR_length, \22length\22)\0AOP(BR_list, \22list\22)\0AOP(BR_listen, \22listen\22)\0AOP(BR_map, \22map\22)\0AOP(BR_neg, \22neg\22)\0AOP(BR_normalized, \22normalized\22)\0AOP(BR_not, \22not\22)\0AOP(BR_number, \22number\22)\0AOP(BR_platform, \22platform\22)\0AOP(BR_pop, \22pop\22)\0AOP(BR_print, \22print\22)\0AOP(BR_push, \22push\22)\0AOP(BR_put, \22put\22)\0AOP(BR_random, \22random\22)\0AOP(BR_read_file, \22read_file\22)\0AOP(BR_read_packet, \22read_packet\22)\0AOP(BR_remove, \22remove\22)\0AOP(BR_replace, \22replace\22)\0AOP(BR_run_command, \22run_command\22)\0AOP(BR_send_packet, \22send_packet\22)\0AOP(BR_set_gravity, \22set_gravity\22)\0AOP(BR_set_velocity, \22set_velocity\22)\0AOP(BR_sin, \22sin\22)\0AOP(BR_slice, \22slice\22)\0AOP(BR_snapshot, \22snapshot\22)\0AOP(BR_split, \22split\22)\0AOP(BR_starts_with, \22starts_with\22)\0AOP(BR_str, \22str\22)\0AOP(BR_tag_is, \22tag_is\22)\0AOP(BR_text, \22text\22)\0AOP(BR_trim, \22trim\22)\0AOP(BR_variant, \22variant\22)\0AOP(BR_vec2, \22vec2\22)\0AOP(BR_vec3, \22vec3\22)\0AOP(BR_warn, \22warn\22)\0AOP(BR_write_file, \22write_file\22)\0AOP(BR_x, \22x\22)\0AOP(BR_y, \22y\22)\0AOP(BR_z, \22z\22)\0AOP(BR_temp_dir, \22temp_dir\22)\0AOP(BR_host, \22host_target\22)\0AOP(BR_time, \22seconds\22)\0AOP(BR_camera, \22set_camera_3d\22)\0AOP(BR_light, \22set_light_dir\22)\0AOP(BR_cube, \22draw_cube\22)\0AOP(BR_sphere, \22draw_sphere\22)\0AOP(BR_plane, \22draw_plane\22)\0AOP(BR_mesh, \22draw_mesh\22)\0AOP(BR_texture, \22load_texture\22)\0AOP(BR_sprite, \22draw_sprite\22)\0AOP(BR_drawtext, \22draw_text\22)\0AOP(BR_asset, \22asset_data\22)\0A\00"
@s1894 = private unnamed_addr constant [4 x i8] c"OP(\00"
define ptr @f_load_abi() {
  %index1880 = alloca i64
  %b_row = alloca ptr
  %b_key = alloca ptr
  %r1882 = call ptr @rt(i32 73, ptr @s1881, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1883 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1884 = call ptr @rt(i32 69, ptr %r1882, ptr %r1883, ptr null, ptr null, ptr null, ptr null)
  %r1885 = call ptr @rt(i32 68, ptr %r1884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1886 = call i64 @br_size(ptr %r1885)
  %r1887 = call ptr @br_items(ptr %r1885)
  store i64 0, ptr %index1880
  br label %test1880
test1880:
  %r1888 = load i64, ptr %index1880
  %r1889 = icmp ult i64 %r1888, %r1886
  br i1 %r1889, label %loop1880, label %exit1880
loop1880:
  %r1890 = getelementptr inbounds ptr, ptr %r1887, i64 %r1888
  %r1891 = load ptr, ptr %r1890
  store ptr %r1891, ptr %b_row
  %r1893 = load ptr, ptr %b_row
  %r1895 = call ptr @rt(i32 73, ptr @s1894, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1896 = call ptr @rt(i32 70, ptr %r1893, ptr %r1895, ptr null, ptr null, ptr null, ptr null)
  %r1897 = call i1 @truth(ptr %r1896)
  br i1 %r1897, label %yes1892, label %no1892
yes1892:
  %r1898 = load ptr, ptr %b_row
  %r1899 = load ptr, ptr @b_quote
  %r1900 = call ptr @rt(i32 69, ptr %r1898, ptr %r1899, ptr null, ptr null, ptr null, ptr null)
  %r1901 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1902 = call ptr @rt(i32 31, ptr %r1900, ptr %r1901, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1902, ptr %b_key
  %r1903 = load ptr, ptr @b_opcodes
  %r1904 = load ptr, ptr %b_key
  %r1905 = call ptr @rt(i32 31, ptr %r1903, ptr %r1904, ptr null, ptr null, ptr null, ptr null)
  %r1906 = load ptr, ptr @b_opcodes
  %r1907 = call ptr @rt(i32 44, ptr %r1906, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1908 = call ptr @rt(i32 71, ptr %r1907, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1909 = call ptr @rt(i32 56, ptr %r1903, ptr %r1904, ptr %r1908, ptr null, ptr null, ptr null)
  br label %done1892
no1892:
  br label %done1892
done1892:
  %r1910 = load i64, ptr %index1880
  %r1911 = add nuw i64 %r1910, 1
  store i64 %r1911, ptr %index1880
  br label %test1880
exit1880:
  ret ptr null
error:
  ret ptr null
}
@s1912 = private unnamed_addr constant [27 x i8] c"call double @br_float(ptr \00"
@s1934 = private unnamed_addr constant [9 x i8] c" double \00"
@s1939 = private unnamed_addr constant [3 x i8] c", \00"
@s1951 = private unnamed_addr constant [5 x i8] c"fcmp\00"
@s1954 = private unnamed_addr constant [12 x i8] c"br_bool(i1 \00"
@s1956 = private unnamed_addr constant [15 x i8] c"br_num(double \00"
@s1962 = private unnamed_addr constant [11 x i8] c"call ptr @\00"
define ptr @f_arithmetic(ptr %p0, ptr %p1, ptr %p2) {
  %b_op = alloca ptr
  %b_a = alloca ptr
  %b_b = alloca ptr
  %b_lhs = alloca ptr
  %b_rhs = alloca ptr
  %b_value = alloca ptr
  %b_box_op = alloca ptr
  store ptr %p0, ptr %b_op
  store ptr %p1, ptr %b_a
  store ptr %p2, ptr %b_b
  %r1913 = call ptr @rt(i32 73, ptr @s1912, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1914 = load ptr, ptr %b_a
  %r1915 = call ptr @rt(i32 3, ptr %r1913, ptr %r1914, ptr null, ptr null, ptr null, ptr null)
  %r1916 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1917 = call ptr @rt(i32 3, ptr %r1915, ptr %r1916, ptr null, ptr null, ptr null, ptr null)
  %r1918 = call ptr @f_ins(ptr %r1917)
  %r1920 = load ptr, ptr @br_error
  %r1921 = icmp ne ptr %r1920, null
  br i1 %r1921, label %error, label %ok1919
ok1919:
  store ptr %r1918, ptr %b_lhs
  %r1922 = call ptr @rt(i32 73, ptr @s1912, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1923 = load ptr, ptr %b_b
  %r1924 = call ptr @rt(i32 3, ptr %r1922, ptr %r1923, ptr null, ptr null, ptr null, ptr null)
  %r1925 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1926 = call ptr @rt(i32 3, ptr %r1924, ptr %r1925, ptr null, ptr null, ptr null, ptr null)
  %r1927 = call ptr @f_ins(ptr %r1926)
  %r1929 = load ptr, ptr @br_error
  %r1930 = icmp ne ptr %r1929, null
  br i1 %r1930, label %error, label %ok1928
ok1928:
  store ptr %r1927, ptr %b_rhs
  %r1931 = load ptr, ptr @b_numeric
  %r1932 = load ptr, ptr %b_op
  %r1933 = call ptr @rt(i32 31, ptr %r1931, ptr %r1932, ptr null, ptr null, ptr null, ptr null)
  %r1935 = call ptr @rt(i32 73, ptr @s1934, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1936 = call ptr @rt(i32 3, ptr %r1933, ptr %r1935, ptr null, ptr null, ptr null, ptr null)
  %r1937 = load ptr, ptr %b_lhs
  %r1938 = call ptr @rt(i32 3, ptr %r1936, ptr %r1937, ptr null, ptr null, ptr null, ptr null)
  %r1940 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1941 = call ptr @rt(i32 3, ptr %r1938, ptr %r1940, ptr null, ptr null, ptr null, ptr null)
  %r1942 = load ptr, ptr %b_rhs
  %r1943 = call ptr @rt(i32 3, ptr %r1941, ptr %r1942, ptr null, ptr null, ptr null, ptr null)
  %r1944 = call ptr @f_ins(ptr %r1943)
  %r1946 = load ptr, ptr @br_error
  %r1947 = icmp ne ptr %r1946, null
  br i1 %r1947, label %error, label %ok1945
ok1945:
  store ptr %r1944, ptr %b_value
  %r1948 = load ptr, ptr @b_numeric
  %r1949 = load ptr, ptr %b_op
  %r1950 = call ptr @rt(i32 31, ptr %r1948, ptr %r1949, ptr null, ptr null, ptr null, ptr null)
  %r1952 = call ptr @rt(i32 73, ptr @s1951, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1953 = call ptr @rt(i32 70, ptr %r1950, ptr %r1952, ptr null, ptr null, ptr null, ptr null)
  %r1955 = call ptr @rt(i32 73, ptr @s1954, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1957 = call ptr @rt(i32 73, ptr @s1956, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1958 = call ptr @f_choose(ptr %r1953, ptr %r1955, ptr %r1957)
  %r1960 = load ptr, ptr @br_error
  %r1961 = icmp ne ptr %r1960, null
  br i1 %r1961, label %error, label %ok1959
ok1959:
  store ptr %r1958, ptr %b_box_op
  %r1963 = call ptr @rt(i32 73, ptr @s1962, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1964 = load ptr, ptr %b_box_op
  %r1965 = call ptr @rt(i32 3, ptr %r1963, ptr %r1964, ptr null, ptr null, ptr null, ptr null)
  %r1966 = load ptr, ptr %b_value
  %r1967 = call ptr @rt(i32 3, ptr %r1965, ptr %r1966, ptr null, ptr null, ptr null, ptr null)
  %r1968 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1969 = call ptr @rt(i32 3, ptr %r1967, ptr %r1968, ptr null, ptr null, ptr null, ptr null)
  %r1970 = call ptr @f_ins(ptr %r1969)
  %r1972 = load ptr, ptr @br_error
  %r1973 = icmp ne ptr %r1972, null
  br i1 %r1973, label %error, label %ok1971
ok1971:
  ret ptr %r1970
after1974:
  ret ptr null
error:
  ret ptr null
}
@s1981 = private unnamed_addr constant [3 x i8] c"@s\00"
@s1990 = private unnamed_addr constant [4 x i8] c"\5C5C\00"
@s1994 = private unnamed_addr constant [4 x i8] c"\5C22\00"
@s1998 = private unnamed_addr constant [4 x i8] c"\5C0A\00"
@s2002 = private unnamed_addr constant [4 x i8] c"\5C0D\00"
@s2006 = private unnamed_addr constant [4 x i8] c"\5C09\00"
@s2011 = private unnamed_addr constant [35 x i8] c" = private unnamed_addr constant [\00"
@s2023 = private unnamed_addr constant [9 x i8] c" x i8] c\00"
@s2030 = private unnamed_addr constant [4 x i8] c"\5C00\00"
define ptr @f_constant(ptr %p0) {
  %b_s = alloca ptr
  %b_id = alloca ptr
  %b_bytes = alloca ptr
  store ptr %p0, ptr %b_s
  %r1976 = load ptr, ptr @b_constants
  %r1977 = load ptr, ptr %b_s
  %r1978 = call ptr @rt(i32 35, ptr %r1976, ptr %r1977, ptr null, ptr null, ptr null, ptr null)
  %r1979 = call ptr @rt(i32 50, ptr %r1978, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1980 = call i1 @truth(ptr %r1979)
  br i1 %r1980, label %yes1975, label %no1975
yes1975:
  %r1982 = call ptr @rt(i32 73, ptr @s1981, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1983 = call ptr @f_unique()
  %r1985 = load ptr, ptr @br_error
  %r1986 = icmp ne ptr %r1985, null
  br i1 %r1986, label %error, label %ok1984
ok1984:
  %r1987 = call ptr @rt(i32 3, ptr %r1982, ptr %r1983, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1987, ptr %b_id
  %r1988 = load ptr, ptr %b_s
  %r1989 = load ptr, ptr @b_slash
  %r1991 = call ptr @rt(i32 73, ptr @s1990, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1992 = call ptr @rt(i32 61, ptr %r1988, ptr %r1989, ptr %r1991, ptr null, ptr null, ptr null)
  %r1993 = load ptr, ptr @b_quote
  %r1995 = call ptr @rt(i32 73, ptr @s1994, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1996 = call ptr @rt(i32 61, ptr %r1992, ptr %r1993, ptr %r1995, ptr null, ptr null, ptr null)
  %r1997 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r1999 = call ptr @rt(i32 73, ptr @s1998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2000 = call ptr @rt(i32 61, ptr %r1996, ptr %r1997, ptr %r1999, ptr null, ptr null, ptr null)
  %r2001 = call ptr @rt(i32 73, ptr @s431, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2003 = call ptr @rt(i32 73, ptr @s2002, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2004 = call ptr @rt(i32 61, ptr %r2000, ptr %r2001, ptr %r2003, ptr null, ptr null, ptr null)
  %r2005 = call ptr @rt(i32 73, ptr @s436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2007 = call ptr @rt(i32 73, ptr @s2006, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2008 = call ptr @rt(i32 61, ptr %r2004, ptr %r2005, ptr %r2007, ptr null, ptr null, ptr null)
  store ptr %r2008, ptr %b_bytes
  %r2009 = load ptr, ptr @b_header
  %r2010 = load ptr, ptr %b_id
  %r2012 = call ptr @rt(i32 73, ptr @s2011, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2013 = call ptr @rt(i32 3, ptr %r2010, ptr %r2012, ptr null, ptr null, ptr null, ptr null)
  %r2014 = load ptr, ptr %b_s
  %r2015 = call ptr @rt(i32 20, ptr %r2014, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2016 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2017 = call double @br_float(ptr %r2015)
  %r2018 = call double @br_float(ptr %r2016)
  %r2019 = fadd double %r2017, %r2018
  %r2020 = call ptr @br_num(double %r2019)
  %r2021 = call ptr @rt(i32 71, ptr %r2020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2022 = call ptr @rt(i32 3, ptr %r2013, ptr %r2021, ptr null, ptr null, ptr null, ptr null)
  %r2024 = call ptr @rt(i32 73, ptr @s2023, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2025 = call ptr @rt(i32 3, ptr %r2022, ptr %r2024, ptr null, ptr null, ptr null, ptr null)
  %r2026 = load ptr, ptr @b_quote
  %r2027 = call ptr @rt(i32 3, ptr %r2025, ptr %r2026, ptr null, ptr null, ptr null, ptr null)
  %r2028 = load ptr, ptr %b_bytes
  %r2029 = call ptr @rt(i32 3, ptr %r2027, ptr %r2028, ptr null, ptr null, ptr null, ptr null)
  %r2031 = call ptr @rt(i32 73, ptr @s2030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2032 = call ptr @rt(i32 3, ptr %r2029, ptr %r2031, ptr null, ptr null, ptr null, ptr null)
  %r2033 = load ptr, ptr @b_quote
  %r2034 = call ptr @rt(i32 3, ptr %r2032, ptr %r2033, ptr null, ptr null, ptr null, ptr null)
  %r2035 = call ptr @rt(i32 55, ptr %r2009, ptr %r2034, ptr null, ptr null, ptr null, ptr null)
  %r2036 = load ptr, ptr @b_constants
  %r2037 = load ptr, ptr %b_s
  %r2038 = call ptr @rt(i32 31, ptr %r2036, ptr %r2037, ptr null, ptr null, ptr null, ptr null)
  %r2039 = load ptr, ptr %b_id
  %r2040 = call ptr @rt(i32 56, ptr %r2036, ptr %r2037, ptr %r2039, ptr null, ptr null, ptr null)
  br label %done1975
no1975:
  br label %done1975
done1975:
  %r2041 = load ptr, ptr @b_constants
  %r2042 = load ptr, ptr %b_s
  %r2043 = call ptr @rt(i32 31, ptr %r2041, ptr %r2042, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r2043
after2044:
  ret ptr null
error:
  ret ptr null
}
@s2045 = private unnamed_addr constant [3 x i8] c"%r\00"
@s2052 = private unnamed_addr constant [3 x i8] c"  \00"
@s2056 = private unnamed_addr constant [4 x i8] c" = \00"
define ptr @f_ins(ptr %p0) {
  %b_s = alloca ptr
  %b_name = alloca ptr
  store ptr %p0, ptr %b_s
  %r2046 = call ptr @rt(i32 73, ptr @s2045, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2047 = call ptr @f_unique()
  %r2049 = load ptr, ptr @br_error
  %r2050 = icmp ne ptr %r2049, null
  br i1 %r2050, label %error, label %ok2048
ok2048:
  %r2051 = call ptr @rt(i32 3, ptr %r2046, ptr %r2047, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2051, ptr %b_name
  %r2053 = call ptr @rt(i32 73, ptr @s2052, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2054 = load ptr, ptr %b_name
  %r2055 = call ptr @rt(i32 3, ptr %r2053, ptr %r2054, ptr null, ptr null, ptr null, ptr null)
  %r2057 = call ptr @rt(i32 73, ptr @s2056, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2058 = call ptr @rt(i32 3, ptr %r2055, ptr %r2057, ptr null, ptr null, ptr null, ptr null)
  %r2059 = load ptr, ptr %b_s
  %r2060 = call ptr @rt(i32 3, ptr %r2058, ptr %r2059, ptr null, ptr null, ptr null, ptr null)
  %r2061 = call ptr @f_emit(ptr %r2060)
  %r2063 = load ptr, ptr @br_error
  %r2064 = icmp ne ptr %r2063, null
  br i1 %r2064, label %error, label %ok2062
ok2062:
  %r2065 = load ptr, ptr %b_name
  ret ptr %r2065
after2066:
  ret ptr null
error:
  ret ptr null
}
@s2070 = private unnamed_addr constant [27 x i8] c"unknown runtime operation \00"
@s2078 = private unnamed_addr constant [5 x i8] c"i32 \00"
@s2086 = private unnamed_addr constant [2 x i8] c"6\00"
@s2093 = private unnamed_addr constant [5 x i8] c"null\00"
@s2110 = private unnamed_addr constant [7 x i8] c", ptr \00"
@s2124 = private unnamed_addr constant [14 x i8] c"call ptr @rt(\00"
define ptr @f_runtime(ptr %p0, ptr %p1) {
  %b_op = alloca ptr
  %b_params = alloca ptr
  %b_actual = alloca ptr
  %b_i = alloca ptr
  %b_index_2085 = alloca ptr
  %b_val = alloca ptr
  store ptr %p0, ptr %b_op
  store ptr %p1, ptr %b_params
  %r2067 = load ptr, ptr @b_opcodes
  %r2068 = load ptr, ptr %b_op
  %r2069 = call ptr @rt(i32 35, ptr %r2067, ptr %r2068, ptr null, ptr null, ptr null, ptr null)
  %r2071 = call ptr @rt(i32 73, ptr @s2070, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2072 = load ptr, ptr %b_op
  %r2073 = call ptr @rt(i32 3, ptr %r2071, ptr %r2072, ptr null, ptr null, ptr null, ptr null)
  %r2074 = call ptr @f_check(ptr %r2069, ptr %r2073)
  %r2076 = load ptr, ptr @br_error
  %r2077 = icmp ne ptr %r2076, null
  br i1 %r2077, label %error, label %ok2075
ok2075:
  %r2079 = call ptr @rt(i32 73, ptr @s2078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2080 = load ptr, ptr @b_opcodes
  %r2081 = load ptr, ptr %b_op
  %r2082 = call ptr @rt(i32 31, ptr %r2080, ptr %r2081, ptr null, ptr null, ptr null, ptr null)
  %r2083 = call ptr @rt(i32 3, ptr %r2079, ptr %r2082, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2083, ptr %b_actual
  %r2084 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2084, ptr %b_i
  %r2087 = call ptr @rt(i32 51, ptr @s2086, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2088 = call ptr @rt(i32 33, ptr %r2087, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2089 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2089, ptr %b_index_2085
  br label %test2085
test2085:
  %r2090 = load ptr, ptr %b_index_2085
  %r2091 = call ptr @rt(i32 6, ptr %r2090, ptr %r2088, ptr null, ptr null, ptr null, ptr null)
  %r2092 = call i1 @truth(ptr %r2091)
  br i1 %r2092, label %loop2085, label %exit2085
loop2085:
  %r2094 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2094, ptr %b_val
  %r2096 = load ptr, ptr %b_i
  %r2097 = load ptr, ptr %b_params
  %r2098 = call ptr @rt(i32 44, ptr %r2097, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2099 = call double @br_float(ptr %r2096)
  %r2100 = call double @br_float(ptr %r2098)
  %r2101 = fcmp olt double %r2099, %r2100
  %r2102 = call ptr @br_bool(i1 %r2101)
  %r2103 = call i1 @truth(ptr %r2102)
  br i1 %r2103, label %yes2095, label %no2095
yes2095:
  %r2104 = load ptr, ptr %b_val
  %r2105 = load ptr, ptr %b_params
  %r2106 = load ptr, ptr %b_i
  %r2107 = call ptr @rt(i32 31, ptr %r2105, ptr %r2106, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2107, ptr %b_val
  br label %done2095
no2095:
  br label %done2095
done2095:
  %r2108 = load ptr, ptr %b_actual
  %r2109 = load ptr, ptr %b_actual
  %r2111 = call ptr @rt(i32 73, ptr @s2110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2112 = call ptr @rt(i32 3, ptr %r2109, ptr %r2111, ptr null, ptr null, ptr null, ptr null)
  %r2113 = load ptr, ptr %b_val
  %r2114 = call ptr @rt(i32 3, ptr %r2112, ptr %r2113, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2114, ptr %b_actual
  %r2115 = load ptr, ptr %b_i
  %r2116 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2117 = call double @br_float(ptr %r2115)
  %r2118 = call double @br_float(ptr %r2116)
  %r2119 = fadd double %r2117, %r2118
  %r2120 = call ptr @br_num(double %r2119)
  store ptr %r2120, ptr %b_i
  %r2121 = load ptr, ptr %b_index_2085
  %r2122 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2123 = call ptr @rt(i32 3, ptr %r2121, ptr %r2122, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2123, ptr %b_index_2085
  br label %test2085
exit2085:
  %r2125 = call ptr @rt(i32 73, ptr @s2124, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2126 = load ptr, ptr %b_actual
  %r2127 = call ptr @rt(i32 3, ptr %r2125, ptr %r2126, ptr null, ptr null, ptr null, ptr null)
  %r2128 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2129 = call ptr @rt(i32 3, ptr %r2127, ptr %r2128, ptr null, ptr null, ptr null, ptr null)
  %r2130 = call ptr @f_ins(ptr %r2129)
  %r2132 = load ptr, ptr @br_error
  %r2133 = icmp ne ptr %r2132, null
  br i1 %r2133, label %error, label %ok2131
ok2131:
  ret ptr %r2130
after2134:
  ret ptr null
error:
  ret ptr null
}
@s2166 = private unnamed_addr constant [7 x i8] c"\5Cu003c\00"
@s2176 = private unnamed_addr constant [6 x i8] c"unity\00"
@s2190 = private unnamed_addr constant [3 x i8] c".0\00"
define ptr @f_literal(ptr %p0, ptr %p1) {
  %b_s = alloca ptr
  %b_ty = alloca ptr
  %b_result = alloca ptr
  %b_short_2173 = alloca ptr
  %b_short_2180 = alloca ptr
  store ptr %p0, ptr %b_s
  store ptr %p1, ptr %b_ty
  %r2135 = load ptr, ptr %b_s
  store ptr %r2135, ptr %b_result
  %r2137 = load ptr, ptr @b_target
  %r2138 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2139 = call ptr @rt(i32 8, ptr %r2137, ptr %r2138, ptr null, ptr null, ptr null, ptr null)
  %r2140 = call i1 @truth(ptr %r2139)
  br i1 %r2140, label %yes2136, label %no2136
yes2136:
  %r2141 = load ptr, ptr %b_result
  %r2142 = load ptr, ptr %b_ty
  %r2143 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2144 = load ptr, ptr %b_s
  %r2145 = call ptr @f_constant(ptr %r2144)
  %r2147 = load ptr, ptr @br_error
  %r2148 = icmp ne ptr %r2147, null
  br i1 %r2148, label %error, label %ok2146
ok2146:
  %r2149 = call ptr @rt(i32 55, ptr %r2143, ptr %r2145, ptr %r2145, ptr null, ptr null, ptr null)
  %r2150 = call ptr @f_runtime(ptr %r2142, ptr %r2143)
  %r2152 = load ptr, ptr @br_error
  %r2153 = icmp ne ptr %r2152, null
  br i1 %r2153, label %error, label %ok2151
ok2151:
  store ptr %r2150, ptr %b_result
  br label %done2136
no2136:
  %r2155 = load ptr, ptr %b_ty
  %r2156 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2157 = call ptr @rt(i32 8, ptr %r2155, ptr %r2156, ptr null, ptr null, ptr null, ptr null)
  %r2158 = call i1 @truth(ptr %r2157)
  br i1 %r2158, label %yes2154, label %no2154
yes2154:
  %r2159 = load ptr, ptr %b_result
  %r2160 = load ptr, ptr %b_s
  %r2161 = call ptr @f_quoted(ptr %r2160)
  %r2163 = load ptr, ptr @br_error
  %r2164 = icmp ne ptr %r2163, null
  br i1 %r2164, label %error, label %ok2162
ok2162:
  %r2165 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2167 = call ptr @rt(i32 73, ptr @s2166, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2168 = call ptr @rt(i32 61, ptr %r2161, ptr %r2165, ptr %r2167, ptr null, ptr null, ptr null)
  store ptr %r2168, ptr %b_result
  br label %done2154
no2154:
  br label %done2154
done2154:
  %r2170 = load ptr, ptr %b_ty
  %r2171 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2172 = call ptr @rt(i32 8, ptr %r2170, ptr %r2171, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2172, ptr %b_short_2173
  %r2174 = call i1 @truth(ptr %r2172)
  br i1 %r2174, label %rhs2173, label %end2173
rhs2173:
  %r2175 = load ptr, ptr @b_target
  %r2177 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2178 = call ptr @rt(i32 8, ptr %r2175, ptr %r2177, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2178, ptr %b_short_2173
  br label %end2173
end2173:
  %r2179 = load ptr, ptr %b_short_2173
  store ptr %r2179, ptr %b_short_2180
  %r2181 = call i1 @truth(ptr %r2179)
  br i1 %r2181, label %rhs2180, label %end2180
rhs2180:
  %r2182 = load ptr, ptr %b_s
  %r2183 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2184 = call ptr @rt(i32 23, ptr %r2182, ptr %r2183, ptr null, ptr null, ptr null, ptr null)
  %r2185 = call ptr @rt(i32 50, ptr %r2184, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2185, ptr %b_short_2180
  br label %end2180
end2180:
  %r2186 = load ptr, ptr %b_short_2180
  %r2187 = call i1 @truth(ptr %r2186)
  br i1 %r2187, label %yes2169, label %no2169
yes2169:
  %r2188 = load ptr, ptr %b_result
  %r2189 = load ptr, ptr %b_s
  %r2191 = call ptr @rt(i32 73, ptr @s2190, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2192 = call ptr @rt(i32 3, ptr %r2189, ptr %r2191, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2192, ptr %b_result
  br label %done2169
no2169:
  br label %done2169
done2169:
  br label %done2136
done2136:
  %r2193 = load ptr, ptr %b_result
  ret ptr %r2193
after2194:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_mark_block(ptr %p0) {
  %b_id = alloca ptr
  store ptr %p0, ptr %b_id
  %r2195 = load ptr, ptr %b_id
  %r2196 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2197 = call ptr @rt(i32 3, ptr %r2195, ptr %r2196, ptr null, ptr null, ptr null, ptr null)
  %r2198 = call ptr @f_emit(ptr %r2197)
  %r2200 = load ptr, ptr @br_error
  %r2201 = icmp ne ptr %r2200, null
  br i1 %r2201, label %error, label %ok2199
ok2199:
  ret ptr null
error:
  ret ptr null
}
@s2202 = private unnamed_addr constant [13 x i8] c"  br label %\00"
define ptr @f_jump(ptr %p0) {
  %b_id = alloca ptr
  store ptr %p0, ptr %b_id
  %r2203 = call ptr @rt(i32 73, ptr @s2202, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2204 = load ptr, ptr %b_id
  %r2205 = call ptr @rt(i32 3, ptr %r2203, ptr %r2204, ptr null, ptr null, ptr null, ptr null)
  %r2206 = call ptr @f_emit(ptr %r2205)
  %r2208 = load ptr, ptr @br_error
  %r2209 = icmp ne ptr %r2208, null
  br i1 %r2209, label %error, label %ok2207
ok2207:
  ret ptr null
error:
  ret ptr null
}
@s2210 = private unnamed_addr constant [20 x i8] c"call i1 @truth(ptr \00"
@s2220 = private unnamed_addr constant [9 x i8] c"  br i1 \00"
@s2224 = private unnamed_addr constant [10 x i8] c", label %\00"
define ptr @f_branch(ptr %p0, ptr %p1, ptr %p2) {
  %b_cond = alloca ptr
  %b_yes = alloca ptr
  %b_no = alloca ptr
  %b_bit = alloca ptr
  store ptr %p0, ptr %b_cond
  store ptr %p1, ptr %b_yes
  store ptr %p2, ptr %b_no
  %r2211 = call ptr @rt(i32 73, ptr @s2210, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2212 = load ptr, ptr %b_cond
  %r2213 = call ptr @rt(i32 3, ptr %r2211, ptr %r2212, ptr null, ptr null, ptr null, ptr null)
  %r2214 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2215 = call ptr @rt(i32 3, ptr %r2213, ptr %r2214, ptr null, ptr null, ptr null, ptr null)
  %r2216 = call ptr @f_ins(ptr %r2215)
  %r2218 = load ptr, ptr @br_error
  %r2219 = icmp ne ptr %r2218, null
  br i1 %r2219, label %error, label %ok2217
ok2217:
  store ptr %r2216, ptr %b_bit
  %r2221 = call ptr @rt(i32 73, ptr @s2220, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2222 = load ptr, ptr %b_bit
  %r2223 = call ptr @rt(i32 3, ptr %r2221, ptr %r2222, ptr null, ptr null, ptr null, ptr null)
  %r2225 = call ptr @rt(i32 73, ptr @s2224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2226 = call ptr @rt(i32 3, ptr %r2223, ptr %r2225, ptr null, ptr null, ptr null, ptr null)
  %r2227 = load ptr, ptr %b_yes
  %r2228 = call ptr @rt(i32 3, ptr %r2226, ptr %r2227, ptr null, ptr null, ptr null, ptr null)
  %r2229 = call ptr @rt(i32 73, ptr @s2224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2230 = call ptr @rt(i32 3, ptr %r2228, ptr %r2229, ptr null, ptr null, ptr null, ptr null)
  %r2231 = load ptr, ptr %b_no
  %r2232 = call ptr @rt(i32 3, ptr %r2230, ptr %r2231, ptr null, ptr null, ptr null, ptr null)
  %r2233 = call ptr @f_emit(ptr %r2232)
  %r2235 = load ptr, ptr @br_error
  %r2236 = icmp ne ptr %r2235, null
  br i1 %r2236, label %error, label %ok2234
ok2234:
  ret ptr null
error:
  ret ptr null
}
@s2237 = private unnamed_addr constant [3 x i8] c"ok\00"
@s2244 = private unnamed_addr constant [24 x i8] c"load ptr, ptr @br_error\00"
@s2250 = private unnamed_addr constant [13 x i8] c"icmp ne ptr \00"
@s2254 = private unnamed_addr constant [7 x i8] c", null\00"
define ptr @f_propagate() {
  %b_resume = alloca ptr
  %b_bad = alloca ptr
  %b_test = alloca ptr
  %r2238 = call ptr @rt(i32 73, ptr @s2237, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2239 = call ptr @f_unique()
  %r2241 = load ptr, ptr @br_error
  %r2242 = icmp ne ptr %r2241, null
  br i1 %r2242, label %error, label %ok2240
ok2240:
  %r2243 = call ptr @rt(i32 3, ptr %r2238, ptr %r2239, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2243, ptr %b_resume
  %r2245 = call ptr @rt(i32 73, ptr @s2244, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2246 = call ptr @f_ins(ptr %r2245)
  %r2248 = load ptr, ptr @br_error
  %r2249 = icmp ne ptr %r2248, null
  br i1 %r2249, label %error, label %ok2247
ok2247:
  store ptr %r2246, ptr %b_bad
  %r2251 = call ptr @rt(i32 73, ptr @s2250, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2252 = load ptr, ptr %b_bad
  %r2253 = call ptr @rt(i32 3, ptr %r2251, ptr %r2252, ptr null, ptr null, ptr null, ptr null)
  %r2255 = call ptr @rt(i32 73, ptr @s2254, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2256 = call ptr @rt(i32 3, ptr %r2253, ptr %r2255, ptr null, ptr null, ptr null, ptr null)
  %r2257 = call ptr @f_ins(ptr %r2256)
  %r2259 = load ptr, ptr @br_error
  %r2260 = icmp ne ptr %r2259, null
  br i1 %r2260, label %error, label %ok2258
ok2258:
  store ptr %r2257, ptr %b_test
  %r2261 = call ptr @rt(i32 73, ptr @s2220, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2262 = load ptr, ptr %b_test
  %r2263 = call ptr @rt(i32 3, ptr %r2261, ptr %r2262, ptr null, ptr null, ptr null, ptr null)
  %r2264 = call ptr @rt(i32 73, ptr @s2224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2265 = call ptr @rt(i32 3, ptr %r2263, ptr %r2264, ptr null, ptr null, ptr null, ptr null)
  %r2266 = load ptr, ptr @b_handler
  %r2267 = call ptr @rt(i32 3, ptr %r2265, ptr %r2266, ptr null, ptr null, ptr null, ptr null)
  %r2268 = call ptr @rt(i32 73, ptr @s2224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2269 = call ptr @rt(i32 3, ptr %r2267, ptr %r2268, ptr null, ptr null, ptr null, ptr null)
  %r2270 = load ptr, ptr %b_resume
  %r2271 = call ptr @rt(i32 3, ptr %r2269, ptr %r2270, ptr null, ptr null, ptr null, ptr null)
  %r2272 = call ptr @f_emit(ptr %r2271)
  %r2274 = load ptr, ptr @br_error
  %r2275 = icmp ne ptr %r2274, null
  br i1 %r2275, label %error, label %ok2273
ok2273:
  %r2276 = load ptr, ptr %b_resume
  %r2277 = call ptr @f_mark_block(ptr %r2276)
  %r2279 = load ptr, ptr @br_error
  %r2280 = icmp ne ptr %r2279, null
  br i1 %r2280, label %error, label %ok2278
ok2278:
  ret ptr null
error:
  ret ptr null
}
@s2281 = private unnamed_addr constant [4 x i8] c"%b_\00"
@s2300 = private unnamed_addr constant [14 x i8] c" = alloca ptr\00"
define ptr @f_local_slot(ptr %p0) {
  %b_name = alloca ptr
  %b_slot = alloca ptr
  store ptr %p0, ptr %b_name
  %r2282 = call ptr @rt(i32 73, ptr @s2281, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2283 = load ptr, ptr %b_name
  %r2284 = call ptr @rt(i32 3, ptr %r2282, ptr %r2283, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2284, ptr %b_slot
  %r2286 = load ptr, ptr @b_slots
  %r2287 = load ptr, ptr %b_slot
  %r2288 = call ptr @rt(i32 35, ptr %r2286, ptr %r2287, ptr null, ptr null, ptr null, ptr null)
  %r2289 = call ptr @rt(i32 50, ptr %r2288, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2290 = call i1 @truth(ptr %r2289)
  br i1 %r2290, label %yes2285, label %no2285
yes2285:
  %r2291 = load ptr, ptr @b_slots
  %r2292 = load ptr, ptr %b_slot
  %r2293 = call ptr @rt(i32 31, ptr %r2291, ptr %r2292, ptr null, ptr null, ptr null, ptr null)
  %r2294 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2295 = call ptr @rt(i32 56, ptr %r2291, ptr %r2292, ptr %r2294, ptr null, ptr null, ptr null)
  %r2296 = load ptr, ptr @b_prologue
  %r2297 = call ptr @rt(i32 73, ptr @s2052, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2298 = load ptr, ptr %b_slot
  %r2299 = call ptr @rt(i32 3, ptr %r2297, ptr %r2298, ptr null, ptr null, ptr null, ptr null)
  %r2301 = call ptr @rt(i32 73, ptr @s2300, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2302 = call ptr @rt(i32 3, ptr %r2299, ptr %r2301, ptr null, ptr null, ptr null, ptr null)
  %r2303 = call ptr @rt(i32 55, ptr %r2296, ptr %r2302, ptr null, ptr null, ptr null, ptr null)
  br label %done2285
no2285:
  br label %done2285
done2285:
  %r2304 = load ptr, ptr %b_slot
  ret ptr %r2304
after2305:
  ret ptr null
error:
  ret ptr null
}
@s2311 = private unnamed_addr constant [13 x i8] c"  store ptr \00"
define ptr @f_store(ptr %p0, ptr %p1) {
  %b_dest = alloca ptr
  %b_code = alloca ptr
  store ptr %p0, ptr %b_dest
  store ptr %p1, ptr %b_code
  %r2307 = load ptr, ptr @b_target
  %r2308 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2309 = call ptr @rt(i32 8, ptr %r2307, ptr %r2308, ptr null, ptr null, ptr null, ptr null)
  %r2310 = call i1 @truth(ptr %r2309)
  br i1 %r2310, label %yes2306, label %no2306
yes2306:
  %r2312 = call ptr @rt(i32 73, ptr @s2311, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2313 = load ptr, ptr %b_code
  %r2314 = call ptr @rt(i32 3, ptr %r2312, ptr %r2313, ptr null, ptr null, ptr null, ptr null)
  %r2315 = call ptr @rt(i32 73, ptr @s2110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2316 = call ptr @rt(i32 3, ptr %r2314, ptr %r2315, ptr null, ptr null, ptr null, ptr null)
  %r2317 = load ptr, ptr %b_dest
  %r2318 = call ptr @rt(i32 3, ptr %r2316, ptr %r2317, ptr null, ptr null, ptr null, ptr null)
  %r2319 = call ptr @f_emit(ptr %r2318)
  %r2321 = load ptr, ptr @br_error
  %r2322 = icmp ne ptr %r2321, null
  br i1 %r2322, label %error, label %ok2320
ok2320:
  br label %done2306
no2306:
  %r2323 = load ptr, ptr %b_dest
  %r2324 = call ptr @rt(i32 73, ptr @s2056, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2325 = call ptr @rt(i32 3, ptr %r2323, ptr %r2324, ptr null, ptr null, ptr null, ptr null)
  %r2326 = load ptr, ptr %b_code
  %r2327 = call ptr @rt(i32 3, ptr %r2325, ptr %r2326, ptr null, ptr null, ptr null, ptr null)
  %r2328 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2329 = call ptr @rt(i32 3, ptr %r2327, ptr %r2328, ptr null, ptr null, ptr null, ptr null)
  %r2330 = call ptr @f_emit(ptr %r2329)
  %r2332 = load ptr, ptr @br_error
  %r2333 = icmp ne ptr %r2332, null
  br i1 %r2333, label %error, label %ok2331
ok2331:
  br label %done2306
done2306:
  ret ptr null
error:
  ret ptr null
}
@s2341 = private unnamed_addr constant [15 x i8] c"load ptr, ptr \00"
define ptr @f_load(ptr %p0) {
  %b_slot = alloca ptr
  %b_result = alloca ptr
  store ptr %p0, ptr %b_slot
  %r2334 = load ptr, ptr %b_slot
  store ptr %r2334, ptr %b_result
  %r2336 = load ptr, ptr @b_target
  %r2337 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2338 = call ptr @rt(i32 8, ptr %r2336, ptr %r2337, ptr null, ptr null, ptr null, ptr null)
  %r2339 = call i1 @truth(ptr %r2338)
  br i1 %r2339, label %yes2335, label %no2335
yes2335:
  %r2340 = load ptr, ptr %b_result
  %r2342 = call ptr @rt(i32 73, ptr @s2341, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2343 = load ptr, ptr %b_slot
  %r2344 = call ptr @rt(i32 3, ptr %r2342, ptr %r2343, ptr null, ptr null, ptr null, ptr null)
  %r2345 = call ptr @f_ins(ptr %r2344)
  %r2347 = load ptr, ptr @br_error
  %r2348 = icmp ne ptr %r2347, null
  br i1 %r2348, label %error, label %ok2346
ok2346:
  store ptr %r2345, ptr %b_result
  br label %done2335
no2335:
  br label %done2335
done2335:
  %r2349 = load ptr, ptr %b_result
  ret ptr %r2349
after2350:
  ret ptr null
error:
  ret ptr null
}
@s2368 = private unnamed_addr constant [5 x i8] c"ptr \00"
define ptr @f_user_call(ptr %p0, ptr %p1) {
  %b_name = alloca ptr
  %b_params = alloca ptr
  %b_result = alloca ptr
  %b_actual = alloca ptr
  %index2358 = alloca i64
  %b_item = alloca ptr
  store ptr %p0, ptr %b_name
  store ptr %p1, ptr %b_params
  %r2351 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2351, ptr %b_result
  %r2353 = load ptr, ptr @b_target
  %r2354 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2355 = call ptr @rt(i32 8, ptr %r2353, ptr %r2354, ptr null, ptr null, ptr null, ptr null)
  %r2356 = call i1 @truth(ptr %r2355)
  br i1 %r2356, label %yes2352, label %no2352
yes2352:
  %r2357 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2357, ptr %b_actual
  %r2359 = load ptr, ptr %b_params
  %r2360 = call ptr @rt(i32 68, ptr %r2359, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2361 = call i64 @br_size(ptr %r2360)
  %r2362 = call ptr @br_items(ptr %r2360)
  store i64 0, ptr %index2358
  br label %test2358
test2358:
  %r2363 = load i64, ptr %index2358
  %r2364 = icmp ult i64 %r2363, %r2361
  br i1 %r2364, label %loop2358, label %exit2358
loop2358:
  %r2365 = getelementptr inbounds ptr, ptr %r2362, i64 %r2363
  %r2366 = load ptr, ptr %r2365
  store ptr %r2366, ptr %b_item
  %r2367 = load ptr, ptr %b_actual
  %r2369 = call ptr @rt(i32 73, ptr @s2368, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2370 = load ptr, ptr %b_item
  %r2371 = call ptr @rt(i32 3, ptr %r2369, ptr %r2370, ptr null, ptr null, ptr null, ptr null)
  %r2372 = call ptr @rt(i32 55, ptr %r2367, ptr %r2371, ptr null, ptr null, ptr null, ptr null)
  %r2373 = load i64, ptr %index2358
  %r2374 = add nuw i64 %r2373, 1
  store i64 %r2374, ptr %index2358
  br label %test2358
exit2358:
  %r2375 = load ptr, ptr %b_result
  %r2376 = call ptr @rt(i32 73, ptr @s1962, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2377 = load ptr, ptr %b_name
  %r2378 = call ptr @rt(i32 3, ptr %r2376, ptr %r2377, ptr null, ptr null, ptr null, ptr null)
  %r2379 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2380 = call ptr @rt(i32 3, ptr %r2378, ptr %r2379, ptr null, ptr null, ptr null, ptr null)
  %r2381 = load ptr, ptr %b_actual
  %r2382 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2383 = call ptr @rt(i32 40, ptr %r2381, ptr %r2382, ptr null, ptr null, ptr null, ptr null)
  %r2384 = call ptr @rt(i32 3, ptr %r2380, ptr %r2383, ptr null, ptr null, ptr null, ptr null)
  %r2385 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2386 = call ptr @rt(i32 3, ptr %r2384, ptr %r2385, ptr null, ptr null, ptr null, ptr null)
  %r2387 = call ptr @f_ins(ptr %r2386)
  %r2389 = load ptr, ptr @br_error
  %r2390 = icmp ne ptr %r2389, null
  br i1 %r2390, label %error, label %ok2388
ok2388:
  store ptr %r2387, ptr %b_result
  %r2391 = call ptr @f_propagate()
  %r2393 = load ptr, ptr @br_error
  %r2394 = icmp ne ptr %r2393, null
  br i1 %r2394, label %error, label %ok2392
ok2392:
  br label %done2352
no2352:
  %r2395 = load ptr, ptr %b_result
  %r2396 = load ptr, ptr %b_name
  %r2397 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2398 = call ptr @rt(i32 3, ptr %r2396, ptr %r2397, ptr null, ptr null, ptr null, ptr null)
  %r2399 = load ptr, ptr %b_params
  %r2400 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2401 = call ptr @rt(i32 40, ptr %r2399, ptr %r2400, ptr null, ptr null, ptr null, ptr null)
  %r2402 = call ptr @rt(i32 3, ptr %r2398, ptr %r2401, ptr null, ptr null, ptr null, ptr null)
  %r2403 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2404 = call ptr @rt(i32 3, ptr %r2402, ptr %r2403, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2404, ptr %b_result
  br label %done2352
done2352:
  %r2405 = load ptr, ptr %b_result
  ret ptr %r2405
after2406:
  ret ptr null
error:
  ret ptr null
}
@s2407 = private unnamed_addr constant [1308 x i8] c"const show = String, log = console.log, f_abs = Math.abs, f_floor = Math.floor, f_sin = Math.sin;\0Aconst f_random = (a,b) => a + Math.random()*(b-a);\0Aconst f_vec2=(x,y)=>({x,y}), f_vec3=(x,y,z)=>({x,y,z});\0Aconst zipVec=(a,b,f)=>Object.fromEntries(Object.keys(a).map(k=>[k,f(a[k],typeof b==='number'?b:b[k])]));\0Aconst v_add=(a,b)=>zipVec(a,b,(x,y)=>x+y), v_sub=(a,b)=>zipVec(a,b,(x,y)=>x-y);\0Aconst v_mul=(a,b)=>zipVec(a,b,(x,y)=>x*y), v_div=(a,b)=>zipVec(a,b,(x,y)=>x/y);\0Aconst v_scale=v_mul, v_divide=v_div;\0Aconst m_length=a=>Math.hypot(...Object.values(a)), m_distance=(a,b)=>m_length(v_sub(a,b));\0Aconst m_normalized=a=>v_div(a,m_length(a)||1);\0Aconst m_push=(a,x)=>a.push(x), m_pop=a=>a.pop();\0Afunction m_remove(a,x){const i=a.indexOf(x);if(i>=0)a.splice(i,1)}\0Aconst m_has=(m,k)=>m.has(k), m_erase=(m,k)=>m.delete(k), m_keys=m=>Array.from(m.keys());\0Aconst m_trim=s=>s.trim(), m_split=(s,p)=>p?s.split(p):Array.from(s);\0Aconst m_contains=(s,p)=>s.includes(p), m_starts_with=(s,p)=>s.startsWith(p), m_ends_with=(s,p)=>s.endsWith(p);\0Aconst m_replace=(s,a,b)=>s.replaceAll(a,()=>b), m_slice=(s,i,j)=>s.slice(i,j), m_char_at=(s,i)=>s.charAt(i);\0Aconst f_is_digit=c=>/^[0-9]$/.test(c), f_is_alpha=c=>/^[a-zA-Z]$/.test(c);\0Aconst show_optional=x=>x==null?'none':String(x);\0Aconst f_seconds=()=>performance.now()/1000;\0A\00"
@s2418 = private unnamed_addr constant [4707 x i8] c"// Composite a depth-buffered WebGL pass before the next Canvas overlay.\0Aconst textures=new Map();\0Afunction f_load_texture(path){\0A  if(!textures.has(path)){\0A    const image=new Image();\0A    image.src=path;\0A    textures.set(path,image);\0A  }\0A  return path;\0A}\0Afunction f_draw_sprite(path,x,y,w,h,angle){\0A  flushScene();\0A  const image=textures.get(path);\0A  if(!image?.naturalWidth)return;\0A  ctx.save();\0A  ctx.translate(x+w/2,y+h/2);\0A  ctx.rotate(angle*Math.PI/180);\0A  ctx.imageSmoothingEnabled=false;\0A  ctx.drawImage(image,-w/2,-h/2,w,h);\0A  ctx.restore();\0A}\0Afunction f_draw_text(...args){f_label(...args)}\0Alet scene, pending=false;\0Afunction flushScene(){\0A  if(pending)ctx.drawImage(scene.canvas,0,0);\0A  pending=false;\0A}\0Afunction createScene(){\0A  const surface=document.createElement('canvas');\0A  surface.width=960; surface.height=540;\0A  const gl=surface.getContext('webgl');\0A  if(!gl)throw Error('Breeze needs WebGL for 3D');\0A  const program=gl.createProgram();\0A  function shader(type,source){\0A    const s=gl.createShader(type);\0A    gl.shaderSource(s,source);gl.compileShader(s);\0A    if(!gl.getShaderParameter(s,gl.COMPILE_STATUS))throw Error(gl.getShaderInfoLog(s));\0A    gl.attachShader(program,s);\0A  }\0A  shader(gl.VERTEX_SHADER,`\0A    attribute vec3 point, normal;\0A    uniform vec3 eye, rightAxis, upAxis, forwardAxis, light, tint;\0A    uniform float zoom;\0A    varying vec3 color;\0A    void main(){\0A      vec3 v=point-eye;\0A      float z=dot(v,forwardAxis);\0A      gl_Position=vec4(dot(v,rightAxis)*zoom*.5625,dot(v,upAxis)*zoom,1.0004*z-.20004,z);\0A      color=tint*(vec3(.34,.34,.38)+.76*max(0.,dot(light,normal)));\0A    }`);\0A  shader(gl.FRAGMENT_SHADER,`\0A    precision mediump float;\0A    varying vec3 color;\0A    void main(){gl_FragColor=vec4(color,1.);}`);\0A  gl.linkProgram(program);\0A  if(!gl.getProgramParameter(program,gl.LINK_STATUS))throw Error(gl.getProgramInfoLog(program));\0A  gl.useProgram(program);\0A  gl.enable(gl.DEPTH_TEST);\0A  gl.bindBuffer(gl.ARRAY_BUFFER,gl.createBuffer());\0A  for(const [name,offset] of [['point',0],['normal',12]]){\0A    const loc=gl.getAttribLocation(program,name);\0A    gl.enableVertexAttribArray(loc);\0A    gl.vertexAttribPointer(loc,3,gl.FLOAT,false,24,offset);\0A  }\0A  return gl;\0A}\0Afunction uniform(name,v){scene.uniform3f(scene.getUniformLocation(scene.getParameter(scene.CURRENT_PROGRAM),name),v.x,v.y,v.z)}\0Aconst cross3=(a,b)=>f_vec3(a.y*b.z-a.z*b.y,a.z*b.x-a.x*b.z,a.x*b.y-a.y*b.x);\0Alet sunlight=f_vec3(-.45,.9,.5);\0Afunction f_set_light_dir(dir){sunlight=dir}\0Afunction f_set_camera_3d(eye,target,fov){\0A  scene??=createScene();\0A  pending=true;\0A  scene.clear(scene.COLOR_BUFFER_BIT|scene.DEPTH_BUFFER_BIT);\0A  const f=m_normalized(v_sub(target,eye));\0A  const r=m_normalized(cross3(f,Math.abs(f.y)>.999?f_vec3(0,0,1):f_vec3(0,1,0)));\0A  uniform('eye',eye);uniform('forwardAxis',f);uniform('rightAxis',r);uniform('upAxis',cross3(r,f));\0A  scene.uniform1f(scene.getUniformLocation(scene.getParameter(scene.CURRENT_PROGRAM),'zoom'),1/Math.tan(fov*Math.PI/360));\0A}\0Afunction f_draw_mesh(vertices,p,size,rot,color){\0A  const [x,y,z]=[rot.x,rot.y,rot.z].map(a=>a*Math.PI/180);\0A  const [sx,sy,sz]=[x,y,z].map(Math.sin),[cx,cy,cz]=[x,y,z].map(Math.cos);\0A  function transform(v){\0A    const a=v.x*size.x,b=v.y*size.y,c=v.z*size.z;\0A    const d=b*cx-c*sx,e=b*sx+c*cx,g=a*cy+e*sy;\0A    return f_vec3(p.x+g*cz-d*sz,p.y+d*cz+g*sz,p.z+e*cy-a*sy);\0A  }\0A  const data=[];\0A  for(let i=0;i+2<vertices.length;i+=3){\0A    const a=transform(vertices[i]),b=transform(vertices[i+1]),c=transform(vertices[i+2]);\0A    const n=m_normalized(cross3(v_sub(b,a),v_sub(c,a)));\0A    for(const v of [a,b,c])data.push(v.x,v.y,v.z,n.x,n.y,n.z);\0A  }\0A  const rgb=parseInt(color.replace('#',''),16);\0A  uniform('tint',f_vec3((rgb>>16)/255,((rgb>>8)&255)/255,(rgb&255)/255));\0A  uniform('light',m_normalized(sunlight));\0A  scene.bufferData(scene.ARRAY_BUFFER,new Float32Array(data),scene.STREAM_DRAW);\0A  scene.drawArrays(scene.TRIANGLES,0,data.length/6);\0A}\0Aconst zero3=f_vec3(0,0,0);\0Aconst corners=Array.from({length:8},(_,i)=>f_vec3((i&1)-.5,((i>>1)&1)-.5,(i>>2)-.5));\0Aconst quad=(a,b,c,d)=>[a,b,c,a,c,d];\0Aconst block=[[4,5,7,6],[1,0,2,3],[0,4,6,2],[5,1,3,7],[2,6,7,3],[0,1,5,4]].flatMap(q=>quad(...q).map(i=>corners[i]));\0Afunction f_draw_cube(p,s,r,c){f_draw_mesh(block,p,s,r,c)}\0Afunction f_draw_plane(p,s,c){f_draw_mesh(block.slice(24,30),p,f_vec3(s.x,0,s.y),zero3,c)}\0Aconst globe=[];\0Afunction latitude(i,j){\0A  const u=i*Math.PI/10,v=j*Math.PI/12;\0A  return f_vec3(Math.cos(u)*Math.cos(v),Math.sin(v),Math.sin(u)*Math.cos(v));\0A}\0Afor(let i=0;i<20;i++)for(let j=-6;j<6;j++)\0A  globe.push(...quad(latitude(i,j),latitude(i,j+1),latitude(i+1,j+1),latitude(i+1,j)));\0Afunction f_draw_sphere(p,r,c){f_draw_mesh(globe,p,f_vec3(r,r,r),zero3,c)}\0A\00"
@s2430 = private unnamed_addr constant [1839 x i8] c"// World coordinates are in pixels, measured from the lower left.\0Aconst player={x:0,y:0,w:1,h:1,vx:0,vy:0,vz:0,z:0,g:9.81,grounded:false};\0Aconst solids=[];\0Alet touching=new Set();\0Afunction f_body(x,y,w,h){\0A  Object.assign(player,{x,y,w,h,vx:0,vy:0,vz:0,z:0,grounded:false});\0A  touching.clear();\0A}\0Afunction f_platform(name,x,y,w,h){solids.push({name,x,y,w,h})}\0Afunction f_set_velocity(x,y,z){Object.assign(player,{vx:x,vy:y,vz:z}); if(y>0)player.grounded=false}\0Afunction f_apply_force(x,y,z){f_set_velocity(player.vx+x,player.vy+y,player.vz+z)}\0Afunction f_set_gravity(g){player.g=g}\0Afunction f_is_grounded(){return player.grounded}\0Afunction f_body_x(){return player.x}\0Afunction f_body_y(){return player.y}\0A\0Afunction stepPhysics(dt){\0A  if(dt<=0)return;\0A  const p=player, steps=Math.ceil(dt*120), h=dt/steps;\0A  for(let i=0;i<steps;i++){\0A    const contacts=new Set();\0A    p.grounded=false;\0A    p.vy-=p.g*h;\0A    p.z+=p.vz*h;\0A    // Sweep each axis from the old face to the proposed face.\0A    for(const axis of ['x','y']){\0A      const horizontal=axis==='x', cross=horizontal?'y':'x';\0A      const size=horizontal?'w':'h', span=horizontal?'h':'w';\0A      const speed='v'+axis, old=p[axis], dist=p[speed]*h;\0A      p[axis]+=dist;\0A      for(const b of solids){\0A        if(Math.abs(p[cross]-b[cross]) >= (p[span]+b[span])/2) continue;\0A        const radius=(p[size]+b[size])/2, low=b[axis]-radius, high=b[axis]+radius;\0A        if(dist>0 && old<=low && p[axis]>=low)p[axis]=low;\0A        else if(dist<=0 && old>=high && p[axis]<=high)p[axis]=high;\0A        else continue;\0A        p[speed]=0;\0A        if(!horizontal && dist<=0)p.grounded=true;\0A        contacts.add(b);\0A      }\0A    }\0A    const previous=touching;\0A    touching=contacts;\0A    for(const b of contacts)\0A      if(!previous.has(b) && typeof event_collide==='function')event_collide(b.name);\0A  }\0A}\0A\00"
@s2435 = private unnamed_addr constant [17 x i8] c"stepPhysics(dt);\00"
@s2439 = private unnamed_addr constant [8 x i8] c"console\00"
@s2444 = private unnamed_addr constant [351 x i8] c"const fs=require('node:fs');\0Aconst f_read_file=p=>fs.readFileSync(p,'utf8'), f_write_file=(p,s)=>fs.writeFileSync(p,s);\0Aconst f_file_exists=p=>fs.statSync(p,{throwIfNoEntry:false})?.isFile()??false;\0Aconst f_args=()=>process.argv.slice(2);\0Aconst f_run_command=cmd=>require('node:child_process').spawnSync(cmd,{shell:true,stdio:'inherit'}).status??-1;\0A\00"
@s2448 = private unnamed_addr constant [15 x i8] c"event_start();\00"
@s2452 = private unnamed_addr constant [2430 x i8] c"<!doctype html>\0A<html lang=\22en\22><meta charset=\22utf-8\22><meta name=\22viewport\22 content=\22width=device-width,initial-scale=1\22>\0A<title>Breeze · Arcade</title>\0A<style>\0Abody{margin:0;background:#070b16;color:#bbc6de;display:grid;place-content:center;height:100dvh;font:14px system-ui}\0Amain{width:min(94vw,1100px,147vh)}header,footer{display:flex;justify-content:space-between;align-items:center;padding:16px 0}\0Ab{color:#78f3da;letter-spacing:3px}canvas{display:block;width:100%;border-radius:14px;box-shadow:0 0 0 1px #27354f,0 20px 80px #030510;touch-action:none}\0Abutton{background:#19233b;color:white;border:1px solid #354562;border-radius:8px;padding:8px 16px;cursor:pointer}\0A</style>\0A<main><header><b>≈ BREEZE</b><button id=\22pause\22>Pause</button></header>\0A<canvas width=\22960\22 height=\22540\22></canvas><footer><span>Keyboard or touch · Tap to send Space</span><span>.brz</span></footer></main>\0A<script>\0Aconst canvas=document.querySelector('canvas'), ctx=canvas.getContext('2d'), keys=new Set();\0Aconst f_held=k=>keys.has(k);\0Afunction f_box(x,y,w,h,color){if(typeof flushScene==='function')flushScene();ctx.fillStyle=color;ctx.fillRect(x,y,w,h)}\0Afunction f_clear(c){f_box(0,0,960,540,c)}\0Afunction f_label(s,x,y,size,color){if(typeof flushScene==='function')flushScene();ctx.fillStyle=color;ctx.font='bold '+size+'px system-ui';ctx.textBaseline='top';ctx.fillText(s,x,y)}\0Aconst key=e=>({ArrowLeft:'left',ArrowRight:'right',ArrowUp:'up',ArrowDown:'down',' ':'space'}[e.key]||e.key.toLowerCase());\0AaddEventListener('keydown',e=>{if(e.key===' ')e.preventDefault(); keys.add(key(e))});\0AaddEventListener('keyup',e=>keys.delete(key(e)));\0Acanvas.onpointerdown=e=>{canvas.setPointerCapture(e.pointerId);keys.add('space');keys.add(e.offsetX<canvas.clientWidth/2?'left':'right')};\0Acanvas.onlostpointercapture=()=>keys.clear();\0Alet paused=false,last;\0Aconst button=document.querySelector('button');\0Abutton.onclick=()=>{paused=!paused;button.textContent=paused?'Resume':'Pause'};\0AaddEventListener('blur',()=>{keys.clear();if(!paused)button.click()});\0A@BODY\0Aif(typeof event_start==='function')event_start();\0Afunction frame(now){\0A if(!paused){\0A   const dt=Math.min((now-(last??now))/1000,.05);\0A   if(typeof event_update===\22function\22)event_update(dt);\0A@STEP\0A   if(typeof event_draw==='function')event_draw();\0A   if(typeof flushScene==='function')flushScene();\0A }\0A last=now;requestAnimationFrame(frame);\0A}\0ArequestAnimationFrame(frame);\0A</script></html>\0A\00"
@s2454 = private unnamed_addr constant [6 x i8] c"@STEP\00"
@s2458 = private unnamed_addr constant [6 x i8] c"@BODY\00"
define ptr @f_web_export(ptr %p0) {
  %b_body_text = alloca ptr
  %b_script = alloca ptr
  %b_step = alloca ptr
  store ptr %p0, ptr %b_body_text
  %r2408 = call ptr @rt(i32 73, ptr @s2407, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2409 = load ptr, ptr %b_body_text
  %r2410 = call ptr @rt(i32 3, ptr %r2408, ptr %r2409, ptr null, ptr null, ptr null, ptr null)
  %r2411 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2412 = call ptr @rt(i32 3, ptr %r2410, ptr %r2411, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2412, ptr %b_script
  %r2414 = load ptr, ptr @b_graphics
  %r2415 = call i1 @truth(ptr %r2414)
  br i1 %r2415, label %yes2413, label %no2413
yes2413:
  %r2416 = load ptr, ptr %b_script
  %r2417 = call ptr @rt(i32 73, ptr @s2407, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2419 = call ptr @rt(i32 73, ptr @s2418, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2420 = call ptr @rt(i32 3, ptr %r2417, ptr %r2419, ptr null, ptr null, ptr null, ptr null)
  %r2421 = load ptr, ptr %b_body_text
  %r2422 = call ptr @rt(i32 3, ptr %r2420, ptr %r2421, ptr null, ptr null, ptr null, ptr null)
  %r2423 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2424 = call ptr @rt(i32 3, ptr %r2422, ptr %r2423, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2424, ptr %b_script
  br label %done2413
no2413:
  br label %done2413
done2413:
  %r2425 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2425, ptr %b_step
  %r2427 = load ptr, ptr @b_physics
  %r2428 = call i1 @truth(ptr %r2427)
  br i1 %r2428, label %yes2426, label %no2426
yes2426:
  %r2429 = load ptr, ptr %b_script
  %r2431 = call ptr @rt(i32 73, ptr @s2430, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2432 = load ptr, ptr %b_script
  %r2433 = call ptr @rt(i32 3, ptr %r2431, ptr %r2432, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2433, ptr %b_script
  %r2434 = load ptr, ptr %b_step
  %r2436 = call ptr @rt(i32 73, ptr @s2435, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2436, ptr %b_step
  br label %done2426
no2426:
  br label %done2426
done2426:
  %r2438 = load ptr, ptr @b_target
  %r2440 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2441 = call ptr @rt(i32 8, ptr %r2438, ptr %r2440, ptr null, ptr null, ptr null, ptr null)
  %r2442 = call i1 @truth(ptr %r2441)
  br i1 %r2442, label %yes2437, label %no2437
yes2437:
  %r2443 = load ptr, ptr %b_script
  %r2445 = call ptr @rt(i32 73, ptr @s2444, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2446 = load ptr, ptr %b_script
  %r2447 = call ptr @rt(i32 3, ptr %r2445, ptr %r2446, ptr null, ptr null, ptr null, ptr null)
  %r2449 = call ptr @rt(i32 73, ptr @s2448, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2450 = call ptr @rt(i32 3, ptr %r2447, ptr %r2449, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2450, ptr %b_script
  br label %done2437
no2437:
  %r2451 = load ptr, ptr %b_script
  %r2453 = call ptr @rt(i32 73, ptr @s2452, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2455 = call ptr @rt(i32 73, ptr @s2454, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2456 = load ptr, ptr %b_step
  %r2457 = call ptr @rt(i32 61, ptr %r2453, ptr %r2455, ptr %r2456, ptr null, ptr null, ptr null)
  %r2459 = call ptr @rt(i32 73, ptr @s2458, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2460 = load ptr, ptr %b_script
  %r2461 = call ptr @rt(i32 61, ptr %r2457, ptr %r2459, ptr %r2460, ptr null, ptr null, ptr null)
  store ptr %r2461, ptr %b_script
  br label %done2437
done2437:
  %r2462 = load ptr, ptr %b_script
  ret ptr %r2462
after2463:
  ret ptr null
error:
  ret ptr null
}
@s2479 = private unnamed_addr constant [10 x i8] c"read_file\00"
@s2485 = private unnamed_addr constant [11 x i8] c"write_file\00"
@s2492 = private unnamed_addr constant [5 x i8] c"fail\00"
@s2499 = private unnamed_addr constant [4 x i8] c"pop\00"
@s2506 = private unnamed_addr constant [4 x i8] c"get\00"
@s2513 = private unnamed_addr constant [6 x i8] c"slice\00"
@s2523 = private unnamed_addr constant [3 x i8] c"m_\00"
@s2525 = private unnamed_addr constant [3 x i8] c"f_\00"
@s2535 = private unnamed_addr constant [4 x i8] c"str\00"
@s2540 = private unnamed_addr constant [5 x i8] c"show\00"
@s2551 = private unnamed_addr constant [27 x i8] c"throw new System.Exception\00"
@s2553 = private unnamed_addr constant [16 x i8] c"throw new Error\00"
define ptr @f_external(ptr %p0, ptr %p1, ptr %p2) {
  %b_name = alloca ptr
  %b_params = alloca ptr
  %b_member = alloca ptr
  %b_code = alloca ptr
  %b_short_2482 = alloca ptr
  %b_short_2489 = alloca ptr
  %b_short_2496 = alloca ptr
  %b_short_2503 = alloca ptr
  %b_short_2510 = alloca ptr
  %b_fn_name = alloca ptr
  store ptr %p0, ptr %b_name
  store ptr %p1, ptr %b_params
  store ptr %p2, ptr %b_member
  %r2464 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2464, ptr %b_code
  %r2466 = load ptr, ptr @b_target
  %r2467 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2468 = call ptr @rt(i32 8, ptr %r2466, ptr %r2467, ptr null, ptr null, ptr null, ptr null)
  %r2469 = call i1 @truth(ptr %r2468)
  br i1 %r2469, label %yes2465, label %no2465
yes2465:
  %r2470 = load ptr, ptr %b_code
  %r2471 = load ptr, ptr %b_name
  %r2472 = load ptr, ptr %b_params
  %r2473 = call ptr @f_runtime(ptr %r2471, ptr %r2472)
  %r2475 = load ptr, ptr @br_error
  %r2476 = icmp ne ptr %r2475, null
  br i1 %r2476, label %error, label %ok2474
ok2474:
  store ptr %r2473, ptr %b_code
  %r2478 = load ptr, ptr %b_name
  %r2480 = call ptr @rt(i32 73, ptr @s2479, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2481 = call ptr @rt(i32 8, ptr %r2478, ptr %r2480, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2481, ptr %b_short_2482
  %r2483 = call i1 @truth(ptr %r2481)
  br i1 %r2483, label %end2482, label %rhs2482
rhs2482:
  %r2484 = load ptr, ptr %b_name
  %r2486 = call ptr @rt(i32 73, ptr @s2485, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2487 = call ptr @rt(i32 8, ptr %r2484, ptr %r2486, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2487, ptr %b_short_2482
  br label %end2482
end2482:
  %r2488 = load ptr, ptr %b_short_2482
  store ptr %r2488, ptr %b_short_2489
  %r2490 = call i1 @truth(ptr %r2488)
  br i1 %r2490, label %end2489, label %rhs2489
rhs2489:
  %r2491 = load ptr, ptr %b_name
  %r2493 = call ptr @rt(i32 73, ptr @s2492, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2494 = call ptr @rt(i32 8, ptr %r2491, ptr %r2493, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2494, ptr %b_short_2489
  br label %end2489
end2489:
  %r2495 = load ptr, ptr %b_short_2489
  store ptr %r2495, ptr %b_short_2496
  %r2497 = call i1 @truth(ptr %r2495)
  br i1 %r2497, label %end2496, label %rhs2496
rhs2496:
  %r2498 = load ptr, ptr %b_name
  %r2500 = call ptr @rt(i32 73, ptr @s2499, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2501 = call ptr @rt(i32 8, ptr %r2498, ptr %r2500, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2501, ptr %b_short_2496
  br label %end2496
end2496:
  %r2502 = load ptr, ptr %b_short_2496
  store ptr %r2502, ptr %b_short_2503
  %r2504 = call i1 @truth(ptr %r2502)
  br i1 %r2504, label %end2503, label %rhs2503
rhs2503:
  %r2505 = load ptr, ptr %b_name
  %r2507 = call ptr @rt(i32 73, ptr @s2506, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2508 = call ptr @rt(i32 8, ptr %r2505, ptr %r2507, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2508, ptr %b_short_2503
  br label %end2503
end2503:
  %r2509 = load ptr, ptr %b_short_2503
  store ptr %r2509, ptr %b_short_2510
  %r2511 = call i1 @truth(ptr %r2509)
  br i1 %r2511, label %end2510, label %rhs2510
rhs2510:
  %r2512 = load ptr, ptr %b_name
  %r2514 = call ptr @rt(i32 73, ptr @s2513, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2515 = call ptr @rt(i32 8, ptr %r2512, ptr %r2514, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2515, ptr %b_short_2510
  br label %end2510
end2510:
  %r2516 = load ptr, ptr %b_short_2510
  %r2517 = call i1 @truth(ptr %r2516)
  br i1 %r2517, label %yes2477, label %no2477
yes2477:
  %r2518 = call ptr @f_propagate()
  %r2520 = load ptr, ptr @br_error
  %r2521 = icmp ne ptr %r2520, null
  br i1 %r2521, label %error, label %ok2519
ok2519:
  br label %done2477
no2477:
  br label %done2477
done2477:
  br label %done2465
no2465:
  %r2522 = load ptr, ptr %b_member
  %r2524 = call ptr @rt(i32 73, ptr @s2523, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2526 = call ptr @rt(i32 73, ptr @s2525, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2527 = call ptr @f_choose(ptr %r2522, ptr %r2524, ptr %r2526)
  %r2529 = load ptr, ptr @br_error
  %r2530 = icmp ne ptr %r2529, null
  br i1 %r2530, label %error, label %ok2528
ok2528:
  %r2531 = load ptr, ptr %b_name
  %r2532 = call ptr @rt(i32 3, ptr %r2527, ptr %r2531, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2532, ptr %b_fn_name
  %r2534 = load ptr, ptr %b_name
  %r2536 = call ptr @rt(i32 73, ptr @s2535, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2537 = call ptr @rt(i32 8, ptr %r2534, ptr %r2536, ptr null, ptr null, ptr null, ptr null)
  %r2538 = call i1 @truth(ptr %r2537)
  br i1 %r2538, label %yes2533, label %no2533
yes2533:
  %r2539 = load ptr, ptr %b_fn_name
  %r2541 = call ptr @rt(i32 73, ptr @s2540, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2541, ptr %b_fn_name
  br label %done2533
no2533:
  br label %done2533
done2533:
  %r2543 = load ptr, ptr %b_name
  %r2544 = call ptr @rt(i32 73, ptr @s2492, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2545 = call ptr @rt(i32 8, ptr %r2543, ptr %r2544, ptr null, ptr null, ptr null, ptr null)
  %r2546 = call i1 @truth(ptr %r2545)
  br i1 %r2546, label %yes2542, label %no2542
yes2542:
  %r2547 = load ptr, ptr %b_fn_name
  %r2548 = load ptr, ptr @b_target
  %r2549 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2550 = call ptr @rt(i32 8, ptr %r2548, ptr %r2549, ptr null, ptr null, ptr null, ptr null)
  %r2552 = call ptr @rt(i32 73, ptr @s2551, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2554 = call ptr @rt(i32 73, ptr @s2553, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2555 = call ptr @f_choose(ptr %r2550, ptr %r2552, ptr %r2554)
  %r2557 = load ptr, ptr @br_error
  %r2558 = icmp ne ptr %r2557, null
  br i1 %r2558, label %error, label %ok2556
ok2556:
  store ptr %r2555, ptr %b_fn_name
  br label %done2542
no2542:
  br label %done2542
done2542:
  %r2559 = load ptr, ptr %b_code
  %r2560 = load ptr, ptr %b_fn_name
  %r2561 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2562 = call ptr @rt(i32 3, ptr %r2560, ptr %r2561, ptr null, ptr null, ptr null, ptr null)
  %r2563 = load ptr, ptr %b_params
  %r2564 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2565 = call ptr @rt(i32 40, ptr %r2563, ptr %r2564, ptr null, ptr null, ptr null, ptr null)
  %r2566 = call ptr @rt(i32 3, ptr %r2562, ptr %r2565, ptr null, ptr null, ptr null, ptr null)
  %r2567 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2568 = call ptr @rt(i32 3, ptr %r2566, ptr %r2567, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2568, ptr %b_code
  br label %done2465
done2465:
  %r2569 = load ptr, ptr %b_code
  ret ptr %r2569
after2570:
  ret ptr null
error:
  ret ptr null
}
@s2583 = private unnamed_addr constant [7 x i8] c"double\00"
@s2594 = private unnamed_addr constant [5 x i8] c"vec2\00"
@s2600 = private unnamed_addr constant [5 x i8] c"vec3\00"
@s2606 = private unnamed_addr constant [7 x i8] c"Vector\00"
@s2609 = private unnamed_addr constant [2 x i8] c"3\00"
@s2615 = private unnamed_addr constant [6 x i8] c"list<\00"
@s2620 = private unnamed_addr constant [6 x i8] c"List<\00"
@s2640 = private unnamed_addr constant [12 x i8] c"Dictionary<\00"
@s2673 = private unnamed_addr constant [5 x i8] c"bool\00"
@s2685 = private unnamed_addr constant [4 x i8] c"vec\00"
define ptr @f_cs_type(ptr %p0) {
  %b_ty = alloca ptr
  %b_base = alloca ptr
  %b_result = alloca ptr
  %b_short_2597 = alloca ptr
  %b_short_2670 = alloca ptr
  %b_short_2676 = alloca ptr
  %b_short_2682 = alloca ptr
  store ptr %p0, ptr %b_ty
  %r2571 = load ptr, ptr %b_ty
  %r2572 = call ptr @f_optional(ptr %r2571)
  %r2574 = load ptr, ptr @br_error
  %r2575 = icmp ne ptr %r2574, null
  br i1 %r2575, label %error, label %ok2573
ok2573:
  store ptr %r2572, ptr %b_base
  %r2576 = load ptr, ptr %b_base
  store ptr %r2576, ptr %b_result
  %r2578 = load ptr, ptr %b_base
  %r2579 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2580 = call ptr @rt(i32 8, ptr %r2578, ptr %r2579, ptr null, ptr null, ptr null, ptr null)
  %r2581 = call i1 @truth(ptr %r2580)
  br i1 %r2581, label %yes2577, label %no2577
yes2577:
  %r2582 = load ptr, ptr %b_result
  %r2584 = call ptr @rt(i32 73, ptr @s2583, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2584, ptr %b_result
  br label %done2577
no2577:
  br label %done2577
done2577:
  %r2586 = load ptr, ptr %b_base
  %r2587 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2588 = call ptr @rt(i32 8, ptr %r2586, ptr %r2587, ptr null, ptr null, ptr null, ptr null)
  %r2589 = call i1 @truth(ptr %r2588)
  br i1 %r2589, label %yes2585, label %no2585
yes2585:
  %r2590 = load ptr, ptr %b_result
  %r2591 = call ptr @rt(i32 73, ptr @s1140, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2591, ptr %b_result
  br label %done2585
no2585:
  br label %done2585
done2585:
  %r2593 = load ptr, ptr %b_base
  %r2595 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2596 = call ptr @rt(i32 8, ptr %r2593, ptr %r2595, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2596, ptr %b_short_2597
  %r2598 = call i1 @truth(ptr %r2596)
  br i1 %r2598, label %end2597, label %rhs2597
rhs2597:
  %r2599 = load ptr, ptr %b_base
  %r2601 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2602 = call ptr @rt(i32 8, ptr %r2599, ptr %r2601, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2602, ptr %b_short_2597
  br label %end2597
end2597:
  %r2603 = load ptr, ptr %b_short_2597
  %r2604 = call i1 @truth(ptr %r2603)
  br i1 %r2604, label %yes2592, label %no2592
yes2592:
  %r2605 = load ptr, ptr %b_result
  %r2607 = call ptr @rt(i32 73, ptr @s2606, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2608 = load ptr, ptr %b_base
  %r2610 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2611 = call ptr @rt(i32 21, ptr %r2608, ptr %r2610, ptr null, ptr null, ptr null, ptr null)
  %r2612 = call ptr @rt(i32 3, ptr %r2607, ptr %r2611, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2612, ptr %b_result
  br label %done2592
no2592:
  br label %done2592
done2592:
  %r2614 = load ptr, ptr %b_base
  %r2616 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2617 = call ptr @rt(i32 70, ptr %r2614, ptr %r2616, ptr null, ptr null, ptr null, ptr null)
  %r2618 = call i1 @truth(ptr %r2617)
  br i1 %r2618, label %yes2613, label %no2613
yes2613:
  %r2619 = load ptr, ptr %b_result
  %r2621 = call ptr @rt(i32 73, ptr @s2620, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2622 = load ptr, ptr %b_base
  %r2623 = call ptr @f_element_of(ptr %r2622)
  %r2625 = load ptr, ptr @br_error
  %r2626 = icmp ne ptr %r2625, null
  br i1 %r2626, label %error, label %ok2624
ok2624:
  %r2627 = call ptr @f_cs_type(ptr %r2623)
  %r2629 = load ptr, ptr @br_error
  %r2630 = icmp ne ptr %r2629, null
  br i1 %r2630, label %error, label %ok2628
ok2628:
  %r2631 = call ptr @rt(i32 3, ptr %r2621, ptr %r2627, ptr null, ptr null, ptr null, ptr null)
  %r2632 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2633 = call ptr @rt(i32 3, ptr %r2631, ptr %r2632, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2633, ptr %b_result
  br label %done2613
no2613:
  br label %done2613
done2613:
  %r2635 = load ptr, ptr %b_base
  %r2636 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2637 = call ptr @rt(i32 70, ptr %r2635, ptr %r2636, ptr null, ptr null, ptr null, ptr null)
  %r2638 = call i1 @truth(ptr %r2637)
  br i1 %r2638, label %yes2634, label %no2634
yes2634:
  %r2639 = load ptr, ptr %b_result
  %r2641 = call ptr @rt(i32 73, ptr @s2640, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2642 = load ptr, ptr %b_base
  %r2643 = call ptr @f_key_of(ptr %r2642)
  %r2645 = load ptr, ptr @br_error
  %r2646 = icmp ne ptr %r2645, null
  br i1 %r2646, label %error, label %ok2644
ok2644:
  %r2647 = call ptr @f_cs_type(ptr %r2643)
  %r2649 = load ptr, ptr @br_error
  %r2650 = icmp ne ptr %r2649, null
  br i1 %r2650, label %error, label %ok2648
ok2648:
  %r2651 = call ptr @rt(i32 3, ptr %r2641, ptr %r2647, ptr null, ptr null, ptr null, ptr null)
  %r2652 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2653 = call ptr @rt(i32 3, ptr %r2651, ptr %r2652, ptr null, ptr null, ptr null, ptr null)
  %r2654 = load ptr, ptr %b_base
  %r2655 = call ptr @f_element_of(ptr %r2654)
  %r2657 = load ptr, ptr @br_error
  %r2658 = icmp ne ptr %r2657, null
  br i1 %r2658, label %error, label %ok2656
ok2656:
  %r2659 = call ptr @f_cs_type(ptr %r2655)
  %r2661 = load ptr, ptr @br_error
  %r2662 = icmp ne ptr %r2661, null
  br i1 %r2662, label %error, label %ok2660
ok2660:
  %r2663 = call ptr @rt(i32 3, ptr %r2653, ptr %r2659, ptr null, ptr null, ptr null, ptr null)
  %r2664 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2665 = call ptr @rt(i32 3, ptr %r2663, ptr %r2664, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2665, ptr %b_result
  br label %done2634
no2634:
  br label %done2634
done2634:
  %r2667 = load ptr, ptr %b_ty
  %r2668 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2669 = call ptr @rt(i32 26, ptr %r2667, ptr %r2668, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2669, ptr %b_short_2670
  %r2671 = call i1 @truth(ptr %r2669)
  br i1 %r2671, label %rhs2670, label %end2670
rhs2670:
  %r2672 = load ptr, ptr %b_base
  %r2674 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2675 = call ptr @rt(i32 8, ptr %r2672, ptr %r2674, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2675, ptr %b_short_2676
  %r2677 = call i1 @truth(ptr %r2675)
  br i1 %r2677, label %end2676, label %rhs2676
rhs2676:
  %r2678 = load ptr, ptr %b_base
  %r2679 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2680 = call ptr @rt(i32 8, ptr %r2678, ptr %r2679, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2680, ptr %b_short_2676
  br label %end2676
end2676:
  %r2681 = load ptr, ptr %b_short_2676
  store ptr %r2681, ptr %b_short_2682
  %r2683 = call i1 @truth(ptr %r2681)
  br i1 %r2683, label %end2682, label %rhs2682
rhs2682:
  %r2684 = load ptr, ptr %b_base
  %r2686 = call ptr @rt(i32 73, ptr @s2685, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2687 = call ptr @rt(i32 70, ptr %r2684, ptr %r2686, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2687, ptr %b_short_2682
  br label %end2682
end2682:
  %r2688 = load ptr, ptr %b_short_2682
  store ptr %r2688, ptr %b_short_2670
  br label %end2670
end2670:
  %r2689 = load ptr, ptr %b_short_2670
  %r2690 = call i1 @truth(ptr %r2689)
  br i1 %r2690, label %yes2666, label %no2666
yes2666:
  %r2691 = load ptr, ptr %b_result
  %r2692 = load ptr, ptr %b_result
  %r2693 = call ptr @rt(i32 73, ptr @s1189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2694 = call ptr @rt(i32 3, ptr %r2692, ptr %r2693, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2694, ptr %b_result
  br label %done2666
no2666:
  br label %done2666
done2666:
  %r2695 = load ptr, ptr %b_result
  ret ptr %r2695
after2696:
  ret ptr null
error:
  ret ptr null
}
@s2700 = private unnamed_addr constant [6 x i8] c"start\00"
@s2706 = private unnamed_addr constant [32 x i8] c"\0Avoid Start(){ event_start(); }\00"
@s2716 = private unnamed_addr constant [48 x i8] c"\0Avoid Update(){ event_update(Time.deltaTime); }\00"
@s2719 = private unnamed_addr constant [6307 x i8] c"using System.Collections.Generic;\0Ausing UnityEngine;\0Ausing System.Globalization;\0Apublic sealed class @CLASS : MonoBehaviour {\0A    static string show_optional(object x) => x==null ? \22none\22 : show(x);\0A    static string show(object x) => x is bool ? ((bool)x ? \22true\22:\22false\22) : System.Convert.ToString(x,CultureInfo.InvariantCulture);\0A    static void log(string s) => Debug.Log(s);\0A    static double f_seconds() => Time.realtimeSinceStartupAsDouble;\0A    static double f_abs(double x) => System.Math.Abs(x);\0A    static double f_floor(double x) => System.Math.Floor(x);\0A    static double f_sin(double x) => System.Math.Sin(x);\0A    static double f_random(double a,double b) => Random.Range((float)a,(float)b);\0A    void f_move(double x,double y,double z) => transform.Translate((float)x,(float)y,(float)z);\0A    void f_rotate(double x,double y,double z) => transform.Rotate((float)x,(float)y,(float)z);\0A    static bool f_held(string key) {\0A#if ENABLE_INPUT_SYSTEM\0A        var pointer = UnityEngine.InputSystem.Pointer.current;\0A        if (pointer != null && pointer.press.isPressed &&\0A            steering(key,pointer.position.ReadValue().x)) return true;\0A        var keyboard = UnityEngine.InputSystem.Keyboard.current;\0A        if (keyboard == null) return false;\0A        if (key==\22left\22 || key==\22right\22 || key==\22up\22 || key==\22down\22) key+=\22Arrow\22;\0A        var control = keyboard[key] as UnityEngine.InputSystem.Controls.KeyControl;\0A        return control != null && control.isPressed;\0A#else\0A        return Input.GetKey(key) || (Input.GetMouseButton(0) && steering(key,Input.mousePosition.x));\0A#endif\0A    }\0A    static bool steering(string key,float x) =>\0A        key==\22space\22 || key==(x<Screen.width/2f ? \22left\22:\22right\22);\0A    static Color parse(string s) {\0A        Color color;\0A        return ColorUtility.TryParseHtmlString(s,out color) ? color : Color.white;\0A    }\0A    static Rect area(double x,double y,double w,double h) {\0A        float scale=Mathf.Min(Screen.width/960f,Screen.height/540f);\0A        return new Rect((Screen.width-960*scale)/2+(float)x*scale,(Screen.height-540*scale)/2+(float)y*scale,(float)w*scale,(float)h*scale);\0A    }\0A    static void f_box(double x,double y,double w,double h,string color) {\0A        var old=GUI.color;\0A        GUI.color=parse(color);\0A        GUI.DrawTexture(area(x,y,w,h),Texture2D.whiteTexture);\0A        GUI.color=old;\0A    }\0A    static void f_clear(string color) => f_box(0,0,960,540,color);\0A    static void f_label(string text,double x,double y,double size,string color) {\0A        var style=new GUIStyle();\0A        style.fontSize=Mathf.Max(1,(int)area(0,0,0,size).height);\0A        style.fontStyle=FontStyle.Bold;\0A        style.normal.textColor=parse(color);\0A        GUI.Label(area(x,y,960,size*2),text,style);\0A    }\0A    static List<string> f_args() => new List<string>(System.Environment.GetCommandLineArgs()).GetRange(1,System.Environment.GetCommandLineArgs().Length-1);\0A    static string f_read_file(string p) => System.IO.File.ReadAllText(p);\0A    static void f_write_file(string p,string s) => System.IO.File.WriteAllText(p,s);\0A    static bool f_file_exists(string p) => System.IO.File.Exists(p);\0A    static double f_run_command(string cmd) {\0A        bool windows = System.IO.Path.DirectorySeparatorChar == (char)92;\0A        string quoted = ((char)34) + cmd.Replace(\22\5C\22\22, \22\5C\5C\5C\22\22) + ((char)34);\0A        var info = new System.Diagnostics.ProcessStartInfo(windows ? \22cmd\22 : \22/bin/sh\22, (windows ? \22/C \22 : \22-c \22) + quoted);\0A        info.UseShellExecute = false;\0A        using (var proc=System.Diagnostics.Process.Start(info)) { proc.WaitForExit(); return proc.ExitCode; }\0A    }\0A    static bool f_is_digit(string s) => s.Length==1 && s[0]>='0' && s[0]<='9';\0A    static bool f_is_alpha(string s) => s.Length==1 && ((s[0]>='a' && s[0]<='z') || (s[0]>='A' && s[0]<='Z'));\0A    static string m_trim(string s) => s.Trim();\0A    static List<string> m_split(string s,string sep) => sep==\22\22 ? new List<char>(s).ConvertAll(c=>c.ToString()) : new List<string>(s.Split(new[]{sep},System.StringSplitOptions.None));\0A    static string m_slice(string s,double i,double j) => s.Substring((int)i,(int)j-(int)i);\0A    static string m_char_at(string s,double i) => i>=0 && i<s.Length ? s[(int)i].ToString() : \22\22;\0A    static string m_replace(string s,string a,string b) => s.Replace(a,b);\0A    static bool m_contains(string s,string a) => s.Contains(a);\0A    static bool m_starts_with(string s,string a) => s.StartsWith(a,System.StringComparison.Ordinal);\0A    static bool m_ends_with(string s,string a) => s.EndsWith(a,System.StringComparison.Ordinal);\0A    static void m_push<T>(List<T> a,T x) => a.Add(x);\0A    static T m_pop<T>(List<T> a){T x=a[a.Count-1];a.RemoveAt(a.Count-1);return x;}\0A    static void m_remove<T>(List<T> a,T x) => a.Remove(x);\0A    static bool m_has<K,V>(Dictionary<K,V> d,K k) => d.ContainsKey(k);\0A    static void m_erase<K,V>(Dictionary<K,V> d,K k) => d.Remove(k);\0A    static List<K> m_keys<K,V>(Dictionary<K,V> d) => new List<K>(d.Keys);\0A    static Vector2 f_vec2(double x,double y) => new Vector2((float)x,(float)y);\0A    static Vector2 v_add(Vector2 a,Vector2 b) => a+b;\0A    static Vector2 v_sub(Vector2 a,Vector2 b) => a-b;\0A    static Vector2 v_mul(Vector2 a,Vector2 b) => Vector2.Scale(a,b);\0A    static Vector2 v_div(Vector2 a,Vector2 b) => new Vector2(a.x/b.x,a.y/b.y);\0A    static Vector2 v_scale(Vector2 a,double b) => a*(float)b;\0A    static Vector2 v_divide(Vector2 a,double b) => a/(float)b;\0A    static double m_length(Vector2 a) => a.magnitude;\0A    static double m_distance(Vector2 a,Vector2 b) => Vector2.Distance(a,b);\0A    static Vector2 m_normalized(Vector2 a) => a.normalized;\0A    static Vector3 f_vec3(double x,double y,double z) => new Vector3((float)x,(float)y,(float)z);\0A    static Vector3 v_add(Vector3 a,Vector3 b) => a+b;\0A    static Vector3 v_sub(Vector3 a,Vector3 b) => a-b;\0A    static Vector3 v_mul(Vector3 a,Vector3 b) => Vector3.Scale(a,b);\0A    static Vector3 v_div(Vector3 a,Vector3 b) => new Vector3(a.x/b.x,a.y/b.y,a.z/b.z);\0A    static Vector3 v_scale(Vector3 a,double b) => a*(float)b;\0A    static Vector3 v_divide(Vector3 a,double b) => a/(float)b;\0A    static double m_length(Vector3 a) => a.magnitude;\0A    static double m_distance(Vector3 a,Vector3 b) => Vector3.Distance(a,b);\0A    static Vector3 m_normalized(Vector3 a) => a.normalized;\0A@BODY\0A}\0A\00"
@s2726 = private unnamed_addr constant [19 x i8] c"static void f_box(\00"
@s2728 = private unnamed_addr constant [22 x i8] c"static void paintBox(\00"
@s2731 = private unnamed_addr constant [21 x i8] c"static void f_label(\00"
@s2733 = private unnamed_addr constant [24 x i8] c"static void paintLabel(\00"
@s2736 = private unnamed_addr constant [67 x i8] c"    static void f_clear(string color) => f_box(0,0,960,540,color);\00"
@s2744 = private unnamed_addr constant [5533 x i8] c"    // Build the scene before camera rendering and replay 2D commands in OnGUI.\0A    readonly List<System.Action> overlay = new List<System.Action>();\0A    readonly Dictionary<string,Texture2D> textures = new Dictionary<string,Texture2D>();\0A    readonly List<GameObject> shapes = new List<GameObject>();\0A    int used;\0A    Camera view;\0A    Light sun;\0A    string backdrop;\0A    void beginScene() { used=0; overlay.Clear(); backdrop=null; }\0A    void endScene() {\0A        for(int i=used;i<shapes.Count;i++) shapes[i].SetActive(false);\0A    }\0A    void OnGUI() {\0A        if(Event.current.type==EventType.Repaint)\0A            foreach(var draw in overlay) draw();\0A    }\0A    void f_box(double x,double y,double w,double h,string c) {\0A        overlay.Add(()=>paintBox(x,y,w,h,c));\0A    }\0A    void f_clear(string c) {\0A        backdrop=c;\0A        overlay.Add(()=>{if(!view)paintBox(0,0,960,540,c);});\0A    }\0A    void f_label(string s,double x,double y,double size,string c) {\0A        overlay.Add(()=>paintLabel(s,x,y,size,c));\0A    }\0A    void f_draw_text(string s,double x,double y,double size,string c) => f_label(s,x,y,size,c);\0A    string f_load_texture(string path) {\0A        if(!textures.ContainsKey(path)){\0A            var image=new Texture2D(2,2);\0A            var bytes=path.StartsWith(\22data:image/png;base64,\22) ?\0A                System.Convert.FromBase64String(path.Substring(22)) : System.IO.File.ReadAllBytes(path);\0A            if(!image.LoadImage(bytes)) throw new System.Exception(\22Invalid Breeze texture\22);\0A            image.filterMode=FilterMode.Point;\0A            textures.Add(path,image);\0A        }\0A        return path;\0A    }\0A    void f_draw_sprite(string path,double x,double y,double w,double h,double angle) {\0A        overlay.Add(()=>{\0A            var saved=GUI.matrix;\0A            var rect=area(x,y,w,h);\0A            GUIUtility.RotateAroundPivot((float)angle,rect.center);\0A            GUI.DrawTexture(rect,textures[path]);\0A            GUI.matrix=saved;\0A        });\0A    }\0A    static Vector3 world(Vector3 v) => new Vector3(v.x,v.y,-v.z);\0A    void f_set_camera_3d(Vector3 eye,Vector3 target,double fov) {\0A        if(!view){\0A            view=new GameObject(\22Breeze camera\22).AddComponent<Camera>();\0A            view.depth=100;\0A            view.nearClipPlane=.1f;\0A            view.farClipPlane=500;\0A            view.clearFlags=CameraClearFlags.SolidColor;\0A        }\0A        if(backdrop!=null)view.backgroundColor=parse(backdrop);\0A        view.fieldOfView=(float)fov;\0A        view.transform.position=world(eye);\0A        view.transform.LookAt(world(target));\0A        if(!sun)f_set_light_dir(new Vector3(-.45f,.9f,.5f));\0A    }\0A    void f_set_light_dir(Vector3 dir) {\0A        if(!sun){\0A            sun=new GameObject(\22Breeze sun\22).AddComponent<Light>();\0A            sun.type=LightType.Directional;\0A        }\0A        sun.transform.forward=-world(dir);\0A    }\0A    static void releaseShape(GameObject go) {\0A        if(go.name==\22Mesh\22)Destroy(go.GetComponent<MeshFilter>().sharedMesh);\0A        Destroy(go.GetComponent<MeshRenderer>().sharedMaterial);\0A        Destroy(go);\0A    }\0A    GameObject shape(string kind,Vector3 p,Vector3 size,Vector3 r,string color) {\0A        if(used==shapes.Count)shapes.Add(null);\0A        var go=shapes[used];\0A        if(!go || go.name!=kind){\0A            if(go)releaseShape(go);\0A            if(kind==\22Mesh\22){\0A                go=new GameObject(kind);\0A                go.AddComponent<MeshFilter>().sharedMesh=new Mesh();\0A                go.AddComponent<MeshRenderer>();\0A            }else{\0A                go=GameObject.CreatePrimitive((PrimitiveType)System.Enum.Parse(typeof(PrimitiveType),kind));\0A                go.name=kind;\0A                Destroy(go.GetComponent<Collider>());\0A            }\0A            var shader=UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline ?\0A                Shader.Find(\22Universal Render Pipeline/Lit\22) : Shader.Find(\22Standard\22);\0A            go.GetComponent<MeshRenderer>().sharedMaterial=new Material(shader);\0A            shapes[used]=go;\0A        }\0A        used++;\0A        go.SetActive(true);\0A        go.transform.position=world(p);\0A        go.transform.localScale=size;\0A        go.transform.rotation=Quaternion.AngleAxis(r.z,Vector3.forward)*\0A            Quaternion.AngleAxis(-r.y,Vector3.up)*Quaternion.AngleAxis(-r.x,Vector3.right);\0A        go.GetComponent<MeshRenderer>().sharedMaterial.color=parse(color);\0A        return go;\0A    }\0A    void f_draw_cube(Vector3 p,Vector3 size,Vector3 r,string c) => shape(\22Cube\22,p,size,r,c);\0A    void f_draw_plane(Vector3 p,Vector2 size,string c) => shape(\22Plane\22,p,new Vector3(size.x/10,1,size.y/10),Vector3.zero,c);\0A    void f_draw_sphere(Vector3 p,double radius,string c) => shape(\22Sphere\22,p,Vector3.one*(float)(2*radius),Vector3.zero,c);\0A    void f_draw_mesh(List<Vector3> points,Vector3 p,Vector3 size,Vector3 r,string c) {\0A        var mesh=shape(\22Mesh\22,p,size,r,c).GetComponent<MeshFilter>().sharedMesh;\0A        var vertices=new Vector3[points.Count/3*3];\0A        var indices=new int[vertices.Length];\0A        for(int i=0;i<indices.Length;i++){\0A            vertices[i]=world(points[i]);\0A            indices[i]=i-i%3+2-i%3;\0A        }\0A        mesh.Clear();\0A        mesh.vertices=vertices;\0A        mesh.triangles=indices;\0A        mesh.RecalculateNormals();\0A    }\0A    void OnDisable(){\0A        foreach(var go in shapes)if(go)releaseShape(go);\0A        shapes.Clear();\0A        if(view)Destroy(view.gameObject);\0A        if(sun)Destroy(sun.gameObject);\0A    }\0A    void releaseTextures(){foreach(var texture in textures.Values)Destroy(texture);}\0A\00"
@s2749 = private unnamed_addr constant [5 x i8] c"draw\00"
@s2755 = private unnamed_addr constant [62 x i8] c"\0Avoid LateUpdate(){ beginScene(); event_draw(); endScene(); }\00"
@s2764 = private unnamed_addr constant [38 x i8] c"\0Avoid OnDestroy(){releaseTextures();}\00"
@s2779 = private unnamed_addr constant [31 x i8] c"\0Avoid OnGUI(){ event_draw(); }\00"
@s2792 = private unnamed_addr constant [15 x i8] c"event_collide(\00"
@s2795 = private unnamed_addr constant [14 x i8] c"event_collide\00"
@s2806 = private unnamed_addr constant [20 x i8] c"hit.gameObject.name\00"
@s2814 = private unnamed_addr constant [3 x i8] c");\00"
@s2817 = private unnamed_addr constant [2878 x i8] c"    Rigidbody cachedBody;\0A    Rigidbody Body {\0A        get {\0A            if (!cachedBody) {\0A                cachedBody = GetComponent<Rigidbody>();\0A                if (!cachedBody) cachedBody = gameObject.AddComponent<Rigidbody>();\0A            }\0A            return cachedBody;\0A        }\0A    }\0A    bool localGravity;\0A    float gravity;\0A    readonly System.Collections.Generic.HashSet<Collider> supports =\0A        new System.Collections.Generic.HashSet<Collider>();\0A    readonly System.Collections.Generic.List<GameObject> platforms =\0A        new System.Collections.Generic.List<GameObject>();\0A\0A    void f_body(double x,double y,double w,double h) {\0A        var shape = GetComponent<BoxCollider>();\0A        if (!shape) shape = gameObject.AddComponent<BoxCollider>();\0A        shape.size = new Vector3((float)w,(float)h,1);\0A        Body.constraints = RigidbodyConstraints.FreezeRotation | RigidbodyConstraints.FreezePositionZ;\0A        Body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;\0A        Body.position = new Vector3((float)x,(float)y,0);\0A        Body.linearVelocity = Vector3.zero;\0A        Body.sleepThreshold = 0;\0A        supports.Clear();\0A    }\0A    void f_platform(string title,double x,double y,double w,double h) {\0A        var solid = new GameObject(title);\0A        solid.transform.position = new Vector3((float)x,(float)y,0);\0A        solid.AddComponent<BoxCollider>().size = new Vector3((float)w,(float)h,2);\0A        platforms.Add(solid);\0A    }\0A    void OnDestroy() {\0A        foreach (var solid in platforms) if (solid) Destroy(solid);\0A    }\0A    double f_body_x() => Body.position.x;\0A    double f_body_y() => Body.position.y;\0A    void f_set_velocity(double x,double y,double z) {\0A        Body.linearVelocity = new Vector3((float)x,(float)y,(float)z);\0A        if (y>0) supports.Clear();\0A    }\0A    void f_apply_force(double x,double y,double z) {\0A        Body.AddForce(new Vector3((float)x,(float)y,(float)z),ForceMode.VelocityChange);\0A        if (y>0) supports.Clear();\0A    }\0A    void f_set_gravity(double g) {\0A        Body.useGravity = false;\0A        gravity = (float)g;\0A        localGravity = true;\0A    }\0A    void FixedUpdate() {\0A        if (localGravity) Body.AddForce(Vector3.down*gravity,ForceMode.Acceleration);\0A    }\0A    bool f_is_grounded() {\0A        var controller = GetComponent<CharacterController>();\0A        if (controller) return controller.isGrounded;\0A        return supports.Count>0;\0A    }\0A    void TrackSupport(Collision hit) {\0A        supports.Remove(hit.collider);\0A        for (int i=0;i<hit.contactCount;i++)\0A            if (hit.GetContact(i).normal.y>0.55f) { supports.Add(hit.collider); break; }\0A    }\0A    void OnCollisionEnter(Collision hit) {\0A        TrackSupport(hit);\0A        @HOOK\0A    }\0A    void OnCollisionStay(Collision hit) => TrackSupport(hit);\0A    void OnCollisionExit(Collision hit) => supports.Remove(hit.collider);\0A\00"
@s2819 = private unnamed_addr constant [6 x i8] c"@HOOK\00"
@s2828 = private unnamed_addr constant [19 x i8] c"void OnDestroy() {\00"
@s2830 = private unnamed_addr constant [38 x i8] c"void OnDestroy() { releaseTextures();\00"
@s2840 = private unnamed_addr constant [7 x i8] c"@CLASS\00"
define ptr @f_unity_export(ptr %p0) {
  %b_body_text = alloca ptr
  %b_result = alloca ptr
  %b_template = alloca ptr
  %b_short_2771 = alloca ptr
  %b_hook = alloca ptr
  %b_support = alloca ptr
  store ptr %p0, ptr %b_body_text
  %r2697 = load ptr, ptr %b_body_text
  store ptr %r2697, ptr %b_result
  %r2699 = load ptr, ptr @b_events
  %r2701 = call ptr @rt(i32 73, ptr @s2700, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2702 = call ptr @rt(i32 35, ptr %r2699, ptr %r2701, ptr null, ptr null, ptr null, ptr null)
  %r2703 = call i1 @truth(ptr %r2702)
  br i1 %r2703, label %yes2698, label %no2698
yes2698:
  %r2704 = load ptr, ptr %b_result
  %r2705 = load ptr, ptr %b_result
  %r2707 = call ptr @rt(i32 73, ptr @s2706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2708 = call ptr @rt(i32 3, ptr %r2705, ptr %r2707, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2708, ptr %b_result
  br label %done2698
no2698:
  br label %done2698
done2698:
  %r2710 = load ptr, ptr @b_events
  %r2711 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2712 = call ptr @rt(i32 35, ptr %r2710, ptr %r2711, ptr null, ptr null, ptr null, ptr null)
  %r2713 = call i1 @truth(ptr %r2712)
  br i1 %r2713, label %yes2709, label %no2709
yes2709:
  %r2714 = load ptr, ptr %b_result
  %r2715 = load ptr, ptr %b_result
  %r2717 = call ptr @rt(i32 73, ptr @s2716, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2718 = call ptr @rt(i32 3, ptr %r2715, ptr %r2717, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2718, ptr %b_result
  br label %done2709
no2709:
  br label %done2709
done2709:
  %r2720 = call ptr @rt(i32 73, ptr @s2719, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2720, ptr %b_template
  %r2722 = load ptr, ptr @b_graphics
  %r2723 = call i1 @truth(ptr %r2722)
  br i1 %r2723, label %yes2721, label %no2721
yes2721:
  %r2724 = load ptr, ptr %b_template
  %r2725 = load ptr, ptr %b_template
  %r2727 = call ptr @rt(i32 73, ptr @s2726, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2729 = call ptr @rt(i32 73, ptr @s2728, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2730 = call ptr @rt(i32 61, ptr %r2725, ptr %r2727, ptr %r2729, ptr null, ptr null, ptr null)
  %r2732 = call ptr @rt(i32 73, ptr @s2731, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2734 = call ptr @rt(i32 73, ptr @s2733, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2735 = call ptr @rt(i32 61, ptr %r2730, ptr %r2732, ptr %r2734, ptr null, ptr null, ptr null)
  %r2737 = call ptr @rt(i32 73, ptr @s2736, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2738 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2739 = call ptr @rt(i32 61, ptr %r2735, ptr %r2737, ptr %r2738, ptr null, ptr null, ptr null)
  store ptr %r2739, ptr %b_template
  %r2740 = load ptr, ptr %b_result
  %r2741 = load ptr, ptr %b_result
  %r2742 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2743 = call ptr @rt(i32 3, ptr %r2741, ptr %r2742, ptr null, ptr null, ptr null, ptr null)
  %r2745 = call ptr @rt(i32 73, ptr @s2744, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2746 = call ptr @rt(i32 3, ptr %r2743, ptr %r2745, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2746, ptr %b_result
  %r2748 = load ptr, ptr @b_events
  %r2750 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2751 = call ptr @rt(i32 35, ptr %r2748, ptr %r2750, ptr null, ptr null, ptr null, ptr null)
  %r2752 = call i1 @truth(ptr %r2751)
  br i1 %r2752, label %yes2747, label %no2747
yes2747:
  %r2753 = load ptr, ptr %b_result
  %r2754 = load ptr, ptr %b_result
  %r2756 = call ptr @rt(i32 73, ptr @s2755, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2757 = call ptr @rt(i32 3, ptr %r2754, ptr %r2756, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2757, ptr %b_result
  br label %done2747
no2747:
  br label %done2747
done2747:
  %r2759 = load ptr, ptr @b_physics
  %r2760 = call ptr @rt(i32 50, ptr %r2759, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2761 = call i1 @truth(ptr %r2760)
  br i1 %r2761, label %yes2758, label %no2758
yes2758:
  %r2762 = load ptr, ptr %b_result
  %r2763 = load ptr, ptr %b_result
  %r2765 = call ptr @rt(i32 73, ptr @s2764, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2766 = call ptr @rt(i32 3, ptr %r2763, ptr %r2765, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2766, ptr %b_result
  br label %done2758
no2758:
  br label %done2758
done2758:
  br label %done2721
no2721:
  br label %done2721
done2721:
  %r2768 = load ptr, ptr @b_events
  %r2769 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2770 = call ptr @rt(i32 35, ptr %r2768, ptr %r2769, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2770, ptr %b_short_2771
  %r2772 = call i1 @truth(ptr %r2770)
  br i1 %r2772, label %rhs2771, label %end2771
rhs2771:
  %r2773 = load ptr, ptr @b_graphics
  %r2774 = call ptr @rt(i32 50, ptr %r2773, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2774, ptr %b_short_2771
  br label %end2771
end2771:
  %r2775 = load ptr, ptr %b_short_2771
  %r2776 = call i1 @truth(ptr %r2775)
  br i1 %r2776, label %yes2767, label %no2767
yes2767:
  %r2777 = load ptr, ptr %b_result
  %r2778 = load ptr, ptr %b_result
  %r2780 = call ptr @rt(i32 73, ptr @s2779, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2781 = call ptr @rt(i32 3, ptr %r2778, ptr %r2780, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2781, ptr %b_result
  br label %done2767
no2767:
  br label %done2767
done2767:
  %r2783 = load ptr, ptr @b_physics
  %r2784 = call i1 @truth(ptr %r2783)
  br i1 %r2784, label %yes2782, label %no2782
yes2782:
  %r2785 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2785, ptr %b_hook
  %r2787 = load ptr, ptr @b_events
  %r2788 = call ptr @rt(i32 73, ptr @s1599, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2789 = call ptr @rt(i32 35, ptr %r2787, ptr %r2788, ptr null, ptr null, ptr null, ptr null)
  %r2790 = call i1 @truth(ptr %r2789)
  br i1 %r2790, label %yes2786, label %no2786
yes2786:
  %r2791 = load ptr, ptr %b_hook
  %r2793 = call ptr @rt(i32 73, ptr @s2792, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2794 = load ptr, ptr @b_functions
  %r2796 = call ptr @rt(i32 73, ptr @s2795, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2797 = call ptr @rt(i32 31, ptr %r2794, ptr %r2796, ptr null, ptr null, ptr null, ptr null)
  %r2798 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2799 = call ptr @rt(i32 31, ptr %r2797, ptr %r2798, ptr null, ptr null, ptr null, ptr null)
  %r2800 = call ptr @rt(i32 44, ptr %r2799, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2801 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2802 = call double @br_float(ptr %r2800)
  %r2803 = call double @br_float(ptr %r2801)
  %r2804 = fcmp ogt double %r2802, %r2803
  %r2805 = call ptr @br_bool(i1 %r2804)
  %r2807 = call ptr @rt(i32 73, ptr @s2806, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2808 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2809 = call ptr @f_choose(ptr %r2805, ptr %r2807, ptr %r2808)
  %r2811 = load ptr, ptr @br_error
  %r2812 = icmp ne ptr %r2811, null
  br i1 %r2812, label %error, label %ok2810
ok2810:
  %r2813 = call ptr @rt(i32 3, ptr %r2793, ptr %r2809, ptr null, ptr null, ptr null, ptr null)
  %r2815 = call ptr @rt(i32 73, ptr @s2814, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2816 = call ptr @rt(i32 3, ptr %r2813, ptr %r2815, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2816, ptr %b_hook
  br label %done2786
no2786:
  br label %done2786
done2786:
  %r2818 = call ptr @rt(i32 73, ptr @s2817, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2820 = call ptr @rt(i32 73, ptr @s2819, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2821 = load ptr, ptr %b_hook
  %r2822 = call ptr @rt(i32 61, ptr %r2818, ptr %r2820, ptr %r2821, ptr null, ptr null, ptr null)
  store ptr %r2822, ptr %b_support
  %r2824 = load ptr, ptr @b_graphics
  %r2825 = call i1 @truth(ptr %r2824)
  br i1 %r2825, label %yes2823, label %no2823
yes2823:
  %r2826 = load ptr, ptr %b_support
  %r2827 = load ptr, ptr %b_support
  %r2829 = call ptr @rt(i32 73, ptr @s2828, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2831 = call ptr @rt(i32 73, ptr @s2830, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2832 = call ptr @rt(i32 61, ptr %r2827, ptr %r2829, ptr %r2831, ptr null, ptr null, ptr null)
  store ptr %r2832, ptr %b_support
  br label %done2823
no2823:
  br label %done2823
done2823:
  %r2833 = load ptr, ptr %b_result
  %r2834 = load ptr, ptr %b_result
  %r2835 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2836 = call ptr @rt(i32 3, ptr %r2834, ptr %r2835, ptr null, ptr null, ptr null, ptr null)
  %r2837 = load ptr, ptr %b_support
  %r2838 = call ptr @rt(i32 3, ptr %r2836, ptr %r2837, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2838, ptr %b_result
  br label %done2782
no2782:
  br label %done2782
done2782:
  %r2839 = load ptr, ptr %b_template
  %r2841 = call ptr @rt(i32 73, ptr @s2840, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2842 = load ptr, ptr @b_component
  %r2843 = call ptr @rt(i32 61, ptr %r2839, ptr %r2841, ptr %r2842, ptr null, ptr null, ptr null)
  %r2844 = call ptr @rt(i32 73, ptr @s2458, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2845 = load ptr, ptr %b_result
  %r2846 = call ptr @rt(i32 61, ptr %r2843, ptr %r2844, ptr %r2845, ptr null, ptr null, ptr null)
  ret ptr %r2846
after2847:
  ret ptr null
error:
  ret ptr null
}
@s2851 = private unnamed_addr constant [3 x i8] c"or\00"
@s2859 = private unnamed_addr constant [4 x i8] c"and\00"
define ptr @f_priority(ptr %p0) {
  %b_op = alloca ptr
  %b_rank = alloca ptr
  %b_short_2869 = alloca ptr
  %b_short_2875 = alloca ptr
  %b_short_2881 = alloca ptr
  %b_short_2887 = alloca ptr
  %b_short_2893 = alloca ptr
  %b_short_2906 = alloca ptr
  %b_short_2919 = alloca ptr
  %b_short_2925 = alloca ptr
  store ptr %p0, ptr %b_op
  %r2848 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2848, ptr %b_rank
  %r2850 = load ptr, ptr %b_op
  %r2852 = call ptr @rt(i32 73, ptr @s2851, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2853 = call ptr @rt(i32 8, ptr %r2850, ptr %r2852, ptr null, ptr null, ptr null, ptr null)
  %r2854 = call i1 @truth(ptr %r2853)
  br i1 %r2854, label %yes2849, label %no2849
yes2849:
  %r2855 = load ptr, ptr %b_rank
  %r2856 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2856, ptr %b_rank
  br label %done2849
no2849:
  br label %done2849
done2849:
  %r2858 = load ptr, ptr %b_op
  %r2860 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2861 = call ptr @rt(i32 8, ptr %r2858, ptr %r2860, ptr null, ptr null, ptr null, ptr null)
  %r2862 = call i1 @truth(ptr %r2861)
  br i1 %r2862, label %yes2857, label %no2857
yes2857:
  %r2863 = load ptr, ptr %b_rank
  %r2864 = call ptr @rt(i32 51, ptr @s929, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2864, ptr %b_rank
  br label %done2857
no2857:
  br label %done2857
done2857:
  %r2866 = load ptr, ptr %b_op
  %r2867 = call ptr @rt(i32 73, ptr @s112, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2868 = call ptr @rt(i32 8, ptr %r2866, ptr %r2867, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2868, ptr %b_short_2869
  %r2870 = call i1 @truth(ptr %r2868)
  br i1 %r2870, label %end2869, label %rhs2869
rhs2869:
  %r2871 = load ptr, ptr %b_op
  %r2872 = call ptr @rt(i32 73, ptr @s117, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2873 = call ptr @rt(i32 8, ptr %r2871, ptr %r2872, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2873, ptr %b_short_2869
  br label %end2869
end2869:
  %r2874 = load ptr, ptr %b_short_2869
  store ptr %r2874, ptr %b_short_2875
  %r2876 = call i1 @truth(ptr %r2874)
  br i1 %r2876, label %end2875, label %rhs2875
rhs2875:
  %r2877 = load ptr, ptr %b_op
  %r2878 = call ptr @rt(i32 73, ptr @s102, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2879 = call ptr @rt(i32 8, ptr %r2877, ptr %r2878, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2879, ptr %b_short_2875
  br label %end2875
end2875:
  %r2880 = load ptr, ptr %b_short_2875
  store ptr %r2880, ptr %b_short_2881
  %r2882 = call i1 @truth(ptr %r2880)
  br i1 %r2882, label %end2881, label %rhs2881
rhs2881:
  %r2883 = load ptr, ptr %b_op
  %r2884 = call ptr @rt(i32 73, ptr @s107, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2885 = call ptr @rt(i32 8, ptr %r2883, ptr %r2884, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2885, ptr %b_short_2881
  br label %end2881
end2881:
  %r2886 = load ptr, ptr %b_short_2881
  store ptr %r2886, ptr %b_short_2887
  %r2888 = call i1 @truth(ptr %r2886)
  br i1 %r2888, label %end2887, label %rhs2887
rhs2887:
  %r2889 = load ptr, ptr %b_op
  %r2890 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2891 = call ptr @rt(i32 8, ptr %r2889, ptr %r2890, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2891, ptr %b_short_2887
  br label %end2887
end2887:
  %r2892 = load ptr, ptr %b_short_2887
  store ptr %r2892, ptr %b_short_2893
  %r2894 = call i1 @truth(ptr %r2892)
  br i1 %r2894, label %end2893, label %rhs2893
rhs2893:
  %r2895 = load ptr, ptr %b_op
  %r2896 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2897 = call ptr @rt(i32 8, ptr %r2895, ptr %r2896, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2897, ptr %b_short_2893
  br label %end2893
end2893:
  %r2898 = load ptr, ptr %b_short_2893
  %r2899 = call i1 @truth(ptr %r2898)
  br i1 %r2899, label %yes2865, label %no2865
yes2865:
  %r2900 = load ptr, ptr %b_rank
  %r2901 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2901, ptr %b_rank
  br label %done2865
no2865:
  br label %done2865
done2865:
  %r2903 = load ptr, ptr %b_op
  %r2904 = call ptr @rt(i32 73, ptr @s67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2905 = call ptr @rt(i32 8, ptr %r2903, ptr %r2904, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2905, ptr %b_short_2906
  %r2907 = call i1 @truth(ptr %r2905)
  br i1 %r2907, label %end2906, label %rhs2906
rhs2906:
  %r2908 = load ptr, ptr %b_op
  %r2909 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2910 = call ptr @rt(i32 8, ptr %r2908, ptr %r2909, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2910, ptr %b_short_2906
  br label %end2906
end2906:
  %r2911 = load ptr, ptr %b_short_2906
  %r2912 = call i1 @truth(ptr %r2911)
  br i1 %r2912, label %yes2902, label %no2902
yes2902:
  %r2913 = load ptr, ptr %b_rank
  %r2914 = call ptr @rt(i32 51, ptr @s553, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2914, ptr %b_rank
  br label %done2902
no2902:
  br label %done2902
done2902:
  %r2916 = load ptr, ptr %b_op
  %r2917 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2918 = call ptr @rt(i32 8, ptr %r2916, ptr %r2917, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2918, ptr %b_short_2919
  %r2920 = call i1 @truth(ptr %r2918)
  br i1 %r2920, label %end2919, label %rhs2919
rhs2919:
  %r2921 = load ptr, ptr %b_op
  %r2922 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2923 = call ptr @rt(i32 8, ptr %r2921, ptr %r2922, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2923, ptr %b_short_2919
  br label %end2919
end2919:
  %r2924 = load ptr, ptr %b_short_2919
  store ptr %r2924, ptr %b_short_2925
  %r2926 = call i1 @truth(ptr %r2924)
  br i1 %r2926, label %end2925, label %rhs2925
rhs2925:
  %r2927 = load ptr, ptr %b_op
  %r2928 = call ptr @rt(i32 73, ptr @s87, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2929 = call ptr @rt(i32 8, ptr %r2927, ptr %r2928, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2929, ptr %b_short_2925
  br label %end2925
end2925:
  %r2930 = load ptr, ptr %b_short_2925
  %r2931 = call i1 @truth(ptr %r2930)
  br i1 %r2931, label %yes2915, label %no2915
yes2915:
  %r2932 = load ptr, ptr %b_rank
  %r2933 = call ptr @rt(i32 51, ptr @s1202, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2933, ptr %b_rank
  br label %done2915
no2915:
  br label %done2915
done2915:
  %r2934 = load ptr, ptr %b_rank
  ret ptr %r2934
after2935:
  ret ptr null
error:
  ret ptr null
}
@s3050 = private unnamed_addr constant [6 x i8] c".tag \00"
@s3059 = private unnamed_addr constant [6 x i8] c".tag)\00"
@s3098 = private unnamed_addr constant [5 x i8] c" && \00"
@s3100 = private unnamed_addr constant [5 x i8] c" || \00"
@s3147 = private unnamed_addr constant [25 x i8] c"invalid vector operation\00"
@s3153 = private unnamed_addr constant [4 x i8] c"add\00"
@s3161 = private unnamed_addr constant [4 x i8] c"sub\00"
@s3174 = private unnamed_addr constant [6 x i8] c"scale\00"
@s3176 = private unnamed_addr constant [4 x i8] c"mul\00"
@s3193 = private unnamed_addr constant [7 x i8] c"divide\00"
@s3195 = private unnamed_addr constant [4 x i8] c"div\00"
@s3202 = private unnamed_addr constant [3 x i8] c"v_\00"
@s3239 = private unnamed_addr constant [25 x i8] c"invalid binary operation\00"
define ptr @f_binary(ptr %p0, ptr %p1, ptr %p2) {
  %b_left = alloca ptr
  %b_op = alloca ptr
  %b_right = alloca ptr
  %b_ty = alloca ptr
  %b_a = alloca ptr
  %b_b = alloca ptr
  %b_code = alloca ptr
  %b_short_2962 = alloca ptr
  %b_short_2968 = alloca ptr
  %b_short_2975 = alloca ptr
  %b_swap = alloca ptr
  %b_short_3005 = alloca ptr
  %b_vector = alloca ptr
  %b_short_3027 = alloca ptr
  %b_short_3035 = alloca ptr
  %b_short_3068 = alloca ptr
  %b_short_3121 = alloca ptr
  %b_short_3128 = alloca ptr
  %b_short_3133 = alloca ptr
  %b_short_3141 = alloca ptr
  %b_method = alloca ptr
  %b_short_3221 = alloca ptr
  %b_short_3226 = alloca ptr
  %b_short_3231 = alloca ptr
  %b_short_3256 = alloca ptr
  %b_short_3264 = alloca ptr
  store ptr %p0, ptr %b_left
  store ptr %p1, ptr %b_op
  store ptr %p2, ptr %b_right
  %r2936 = load ptr, ptr %b_left
  %r2937 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2938 = call ptr @rt(i32 31, ptr %r2936, ptr %r2937, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2938, ptr %b_ty
  %r2939 = load ptr, ptr %b_left
  %r2940 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2941 = call ptr @rt(i32 31, ptr %r2939, ptr %r2940, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2941, ptr %b_a
  %r2942 = load ptr, ptr %b_right
  %r2943 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2944 = call ptr @rt(i32 31, ptr %r2942, ptr %r2943, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2944, ptr %b_b
  %r2945 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2946 = load ptr, ptr %b_a
  %r2947 = call ptr @rt(i32 3, ptr %r2945, ptr %r2946, ptr null, ptr null, ptr null, ptr null)
  %r2948 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2949 = call ptr @rt(i32 3, ptr %r2947, ptr %r2948, ptr null, ptr null, ptr null, ptr null)
  %r2950 = load ptr, ptr %b_op
  %r2951 = call ptr @rt(i32 3, ptr %r2949, ptr %r2950, ptr null, ptr null, ptr null, ptr null)
  %r2952 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2953 = call ptr @rt(i32 3, ptr %r2951, ptr %r2952, ptr null, ptr null, ptr null, ptr null)
  %r2954 = load ptr, ptr %b_b
  %r2955 = call ptr @rt(i32 3, ptr %r2953, ptr %r2954, ptr null, ptr null, ptr null, ptr null)
  %r2956 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2957 = call ptr @rt(i32 3, ptr %r2955, ptr %r2956, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2957, ptr %b_code
  %r2959 = load ptr, ptr %b_op
  %r2960 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2961 = call ptr @rt(i32 8, ptr %r2959, ptr %r2960, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2961, ptr %b_short_2962
  %r2963 = call i1 @truth(ptr %r2961)
  br i1 %r2963, label %rhs2962, label %end2962
rhs2962:
  %r2964 = load ptr, ptr %b_ty
  %r2965 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2966 = call ptr @rt(i32 8, ptr %r2964, ptr %r2965, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2966, ptr %b_short_2962
  br label %end2962
end2962:
  %r2967 = load ptr, ptr %b_short_2962
  store ptr %r2967, ptr %b_short_2968
  %r2969 = call i1 @truth(ptr %r2967)
  br i1 %r2969, label %rhs2968, label %end2968
rhs2968:
  %r2970 = load ptr, ptr %b_right
  %r2971 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2972 = call ptr @rt(i32 31, ptr %r2970, ptr %r2971, ptr null, ptr null, ptr null, ptr null)
  %r2973 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2974 = call ptr @rt(i32 8, ptr %r2972, ptr %r2973, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2974, ptr %b_short_2975
  %r2976 = call i1 @truth(ptr %r2974)
  br i1 %r2976, label %end2975, label %rhs2975
rhs2975:
  %r2977 = load ptr, ptr %b_right
  %r2978 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2979 = call ptr @rt(i32 31, ptr %r2977, ptr %r2978, ptr null, ptr null, ptr null, ptr null)
  %r2980 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2981 = call ptr @rt(i32 8, ptr %r2979, ptr %r2980, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2981, ptr %b_short_2975
  br label %end2975
end2975:
  %r2982 = load ptr, ptr %b_short_2975
  store ptr %r2982, ptr %b_short_2968
  br label %end2968
end2968:
  %r2983 = load ptr, ptr %b_short_2968
  %r2984 = call i1 @truth(ptr %r2983)
  br i1 %r2984, label %yes2958, label %no2958
yes2958:
  %r2985 = load ptr, ptr %b_left
  store ptr %r2985, ptr %b_swap
  %r2986 = load ptr, ptr %b_left
  %r2987 = load ptr, ptr %b_right
  store ptr %r2987, ptr %b_left
  %r2988 = load ptr, ptr %b_right
  %r2989 = load ptr, ptr %b_swap
  store ptr %r2989, ptr %b_right
  %r2990 = load ptr, ptr %b_ty
  %r2991 = load ptr, ptr %b_left
  %r2992 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2993 = call ptr @rt(i32 31, ptr %r2991, ptr %r2992, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2993, ptr %b_ty
  %r2994 = load ptr, ptr %b_a
  %r2995 = load ptr, ptr %b_left
  %r2996 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r2997 = call ptr @rt(i32 31, ptr %r2995, ptr %r2996, ptr null, ptr null, ptr null, ptr null)
  store ptr %r2997, ptr %b_a
  %r2998 = load ptr, ptr %b_b
  %r2999 = load ptr, ptr %b_right
  %r3000 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3001 = call ptr @rt(i32 31, ptr %r2999, ptr %r3000, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3001, ptr %b_b
  br label %done2958
no2958:
  br label %done2958
done2958:
  %r3002 = load ptr, ptr %b_ty
  %r3003 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3004 = call ptr @rt(i32 8, ptr %r3002, ptr %r3003, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3004, ptr %b_short_3005
  %r3006 = call i1 @truth(ptr %r3004)
  br i1 %r3006, label %end3005, label %rhs3005
rhs3005:
  %r3007 = load ptr, ptr %b_ty
  %r3008 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3009 = call ptr @rt(i32 8, ptr %r3007, ptr %r3008, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3009, ptr %b_short_3005
  br label %end3005
end3005:
  %r3010 = load ptr, ptr %b_short_3005
  store ptr %r3010, ptr %b_vector
  %r3012 = load ptr, ptr %b_op
  %r3013 = call ptr @f_priority(ptr %r3012)
  %r3015 = load ptr, ptr @br_error
  %r3016 = icmp ne ptr %r3015, null
  br i1 %r3016, label %error, label %ok3014
ok3014:
  %r3017 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3018 = call double @br_float(ptr %r3013)
  %r3019 = call double @br_float(ptr %r3017)
  %r3020 = fcmp ole double %r3018, %r3019
  %r3021 = call ptr @br_bool(i1 %r3020)
  %r3022 = call i1 @truth(ptr %r3021)
  br i1 %r3022, label %yes3011, label %no3011
yes3011:
  %r3024 = load ptr, ptr @b_target
  %r3025 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3026 = call ptr @rt(i32 8, ptr %r3024, ptr %r3025, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3026, ptr %b_short_3027
  %r3028 = call i1 @truth(ptr %r3026)
  br i1 %r3028, label %rhs3027, label %end3027
rhs3027:
  %r3029 = load ptr, ptr @b_enums
  %r3030 = load ptr, ptr %b_left
  %r3031 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3032 = call ptr @rt(i32 31, ptr %r3030, ptr %r3031, ptr null, ptr null, ptr null, ptr null)
  %r3033 = call ptr @rt(i32 35, ptr %r3029, ptr %r3032, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3033, ptr %b_short_3027
  br label %end3027
end3027:
  %r3034 = load ptr, ptr %b_short_3027
  store ptr %r3034, ptr %b_short_3035
  %r3036 = call i1 @truth(ptr %r3034)
  br i1 %r3036, label %rhs3035, label %end3035
rhs3035:
  %r3037 = load ptr, ptr %b_left
  %r3038 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3039 = call ptr @rt(i32 31, ptr %r3037, ptr %r3038, ptr null, ptr null, ptr null, ptr null)
  %r3040 = load ptr, ptr %b_right
  %r3041 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3042 = call ptr @rt(i32 31, ptr %r3040, ptr %r3041, ptr null, ptr null, ptr null, ptr null)
  %r3043 = call ptr @rt(i32 8, ptr %r3039, ptr %r3042, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3043, ptr %b_short_3035
  br label %end3035
end3035:
  %r3044 = load ptr, ptr %b_short_3035
  %r3045 = call i1 @truth(ptr %r3044)
  br i1 %r3045, label %yes3023, label %no3023
yes3023:
  %r3046 = load ptr, ptr %b_code
  %r3047 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3048 = load ptr, ptr %b_a
  %r3049 = call ptr @rt(i32 3, ptr %r3047, ptr %r3048, ptr null, ptr null, ptr null, ptr null)
  %r3051 = call ptr @rt(i32 73, ptr @s3050, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3052 = call ptr @rt(i32 3, ptr %r3049, ptr %r3051, ptr null, ptr null, ptr null, ptr null)
  %r3053 = load ptr, ptr %b_op
  %r3054 = call ptr @rt(i32 3, ptr %r3052, ptr %r3053, ptr null, ptr null, ptr null, ptr null)
  %r3055 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3056 = call ptr @rt(i32 3, ptr %r3054, ptr %r3055, ptr null, ptr null, ptr null, ptr null)
  %r3057 = load ptr, ptr %b_b
  %r3058 = call ptr @rt(i32 3, ptr %r3056, ptr %r3057, ptr null, ptr null, ptr null, ptr null)
  %r3060 = call ptr @rt(i32 73, ptr @s3059, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3061 = call ptr @rt(i32 3, ptr %r3058, ptr %r3060, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3061, ptr %b_code
  br label %done3023
no3023:
  br label %done3023
done3023:
  %r3062 = load ptr, ptr %b_ty
  %r3063 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3063, ptr %b_ty
  %r3065 = load ptr, ptr %b_op
  %r3066 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3067 = call ptr @rt(i32 8, ptr %r3065, ptr %r3066, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3067, ptr %b_short_3068
  %r3069 = call i1 @truth(ptr %r3067)
  br i1 %r3069, label %end3068, label %rhs3068
rhs3068:
  %r3070 = load ptr, ptr %b_op
  %r3071 = call ptr @rt(i32 73, ptr @s2851, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3072 = call ptr @rt(i32 8, ptr %r3070, ptr %r3071, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3072, ptr %b_short_3068
  br label %end3068
end3068:
  %r3073 = load ptr, ptr %b_short_3068
  %r3074 = call i1 @truth(ptr %r3073)
  br i1 %r3074, label %yes3064, label %no3064
yes3064:
  %r3075 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3076 = load ptr, ptr %b_left
  %r3077 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3078 = call ptr @rt(i32 31, ptr %r3076, ptr %r3077, ptr null, ptr null, ptr null, ptr null)
  %r3079 = call ptr @f_verify(ptr %r3075, ptr %r3078)
  %r3081 = load ptr, ptr @br_error
  %r3082 = icmp ne ptr %r3081, null
  br i1 %r3082, label %error, label %ok3080
ok3080:
  %r3083 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3084 = load ptr, ptr %b_right
  %r3085 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3086 = call ptr @rt(i32 31, ptr %r3084, ptr %r3085, ptr null, ptr null, ptr null, ptr null)
  %r3087 = call ptr @f_verify(ptr %r3083, ptr %r3086)
  %r3089 = load ptr, ptr @br_error
  %r3090 = icmp ne ptr %r3089, null
  br i1 %r3090, label %error, label %ok3088
ok3088:
  %r3091 = load ptr, ptr %b_code
  %r3092 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3093 = load ptr, ptr %b_a
  %r3094 = call ptr @rt(i32 3, ptr %r3092, ptr %r3093, ptr null, ptr null, ptr null, ptr null)
  %r3095 = load ptr, ptr %b_op
  %r3096 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3097 = call ptr @rt(i32 8, ptr %r3095, ptr %r3096, ptr null, ptr null, ptr null, ptr null)
  %r3099 = call ptr @rt(i32 73, ptr @s3098, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3101 = call ptr @rt(i32 73, ptr @s3100, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3102 = call ptr @f_choose(ptr %r3097, ptr %r3099, ptr %r3101)
  %r3104 = load ptr, ptr @br_error
  %r3105 = icmp ne ptr %r3104, null
  br i1 %r3105, label %error, label %ok3103
ok3103:
  %r3106 = call ptr @rt(i32 3, ptr %r3094, ptr %r3102, ptr null, ptr null, ptr null, ptr null)
  %r3107 = load ptr, ptr %b_b
  %r3108 = call ptr @rt(i32 3, ptr %r3106, ptr %r3107, ptr null, ptr null, ptr null, ptr null)
  %r3109 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3110 = call ptr @rt(i32 3, ptr %r3108, ptr %r3109, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3110, ptr %b_code
  br label %done3064
no3064:
  br label %done3064
done3064:
  br label %done3011
no3011:
  %r3112 = load ptr, ptr %b_vector
  %r3113 = call i1 @truth(ptr %r3112)
  br i1 %r3113, label %yes3111, label %no3111
yes3111:
  %r3114 = load ptr, ptr %b_left
  %r3115 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3116 = call ptr @rt(i32 31, ptr %r3114, ptr %r3115, ptr null, ptr null, ptr null, ptr null)
  %r3117 = load ptr, ptr %b_right
  %r3118 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3119 = call ptr @rt(i32 31, ptr %r3117, ptr %r3118, ptr null, ptr null, ptr null, ptr null)
  %r3120 = call ptr @rt(i32 8, ptr %r3116, ptr %r3119, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3120, ptr %b_short_3121
  %r3122 = call i1 @truth(ptr %r3120)
  br i1 %r3122, label %end3121, label %rhs3121
rhs3121:
  %r3123 = load ptr, ptr %b_right
  %r3124 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3125 = call ptr @rt(i32 31, ptr %r3123, ptr %r3124, ptr null, ptr null, ptr null, ptr null)
  %r3126 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3127 = call ptr @rt(i32 8, ptr %r3125, ptr %r3126, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3127, ptr %b_short_3128
  %r3129 = call i1 @truth(ptr %r3127)
  br i1 %r3129, label %rhs3128, label %end3128
rhs3128:
  %r3130 = load ptr, ptr %b_op
  %r3131 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3132 = call ptr @rt(i32 8, ptr %r3130, ptr %r3131, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3132, ptr %b_short_3133
  %r3134 = call i1 @truth(ptr %r3132)
  br i1 %r3134, label %end3133, label %rhs3133
rhs3133:
  %r3135 = load ptr, ptr %b_op
  %r3136 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3137 = call ptr @rt(i32 8, ptr %r3135, ptr %r3136, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3137, ptr %b_short_3133
  br label %end3133
end3133:
  %r3138 = load ptr, ptr %b_short_3133
  store ptr %r3138, ptr %b_short_3128
  br label %end3128
end3128:
  %r3139 = load ptr, ptr %b_short_3128
  store ptr %r3139, ptr %b_short_3121
  br label %end3121
end3121:
  %r3140 = load ptr, ptr %b_short_3121
  store ptr %r3140, ptr %b_short_3141
  %r3142 = call i1 @truth(ptr %r3140)
  br i1 %r3142, label %rhs3141, label %end3141
rhs3141:
  %r3143 = load ptr, ptr %b_op
  %r3144 = call ptr @rt(i32 73, ptr @s87, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3145 = call ptr @rt(i32 0, ptr %r3143, ptr %r3144, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3145, ptr %b_short_3141
  br label %end3141
end3141:
  %r3146 = load ptr, ptr %b_short_3141
  %r3148 = call ptr @rt(i32 73, ptr @s3147, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3149 = call ptr @f_check(ptr %r3146, ptr %r3148)
  %r3151 = load ptr, ptr @br_error
  %r3152 = icmp ne ptr %r3151, null
  br i1 %r3152, label %error, label %ok3150
ok3150:
  %r3154 = call ptr @rt(i32 73, ptr @s3153, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3154, ptr %b_method
  %r3156 = load ptr, ptr %b_op
  %r3157 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3158 = call ptr @rt(i32 8, ptr %r3156, ptr %r3157, ptr null, ptr null, ptr null, ptr null)
  %r3159 = call i1 @truth(ptr %r3158)
  br i1 %r3159, label %yes3155, label %no3155
yes3155:
  %r3160 = load ptr, ptr %b_method
  %r3162 = call ptr @rt(i32 73, ptr @s3161, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3162, ptr %b_method
  br label %done3155
no3155:
  br label %done3155
done3155:
  %r3164 = load ptr, ptr %b_op
  %r3165 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3166 = call ptr @rt(i32 8, ptr %r3164, ptr %r3165, ptr null, ptr null, ptr null, ptr null)
  %r3167 = call i1 @truth(ptr %r3166)
  br i1 %r3167, label %yes3163, label %no3163
yes3163:
  %r3168 = load ptr, ptr %b_method
  %r3169 = load ptr, ptr %b_right
  %r3170 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3171 = call ptr @rt(i32 31, ptr %r3169, ptr %r3170, ptr null, ptr null, ptr null, ptr null)
  %r3172 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3173 = call ptr @rt(i32 8, ptr %r3171, ptr %r3172, ptr null, ptr null, ptr null, ptr null)
  %r3175 = call ptr @rt(i32 73, ptr @s3174, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3177 = call ptr @rt(i32 73, ptr @s3176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3178 = call ptr @f_choose(ptr %r3173, ptr %r3175, ptr %r3177)
  %r3180 = load ptr, ptr @br_error
  %r3181 = icmp ne ptr %r3180, null
  br i1 %r3181, label %error, label %ok3179
ok3179:
  store ptr %r3178, ptr %b_method
  br label %done3163
no3163:
  br label %done3163
done3163:
  %r3183 = load ptr, ptr %b_op
  %r3184 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3185 = call ptr @rt(i32 8, ptr %r3183, ptr %r3184, ptr null, ptr null, ptr null, ptr null)
  %r3186 = call i1 @truth(ptr %r3185)
  br i1 %r3186, label %yes3182, label %no3182
yes3182:
  %r3187 = load ptr, ptr %b_method
  %r3188 = load ptr, ptr %b_right
  %r3189 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3190 = call ptr @rt(i32 31, ptr %r3188, ptr %r3189, ptr null, ptr null, ptr null, ptr null)
  %r3191 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3192 = call ptr @rt(i32 8, ptr %r3190, ptr %r3191, ptr null, ptr null, ptr null, ptr null)
  %r3194 = call ptr @rt(i32 73, ptr @s3193, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3196 = call ptr @rt(i32 73, ptr @s3195, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3197 = call ptr @f_choose(ptr %r3192, ptr %r3194, ptr %r3196)
  %r3199 = load ptr, ptr @br_error
  %r3200 = icmp ne ptr %r3199, null
  br i1 %r3200, label %error, label %ok3198
ok3198:
  store ptr %r3197, ptr %b_method
  br label %done3182
no3182:
  br label %done3182
done3182:
  %r3201 = load ptr, ptr %b_code
  %r3203 = call ptr @rt(i32 73, ptr @s3202, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3204 = load ptr, ptr %b_method
  %r3205 = call ptr @rt(i32 3, ptr %r3203, ptr %r3204, ptr null, ptr null, ptr null, ptr null)
  %r3206 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3207 = call ptr @rt(i32 3, ptr %r3205, ptr %r3206, ptr null, ptr null, ptr null, ptr null)
  %r3208 = load ptr, ptr %b_a
  %r3209 = call ptr @rt(i32 3, ptr %r3207, ptr %r3208, ptr null, ptr null, ptr null, ptr null)
  %r3210 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3211 = call ptr @rt(i32 3, ptr %r3209, ptr %r3210, ptr null, ptr null, ptr null, ptr null)
  %r3212 = load ptr, ptr %b_b
  %r3213 = call ptr @rt(i32 3, ptr %r3211, ptr %r3212, ptr null, ptr null, ptr null, ptr null)
  %r3214 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3215 = call ptr @rt(i32 3, ptr %r3213, ptr %r3214, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3215, ptr %b_code
  br label %done3111
no3111:
  %r3216 = load ptr, ptr %b_ty
  %r3217 = load ptr, ptr %b_right
  %r3218 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3219 = call ptr @rt(i32 31, ptr %r3217, ptr %r3218, ptr null, ptr null, ptr null, ptr null)
  %r3220 = call ptr @rt(i32 8, ptr %r3216, ptr %r3219, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3220, ptr %b_short_3221
  %r3222 = call i1 @truth(ptr %r3220)
  br i1 %r3222, label %rhs3221, label %end3221
rhs3221:
  %r3223 = load ptr, ptr %b_ty
  %r3224 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3225 = call ptr @rt(i32 8, ptr %r3223, ptr %r3224, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3225, ptr %b_short_3226
  %r3227 = call i1 @truth(ptr %r3225)
  br i1 %r3227, label %end3226, label %rhs3226
rhs3226:
  %r3228 = load ptr, ptr %b_ty
  %r3229 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3230 = call ptr @rt(i32 8, ptr %r3228, ptr %r3229, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3230, ptr %b_short_3231
  %r3232 = call i1 @truth(ptr %r3230)
  br i1 %r3232, label %rhs3231, label %end3231
rhs3231:
  %r3233 = load ptr, ptr %b_op
  %r3234 = call ptr @rt(i32 73, ptr @s67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3235 = call ptr @rt(i32 8, ptr %r3233, ptr %r3234, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3235, ptr %b_short_3231
  br label %end3231
end3231:
  %r3236 = load ptr, ptr %b_short_3231
  store ptr %r3236, ptr %b_short_3226
  br label %end3226
end3226:
  %r3237 = load ptr, ptr %b_short_3226
  store ptr %r3237, ptr %b_short_3221
  br label %end3221
end3221:
  %r3238 = load ptr, ptr %b_short_3221
  %r3240 = call ptr @rt(i32 73, ptr @s3239, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3241 = call ptr @f_check(ptr %r3238, ptr %r3240)
  %r3243 = load ptr, ptr @br_error
  %r3244 = icmp ne ptr %r3243, null
  br i1 %r3244, label %error, label %ok3242
ok3242:
  br label %done3111
done3111:
  br label %done3011
done3011:
  %r3246 = load ptr, ptr @b_target
  %r3247 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3248 = call ptr @rt(i32 8, ptr %r3246, ptr %r3247, ptr null, ptr null, ptr null, ptr null)
  %r3249 = call i1 @truth(ptr %r3248)
  br i1 %r3249, label %yes3245, label %no3245
yes3245:
  %r3251 = load ptr, ptr %b_left
  %r3252 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3253 = call ptr @rt(i32 31, ptr %r3251, ptr %r3252, ptr null, ptr null, ptr null, ptr null)
  %r3254 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3255 = call ptr @rt(i32 8, ptr %r3253, ptr %r3254, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3255, ptr %b_short_3256
  %r3257 = call i1 @truth(ptr %r3255)
  br i1 %r3257, label %rhs3256, label %end3256
rhs3256:
  %r3258 = load ptr, ptr %b_right
  %r3259 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3260 = call ptr @rt(i32 31, ptr %r3258, ptr %r3259, ptr null, ptr null, ptr null, ptr null)
  %r3261 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3262 = call ptr @rt(i32 8, ptr %r3260, ptr %r3261, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3262, ptr %b_short_3256
  br label %end3256
end3256:
  %r3263 = load ptr, ptr %b_short_3256
  store ptr %r3263, ptr %b_short_3264
  %r3265 = call i1 @truth(ptr %r3263)
  br i1 %r3265, label %rhs3264, label %end3264
rhs3264:
  %r3266 = load ptr, ptr @b_numeric
  %r3267 = load ptr, ptr %b_op
  %r3268 = call ptr @rt(i32 35, ptr %r3266, ptr %r3267, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3268, ptr %b_short_3264
  br label %end3264
end3264:
  %r3269 = load ptr, ptr %b_short_3264
  %r3270 = call i1 @truth(ptr %r3269)
  br i1 %r3270, label %yes3250, label %no3250
yes3250:
  %r3271 = load ptr, ptr %b_code
  %r3272 = load ptr, ptr %b_op
  %r3273 = load ptr, ptr %b_a
  %r3274 = load ptr, ptr %b_b
  %r3275 = call ptr @f_arithmetic(ptr %r3272, ptr %r3273, ptr %r3274)
  %r3277 = load ptr, ptr @br_error
  %r3278 = icmp ne ptr %r3277, null
  br i1 %r3278, label %error, label %ok3276
ok3276:
  store ptr %r3275, ptr %b_code
  br label %done3250
no3250:
  %r3279 = load ptr, ptr %b_code
  %r3280 = load ptr, ptr %b_op
  %r3281 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3282 = load ptr, ptr %b_a
  %r3283 = call ptr @rt(i32 55, ptr %r3281, ptr %r3282, ptr %r3282, ptr null, ptr null, ptr null)
  %r3284 = load ptr, ptr %b_b
  %r3285 = call ptr @rt(i32 55, ptr %r3281, ptr %r3284, ptr %r3284, ptr null, ptr null, ptr null)
  %r3286 = call ptr @f_runtime(ptr %r3280, ptr %r3281)
  %r3288 = load ptr, ptr @br_error
  %r3289 = icmp ne ptr %r3288, null
  br i1 %r3289, label %error, label %ok3287
ok3287:
  store ptr %r3286, ptr %b_code
  br label %done3250
done3250:
  br label %done3245
no3245:
  br label %done3245
done3245:
  %r3290 = load ptr, ptr %b_ty
  %r3291 = load ptr, ptr %b_code
  %r3292 = call ptr @f_Value(ptr %r3290, ptr %r3291)
  %r3294 = load ptr, ptr @br_error
  %r3295 = icmp ne ptr %r3294, null
  br i1 %r3295, label %error, label %ok3293
ok3293:
  ret ptr %r3292
after3296:
  ret ptr null
error:
  ret ptr null
}
@s3298 = private unnamed_addr constant [3 x i8] c"b_\00"
@s3325 = private unnamed_addr constant [18 x i8] c"unknown variable \00"
@s3343 = private unnamed_addr constant [2 x i8] c"@\00"
define ptr @f_lookup(ptr %p0) {
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %b_slot = alloca ptr
  %b_node = alloca ptr
  store ptr %p0, ptr %b_name
  %r3297 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3297, ptr %b_ty
  %r3299 = call ptr @rt(i32 73, ptr @s3298, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3300 = load ptr, ptr %b_name
  %r3301 = call ptr @rt(i32 3, ptr %r3299, ptr %r3300, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3301, ptr %b_slot
  %r3303 = load ptr, ptr @b_locals
  %r3304 = load ptr, ptr %b_name
  %r3305 = call ptr @rt(i32 35, ptr %r3303, ptr %r3304, ptr null, ptr null, ptr null, ptr null)
  %r3306 = call i1 @truth(ptr %r3305)
  br i1 %r3306, label %yes3302, label %no3302
yes3302:
  %r3307 = load ptr, ptr %b_ty
  %r3308 = load ptr, ptr @b_locals
  %r3309 = load ptr, ptr %b_name
  %r3310 = call ptr @rt(i32 31, ptr %r3308, ptr %r3309, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3310, ptr %b_ty
  %r3312 = load ptr, ptr @b_target
  %r3313 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3314 = call ptr @rt(i32 8, ptr %r3312, ptr %r3313, ptr null, ptr null, ptr null, ptr null)
  %r3315 = call i1 @truth(ptr %r3314)
  br i1 %r3315, label %yes3311, label %no3311
yes3311:
  %r3316 = load ptr, ptr %b_slot
  %r3317 = load ptr, ptr %b_name
  %r3318 = call ptr @f_local_slot(ptr %r3317)
  %r3320 = load ptr, ptr @br_error
  %r3321 = icmp ne ptr %r3320, null
  br i1 %r3321, label %error, label %ok3319
ok3319:
  store ptr %r3318, ptr %b_slot
  br label %done3311
no3311:
  br label %done3311
done3311:
  br label %done3302
no3302:
  %r3322 = load ptr, ptr @b_globals
  %r3323 = load ptr, ptr %b_name
  %r3324 = call ptr @rt(i32 35, ptr %r3322, ptr %r3323, ptr null, ptr null, ptr null, ptr null)
  %r3326 = call ptr @rt(i32 73, ptr @s3325, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3327 = load ptr, ptr %b_name
  %r3328 = call ptr @rt(i32 3, ptr %r3326, ptr %r3327, ptr null, ptr null, ptr null, ptr null)
  %r3329 = call ptr @f_check(ptr %r3324, ptr %r3328)
  %r3331 = load ptr, ptr @br_error
  %r3332 = icmp ne ptr %r3331, null
  br i1 %r3332, label %error, label %ok3330
ok3330:
  %r3333 = load ptr, ptr %b_ty
  %r3334 = load ptr, ptr @b_globals
  %r3335 = load ptr, ptr %b_name
  %r3336 = call ptr @rt(i32 31, ptr %r3334, ptr %r3335, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3336, ptr %b_ty
  %r3338 = load ptr, ptr @b_target
  %r3339 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3340 = call ptr @rt(i32 8, ptr %r3338, ptr %r3339, ptr null, ptr null, ptr null, ptr null)
  %r3341 = call i1 @truth(ptr %r3340)
  br i1 %r3341, label %yes3337, label %no3337
yes3337:
  %r3342 = load ptr, ptr %b_slot
  %r3344 = call ptr @rt(i32 73, ptr @s3343, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3345 = load ptr, ptr %b_slot
  %r3346 = call ptr @rt(i32 3, ptr %r3344, ptr %r3345, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3346, ptr %b_slot
  br label %done3337
no3337:
  br label %done3337
done3337:
  br label %done3302
done3302:
  %r3347 = load ptr, ptr %b_ty
  %r3348 = load ptr, ptr %b_slot
  %r3349 = call ptr @f_load(ptr %r3348)
  %r3351 = load ptr, ptr @br_error
  %r3352 = icmp ne ptr %r3351, null
  br i1 %r3352, label %error, label %ok3350
ok3350:
  %r3353 = call ptr @f_Value(ptr %r3347, ptr %r3349)
  %r3355 = load ptr, ptr @br_error
  %r3356 = icmp ne ptr %r3355, null
  br i1 %r3356, label %error, label %ok3354
ok3354:
  store ptr %r3353, ptr %b_node
  %r3357 = load ptr, ptr %b_node
  %r3358 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3359 = call ptr @rt(i32 31, ptr %r3357, ptr %r3358, ptr null, ptr null, ptr null, ptr null)
  %r3360 = load ptr, ptr %b_slot
  %r3361 = call ptr @rt(i32 56, ptr %r3357, ptr %r3358, ptr %r3360, ptr null, ptr null, ptr null)
  %r3362 = load ptr, ptr %b_node
  ret ptr %r3362
after3363:
  ret ptr null
error:
  ret ptr null
}
@s3384 = private unnamed_addr constant [20 x i8] c"duplicate variable \00"
@s3408 = private unnamed_addr constant [19 x i8] c" = global ptr null\00"
@s3413 = private unnamed_addr constant [7 x i8] c"@root_\00"
@s3417 = private unnamed_addr constant [25 x i8] c" = private constant ptr \00"
@s3423 = private unnamed_addr constant [20 x i8] c"call ptr @root(ptr \00"
@s3437 = private unnamed_addr constant [8 x i8] c"public \00"
define ptr @f_declare(ptr %p0, ptr %p1, ptr %p2, ptr %p3) {
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %b_code = alloca ptr
  %b_top = alloca ptr
  %b_slot = alloca ptr
  %b_registered = alloca ptr
  store ptr %p0, ptr %b_name
  store ptr %p1, ptr %b_ty
  store ptr %p2, ptr %b_code
  store ptr %p3, ptr %b_top
  %r3364 = call ptr @rt(i32 73, ptr @s3298, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3365 = load ptr, ptr %b_name
  %r3366 = call ptr @rt(i32 3, ptr %r3364, ptr %r3365, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3366, ptr %b_slot
  %r3367 = load ptr, ptr @b_symbols
  %r3368 = load ptr, ptr %b_name
  %r3369 = call ptr @rt(i32 31, ptr %r3367, ptr %r3368, ptr null, ptr null, ptr null, ptr null)
  %r3370 = load ptr, ptr %b_ty
  %r3371 = call ptr @rt(i32 56, ptr %r3367, ptr %r3368, ptr %r3370, ptr null, ptr null, ptr null)
  %r3372 = load ptr, ptr @b_definitions
  %r3373 = load ptr, ptr %b_name
  %r3374 = call ptr @rt(i32 31, ptr %r3372, ptr %r3373, ptr null, ptr null, ptr null, ptr null)
  %r3375 = load ptr, ptr @b_current
  %r3376 = call ptr @rt(i32 56, ptr %r3372, ptr %r3373, ptr %r3375, ptr null, ptr null, ptr null)
  %r3378 = load ptr, ptr %b_top
  %r3379 = call i1 @truth(ptr %r3378)
  br i1 %r3379, label %yes3377, label %no3377
yes3377:
  %r3380 = load ptr, ptr @b_globals
  %r3381 = load ptr, ptr %b_name
  %r3382 = call ptr @rt(i32 35, ptr %r3380, ptr %r3381, ptr null, ptr null, ptr null, ptr null)
  %r3383 = call ptr @rt(i32 50, ptr %r3382, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3385 = call ptr @rt(i32 73, ptr @s3384, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3386 = load ptr, ptr %b_name
  %r3387 = call ptr @rt(i32 3, ptr %r3385, ptr %r3386, ptr null, ptr null, ptr null, ptr null)
  %r3388 = call ptr @f_check(ptr %r3383, ptr %r3387)
  %r3390 = load ptr, ptr @br_error
  %r3391 = icmp ne ptr %r3390, null
  br i1 %r3391, label %error, label %ok3389
ok3389:
  %r3392 = load ptr, ptr @b_globals
  %r3393 = load ptr, ptr %b_name
  %r3394 = call ptr @rt(i32 31, ptr %r3392, ptr %r3393, ptr null, ptr null, ptr null, ptr null)
  %r3395 = load ptr, ptr %b_ty
  %r3396 = call ptr @rt(i32 56, ptr %r3392, ptr %r3393, ptr %r3395, ptr null, ptr null, ptr null)
  %r3398 = load ptr, ptr @b_target
  %r3399 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3400 = call ptr @rt(i32 8, ptr %r3398, ptr %r3399, ptr null, ptr null, ptr null, ptr null)
  %r3401 = call i1 @truth(ptr %r3400)
  br i1 %r3401, label %yes3397, label %no3397
yes3397:
  %r3402 = load ptr, ptr %b_slot
  %r3403 = call ptr @rt(i32 73, ptr @s3343, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3404 = load ptr, ptr %b_slot
  %r3405 = call ptr @rt(i32 3, ptr %r3403, ptr %r3404, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3405, ptr %b_slot
  %r3406 = load ptr, ptr @b_header
  %r3407 = load ptr, ptr %b_slot
  %r3409 = call ptr @rt(i32 73, ptr @s3408, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3410 = call ptr @rt(i32 3, ptr %r3407, ptr %r3409, ptr null, ptr null, ptr null, ptr null)
  %r3411 = call ptr @rt(i32 55, ptr %r3406, ptr %r3410, ptr null, ptr null, ptr null, ptr null)
  %r3412 = load ptr, ptr @b_header
  %r3414 = call ptr @rt(i32 73, ptr @s3413, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3415 = load ptr, ptr %b_name
  %r3416 = call ptr @rt(i32 3, ptr %r3414, ptr %r3415, ptr null, ptr null, ptr null, ptr null)
  %r3418 = call ptr @rt(i32 73, ptr @s3417, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3419 = call ptr @rt(i32 3, ptr %r3416, ptr %r3418, ptr null, ptr null, ptr null, ptr null)
  %r3420 = load ptr, ptr %b_slot
  %r3421 = call ptr @rt(i32 3, ptr %r3419, ptr %r3420, ptr null, ptr null, ptr null, ptr null)
  %r3422 = call ptr @rt(i32 55, ptr %r3412, ptr %r3421, ptr null, ptr null, ptr null, ptr null)
  %r3424 = call ptr @rt(i32 73, ptr @s3423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3425 = load ptr, ptr %b_slot
  %r3426 = call ptr @rt(i32 3, ptr %r3424, ptr %r3425, ptr null, ptr null, ptr null, ptr null)
  %r3427 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3428 = call ptr @rt(i32 3, ptr %r3426, ptr %r3427, ptr null, ptr null, ptr null, ptr null)
  %r3429 = call ptr @f_ins(ptr %r3428)
  %r3431 = load ptr, ptr @br_error
  %r3432 = icmp ne ptr %r3431, null
  br i1 %r3432, label %error, label %ok3430
ok3430:
  store ptr %r3429, ptr %b_registered
  br label %done3397
no3397:
  %r3433 = load ptr, ptr @b_header
  %r3434 = load ptr, ptr @b_target
  %r3435 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3436 = call ptr @rt(i32 8, ptr %r3434, ptr %r3435, ptr null, ptr null, ptr null, ptr null)
  %r3438 = call ptr @rt(i32 73, ptr @s3437, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3439 = load ptr, ptr %b_ty
  %r3440 = call ptr @f_cs_type(ptr %r3439)
  %r3442 = load ptr, ptr @br_error
  %r3443 = icmp ne ptr %r3442, null
  br i1 %r3443, label %error, label %ok3441
ok3441:
  %r3444 = call ptr @rt(i32 3, ptr %r3438, ptr %r3440, ptr null, ptr null, ptr null, ptr null)
  %r3445 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3446 = call ptr @f_choose(ptr %r3436, ptr %r3444, ptr %r3445)
  %r3448 = load ptr, ptr @br_error
  %r3449 = icmp ne ptr %r3448, null
  br i1 %r3449, label %error, label %ok3447
ok3447:
  %r3450 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3451 = call ptr @rt(i32 3, ptr %r3446, ptr %r3450, ptr null, ptr null, ptr null, ptr null)
  %r3452 = load ptr, ptr %b_slot
  %r3453 = call ptr @rt(i32 3, ptr %r3451, ptr %r3452, ptr null, ptr null, ptr null, ptr null)
  %r3454 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3455 = call ptr @rt(i32 3, ptr %r3453, ptr %r3454, ptr null, ptr null, ptr null, ptr null)
  %r3456 = call ptr @rt(i32 55, ptr %r3433, ptr %r3455, ptr null, ptr null, ptr null, ptr null)
  br label %done3397
done3397:
  br label %done3377
no3377:
  %r3457 = load ptr, ptr @b_locals
  %r3458 = load ptr, ptr %b_name
  %r3459 = call ptr @rt(i32 31, ptr %r3457, ptr %r3458, ptr null, ptr null, ptr null, ptr null)
  %r3460 = load ptr, ptr %b_ty
  %r3461 = call ptr @rt(i32 56, ptr %r3457, ptr %r3458, ptr %r3460, ptr null, ptr null, ptr null)
  %r3463 = load ptr, ptr @b_target
  %r3464 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3465 = call ptr @rt(i32 8, ptr %r3463, ptr %r3464, ptr null, ptr null, ptr null, ptr null)
  %r3466 = call i1 @truth(ptr %r3465)
  br i1 %r3466, label %yes3462, label %no3462
yes3462:
  %r3467 = load ptr, ptr %b_slot
  %r3468 = load ptr, ptr %b_name
  %r3469 = call ptr @f_local_slot(ptr %r3468)
  %r3471 = load ptr, ptr @br_error
  %r3472 = icmp ne ptr %r3471, null
  br i1 %r3472, label %error, label %ok3470
ok3470:
  store ptr %r3469, ptr %b_slot
  br label %done3462
no3462:
  %r3473 = load ptr, ptr %b_slot
  %r3474 = load ptr, ptr @b_target
  %r3475 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3476 = call ptr @rt(i32 8, ptr %r3474, ptr %r3475, ptr null, ptr null, ptr null, ptr null)
  %r3477 = load ptr, ptr %b_ty
  %r3478 = call ptr @f_cs_type(ptr %r3477)
  %r3480 = load ptr, ptr @br_error
  %r3481 = icmp ne ptr %r3480, null
  br i1 %r3481, label %error, label %ok3479
ok3479:
  %r3482 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3483 = call ptr @f_choose(ptr %r3476, ptr %r3478, ptr %r3482)
  %r3485 = load ptr, ptr @br_error
  %r3486 = icmp ne ptr %r3485, null
  br i1 %r3486, label %error, label %ok3484
ok3484:
  %r3487 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3488 = call ptr @rt(i32 3, ptr %r3483, ptr %r3487, ptr null, ptr null, ptr null, ptr null)
  %r3489 = load ptr, ptr %b_slot
  %r3490 = call ptr @rt(i32 3, ptr %r3488, ptr %r3489, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3490, ptr %b_slot
  br label %done3462
done3462:
  br label %done3377
done3377:
  %r3491 = load ptr, ptr %b_slot
  %r3492 = load ptr, ptr %b_code
  %r3493 = call ptr @f_store(ptr %r3491, ptr %r3492)
  %r3495 = load ptr, ptr @br_error
  %r3496 = icmp ne ptr %r3495, null
  br i1 %r3496, label %error, label %ok3494
ok3494:
  ret ptr null
error:
  ret ptr null
}
@s3498 = private unnamed_addr constant [2 x i8] c"{\00"
@s3502 = private unnamed_addr constant [2 x i8] c"}\00"
@s3504 = private unnamed_addr constant [2 x i8] c"]\00"
@s3540 = private unnamed_addr constant [4 x i8] c"map\00"
@s3542 = private unnamed_addr constant [5 x i8] c"list\00"
@s3616 = private unnamed_addr constant [4 x i8] c"put\00"
@s3618 = private unnamed_addr constant [5 x i8] c"push\00"
@s3656 = private unnamed_addr constant [2 x i8] c"[\00"
@s3702 = private unnamed_addr constant [30 x i8] c"empty collection needs a type\00"
@s3741 = private unnamed_addr constant [9 x i8] c"new Map(\00"
@s3753 = private unnamed_addr constant [5 x i8] c"new \00"
define ptr @f_collection(ptr %p0, ptr %p1) {
  %b_opening = alloca ptr
  %b_hint = alloca ptr
  %b_mapping = alloca ptr
  %b_close = alloca ptr
  %b_ty = alloca ptr
  %b_item_type = alloca ptr
  %b_key_type = alloca ptr
  %b_pieces = alloca ptr
  %b_result = alloca ptr
  %b_empty = alloca ptr
  %b_key = alloca ptr
  %b_index_node = alloca ptr
  %b_value = alloca ptr
  %b_ignored = alloca ptr
  %b_part = alloca ptr
  store ptr %p0, ptr %b_opening
  store ptr %p1, ptr %b_hint
  %r3497 = load ptr, ptr %b_opening
  %r3499 = call ptr @rt(i32 73, ptr @s3498, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3500 = call ptr @rt(i32 8, ptr %r3497, ptr %r3499, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3500, ptr %b_mapping
  %r3501 = load ptr, ptr %b_mapping
  %r3503 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3505 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3506 = call ptr @f_choose(ptr %r3501, ptr %r3503, ptr %r3505)
  %r3508 = load ptr, ptr @br_error
  %r3509 = icmp ne ptr %r3508, null
  br i1 %r3509, label %error, label %ok3507
ok3507:
  store ptr %r3506, ptr %b_close
  %r3510 = load ptr, ptr %b_hint
  store ptr %r3510, ptr %b_ty
  %r3511 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3511, ptr %b_item_type
  %r3512 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3512, ptr %b_key_type
  %r3514 = load ptr, ptr %b_ty
  %r3515 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3516 = call ptr @rt(i32 0, ptr %r3514, ptr %r3515, ptr null, ptr null, ptr null, ptr null)
  %r3517 = call i1 @truth(ptr %r3516)
  br i1 %r3517, label %yes3513, label %no3513
yes3513:
  %r3518 = load ptr, ptr %b_item_type
  %r3519 = load ptr, ptr %b_ty
  %r3520 = call ptr @f_element_of(ptr %r3519)
  %r3522 = load ptr, ptr @br_error
  %r3523 = icmp ne ptr %r3522, null
  br i1 %r3523, label %error, label %ok3521
ok3521:
  store ptr %r3520, ptr %b_item_type
  %r3524 = load ptr, ptr %b_key_type
  %r3525 = load ptr, ptr %b_ty
  %r3526 = call ptr @f_key_of(ptr %r3525)
  %r3528 = load ptr, ptr @br_error
  %r3529 = icmp ne ptr %r3528, null
  br i1 %r3529, label %error, label %ok3527
ok3527:
  store ptr %r3526, ptr %b_key_type
  br label %done3513
no3513:
  br label %done3513
done3513:
  %r3530 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3530, ptr %b_pieces
  %r3531 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3531, ptr %b_result
  %r3533 = load ptr, ptr @b_target
  %r3534 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3535 = call ptr @rt(i32 8, ptr %r3533, ptr %r3534, ptr null, ptr null, ptr null, ptr null)
  %r3536 = call i1 @truth(ptr %r3535)
  br i1 %r3536, label %yes3532, label %no3532
yes3532:
  %r3537 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3537, ptr %b_empty
  %r3538 = load ptr, ptr %b_result
  %r3539 = load ptr, ptr %b_mapping
  %r3541 = call ptr @rt(i32 73, ptr @s3540, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3543 = call ptr @rt(i32 73, ptr @s3542, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3544 = call ptr @f_choose(ptr %r3539, ptr %r3541, ptr %r3543)
  %r3546 = load ptr, ptr @br_error
  %r3547 = icmp ne ptr %r3546, null
  br i1 %r3547, label %error, label %ok3545
ok3545:
  %r3548 = load ptr, ptr %b_empty
  %r3549 = call ptr @f_runtime(ptr %r3544, ptr %r3548)
  %r3551 = load ptr, ptr @br_error
  %r3552 = icmp ne ptr %r3551, null
  br i1 %r3552, label %error, label %ok3550
ok3550:
  store ptr %r3549, ptr %b_result
  br label %done3532
no3532:
  br label %done3532
done3532:
  br label %test3553
test3553:
  %r3554 = call ptr @f_peek()
  %r3556 = load ptr, ptr @br_error
  %r3557 = icmp ne ptr %r3556, null
  br i1 %r3557, label %error, label %ok3555
ok3555:
  %r3558 = load ptr, ptr %b_close
  %r3559 = call ptr @rt(i32 0, ptr %r3554, ptr %r3558, ptr null, ptr null, ptr null, ptr null)
  %r3560 = call i1 @truth(ptr %r3559)
  br i1 %r3560, label %loop3553, label %exit3553
loop3553:
  %r3561 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3561, ptr %b_key
  %r3563 = load ptr, ptr %b_mapping
  %r3564 = call i1 @truth(ptr %r3563)
  br i1 %r3564, label %yes3562, label %no3562
yes3562:
  %r3565 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3566 = load ptr, ptr %b_key_type
  %r3567 = call ptr @f_expression(ptr %r3565, ptr %r3566)
  %r3569 = load ptr, ptr @br_error
  %r3570 = icmp ne ptr %r3569, null
  br i1 %r3570, label %error, label %ok3568
ok3568:
  store ptr %r3567, ptr %b_index_node
  %r3571 = load ptr, ptr %b_key_type
  %r3572 = load ptr, ptr %b_index_node
  %r3573 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3574 = call ptr @rt(i32 31, ptr %r3572, ptr %r3573, ptr null, ptr null, ptr null, ptr null)
  %r3575 = call ptr @f_verify(ptr %r3571, ptr %r3574)
  %r3577 = load ptr, ptr @br_error
  %r3578 = icmp ne ptr %r3577, null
  br i1 %r3578, label %error, label %ok3576
ok3576:
  %r3579 = load ptr, ptr %b_key_type
  %r3580 = load ptr, ptr %b_index_node
  %r3581 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3582 = call ptr @rt(i32 31, ptr %r3580, ptr %r3581, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3582, ptr %b_key_type
  %r3583 = load ptr, ptr %b_key
  %r3584 = load ptr, ptr %b_index_node
  %r3585 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3586 = call ptr @rt(i32 31, ptr %r3584, ptr %r3585, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3586, ptr %b_key
  %r3587 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3588 = call ptr @f_need(ptr %r3587)
  %r3590 = load ptr, ptr @br_error
  %r3591 = icmp ne ptr %r3590, null
  br i1 %r3591, label %error, label %ok3589
ok3589:
  br label %done3562
no3562:
  br label %done3562
done3562:
  %r3592 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3593 = load ptr, ptr %b_item_type
  %r3594 = call ptr @f_expression(ptr %r3592, ptr %r3593)
  %r3596 = load ptr, ptr @br_error
  %r3597 = icmp ne ptr %r3596, null
  br i1 %r3597, label %error, label %ok3595
ok3595:
  store ptr %r3594, ptr %b_value
  %r3598 = load ptr, ptr %b_item_type
  %r3599 = load ptr, ptr %b_value
  %r3600 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3601 = call ptr @rt(i32 31, ptr %r3599, ptr %r3600, ptr null, ptr null, ptr null, ptr null)
  %r3602 = call ptr @f_verify(ptr %r3598, ptr %r3601)
  %r3604 = load ptr, ptr @br_error
  %r3605 = icmp ne ptr %r3604, null
  br i1 %r3605, label %error, label %ok3603
ok3603:
  %r3606 = load ptr, ptr %b_item_type
  %r3607 = load ptr, ptr %b_value
  %r3608 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3609 = call ptr @rt(i32 31, ptr %r3607, ptr %r3608, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3609, ptr %b_item_type
  %r3611 = load ptr, ptr @b_target
  %r3612 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3613 = call ptr @rt(i32 8, ptr %r3611, ptr %r3612, ptr null, ptr null, ptr null, ptr null)
  %r3614 = call i1 @truth(ptr %r3613)
  br i1 %r3614, label %yes3610, label %no3610
yes3610:
  %r3615 = load ptr, ptr %b_mapping
  %r3617 = call ptr @rt(i32 73, ptr @s3616, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3619 = call ptr @rt(i32 73, ptr @s3618, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3620 = call ptr @f_choose(ptr %r3615, ptr %r3617, ptr %r3619)
  %r3622 = load ptr, ptr @br_error
  %r3623 = icmp ne ptr %r3622, null
  br i1 %r3623, label %error, label %ok3621
ok3621:
  %r3624 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3625 = load ptr, ptr %b_result
  %r3626 = call ptr @rt(i32 55, ptr %r3624, ptr %r3625, ptr %r3625, ptr null, ptr null, ptr null)
  %r3627 = load ptr, ptr %b_mapping
  %r3628 = load ptr, ptr %b_key
  %r3629 = load ptr, ptr %b_value
  %r3630 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3631 = call ptr @rt(i32 31, ptr %r3629, ptr %r3630, ptr null, ptr null, ptr null, ptr null)
  %r3632 = call ptr @f_choose(ptr %r3627, ptr %r3628, ptr %r3631)
  %r3634 = load ptr, ptr @br_error
  %r3635 = icmp ne ptr %r3634, null
  br i1 %r3635, label %error, label %ok3633
ok3633:
  %r3636 = call ptr @rt(i32 55, ptr %r3624, ptr %r3632, ptr %r3632, ptr null, ptr null, ptr null)
  %r3637 = load ptr, ptr %b_value
  %r3638 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3639 = call ptr @rt(i32 31, ptr %r3637, ptr %r3638, ptr null, ptr null, ptr null, ptr null)
  %r3640 = call ptr @rt(i32 55, ptr %r3624, ptr %r3639, ptr %r3639, ptr null, ptr null, ptr null)
  %r3641 = call ptr @f_runtime(ptr %r3620, ptr %r3624)
  %r3643 = load ptr, ptr @br_error
  %r3644 = icmp ne ptr %r3643, null
  br i1 %r3644, label %error, label %ok3642
ok3642:
  store ptr %r3641, ptr %b_ignored
  br label %done3610
no3610:
  %r3645 = load ptr, ptr %b_value
  %r3646 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3647 = call ptr @rt(i32 31, ptr %r3645, ptr %r3646, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3647, ptr %b_part
  %r3649 = load ptr, ptr %b_mapping
  %r3650 = call i1 @truth(ptr %r3649)
  br i1 %r3650, label %yes3648, label %no3648
yes3648:
  %r3651 = load ptr, ptr %b_part
  %r3652 = load ptr, ptr @b_target
  %r3653 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3654 = call ptr @rt(i32 8, ptr %r3652, ptr %r3653, ptr null, ptr null, ptr null, ptr null)
  %r3655 = call ptr @rt(i32 73, ptr @s3498, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3657 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3658 = call ptr @f_choose(ptr %r3654, ptr %r3655, ptr %r3657)
  %r3660 = load ptr, ptr @br_error
  %r3661 = icmp ne ptr %r3660, null
  br i1 %r3661, label %error, label %ok3659
ok3659:
  %r3662 = load ptr, ptr %b_key
  %r3663 = call ptr @rt(i32 3, ptr %r3658, ptr %r3662, ptr null, ptr null, ptr null, ptr null)
  %r3664 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3665 = call ptr @rt(i32 3, ptr %r3663, ptr %r3664, ptr null, ptr null, ptr null, ptr null)
  %r3666 = load ptr, ptr %b_part
  %r3667 = call ptr @rt(i32 3, ptr %r3665, ptr %r3666, ptr null, ptr null, ptr null, ptr null)
  %r3668 = load ptr, ptr @b_target
  %r3669 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3670 = call ptr @rt(i32 8, ptr %r3668, ptr %r3669, ptr null, ptr null, ptr null, ptr null)
  %r3671 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3672 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3673 = call ptr @f_choose(ptr %r3670, ptr %r3671, ptr %r3672)
  %r3675 = load ptr, ptr @br_error
  %r3676 = icmp ne ptr %r3675, null
  br i1 %r3676, label %error, label %ok3674
ok3674:
  %r3677 = call ptr @rt(i32 3, ptr %r3667, ptr %r3673, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3677, ptr %b_part
  br label %done3648
no3648:
  br label %done3648
done3648:
  %r3678 = load ptr, ptr %b_pieces
  %r3679 = load ptr, ptr %b_part
  %r3680 = call ptr @rt(i32 55, ptr %r3678, ptr %r3679, ptr null, ptr null, ptr null, ptr null)
  br label %done3610
done3610:
  %r3682 = call ptr @f_peek()
  %r3684 = load ptr, ptr @br_error
  %r3685 = icmp ne ptr %r3684, null
  br i1 %r3685, label %error, label %ok3683
ok3683:
  %r3686 = load ptr, ptr %b_close
  %r3687 = call ptr @rt(i32 0, ptr %r3682, ptr %r3686, ptr null, ptr null, ptr null, ptr null)
  %r3688 = call i1 @truth(ptr %r3687)
  br i1 %r3688, label %yes3681, label %no3681
yes3681:
  %r3689 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3690 = call ptr @f_need(ptr %r3689)
  %r3692 = load ptr, ptr @br_error
  %r3693 = icmp ne ptr %r3692, null
  br i1 %r3693, label %error, label %ok3691
ok3691:
  br label %done3681
no3681:
  br label %done3681
done3681:
  br label %test3553
exit3553:
  %r3694 = load ptr, ptr %b_close
  %r3695 = call ptr @f_need(ptr %r3694)
  %r3697 = load ptr, ptr @br_error
  %r3698 = icmp ne ptr %r3697, null
  br i1 %r3698, label %error, label %ok3696
ok3696:
  %r3699 = load ptr, ptr %b_item_type
  %r3700 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3701 = call ptr @rt(i32 0, ptr %r3699, ptr %r3700, ptr null, ptr null, ptr null, ptr null)
  %r3703 = call ptr @rt(i32 73, ptr @s3702, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3704 = call ptr @f_check(ptr %r3701, ptr %r3703)
  %r3706 = load ptr, ptr @br_error
  %r3707 = icmp ne ptr %r3706, null
  br i1 %r3707, label %error, label %ok3705
ok3705:
  %r3708 = load ptr, ptr %b_ty
  %r3709 = load ptr, ptr %b_mapping
  %r3710 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3711 = load ptr, ptr %b_key_type
  %r3712 = call ptr @rt(i32 3, ptr %r3710, ptr %r3711, ptr null, ptr null, ptr null, ptr null)
  %r3713 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3714 = call ptr @rt(i32 3, ptr %r3712, ptr %r3713, ptr null, ptr null, ptr null, ptr null)
  %r3715 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3716 = call ptr @f_choose(ptr %r3709, ptr %r3714, ptr %r3715)
  %r3718 = load ptr, ptr @br_error
  %r3719 = icmp ne ptr %r3718, null
  br i1 %r3719, label %error, label %ok3717
ok3717:
  %r3720 = load ptr, ptr %b_item_type
  %r3721 = call ptr @rt(i32 3, ptr %r3716, ptr %r3720, ptr null, ptr null, ptr null, ptr null)
  %r3722 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3723 = call ptr @rt(i32 3, ptr %r3721, ptr %r3722, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3723, ptr %b_ty
  %r3725 = load ptr, ptr @b_target
  %r3726 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3727 = call ptr @rt(i32 0, ptr %r3725, ptr %r3726, ptr null, ptr null, ptr null, ptr null)
  %r3728 = call i1 @truth(ptr %r3727)
  br i1 %r3728, label %yes3724, label %no3724
yes3724:
  %r3729 = load ptr, ptr %b_result
  %r3730 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3731 = load ptr, ptr %b_pieces
  %r3732 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3733 = call ptr @rt(i32 40, ptr %r3731, ptr %r3732, ptr null, ptr null, ptr null, ptr null)
  %r3734 = call ptr @rt(i32 3, ptr %r3730, ptr %r3733, ptr null, ptr null, ptr null, ptr null)
  %r3735 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3736 = call ptr @rt(i32 3, ptr %r3734, ptr %r3735, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3736, ptr %b_result
  %r3738 = load ptr, ptr %b_mapping
  %r3739 = call i1 @truth(ptr %r3738)
  br i1 %r3739, label %yes3737, label %no3737
yes3737:
  %r3740 = load ptr, ptr %b_result
  %r3742 = call ptr @rt(i32 73, ptr @s3741, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3743 = load ptr, ptr %b_result
  %r3744 = call ptr @rt(i32 3, ptr %r3742, ptr %r3743, ptr null, ptr null, ptr null, ptr null)
  %r3745 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3746 = call ptr @rt(i32 3, ptr %r3744, ptr %r3745, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3746, ptr %b_result
  br label %done3737
no3737:
  br label %done3737
done3737:
  %r3748 = load ptr, ptr @b_target
  %r3749 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3750 = call ptr @rt(i32 8, ptr %r3748, ptr %r3749, ptr null, ptr null, ptr null, ptr null)
  %r3751 = call i1 @truth(ptr %r3750)
  br i1 %r3751, label %yes3747, label %no3747
yes3747:
  %r3752 = load ptr, ptr %b_result
  %r3754 = call ptr @rt(i32 73, ptr @s3753, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3755 = load ptr, ptr %b_ty
  %r3756 = call ptr @f_cs_type(ptr %r3755)
  %r3758 = load ptr, ptr @br_error
  %r3759 = icmp ne ptr %r3758, null
  br i1 %r3759, label %error, label %ok3757
ok3757:
  %r3760 = call ptr @rt(i32 3, ptr %r3754, ptr %r3756, ptr null, ptr null, ptr null, ptr null)
  %r3761 = call ptr @rt(i32 73, ptr @s3498, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3762 = call ptr @rt(i32 3, ptr %r3760, ptr %r3761, ptr null, ptr null, ptr null, ptr null)
  %r3763 = load ptr, ptr %b_pieces
  %r3764 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3765 = call ptr @rt(i32 40, ptr %r3763, ptr %r3764, ptr null, ptr null, ptr null, ptr null)
  %r3766 = call ptr @rt(i32 3, ptr %r3762, ptr %r3765, ptr null, ptr null, ptr null, ptr null)
  %r3767 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3768 = call ptr @rt(i32 3, ptr %r3766, ptr %r3767, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3768, ptr %b_result
  br label %done3747
no3747:
  br label %done3747
done3747:
  br label %done3724
no3724:
  br label %done3724
done3724:
  %r3769 = load ptr, ptr %b_ty
  %r3770 = load ptr, ptr %b_result
  %r3771 = call ptr @f_Value(ptr %r3769, ptr %r3770)
  %r3773 = load ptr, ptr @br_error
  %r3774 = icmp ne ptr %r3773, null
  br i1 %r3774, label %error, label %ok3772
ok3772:
  ret ptr %r3771
after3775:
  ret ptr null
error:
  ret ptr null
}
@s3815 = private unnamed_addr constant [14 x i8] c"set_camera_3d\00"
@s3821 = private unnamed_addr constant [14 x i8] c"set_light_dir\00"
@s3828 = private unnamed_addr constant [6 x i8] c"draw_\00"
@s3835 = private unnamed_addr constant [13 x i8] c"load_texture\00"
@s3884 = private unnamed_addr constant [7 x i8] c"remove\00"
@s3890 = private unnamed_addr constant [6 x i8] c"void \00"
@s3916 = private unnamed_addr constant [4 x i8] c"has\00"
@s3930 = private unnamed_addr constant [6 x i8] c"bool \00"
@s3945 = private unnamed_addr constant [5 x i8] c"keys\00"
@s3972 = private unnamed_addr constant [7 x i8] c"length\00"
@s3980 = private unnamed_addr constant [11 x i8] c"normalized\00"
@s3988 = private unnamed_addr constant [9 x i8] c"distance\00"
@s3993 = private unnamed_addr constant [8 x i8] c"number \00"
@s4002 = private unnamed_addr constant [16 x i8] c" has no method \00"
@s4005 = private unnamed_addr constant [18 x i8] c"unknown function \00"
@s4047 = private unnamed_addr constant [5 x i8] c"body\00"
@s4053 = private unnamed_addr constant [12 x i8] c"set_gravity\00"
@s4060 = private unnamed_addr constant [13 x i8] c"set_velocity\00"
@s4067 = private unnamed_addr constant [12 x i8] c"apply_force\00"
@s4074 = private unnamed_addr constant [12 x i8] c"is_grounded\00"
@s4081 = private unnamed_addr constant [9 x i8] c"platform\00"
@s4088 = private unnamed_addr constant [7 x i8] c"body_x\00"
@s4095 = private unnamed_addr constant [7 x i8] c"body_y\00"
@s4104 = private unnamed_addr constant [4 x i8] c"lsp\00"
@s4114 = private unnamed_addr constant [5 x i8] c"move\00"
@s4120 = private unnamed_addr constant [7 x i8] c"rotate\00"
@s4126 = private unnamed_addr constant [16 x i8] c" requires Unity\00"
@s4135 = private unnamed_addr constant [4 x i8] c"web\00"
@s4140 = private unnamed_addr constant [5 x i8] c"args\00"
@s4158 = private unnamed_addr constant [12 x i8] c"file_exists\00"
@s4165 = private unnamed_addr constant [12 x i8] c"run_command\00"
@s4170 = private unnamed_addr constant [25 x i8] c" unavailable in browsers\00"
@s4217 = private unnamed_addr constant [10 x i8] c" expects \00"
@s4224 = private unnamed_addr constant [11 x i8] c" arguments\00"
@s4292 = private unnamed_addr constant [17 x i8] c"missing texture \00"
@s4398 = private unnamed_addr constant [6 x i8] c"erase\00"
define ptr @f_call_node(ptr %p0, ptr %p1) {
  %b_name = alloca ptr
  %b_receiver = alloca ptr
  %b_member = alloca ptr
  %b_base = alloca ptr
  %b_key = alloca ptr
  %b_params = alloca ptr
  %b_types = alloca ptr
  %b_ty = alloca ptr
  %b_builtin = alloca ptr
  %b_short_3818 = alloca ptr
  %b_short_3825 = alloca ptr
  %b_short_3832 = alloca ptr
  %b_spec = alloca ptr
  %b_short_3861 = alloca ptr
  %b_short_3881 = alloca ptr
  %b_short_3919 = alloca ptr
  %b_short_3963 = alloca ptr
  %b_parts = alloca ptr
  %b_pos = alloca ptr
  %b_short_4050 = alloca ptr
  %b_short_4057 = alloca ptr
  %b_short_4064 = alloca ptr
  %b_short_4071 = alloca ptr
  %b_short_4078 = alloca ptr
  %b_short_4085 = alloca ptr
  %b_short_4092 = alloca ptr
  %b_short_4111 = alloca ptr
  %b_short_4117 = alloca ptr
  %b_short_4143 = alloca ptr
  %b_short_4149 = alloca ptr
  %b_short_4155 = alloca ptr
  %b_short_4162 = alloca ptr
  %b_sig = alloca ptr
  %b_count = alloca ptr
  %b_arg = alloca ptr
  %b_short_4241 = alloca ptr
  %b_short_4247 = alloca ptr
  %b_short_4256 = alloca ptr
  %b_resource_path = alloca ptr
  %b_code = alloca ptr
  %b_actual = alloca ptr
  %b_short_4390 = alloca ptr
  store ptr %p0, ptr %b_name
  store ptr %p1, ptr %b_receiver
  %r3776 = load ptr, ptr %b_receiver
  %r3777 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3778 = call ptr @rt(i32 31, ptr %r3776, ptr %r3777, ptr null, ptr null, ptr null, ptr null)
  %r3779 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3780 = call ptr @rt(i32 0, ptr %r3778, ptr %r3779, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3780, ptr %b_member
  %r3781 = load ptr, ptr %b_receiver
  %r3782 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3783 = call ptr @rt(i32 31, ptr %r3781, ptr %r3782, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3783, ptr %b_base
  %r3784 = load ptr, ptr %b_member
  %r3785 = load ptr, ptr %b_base
  %r3786 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3787 = call ptr @rt(i32 3, ptr %r3785, ptr %r3786, ptr null, ptr null, ptr null, ptr null)
  %r3788 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3789 = call ptr @f_choose(ptr %r3784, ptr %r3787, ptr %r3788)
  %r3791 = load ptr, ptr @br_error
  %r3792 = icmp ne ptr %r3791, null
  br i1 %r3792, label %error, label %ok3790
ok3790:
  %r3793 = load ptr, ptr %b_name
  %r3794 = call ptr @rt(i32 3, ptr %r3789, ptr %r3793, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3794, ptr %b_key
  %r3795 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3795, ptr %b_params
  %r3796 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3796, ptr %b_types
  %r3797 = call ptr @rt(i32 73, ptr @s56, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3797, ptr %b_ty
  %r3798 = load ptr, ptr @b_functions
  %r3799 = load ptr, ptr %b_key
  %r3800 = call ptr @rt(i32 35, ptr %r3798, ptr %r3799, ptr null, ptr null, ptr null, ptr null)
  %r3801 = call ptr @rt(i32 50, ptr %r3800, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3801, ptr %b_builtin
  %r3803 = load ptr, ptr %b_member
  %r3804 = call i1 @truth(ptr %r3803)
  br i1 %r3804, label %yes3802, label %no3802
yes3802:
  %r3805 = load ptr, ptr %b_params
  %r3806 = load ptr, ptr %b_receiver
  %r3807 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3808 = call ptr @rt(i32 31, ptr %r3806, ptr %r3807, ptr null, ptr null, ptr null, ptr null)
  %r3809 = call ptr @rt(i32 55, ptr %r3805, ptr %r3808, ptr null, ptr null, ptr null, ptr null)
  br label %done3802
no3802:
  br label %done3802
done3802:
  %r3811 = load ptr, ptr %b_builtin
  %r3812 = call i1 @truth(ptr %r3811)
  br i1 %r3812, label %yes3810, label %no3810
yes3810:
  %r3814 = load ptr, ptr %b_name
  %r3816 = call ptr @rt(i32 73, ptr @s3815, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3817 = call ptr @rt(i32 8, ptr %r3814, ptr %r3816, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3817, ptr %b_short_3818
  %r3819 = call i1 @truth(ptr %r3817)
  br i1 %r3819, label %end3818, label %rhs3818
rhs3818:
  %r3820 = load ptr, ptr %b_name
  %r3822 = call ptr @rt(i32 73, ptr @s3821, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3823 = call ptr @rt(i32 8, ptr %r3820, ptr %r3822, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3823, ptr %b_short_3818
  br label %end3818
end3818:
  %r3824 = load ptr, ptr %b_short_3818
  store ptr %r3824, ptr %b_short_3825
  %r3826 = call i1 @truth(ptr %r3824)
  br i1 %r3826, label %end3825, label %rhs3825
rhs3825:
  %r3827 = load ptr, ptr %b_name
  %r3829 = call ptr @rt(i32 73, ptr @s3828, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3830 = call ptr @rt(i32 70, ptr %r3827, ptr %r3829, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3830, ptr %b_short_3825
  br label %end3825
end3825:
  %r3831 = load ptr, ptr %b_short_3825
  store ptr %r3831, ptr %b_short_3832
  %r3833 = call i1 @truth(ptr %r3831)
  br i1 %r3833, label %end3832, label %rhs3832
rhs3832:
  %r3834 = load ptr, ptr %b_name
  %r3836 = call ptr @rt(i32 73, ptr @s3835, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3837 = call ptr @rt(i32 8, ptr %r3834, ptr %r3836, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3837, ptr %b_short_3832
  br label %end3832
end3832:
  %r3838 = load ptr, ptr %b_short_3832
  %r3839 = call i1 @truth(ptr %r3838)
  br i1 %r3839, label %yes3813, label %no3813
yes3813:
  %r3840 = load ptr, ptr @b_graphics
  %r3841 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3841, ptr @b_graphics
  br label %done3813
no3813:
  br label %done3813
done3813:
  %r3842 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3842, ptr %b_spec
  %r3844 = load ptr, ptr @b_builtins
  %r3845 = load ptr, ptr %b_name
  %r3846 = call ptr @rt(i32 35, ptr %r3844, ptr %r3845, ptr null, ptr null, ptr null, ptr null)
  %r3847 = call i1 @truth(ptr %r3846)
  br i1 %r3847, label %yes3843, label %no3843
yes3843:
  %r3848 = load ptr, ptr %b_spec
  %r3849 = load ptr, ptr @b_builtins
  %r3850 = load ptr, ptr %b_name
  %r3851 = call ptr @rt(i32 31, ptr %r3849, ptr %r3850, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3851, ptr %b_spec
  br label %done3843
no3843:
  br label %done3843
done3843:
  %r3853 = load ptr, ptr %b_member
  %r3854 = call i1 @truth(ptr %r3853)
  br i1 %r3854, label %yes3852, label %no3852
yes3852:
  %r3855 = load ptr, ptr %b_spec
  %r3856 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3856, ptr %b_spec
  %r3858 = load ptr, ptr %b_base
  %r3859 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3860 = call ptr @rt(i32 8, ptr %r3858, ptr %r3859, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3860, ptr %b_short_3861
  %r3862 = call i1 @truth(ptr %r3860)
  br i1 %r3862, label %rhs3861, label %end3861
rhs3861:
  %r3863 = load ptr, ptr @b_builtins
  %r3864 = load ptr, ptr %b_name
  %r3865 = call ptr @rt(i32 35, ptr %r3863, ptr %r3864, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3865, ptr %b_short_3861
  br label %end3861
end3861:
  %r3866 = load ptr, ptr %b_short_3861
  %r3867 = call i1 @truth(ptr %r3866)
  br i1 %r3867, label %yes3857, label %no3857
yes3857:
  %r3868 = load ptr, ptr %b_spec
  %r3869 = load ptr, ptr @b_builtins
  %r3870 = load ptr, ptr %b_name
  %r3871 = call ptr @rt(i32 31, ptr %r3869, ptr %r3870, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3871, ptr %b_spec
  br label %done3857
no3857:
  br label %done3857
done3857:
  %r3873 = load ptr, ptr %b_base
  %r3874 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3875 = call ptr @rt(i32 70, ptr %r3873, ptr %r3874, ptr null, ptr null, ptr null, ptr null)
  %r3876 = call i1 @truth(ptr %r3875)
  br i1 %r3876, label %yes3872, label %no3872
yes3872:
  %r3878 = load ptr, ptr %b_name
  %r3879 = call ptr @rt(i32 73, ptr @s3618, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3880 = call ptr @rt(i32 8, ptr %r3878, ptr %r3879, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3880, ptr %b_short_3881
  %r3882 = call i1 @truth(ptr %r3880)
  br i1 %r3882, label %end3881, label %rhs3881
rhs3881:
  %r3883 = load ptr, ptr %b_name
  %r3885 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3886 = call ptr @rt(i32 8, ptr %r3883, ptr %r3885, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3886, ptr %b_short_3881
  br label %end3881
end3881:
  %r3887 = load ptr, ptr %b_short_3881
  %r3888 = call i1 @truth(ptr %r3887)
  br i1 %r3888, label %yes3877, label %no3877
yes3877:
  %r3889 = load ptr, ptr %b_spec
  %r3891 = call ptr @rt(i32 73, ptr @s3890, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3892 = load ptr, ptr %b_base
  %r3893 = call ptr @f_element_of(ptr %r3892)
  %r3895 = load ptr, ptr @br_error
  %r3896 = icmp ne ptr %r3895, null
  br i1 %r3896, label %error, label %ok3894
ok3894:
  %r3897 = call ptr @rt(i32 3, ptr %r3891, ptr %r3893, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3897, ptr %b_spec
  br label %done3877
no3877:
  br label %done3877
done3877:
  %r3899 = load ptr, ptr %b_name
  %r3900 = call ptr @rt(i32 73, ptr @s2499, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3901 = call ptr @rt(i32 8, ptr %r3899, ptr %r3900, ptr null, ptr null, ptr null, ptr null)
  %r3902 = call i1 @truth(ptr %r3901)
  br i1 %r3902, label %yes3898, label %no3898
yes3898:
  %r3903 = load ptr, ptr %b_spec
  %r3904 = load ptr, ptr %b_base
  %r3905 = call ptr @f_element_of(ptr %r3904)
  %r3907 = load ptr, ptr @br_error
  %r3908 = icmp ne ptr %r3907, null
  br i1 %r3908, label %error, label %ok3906
ok3906:
  store ptr %r3905, ptr %b_spec
  br label %done3898
no3898:
  br label %done3898
done3898:
  br label %done3872
no3872:
  br label %done3872
done3872:
  %r3910 = load ptr, ptr %b_base
  %r3911 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3912 = call ptr @rt(i32 70, ptr %r3910, ptr %r3911, ptr null, ptr null, ptr null, ptr null)
  %r3913 = call i1 @truth(ptr %r3912)
  br i1 %r3913, label %yes3909, label %no3909
yes3909:
  %r3915 = load ptr, ptr %b_name
  %r3917 = call ptr @rt(i32 73, ptr @s3916, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3918 = call ptr @rt(i32 8, ptr %r3915, ptr %r3917, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3918, ptr %b_short_3919
  %r3920 = call i1 @truth(ptr %r3918)
  br i1 %r3920, label %end3919, label %rhs3919
rhs3919:
  %r3921 = load ptr, ptr %b_name
  %r3922 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3923 = call ptr @rt(i32 8, ptr %r3921, ptr %r3922, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3923, ptr %b_short_3919
  br label %end3919
end3919:
  %r3924 = load ptr, ptr %b_short_3919
  %r3925 = call i1 @truth(ptr %r3924)
  br i1 %r3925, label %yes3914, label %no3914
yes3914:
  %r3926 = load ptr, ptr %b_spec
  %r3927 = load ptr, ptr %b_name
  %r3928 = call ptr @rt(i32 73, ptr @s3916, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3929 = call ptr @rt(i32 8, ptr %r3927, ptr %r3928, ptr null, ptr null, ptr null, ptr null)
  %r3931 = call ptr @rt(i32 73, ptr @s3930, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3932 = call ptr @rt(i32 73, ptr @s3890, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3933 = call ptr @f_choose(ptr %r3929, ptr %r3931, ptr %r3932)
  %r3935 = load ptr, ptr @br_error
  %r3936 = icmp ne ptr %r3935, null
  br i1 %r3936, label %error, label %ok3934
ok3934:
  %r3937 = load ptr, ptr %b_base
  %r3938 = call ptr @f_key_of(ptr %r3937)
  %r3940 = load ptr, ptr @br_error
  %r3941 = icmp ne ptr %r3940, null
  br i1 %r3941, label %error, label %ok3939
ok3939:
  %r3942 = call ptr @rt(i32 3, ptr %r3933, ptr %r3938, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3942, ptr %b_spec
  br label %done3914
no3914:
  br label %done3914
done3914:
  %r3944 = load ptr, ptr %b_name
  %r3946 = call ptr @rt(i32 73, ptr @s3945, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3947 = call ptr @rt(i32 8, ptr %r3944, ptr %r3946, ptr null, ptr null, ptr null, ptr null)
  %r3948 = call i1 @truth(ptr %r3947)
  br i1 %r3948, label %yes3943, label %no3943
yes3943:
  %r3949 = load ptr, ptr %b_spec
  %r3950 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3951 = load ptr, ptr %b_base
  %r3952 = call ptr @f_key_of(ptr %r3951)
  %r3954 = load ptr, ptr @br_error
  %r3955 = icmp ne ptr %r3954, null
  br i1 %r3955, label %error, label %ok3953
ok3953:
  %r3956 = call ptr @rt(i32 3, ptr %r3950, ptr %r3952, ptr null, ptr null, ptr null, ptr null)
  %r3957 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3958 = call ptr @rt(i32 3, ptr %r3956, ptr %r3957, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3958, ptr %b_spec
  br label %done3943
no3943:
  br label %done3943
done3943:
  br label %done3909
no3909:
  br label %done3909
done3909:
  %r3960 = load ptr, ptr %b_base
  %r3961 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3962 = call ptr @rt(i32 8, ptr %r3960, ptr %r3961, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3962, ptr %b_short_3963
  %r3964 = call i1 @truth(ptr %r3962)
  br i1 %r3964, label %end3963, label %rhs3963
rhs3963:
  %r3965 = load ptr, ptr %b_base
  %r3966 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3967 = call ptr @rt(i32 8, ptr %r3965, ptr %r3966, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3967, ptr %b_short_3963
  br label %end3963
end3963:
  %r3968 = load ptr, ptr %b_short_3963
  %r3969 = call i1 @truth(ptr %r3968)
  br i1 %r3969, label %yes3959, label %no3959
yes3959:
  %r3971 = load ptr, ptr %b_name
  %r3973 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3974 = call ptr @rt(i32 8, ptr %r3971, ptr %r3973, ptr null, ptr null, ptr null, ptr null)
  %r3975 = call i1 @truth(ptr %r3974)
  br i1 %r3975, label %yes3970, label %no3970
yes3970:
  %r3976 = load ptr, ptr %b_spec
  %r3977 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3977, ptr %b_spec
  br label %done3970
no3970:
  br label %done3970
done3970:
  %r3979 = load ptr, ptr %b_name
  %r3981 = call ptr @rt(i32 73, ptr @s3980, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3982 = call ptr @rt(i32 8, ptr %r3979, ptr %r3981, ptr null, ptr null, ptr null, ptr null)
  %r3983 = call i1 @truth(ptr %r3982)
  br i1 %r3983, label %yes3978, label %no3978
yes3978:
  %r3984 = load ptr, ptr %b_spec
  %r3985 = load ptr, ptr %b_base
  store ptr %r3985, ptr %b_spec
  br label %done3978
no3978:
  br label %done3978
done3978:
  %r3987 = load ptr, ptr %b_name
  %r3989 = call ptr @rt(i32 73, ptr @s3988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3990 = call ptr @rt(i32 8, ptr %r3987, ptr %r3989, ptr null, ptr null, ptr null, ptr null)
  %r3991 = call i1 @truth(ptr %r3990)
  br i1 %r3991, label %yes3986, label %no3986
yes3986:
  %r3992 = load ptr, ptr %b_spec
  %r3994 = call ptr @rt(i32 73, ptr @s3993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3995 = load ptr, ptr %b_base
  %r3996 = call ptr @rt(i32 3, ptr %r3994, ptr %r3995, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3996, ptr %b_spec
  br label %done3986
no3986:
  br label %done3986
done3986:
  br label %done3959
no3959:
  br label %done3959
done3959:
  br label %done3852
no3852:
  br label %done3852
done3852:
  %r3997 = load ptr, ptr %b_spec
  %r3998 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r3999 = call ptr @rt(i32 0, ptr %r3997, ptr %r3998, ptr null, ptr null, ptr null, ptr null)
  %r4000 = load ptr, ptr %b_member
  %r4001 = load ptr, ptr %b_base
  %r4003 = call ptr @rt(i32 73, ptr @s4002, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4004 = call ptr @rt(i32 3, ptr %r4001, ptr %r4003, ptr null, ptr null, ptr null, ptr null)
  %r4006 = call ptr @rt(i32 73, ptr @s4005, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4007 = call ptr @f_choose(ptr %r4000, ptr %r4004, ptr %r4006)
  %r4009 = load ptr, ptr @br_error
  %r4010 = icmp ne ptr %r4009, null
  br i1 %r4010, label %error, label %ok4008
ok4008:
  %r4011 = load ptr, ptr %b_name
  %r4012 = call ptr @rt(i32 3, ptr %r4007, ptr %r4011, ptr null, ptr null, ptr null, ptr null)
  %r4013 = call ptr @f_check(ptr %r3999, ptr %r4012)
  %r4015 = load ptr, ptr @br_error
  %r4016 = icmp ne ptr %r4015, null
  br i1 %r4016, label %error, label %ok4014
ok4014:
  %r4017 = load ptr, ptr %b_spec
  %r4018 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4019 = call ptr @rt(i32 69, ptr %r4017, ptr %r4018, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4019, ptr %b_parts
  %r4020 = load ptr, ptr %b_ty
  %r4021 = load ptr, ptr %b_parts
  %r4022 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4023 = call ptr @rt(i32 31, ptr %r4021, ptr %r4022, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4023, ptr %b_ty
  %r4024 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4024, ptr %b_pos
  br label %test4025
test4025:
  %r4026 = load ptr, ptr %b_pos
  %r4027 = load ptr, ptr %b_parts
  %r4028 = call ptr @rt(i32 44, ptr %r4027, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4029 = call double @br_float(ptr %r4026)
  %r4030 = call double @br_float(ptr %r4028)
  %r4031 = fcmp olt double %r4029, %r4030
  %r4032 = call ptr @br_bool(i1 %r4031)
  %r4033 = call i1 @truth(ptr %r4032)
  br i1 %r4033, label %loop4025, label %exit4025
loop4025:
  %r4034 = load ptr, ptr %b_types
  %r4035 = load ptr, ptr %b_parts
  %r4036 = load ptr, ptr %b_pos
  %r4037 = call ptr @rt(i32 31, ptr %r4035, ptr %r4036, ptr null, ptr null, ptr null, ptr null)
  %r4038 = call ptr @rt(i32 55, ptr %r4034, ptr %r4037, ptr null, ptr null, ptr null, ptr null)
  %r4039 = load ptr, ptr %b_pos
  %r4040 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4041 = call double @br_float(ptr %r4039)
  %r4042 = call double @br_float(ptr %r4040)
  %r4043 = fadd double %r4041, %r4042
  %r4044 = call ptr @br_num(double %r4043)
  store ptr %r4044, ptr %b_pos
  br label %test4025
exit4025:
  %r4046 = load ptr, ptr %b_name
  %r4048 = call ptr @rt(i32 73, ptr @s4047, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4049 = call ptr @rt(i32 8, ptr %r4046, ptr %r4048, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4049, ptr %b_short_4050
  %r4051 = call i1 @truth(ptr %r4049)
  br i1 %r4051, label %end4050, label %rhs4050
rhs4050:
  %r4052 = load ptr, ptr %b_name
  %r4054 = call ptr @rt(i32 73, ptr @s4053, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4055 = call ptr @rt(i32 8, ptr %r4052, ptr %r4054, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4055, ptr %b_short_4050
  br label %end4050
end4050:
  %r4056 = load ptr, ptr %b_short_4050
  store ptr %r4056, ptr %b_short_4057
  %r4058 = call i1 @truth(ptr %r4056)
  br i1 %r4058, label %end4057, label %rhs4057
rhs4057:
  %r4059 = load ptr, ptr %b_name
  %r4061 = call ptr @rt(i32 73, ptr @s4060, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4062 = call ptr @rt(i32 8, ptr %r4059, ptr %r4061, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4062, ptr %b_short_4057
  br label %end4057
end4057:
  %r4063 = load ptr, ptr %b_short_4057
  store ptr %r4063, ptr %b_short_4064
  %r4065 = call i1 @truth(ptr %r4063)
  br i1 %r4065, label %end4064, label %rhs4064
rhs4064:
  %r4066 = load ptr, ptr %b_name
  %r4068 = call ptr @rt(i32 73, ptr @s4067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4069 = call ptr @rt(i32 8, ptr %r4066, ptr %r4068, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4069, ptr %b_short_4064
  br label %end4064
end4064:
  %r4070 = load ptr, ptr %b_short_4064
  store ptr %r4070, ptr %b_short_4071
  %r4072 = call i1 @truth(ptr %r4070)
  br i1 %r4072, label %end4071, label %rhs4071
rhs4071:
  %r4073 = load ptr, ptr %b_name
  %r4075 = call ptr @rt(i32 73, ptr @s4074, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4076 = call ptr @rt(i32 8, ptr %r4073, ptr %r4075, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4076, ptr %b_short_4071
  br label %end4071
end4071:
  %r4077 = load ptr, ptr %b_short_4071
  store ptr %r4077, ptr %b_short_4078
  %r4079 = call i1 @truth(ptr %r4077)
  br i1 %r4079, label %end4078, label %rhs4078
rhs4078:
  %r4080 = load ptr, ptr %b_name
  %r4082 = call ptr @rt(i32 73, ptr @s4081, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4083 = call ptr @rt(i32 8, ptr %r4080, ptr %r4082, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4083, ptr %b_short_4078
  br label %end4078
end4078:
  %r4084 = load ptr, ptr %b_short_4078
  store ptr %r4084, ptr %b_short_4085
  %r4086 = call i1 @truth(ptr %r4084)
  br i1 %r4086, label %end4085, label %rhs4085
rhs4085:
  %r4087 = load ptr, ptr %b_name
  %r4089 = call ptr @rt(i32 73, ptr @s4088, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4090 = call ptr @rt(i32 8, ptr %r4087, ptr %r4089, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4090, ptr %b_short_4085
  br label %end4085
end4085:
  %r4091 = load ptr, ptr %b_short_4085
  store ptr %r4091, ptr %b_short_4092
  %r4093 = call i1 @truth(ptr %r4091)
  br i1 %r4093, label %end4092, label %rhs4092
rhs4092:
  %r4094 = load ptr, ptr %b_name
  %r4096 = call ptr @rt(i32 73, ptr @s4095, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4097 = call ptr @rt(i32 8, ptr %r4094, ptr %r4096, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4097, ptr %b_short_4092
  br label %end4092
end4092:
  %r4098 = load ptr, ptr %b_short_4092
  %r4099 = call i1 @truth(ptr %r4098)
  br i1 %r4099, label %yes4045, label %no4045
yes4045:
  %r4100 = load ptr, ptr @b_physics
  %r4101 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4101, ptr @b_physics
  br label %done4045
no4045:
  br label %done4045
done4045:
  %r4103 = load ptr, ptr @b_mode
  %r4105 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4106 = call ptr @rt(i32 0, ptr %r4103, ptr %r4105, ptr null, ptr null, ptr null, ptr null)
  %r4107 = call i1 @truth(ptr %r4106)
  br i1 %r4107, label %yes4102, label %no4102
yes4102:
  %r4108 = load ptr, ptr @b_target
  %r4109 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4110 = call ptr @rt(i32 8, ptr %r4108, ptr %r4109, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4110, ptr %b_short_4111
  %r4112 = call i1 @truth(ptr %r4110)
  br i1 %r4112, label %end4111, label %rhs4111
rhs4111:
  %r4113 = load ptr, ptr %b_name
  %r4115 = call ptr @rt(i32 73, ptr @s4114, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4116 = call ptr @rt(i32 0, ptr %r4113, ptr %r4115, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4116, ptr %b_short_4117
  %r4118 = call i1 @truth(ptr %r4116)
  br i1 %r4118, label %rhs4117, label %end4117
rhs4117:
  %r4119 = load ptr, ptr %b_name
  %r4121 = call ptr @rt(i32 73, ptr @s4120, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4122 = call ptr @rt(i32 0, ptr %r4119, ptr %r4121, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4122, ptr %b_short_4117
  br label %end4117
end4117:
  %r4123 = load ptr, ptr %b_short_4117
  store ptr %r4123, ptr %b_short_4111
  br label %end4111
end4111:
  %r4124 = load ptr, ptr %b_short_4111
  %r4125 = load ptr, ptr %b_name
  %r4127 = call ptr @rt(i32 73, ptr @s4126, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4128 = call ptr @rt(i32 3, ptr %r4125, ptr %r4127, ptr null, ptr null, ptr null, ptr null)
  %r4129 = call ptr @f_check(ptr %r4124, ptr %r4128)
  %r4131 = load ptr, ptr @br_error
  %r4132 = icmp ne ptr %r4131, null
  br i1 %r4132, label %error, label %ok4130
ok4130:
  %r4134 = load ptr, ptr @b_target
  %r4136 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4137 = call ptr @rt(i32 8, ptr %r4134, ptr %r4136, ptr null, ptr null, ptr null, ptr null)
  %r4138 = call i1 @truth(ptr %r4137)
  br i1 %r4138, label %yes4133, label %no4133
yes4133:
  %r4139 = load ptr, ptr %b_name
  %r4141 = call ptr @rt(i32 73, ptr @s4140, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4142 = call ptr @rt(i32 0, ptr %r4139, ptr %r4141, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4142, ptr %b_short_4143
  %r4144 = call i1 @truth(ptr %r4142)
  br i1 %r4144, label %rhs4143, label %end4143
rhs4143:
  %r4145 = load ptr, ptr %b_name
  %r4146 = call ptr @rt(i32 73, ptr @s2479, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4147 = call ptr @rt(i32 0, ptr %r4145, ptr %r4146, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4147, ptr %b_short_4143
  br label %end4143
end4143:
  %r4148 = load ptr, ptr %b_short_4143
  store ptr %r4148, ptr %b_short_4149
  %r4150 = call i1 @truth(ptr %r4148)
  br i1 %r4150, label %rhs4149, label %end4149
rhs4149:
  %r4151 = load ptr, ptr %b_name
  %r4152 = call ptr @rt(i32 73, ptr @s2485, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4153 = call ptr @rt(i32 0, ptr %r4151, ptr %r4152, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4153, ptr %b_short_4149
  br label %end4149
end4149:
  %r4154 = load ptr, ptr %b_short_4149
  store ptr %r4154, ptr %b_short_4155
  %r4156 = call i1 @truth(ptr %r4154)
  br i1 %r4156, label %rhs4155, label %end4155
rhs4155:
  %r4157 = load ptr, ptr %b_name
  %r4159 = call ptr @rt(i32 73, ptr @s4158, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4160 = call ptr @rt(i32 0, ptr %r4157, ptr %r4159, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4160, ptr %b_short_4155
  br label %end4155
end4155:
  %r4161 = load ptr, ptr %b_short_4155
  store ptr %r4161, ptr %b_short_4162
  %r4163 = call i1 @truth(ptr %r4161)
  br i1 %r4163, label %rhs4162, label %end4162
rhs4162:
  %r4164 = load ptr, ptr %b_name
  %r4166 = call ptr @rt(i32 73, ptr @s4165, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4167 = call ptr @rt(i32 0, ptr %r4164, ptr %r4166, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4167, ptr %b_short_4162
  br label %end4162
end4162:
  %r4168 = load ptr, ptr %b_short_4162
  %r4169 = load ptr, ptr %b_name
  %r4171 = call ptr @rt(i32 73, ptr @s4170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4172 = call ptr @rt(i32 3, ptr %r4169, ptr %r4171, ptr null, ptr null, ptr null, ptr null)
  %r4173 = call ptr @f_check(ptr %r4168, ptr %r4172)
  %r4175 = load ptr, ptr @br_error
  %r4176 = icmp ne ptr %r4175, null
  br i1 %r4176, label %error, label %ok4174
ok4174:
  br label %done4133
no4133:
  br label %done4133
done4133:
  br label %done4102
no4102:
  br label %done4102
done4102:
  br label %done3810
no3810:
  %r4177 = load ptr, ptr @b_functions
  %r4178 = load ptr, ptr %b_key
  %r4179 = call ptr @rt(i32 31, ptr %r4177, ptr %r4178, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4179, ptr %b_sig
  %r4180 = load ptr, ptr %b_types
  %r4181 = load ptr, ptr %b_sig
  %r4182 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4183 = call ptr @rt(i32 31, ptr %r4181, ptr %r4182, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4183, ptr %b_types
  %r4184 = load ptr, ptr %b_ty
  %r4185 = load ptr, ptr %b_sig
  %r4186 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4187 = call ptr @rt(i32 31, ptr %r4185, ptr %r4186, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4187, ptr %b_ty
  %r4189 = load ptr, ptr @b_classes
  %r4190 = load ptr, ptr %b_name
  %r4191 = call ptr @rt(i32 35, ptr %r4189, ptr %r4190, ptr null, ptr null, ptr null, ptr null)
  %r4192 = call i1 @truth(ptr %r4191)
  br i1 %r4192, label %yes4188, label %no4188
yes4188:
  %r4193 = load ptr, ptr %b_ty
  %r4194 = load ptr, ptr %b_name
  store ptr %r4194, ptr %b_ty
  br label %done4188
no4188:
  br label %done4188
done4188:
  br label %done3810
done3810:
  %r4195 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4195, ptr %b_count
  %r4196 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4197 = call ptr @f_need(ptr %r4196)
  %r4199 = load ptr, ptr @br_error
  %r4200 = icmp ne ptr %r4199, null
  br i1 %r4200, label %error, label %ok4198
ok4198:
  br label %test4201
test4201:
  %r4202 = call ptr @f_peek()
  %r4204 = load ptr, ptr @br_error
  %r4205 = icmp ne ptr %r4204, null
  br i1 %r4205, label %error, label %ok4203
ok4203:
  %r4206 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4207 = call ptr @rt(i32 0, ptr %r4202, ptr %r4206, ptr null, ptr null, ptr null, ptr null)
  %r4208 = call i1 @truth(ptr %r4207)
  br i1 %r4208, label %loop4201, label %exit4201
loop4201:
  %r4209 = load ptr, ptr %b_count
  %r4210 = load ptr, ptr %b_types
  %r4211 = call ptr @rt(i32 44, ptr %r4210, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4212 = call double @br_float(ptr %r4209)
  %r4213 = call double @br_float(ptr %r4211)
  %r4214 = fcmp olt double %r4212, %r4213
  %r4215 = call ptr @br_bool(i1 %r4214)
  %r4216 = load ptr, ptr %b_name
  %r4218 = call ptr @rt(i32 73, ptr @s4217, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4219 = call ptr @rt(i32 3, ptr %r4216, ptr %r4218, ptr null, ptr null, ptr null, ptr null)
  %r4220 = load ptr, ptr %b_types
  %r4221 = call ptr @rt(i32 44, ptr %r4220, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4222 = call ptr @rt(i32 71, ptr %r4221, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4223 = call ptr @rt(i32 3, ptr %r4219, ptr %r4222, ptr null, ptr null, ptr null, ptr null)
  %r4225 = call ptr @rt(i32 73, ptr @s4224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4226 = call ptr @rt(i32 3, ptr %r4223, ptr %r4225, ptr null, ptr null, ptr null, ptr null)
  %r4227 = call ptr @f_check(ptr %r4215, ptr %r4226)
  %r4229 = load ptr, ptr @br_error
  %r4230 = icmp ne ptr %r4229, null
  br i1 %r4230, label %error, label %ok4228
ok4228:
  %r4231 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4232 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4233 = call ptr @f_Value(ptr %r4231, ptr %r4232)
  %r4235 = load ptr, ptr @br_error
  %r4236 = icmp ne ptr %r4235, null
  br i1 %r4236, label %error, label %ok4234
ok4234:
  store ptr %r4233, ptr %b_arg
  %r4238 = load ptr, ptr %b_name
  %r4239 = call ptr @rt(i32 73, ptr @s3835, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4240 = call ptr @rt(i32 8, ptr %r4238, ptr %r4239, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4240, ptr %b_short_4241
  %r4242 = call i1 @truth(ptr %r4240)
  br i1 %r4242, label %rhs4241, label %end4241
rhs4241:
  %r4243 = load ptr, ptr @b_mode
  %r4244 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4245 = call ptr @rt(i32 0, ptr %r4243, ptr %r4244, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4245, ptr %b_short_4241
  br label %end4241
end4241:
  %r4246 = load ptr, ptr %b_short_4241
  store ptr %r4246, ptr %b_short_4247
  %r4248 = call i1 @truth(ptr %r4246)
  br i1 %r4248, label %rhs4247, label %end4247
rhs4247:
  %r4249 = call ptr @f_peek()
  %r4251 = load ptr, ptr @br_error
  %r4252 = icmp ne ptr %r4251, null
  br i1 %r4252, label %error, label %ok4250
ok4250:
  %r4253 = load ptr, ptr @b_quote
  %r4254 = call ptr @rt(i32 70, ptr %r4249, ptr %r4253, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4254, ptr %b_short_4247
  br label %end4247
end4247:
  %r4255 = load ptr, ptr %b_short_4247
  store ptr %r4255, ptr %b_short_4256
  %r4257 = call i1 @truth(ptr %r4255)
  br i1 %r4257, label %rhs4256, label %end4256
rhs4256:
  %r4258 = load ptr, ptr @b_at
  %r4259 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4260 = call double @br_float(ptr %r4258)
  %r4261 = call double @br_float(ptr %r4259)
  %r4262 = fadd double %r4260, %r4261
  %r4263 = call ptr @br_num(double %r4262)
  %r4264 = call ptr @f_word(ptr %r4263)
  %r4266 = load ptr, ptr @br_error
  %r4267 = icmp ne ptr %r4266, null
  br i1 %r4267, label %error, label %ok4265
ok4265:
  %r4268 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4269 = call ptr @rt(i32 8, ptr %r4264, ptr %r4268, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4269, ptr %b_short_4256
  br label %end4256
end4256:
  %r4270 = load ptr, ptr %b_short_4256
  %r4271 = call i1 @truth(ptr %r4270)
  br i1 %r4271, label %yes4237, label %no4237
yes4237:
  %r4272 = load ptr, ptr @b_lines
  %r4273 = load ptr, ptr @b_current
  %r4274 = call ptr @rt(i32 31, ptr %r4272, ptr %r4273, ptr null, ptr null, ptr null, ptr null)
  %r4275 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4276 = call ptr @rt(i32 31, ptr %r4274, ptr %r4275, ptr null, ptr null, ptr null, ptr null)
  %r4277 = call ptr @f_directory(ptr %r4276)
  %r4279 = load ptr, ptr @br_error
  %r4280 = icmp ne ptr %r4279, null
  br i1 %r4280, label %error, label %ok4278
ok4278:
  %r4281 = call ptr @f_take()
  %r4283 = load ptr, ptr @br_error
  %r4284 = icmp ne ptr %r4283, null
  br i1 %r4284, label %error, label %ok4282
ok4282:
  %r4285 = call ptr @f_decode(ptr %r4281)
  %r4287 = load ptr, ptr @br_error
  %r4288 = icmp ne ptr %r4287, null
  br i1 %r4288, label %error, label %ok4286
ok4286:
  %r4289 = call ptr @rt(i32 3, ptr %r4277, ptr %r4285, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4289, ptr %b_resource_path
  %r4290 = load ptr, ptr %b_resource_path
  %r4291 = call ptr @rt(i32 32, ptr %r4290, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4293 = call ptr @rt(i32 73, ptr @s4292, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4294 = load ptr, ptr %b_resource_path
  %r4295 = call ptr @rt(i32 3, ptr %r4293, ptr %r4294, ptr null, ptr null, ptr null, ptr null)
  %r4296 = call ptr @f_check(ptr %r4291, ptr %r4295)
  %r4298 = load ptr, ptr @br_error
  %r4299 = icmp ne ptr %r4298, null
  br i1 %r4299, label %error, label %ok4297
ok4297:
  %r4300 = load ptr, ptr %b_arg
  %r4301 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4302 = load ptr, ptr %b_resource_path
  %r4303 = call ptr @rt(i32 95, ptr %r4302, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4304 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4305 = call ptr @f_literal(ptr %r4303, ptr %r4304)
  %r4307 = load ptr, ptr @br_error
  %r4308 = icmp ne ptr %r4307, null
  br i1 %r4308, label %error, label %ok4306
ok4306:
  %r4309 = call ptr @f_Value(ptr %r4301, ptr %r4305)
  %r4311 = load ptr, ptr @br_error
  %r4312 = icmp ne ptr %r4311, null
  br i1 %r4312, label %error, label %ok4310
ok4310:
  store ptr %r4309, ptr %b_arg
  br label %done4237
no4237:
  %r4313 = load ptr, ptr %b_arg
  %r4314 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4315 = load ptr, ptr %b_types
  %r4316 = load ptr, ptr %b_count
  %r4317 = call ptr @rt(i32 31, ptr %r4315, ptr %r4316, ptr null, ptr null, ptr null, ptr null)
  %r4318 = call ptr @f_expression(ptr %r4314, ptr %r4317)
  %r4320 = load ptr, ptr @br_error
  %r4321 = icmp ne ptr %r4320, null
  br i1 %r4321, label %error, label %ok4319
ok4319:
  store ptr %r4318, ptr %b_arg
  br label %done4237
done4237:
  %r4322 = load ptr, ptr %b_types
  %r4323 = load ptr, ptr %b_count
  %r4324 = call ptr @rt(i32 31, ptr %r4322, ptr %r4323, ptr null, ptr null, ptr null, ptr null)
  %r4325 = load ptr, ptr %b_arg
  %r4326 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4327 = call ptr @rt(i32 31, ptr %r4325, ptr %r4326, ptr null, ptr null, ptr null, ptr null)
  %r4328 = call ptr @f_verify(ptr %r4324, ptr %r4327)
  %r4330 = load ptr, ptr @br_error
  %r4331 = icmp ne ptr %r4330, null
  br i1 %r4331, label %error, label %ok4329
ok4329:
  %r4332 = load ptr, ptr %b_params
  %r4333 = load ptr, ptr %b_arg
  %r4334 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4335 = call ptr @rt(i32 31, ptr %r4333, ptr %r4334, ptr null, ptr null, ptr null, ptr null)
  %r4336 = call ptr @rt(i32 55, ptr %r4332, ptr %r4335, ptr null, ptr null, ptr null, ptr null)
  %r4337 = load ptr, ptr %b_count
  %r4338 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4339 = call double @br_float(ptr %r4337)
  %r4340 = call double @br_float(ptr %r4338)
  %r4341 = fadd double %r4339, %r4340
  %r4342 = call ptr @br_num(double %r4341)
  store ptr %r4342, ptr %b_count
  %r4344 = call ptr @f_peek()
  %r4346 = load ptr, ptr @br_error
  %r4347 = icmp ne ptr %r4346, null
  br i1 %r4347, label %error, label %ok4345
ok4345:
  %r4348 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4349 = call ptr @rt(i32 0, ptr %r4344, ptr %r4348, ptr null, ptr null, ptr null, ptr null)
  %r4350 = call i1 @truth(ptr %r4349)
  br i1 %r4350, label %yes4343, label %no4343
yes4343:
  %r4351 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4352 = call ptr @f_need(ptr %r4351)
  %r4354 = load ptr, ptr @br_error
  %r4355 = icmp ne ptr %r4354, null
  br i1 %r4355, label %error, label %ok4353
ok4353:
  br label %done4343
no4343:
  br label %done4343
done4343:
  br label %test4201
exit4201:
  %r4356 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4357 = call ptr @f_need(ptr %r4356)
  %r4359 = load ptr, ptr @br_error
  %r4360 = icmp ne ptr %r4359, null
  br i1 %r4360, label %error, label %ok4358
ok4358:
  %r4361 = load ptr, ptr %b_count
  %r4362 = load ptr, ptr %b_types
  %r4363 = call ptr @rt(i32 44, ptr %r4362, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4364 = call double @br_float(ptr %r4361)
  %r4365 = call double @br_float(ptr %r4363)
  %r4366 = fcmp oeq double %r4364, %r4365
  %r4367 = call ptr @br_bool(i1 %r4366)
  %r4368 = load ptr, ptr %b_name
  %r4369 = call ptr @rt(i32 73, ptr @s4217, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4370 = call ptr @rt(i32 3, ptr %r4368, ptr %r4369, ptr null, ptr null, ptr null, ptr null)
  %r4371 = load ptr, ptr %b_types
  %r4372 = call ptr @rt(i32 44, ptr %r4371, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4373 = call ptr @rt(i32 71, ptr %r4372, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4374 = call ptr @rt(i32 3, ptr %r4370, ptr %r4373, ptr null, ptr null, ptr null, ptr null)
  %r4375 = call ptr @rt(i32 73, ptr @s4224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4376 = call ptr @rt(i32 3, ptr %r4374, ptr %r4375, ptr null, ptr null, ptr null, ptr null)
  %r4377 = call ptr @f_check(ptr %r4367, ptr %r4376)
  %r4379 = load ptr, ptr @br_error
  %r4380 = icmp ne ptr %r4379, null
  br i1 %r4380, label %error, label %ok4378
ok4378:
  %r4381 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4381, ptr %b_code
  %r4383 = load ptr, ptr %b_builtin
  %r4384 = call i1 @truth(ptr %r4383)
  br i1 %r4384, label %yes4382, label %no4382
yes4382:
  %r4385 = load ptr, ptr %b_name
  store ptr %r4385, ptr %b_actual
  %r4387 = load ptr, ptr %b_name
  %r4388 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4389 = call ptr @rt(i32 8, ptr %r4387, ptr %r4388, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4389, ptr %b_short_4390
  %r4391 = call i1 @truth(ptr %r4389)
  br i1 %r4391, label %rhs4390, label %end4390
rhs4390:
  %r4392 = load ptr, ptr %b_base
  %r4393 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4394 = call ptr @rt(i32 70, ptr %r4392, ptr %r4393, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4394, ptr %b_short_4390
  br label %end4390
end4390:
  %r4395 = load ptr, ptr %b_short_4390
  %r4396 = call i1 @truth(ptr %r4395)
  br i1 %r4396, label %yes4386, label %no4386
yes4386:
  %r4397 = load ptr, ptr %b_actual
  %r4399 = call ptr @rt(i32 73, ptr @s4398, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4399, ptr %b_actual
  br label %done4386
no4386:
  br label %done4386
done4386:
  %r4400 = load ptr, ptr %b_code
  %r4401 = load ptr, ptr %b_actual
  %r4402 = load ptr, ptr %b_params
  %r4403 = load ptr, ptr %b_member
  %r4404 = call ptr @f_external(ptr %r4401, ptr %r4402, ptr %r4403)
  %r4406 = load ptr, ptr @br_error
  %r4407 = icmp ne ptr %r4406, null
  br i1 %r4407, label %error, label %ok4405
ok4405:
  store ptr %r4404, ptr %b_code
  br label %done4382
no4382:
  %r4408 = load ptr, ptr %b_code
  %r4409 = call ptr @rt(i32 73, ptr @s2525, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4410 = load ptr, ptr %b_key
  %r4411 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4412 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4413 = call ptr @rt(i32 61, ptr %r4410, ptr %r4411, ptr %r4412, ptr null, ptr null, ptr null)
  %r4414 = call ptr @rt(i32 3, ptr %r4409, ptr %r4413, ptr null, ptr null, ptr null, ptr null)
  %r4415 = load ptr, ptr %b_params
  %r4416 = call ptr @f_user_call(ptr %r4414, ptr %r4415)
  %r4418 = load ptr, ptr @br_error
  %r4419 = icmp ne ptr %r4418, null
  br i1 %r4419, label %error, label %ok4417
ok4417:
  store ptr %r4416, ptr %b_code
  br label %done4382
done4382:
  %r4420 = load ptr, ptr %b_ty
  %r4421 = load ptr, ptr %b_code
  %r4422 = call ptr @f_Value(ptr %r4420, ptr %r4421)
  %r4424 = load ptr, ptr @br_error
  %r4425 = icmp ne ptr %r4424, null
  br i1 %r4425, label %error, label %ok4423
ok4423:
  ret ptr %r4422
after4426:
  ret ptr null
error:
  ret ptr null
}
@s4444 = private unnamed_addr constant [17 x i8] c"unknown variant \00"
@s4481 = private unnamed_addr constant [24 x i8] c"too many payload values\00"
@s4540 = private unnamed_addr constant [16 x i8] c"invalid payload\00"
@s4546 = private unnamed_addr constant [3 x i8] c"E_\00"
@s4550 = private unnamed_addr constant [4 x i8] c".v_\00"
@s4613 = private unnamed_addr constant [7 x i8] c"({tag:\00"
@s4621 = private unnamed_addr constant [8 x i8] c",data:[\00"
@s4628 = private unnamed_addr constant [4 x i8] c"]})\00"
@s4653 = private unnamed_addr constant [8 x i8] c"variant\00"
define ptr @f_variant_node(ptr %p0) {
  %b_ty = alloca ptr
  %b_name = alloca ptr
  %b_key = alloca ptr
  %b_sig = alloca ptr
  %b_params = alloca ptr
  %b_want = alloca ptr
  %b_item = alloca ptr
  %b_code = alloca ptr
  %b_short_4596 = alloca ptr
  %index4662 = alloca i64
  %b_val = alloca ptr
  %b_ignored = alloca ptr
  store ptr %p0, ptr %b_ty
  %r4427 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4428 = call ptr @f_need(ptr %r4427)
  %r4430 = load ptr, ptr @br_error
  %r4431 = icmp ne ptr %r4430, null
  br i1 %r4431, label %error, label %ok4429
ok4429:
  %r4432 = call ptr @f_ident()
  %r4434 = load ptr, ptr @br_error
  %r4435 = icmp ne ptr %r4434, null
  br i1 %r4435, label %error, label %ok4433
ok4433:
  store ptr %r4432, ptr %b_name
  %r4436 = load ptr, ptr %b_ty
  %r4437 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4438 = call ptr @rt(i32 3, ptr %r4436, ptr %r4437, ptr null, ptr null, ptr null, ptr null)
  %r4439 = load ptr, ptr %b_name
  %r4440 = call ptr @rt(i32 3, ptr %r4438, ptr %r4439, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4440, ptr %b_key
  %r4441 = load ptr, ptr @b_functions
  %r4442 = load ptr, ptr %b_key
  %r4443 = call ptr @rt(i32 35, ptr %r4441, ptr %r4442, ptr null, ptr null, ptr null, ptr null)
  %r4445 = call ptr @rt(i32 73, ptr @s4444, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4446 = load ptr, ptr %b_key
  %r4447 = call ptr @rt(i32 3, ptr %r4445, ptr %r4446, ptr null, ptr null, ptr null, ptr null)
  %r4448 = call ptr @f_check(ptr %r4443, ptr %r4447)
  %r4450 = load ptr, ptr @br_error
  %r4451 = icmp ne ptr %r4450, null
  br i1 %r4451, label %error, label %ok4449
ok4449:
  %r4452 = load ptr, ptr @b_functions
  %r4453 = load ptr, ptr %b_key
  %r4454 = call ptr @rt(i32 31, ptr %r4452, ptr %r4453, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4454, ptr %b_sig
  %r4455 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4455, ptr %b_params
  %r4457 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4458 = call ptr @f_eat(ptr %r4457)
  %r4460 = load ptr, ptr @br_error
  %r4461 = icmp ne ptr %r4460, null
  br i1 %r4461, label %error, label %ok4459
ok4459:
  %r4462 = call i1 @truth(ptr %r4458)
  br i1 %r4462, label %yes4456, label %no4456
yes4456:
  br label %test4463
test4463:
  %r4464 = call ptr @f_peek()
  %r4466 = load ptr, ptr @br_error
  %r4467 = icmp ne ptr %r4466, null
  br i1 %r4467, label %error, label %ok4465
ok4465:
  %r4468 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4469 = call ptr @rt(i32 0, ptr %r4464, ptr %r4468, ptr null, ptr null, ptr null, ptr null)
  %r4470 = call i1 @truth(ptr %r4469)
  br i1 %r4470, label %loop4463, label %exit4463
loop4463:
  %r4471 = load ptr, ptr %b_params
  %r4472 = call ptr @rt(i32 44, ptr %r4471, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4473 = load ptr, ptr %b_sig
  %r4474 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4475 = call ptr @rt(i32 31, ptr %r4473, ptr %r4474, ptr null, ptr null, ptr null, ptr null)
  %r4476 = call ptr @rt(i32 44, ptr %r4475, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4477 = call double @br_float(ptr %r4472)
  %r4478 = call double @br_float(ptr %r4476)
  %r4479 = fcmp olt double %r4477, %r4478
  %r4480 = call ptr @br_bool(i1 %r4479)
  %r4482 = call ptr @rt(i32 73, ptr @s4481, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4483 = call ptr @f_check(ptr %r4480, ptr %r4482)
  %r4485 = load ptr, ptr @br_error
  %r4486 = icmp ne ptr %r4485, null
  br i1 %r4486, label %error, label %ok4484
ok4484:
  %r4487 = load ptr, ptr %b_sig
  %r4488 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4489 = call ptr @rt(i32 31, ptr %r4487, ptr %r4488, ptr null, ptr null, ptr null, ptr null)
  %r4490 = load ptr, ptr %b_params
  %r4491 = call ptr @rt(i32 44, ptr %r4490, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4492 = call ptr @rt(i32 31, ptr %r4489, ptr %r4491, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4492, ptr %b_want
  %r4493 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4494 = load ptr, ptr %b_want
  %r4495 = call ptr @f_expression(ptr %r4493, ptr %r4494)
  %r4497 = load ptr, ptr @br_error
  %r4498 = icmp ne ptr %r4497, null
  br i1 %r4498, label %error, label %ok4496
ok4496:
  store ptr %r4495, ptr %b_item
  %r4499 = load ptr, ptr %b_want
  %r4500 = load ptr, ptr %b_item
  %r4501 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4502 = call ptr @rt(i32 31, ptr %r4500, ptr %r4501, ptr null, ptr null, ptr null, ptr null)
  %r4503 = call ptr @f_verify(ptr %r4499, ptr %r4502)
  %r4505 = load ptr, ptr @br_error
  %r4506 = icmp ne ptr %r4505, null
  br i1 %r4506, label %error, label %ok4504
ok4504:
  %r4507 = load ptr, ptr %b_params
  %r4508 = load ptr, ptr %b_item
  %r4509 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4510 = call ptr @rt(i32 31, ptr %r4508, ptr %r4509, ptr null, ptr null, ptr null, ptr null)
  %r4511 = call ptr @rt(i32 55, ptr %r4507, ptr %r4510, ptr null, ptr null, ptr null, ptr null)
  %r4513 = call ptr @f_peek()
  %r4515 = load ptr, ptr @br_error
  %r4516 = icmp ne ptr %r4515, null
  br i1 %r4516, label %error, label %ok4514
ok4514:
  %r4517 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4518 = call ptr @rt(i32 0, ptr %r4513, ptr %r4517, ptr null, ptr null, ptr null, ptr null)
  %r4519 = call i1 @truth(ptr %r4518)
  br i1 %r4519, label %yes4512, label %no4512
yes4512:
  %r4520 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4521 = call ptr @f_need(ptr %r4520)
  %r4523 = load ptr, ptr @br_error
  %r4524 = icmp ne ptr %r4523, null
  br i1 %r4524, label %error, label %ok4522
ok4522:
  br label %done4512
no4512:
  br label %done4512
done4512:
  br label %test4463
exit4463:
  %r4525 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4526 = call ptr @f_need(ptr %r4525)
  %r4528 = load ptr, ptr @br_error
  %r4529 = icmp ne ptr %r4528, null
  br i1 %r4529, label %error, label %ok4527
ok4527:
  br label %done4456
no4456:
  br label %done4456
done4456:
  %r4530 = load ptr, ptr %b_params
  %r4531 = call ptr @rt(i32 44, ptr %r4530, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4532 = load ptr, ptr %b_sig
  %r4533 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4534 = call ptr @rt(i32 31, ptr %r4532, ptr %r4533, ptr null, ptr null, ptr null, ptr null)
  %r4535 = call ptr @rt(i32 44, ptr %r4534, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4536 = call double @br_float(ptr %r4531)
  %r4537 = call double @br_float(ptr %r4535)
  %r4538 = fcmp oeq double %r4536, %r4537
  %r4539 = call ptr @br_bool(i1 %r4538)
  %r4541 = call ptr @rt(i32 73, ptr @s4540, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4542 = call ptr @f_check(ptr %r4539, ptr %r4541)
  %r4544 = load ptr, ptr @br_error
  %r4545 = icmp ne ptr %r4544, null
  br i1 %r4545, label %error, label %ok4543
ok4543:
  %r4547 = call ptr @rt(i32 73, ptr @s4546, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4548 = load ptr, ptr %b_ty
  %r4549 = call ptr @rt(i32 3, ptr %r4547, ptr %r4548, ptr null, ptr null, ptr null, ptr null)
  %r4551 = call ptr @rt(i32 73, ptr @s4550, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4552 = call ptr @rt(i32 3, ptr %r4549, ptr %r4551, ptr null, ptr null, ptr null, ptr null)
  %r4553 = load ptr, ptr %b_name
  %r4554 = call ptr @rt(i32 3, ptr %r4552, ptr %r4553, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4554, ptr %b_code
  %r4556 = load ptr, ptr @b_target
  %r4557 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4558 = call ptr @rt(i32 8, ptr %r4556, ptr %r4557, ptr null, ptr null, ptr null, ptr null)
  %r4559 = call i1 @truth(ptr %r4558)
  br i1 %r4559, label %yes4555, label %no4555
yes4555:
  %r4560 = load ptr, ptr %b_code
  %r4561 = call ptr @rt(i32 73, ptr @s3753, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4562 = load ptr, ptr %b_ty
  %r4563 = call ptr @rt(i32 3, ptr %r4561, ptr %r4562, ptr null, ptr null, ptr null, ptr null)
  %r4564 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4565 = call ptr @rt(i32 3, ptr %r4563, ptr %r4564, ptr null, ptr null, ptr null, ptr null)
  %r4566 = load ptr, ptr %b_name
  %r4567 = call ptr @f_quoted(ptr %r4566)
  %r4569 = load ptr, ptr @br_error
  %r4570 = icmp ne ptr %r4569, null
  br i1 %r4570, label %error, label %ok4568
ok4568:
  %r4571 = call ptr @rt(i32 3, ptr %r4565, ptr %r4567, ptr null, ptr null, ptr null, ptr null)
  %r4572 = load ptr, ptr %b_params
  %r4573 = call ptr @rt(i32 44, ptr %r4572, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4574 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4575 = call double @br_float(ptr %r4573)
  %r4576 = call double @br_float(ptr %r4574)
  %r4577 = fcmp ogt double %r4575, %r4576
  %r4578 = call ptr @br_bool(i1 %r4577)
  %r4579 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4580 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4581 = call ptr @f_choose(ptr %r4578, ptr %r4579, ptr %r4580)
  %r4583 = load ptr, ptr @br_error
  %r4584 = icmp ne ptr %r4583, null
  br i1 %r4584, label %error, label %ok4582
ok4582:
  %r4585 = call ptr @rt(i32 3, ptr %r4571, ptr %r4581, ptr null, ptr null, ptr null, ptr null)
  %r4586 = load ptr, ptr %b_params
  %r4587 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4588 = call ptr @rt(i32 40, ptr %r4586, ptr %r4587, ptr null, ptr null, ptr null, ptr null)
  %r4589 = call ptr @rt(i32 3, ptr %r4585, ptr %r4588, ptr null, ptr null, ptr null, ptr null)
  %r4590 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4591 = call ptr @rt(i32 3, ptr %r4589, ptr %r4590, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4591, ptr %b_code
  br label %done4555
no4555:
  br label %done4555
done4555:
  %r4593 = load ptr, ptr @b_target
  %r4594 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4595 = call ptr @rt(i32 8, ptr %r4593, ptr %r4594, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4595, ptr %b_short_4596
  %r4597 = call i1 @truth(ptr %r4595)
  br i1 %r4597, label %end4596, label %rhs4596
rhs4596:
  %r4598 = load ptr, ptr @b_target
  %r4599 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4600 = call ptr @rt(i32 8, ptr %r4598, ptr %r4599, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4600, ptr %b_short_4596
  br label %end4596
end4596:
  %r4601 = load ptr, ptr %b_short_4596
  %r4602 = call i1 @truth(ptr %r4601)
  br i1 %r4602, label %yes4592, label %no4592
yes4592:
  %r4604 = load ptr, ptr %b_params
  %r4605 = call ptr @rt(i32 44, ptr %r4604, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4606 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4607 = call double @br_float(ptr %r4605)
  %r4608 = call double @br_float(ptr %r4606)
  %r4609 = fcmp ogt double %r4607, %r4608
  %r4610 = call ptr @br_bool(i1 %r4609)
  %r4611 = call i1 @truth(ptr %r4610)
  br i1 %r4611, label %yes4603, label %no4603
yes4603:
  %r4612 = load ptr, ptr %b_code
  %r4614 = call ptr @rt(i32 73, ptr @s4613, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4615 = load ptr, ptr %b_name
  %r4616 = call ptr @f_quoted(ptr %r4615)
  %r4618 = load ptr, ptr @br_error
  %r4619 = icmp ne ptr %r4618, null
  br i1 %r4619, label %error, label %ok4617
ok4617:
  %r4620 = call ptr @rt(i32 3, ptr %r4614, ptr %r4616, ptr null, ptr null, ptr null, ptr null)
  %r4622 = call ptr @rt(i32 73, ptr @s4621, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4623 = call ptr @rt(i32 3, ptr %r4620, ptr %r4622, ptr null, ptr null, ptr null, ptr null)
  %r4624 = load ptr, ptr %b_params
  %r4625 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4626 = call ptr @rt(i32 40, ptr %r4624, ptr %r4625, ptr null, ptr null, ptr null, ptr null)
  %r4627 = call ptr @rt(i32 3, ptr %r4623, ptr %r4626, ptr null, ptr null, ptr null, ptr null)
  %r4629 = call ptr @rt(i32 73, ptr @s4628, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4630 = call ptr @rt(i32 3, ptr %r4627, ptr %r4629, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4630, ptr %b_code
  br label %done4603
no4603:
  br label %done4603
done4603:
  br label %done4592
no4592:
  br label %done4592
done4592:
  %r4632 = load ptr, ptr @b_target
  %r4633 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4634 = call ptr @rt(i32 8, ptr %r4632, ptr %r4633, ptr null, ptr null, ptr null, ptr null)
  %r4635 = call i1 @truth(ptr %r4634)
  br i1 %r4635, label %yes4631, label %no4631
yes4631:
  %r4636 = load ptr, ptr %b_code
  %r4637 = load ptr, ptr %b_name
  %r4638 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4639 = call ptr @f_literal(ptr %r4637, ptr %r4638)
  %r4641 = load ptr, ptr @br_error
  %r4642 = icmp ne ptr %r4641, null
  br i1 %r4642, label %error, label %ok4640
ok4640:
  store ptr %r4639, ptr %b_code
  %r4644 = load ptr, ptr %b_params
  %r4645 = call ptr @rt(i32 44, ptr %r4644, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4646 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4647 = call double @br_float(ptr %r4645)
  %r4648 = call double @br_float(ptr %r4646)
  %r4649 = fcmp ogt double %r4647, %r4648
  %r4650 = call ptr @br_bool(i1 %r4649)
  %r4651 = call i1 @truth(ptr %r4650)
  br i1 %r4651, label %yes4643, label %no4643
yes4643:
  %r4652 = load ptr, ptr %b_code
  %r4654 = call ptr @rt(i32 73, ptr @s4653, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4655 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4656 = load ptr, ptr %b_code
  %r4657 = call ptr @rt(i32 55, ptr %r4655, ptr %r4656, ptr %r4656, ptr null, ptr null, ptr null)
  %r4658 = call ptr @f_runtime(ptr %r4654, ptr %r4655)
  %r4660 = load ptr, ptr @br_error
  %r4661 = icmp ne ptr %r4660, null
  br i1 %r4661, label %error, label %ok4659
ok4659:
  store ptr %r4658, ptr %b_code
  br label %done4643
no4643:
  br label %done4643
done4643:
  %r4663 = load ptr, ptr %b_params
  %r4664 = call ptr @rt(i32 68, ptr %r4663, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4665 = call i64 @br_size(ptr %r4664)
  %r4666 = call ptr @br_items(ptr %r4664)
  store i64 0, ptr %index4662
  br label %test4662
test4662:
  %r4667 = load i64, ptr %index4662
  %r4668 = icmp ult i64 %r4667, %r4665
  br i1 %r4668, label %loop4662, label %exit4662
loop4662:
  %r4669 = getelementptr inbounds ptr, ptr %r4666, i64 %r4667
  %r4670 = load ptr, ptr %r4669
  store ptr %r4670, ptr %b_val
  %r4671 = call ptr @rt(i32 73, ptr @s3618, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4672 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4673 = load ptr, ptr %b_code
  %r4674 = call ptr @rt(i32 55, ptr %r4672, ptr %r4673, ptr %r4673, ptr null, ptr null, ptr null)
  %r4675 = load ptr, ptr %b_val
  %r4676 = call ptr @rt(i32 55, ptr %r4672, ptr %r4675, ptr %r4675, ptr null, ptr null, ptr null)
  %r4677 = call ptr @f_runtime(ptr %r4671, ptr %r4672)
  %r4679 = load ptr, ptr @br_error
  %r4680 = icmp ne ptr %r4679, null
  br i1 %r4680, label %error, label %ok4678
ok4678:
  store ptr %r4677, ptr %b_ignored
  %r4681 = load i64, ptr %index4662
  %r4682 = add nuw i64 %r4681, 1
  store i64 %r4682, ptr %index4662
  br label %test4662
exit4662:
  br label %done4631
no4631:
  br label %done4631
done4631:
  %r4683 = load ptr, ptr %b_ty
  %r4684 = load ptr, ptr %b_code
  %r4685 = call ptr @f_Value(ptr %r4683, ptr %r4684)
  %r4687 = load ptr, ptr @br_error
  %r4688 = icmp ne ptr %r4687, null
  br i1 %r4688, label %error, label %ok4686
ok4686:
  ret ptr %r4685
after4689:
  ret ptr null
error:
  ret ptr null
}
@s4697 = private unnamed_addr constant [4 x i8] c".b_\00"
@s4741 = private unnamed_addr constant [6 x i8] c".size\00"
@s4743 = private unnamed_addr constant [8 x i8] c".length\00"
@s4756 = private unnamed_addr constant [10 x i8] c"((double)\00"
@s4763 = private unnamed_addr constant [9 x i8] c".Length)\00"
@s4765 = private unnamed_addr constant [8 x i8] c".Count)\00"
@s4792 = private unnamed_addr constant [3 x i8] c"xy\00"
@s4804 = private unnamed_addr constant [4 x i8] c"xyz\00"
@s4835 = private unnamed_addr constant [15 x i8] c" has no field \00"
@s4877 = private unnamed_addr constant [6 x i8] c"field\00"
define ptr @f_property(ptr %p0, ptr %p1) {
  %b_receiver = alloca ptr
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %b_x = alloca ptr
  %b_code = alloca ptr
  %b_result = alloca ptr
  %b_key = alloca ptr
  %b_short_4717 = alloca ptr
  %b_short_4722 = alloca ptr
  %b_short_4728 = alloca ptr
  %b_short_4790 = alloca ptr
  %b_short_4797 = alloca ptr
  %b_short_4802 = alloca ptr
  store ptr %p0, ptr %b_receiver
  store ptr %p1, ptr %b_name
  %r4690 = load ptr, ptr %b_receiver
  %r4691 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4692 = call ptr @rt(i32 31, ptr %r4690, ptr %r4691, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4692, ptr %b_ty
  %r4693 = load ptr, ptr %b_receiver
  %r4694 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4695 = call ptr @rt(i32 31, ptr %r4693, ptr %r4694, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4695, ptr %b_x
  %r4696 = load ptr, ptr %b_x
  %r4698 = call ptr @rt(i32 73, ptr @s4697, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4699 = call ptr @rt(i32 3, ptr %r4696, ptr %r4698, ptr null, ptr null, ptr null, ptr null)
  %r4700 = load ptr, ptr %b_name
  %r4701 = call ptr @rt(i32 3, ptr %r4699, ptr %r4700, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4701, ptr %b_code
  %r4702 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4703 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4704 = call ptr @f_Value(ptr %r4702, ptr %r4703)
  %r4706 = load ptr, ptr @br_error
  %r4707 = icmp ne ptr %r4706, null
  br i1 %r4707, label %error, label %ok4705
ok4705:
  store ptr %r4704, ptr %b_result
  %r4708 = load ptr, ptr %b_ty
  %r4709 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4710 = call ptr @rt(i32 3, ptr %r4708, ptr %r4709, ptr null, ptr null, ptr null, ptr null)
  %r4711 = load ptr, ptr %b_name
  %r4712 = call ptr @rt(i32 3, ptr %r4710, ptr %r4711, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4712, ptr %b_key
  %r4714 = load ptr, ptr %b_name
  %r4715 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4716 = call ptr @rt(i32 8, ptr %r4714, ptr %r4715, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4716, ptr %b_short_4717
  %r4718 = call i1 @truth(ptr %r4716)
  br i1 %r4718, label %rhs4717, label %end4717
rhs4717:
  %r4719 = load ptr, ptr %b_ty
  %r4720 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4721 = call ptr @rt(i32 8, ptr %r4719, ptr %r4720, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4721, ptr %b_short_4722
  %r4723 = call i1 @truth(ptr %r4721)
  br i1 %r4723, label %end4722, label %rhs4722
rhs4722:
  %r4724 = load ptr, ptr %b_ty
  %r4725 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4726 = call ptr @rt(i32 70, ptr %r4724, ptr %r4725, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4726, ptr %b_short_4722
  br label %end4722
end4722:
  %r4727 = load ptr, ptr %b_short_4722
  store ptr %r4727, ptr %b_short_4728
  %r4729 = call i1 @truth(ptr %r4727)
  br i1 %r4729, label %end4728, label %rhs4728
rhs4728:
  %r4730 = load ptr, ptr %b_ty
  %r4731 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4732 = call ptr @rt(i32 70, ptr %r4730, ptr %r4731, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4732, ptr %b_short_4728
  br label %end4728
end4728:
  %r4733 = load ptr, ptr %b_short_4728
  store ptr %r4733, ptr %b_short_4717
  br label %end4717
end4717:
  %r4734 = load ptr, ptr %b_short_4717
  %r4735 = call i1 @truth(ptr %r4734)
  br i1 %r4735, label %yes4713, label %no4713
yes4713:
  %r4736 = load ptr, ptr %b_code
  %r4737 = load ptr, ptr %b_x
  %r4738 = load ptr, ptr %b_ty
  %r4739 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4740 = call ptr @rt(i32 70, ptr %r4738, ptr %r4739, ptr null, ptr null, ptr null, ptr null)
  %r4742 = call ptr @rt(i32 73, ptr @s4741, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4744 = call ptr @rt(i32 73, ptr @s4743, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4745 = call ptr @f_choose(ptr %r4740, ptr %r4742, ptr %r4744)
  %r4747 = load ptr, ptr @br_error
  %r4748 = icmp ne ptr %r4747, null
  br i1 %r4748, label %error, label %ok4746
ok4746:
  %r4749 = call ptr @rt(i32 3, ptr %r4737, ptr %r4745, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4749, ptr %b_code
  %r4751 = load ptr, ptr @b_target
  %r4752 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4753 = call ptr @rt(i32 8, ptr %r4751, ptr %r4752, ptr null, ptr null, ptr null, ptr null)
  %r4754 = call i1 @truth(ptr %r4753)
  br i1 %r4754, label %yes4750, label %no4750
yes4750:
  %r4755 = load ptr, ptr %b_code
  %r4757 = call ptr @rt(i32 73, ptr @s4756, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4758 = load ptr, ptr %b_x
  %r4759 = call ptr @rt(i32 3, ptr %r4757, ptr %r4758, ptr null, ptr null, ptr null, ptr null)
  %r4760 = load ptr, ptr %b_ty
  %r4761 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4762 = call ptr @rt(i32 8, ptr %r4760, ptr %r4761, ptr null, ptr null, ptr null, ptr null)
  %r4764 = call ptr @rt(i32 73, ptr @s4763, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4766 = call ptr @rt(i32 73, ptr @s4765, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4767 = call ptr @f_choose(ptr %r4762, ptr %r4764, ptr %r4766)
  %r4769 = load ptr, ptr @br_error
  %r4770 = icmp ne ptr %r4769, null
  br i1 %r4770, label %error, label %ok4768
ok4768:
  %r4771 = call ptr @rt(i32 3, ptr %r4759, ptr %r4767, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4771, ptr %b_code
  br label %done4750
no4750:
  br label %done4750
done4750:
  %r4773 = load ptr, ptr @b_target
  %r4774 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4775 = call ptr @rt(i32 8, ptr %r4773, ptr %r4774, ptr null, ptr null, ptr null, ptr null)
  %r4776 = call i1 @truth(ptr %r4775)
  br i1 %r4776, label %yes4772, label %no4772
yes4772:
  %r4777 = load ptr, ptr %b_code
  %r4778 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4779 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4780 = load ptr, ptr %b_x
  %r4781 = call ptr @rt(i32 55, ptr %r4779, ptr %r4780, ptr %r4780, ptr null, ptr null, ptr null)
  %r4782 = call ptr @f_runtime(ptr %r4778, ptr %r4779)
  %r4784 = load ptr, ptr @br_error
  %r4785 = icmp ne ptr %r4784, null
  br i1 %r4785, label %error, label %ok4783
ok4783:
  store ptr %r4782, ptr %b_code
  br label %done4772
no4772:
  br label %done4772
done4772:
  br label %done4713
no4713:
  %r4787 = load ptr, ptr %b_ty
  %r4788 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4789 = call ptr @rt(i32 8, ptr %r4787, ptr %r4788, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4789, ptr %b_short_4790
  %r4791 = call i1 @truth(ptr %r4789)
  br i1 %r4791, label %rhs4790, label %end4790
rhs4790:
  %r4793 = call ptr @rt(i32 73, ptr @s4792, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4794 = load ptr, ptr %b_name
  %r4795 = call ptr @rt(i32 23, ptr %r4793, ptr %r4794, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4795, ptr %b_short_4790
  br label %end4790
end4790:
  %r4796 = load ptr, ptr %b_short_4790
  store ptr %r4796, ptr %b_short_4797
  %r4798 = call i1 @truth(ptr %r4796)
  br i1 %r4798, label %end4797, label %rhs4797
rhs4797:
  %r4799 = load ptr, ptr %b_ty
  %r4800 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4801 = call ptr @rt(i32 8, ptr %r4799, ptr %r4800, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4801, ptr %b_short_4802
  %r4803 = call i1 @truth(ptr %r4801)
  br i1 %r4803, label %rhs4802, label %end4802
rhs4802:
  %r4805 = call ptr @rt(i32 73, ptr @s4804, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4806 = load ptr, ptr %b_name
  %r4807 = call ptr @rt(i32 23, ptr %r4805, ptr %r4806, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4807, ptr %b_short_4802
  br label %end4802
end4802:
  %r4808 = load ptr, ptr %b_short_4802
  store ptr %r4808, ptr %b_short_4797
  br label %end4797
end4797:
  %r4809 = load ptr, ptr %b_short_4797
  %r4810 = call i1 @truth(ptr %r4809)
  br i1 %r4810, label %yes4786, label %no4786
yes4786:
  %r4811 = load ptr, ptr %b_code
  %r4812 = load ptr, ptr %b_x
  %r4813 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4814 = call ptr @rt(i32 3, ptr %r4812, ptr %r4813, ptr null, ptr null, ptr null, ptr null)
  %r4815 = load ptr, ptr %b_name
  %r4816 = call ptr @rt(i32 3, ptr %r4814, ptr %r4815, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4816, ptr %b_code
  %r4818 = load ptr, ptr @b_target
  %r4819 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4820 = call ptr @rt(i32 8, ptr %r4818, ptr %r4819, ptr null, ptr null, ptr null, ptr null)
  %r4821 = call i1 @truth(ptr %r4820)
  br i1 %r4821, label %yes4817, label %no4817
yes4817:
  %r4822 = load ptr, ptr %b_code
  %r4823 = load ptr, ptr %b_name
  %r4824 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4825 = load ptr, ptr %b_x
  %r4826 = call ptr @rt(i32 55, ptr %r4824, ptr %r4825, ptr %r4825, ptr null, ptr null, ptr null)
  %r4827 = call ptr @f_runtime(ptr %r4823, ptr %r4824)
  %r4829 = load ptr, ptr @br_error
  %r4830 = icmp ne ptr %r4829, null
  br i1 %r4830, label %error, label %ok4828
ok4828:
  store ptr %r4827, ptr %b_code
  br label %done4817
no4817:
  br label %done4817
done4817:
  br label %done4786
no4786:
  %r4831 = load ptr, ptr @b_fields
  %r4832 = load ptr, ptr %b_key
  %r4833 = call ptr @rt(i32 35, ptr %r4831, ptr %r4832, ptr null, ptr null, ptr null, ptr null)
  %r4834 = load ptr, ptr %b_ty
  %r4836 = call ptr @rt(i32 73, ptr @s4835, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4837 = call ptr @rt(i32 3, ptr %r4834, ptr %r4836, ptr null, ptr null, ptr null, ptr null)
  %r4838 = load ptr, ptr %b_name
  %r4839 = call ptr @rt(i32 3, ptr %r4837, ptr %r4838, ptr null, ptr null, ptr null, ptr null)
  %r4840 = call ptr @f_check(ptr %r4833, ptr %r4839)
  %r4842 = load ptr, ptr @br_error
  %r4843 = icmp ne ptr %r4842, null
  br i1 %r4843, label %error, label %ok4841
ok4841:
  %r4844 = load ptr, ptr %b_result
  %r4845 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4846 = call ptr @rt(i32 31, ptr %r4844, ptr %r4845, ptr null, ptr null, ptr null, ptr null)
  %r4847 = load ptr, ptr @b_fields
  %r4848 = load ptr, ptr %b_key
  %r4849 = call ptr @rt(i32 31, ptr %r4847, ptr %r4848, ptr null, ptr null, ptr null, ptr null)
  %r4850 = call ptr @rt(i32 56, ptr %r4844, ptr %r4845, ptr %r4849, ptr null, ptr null, ptr null)
  %r4851 = load ptr, ptr %b_result
  %r4852 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4853 = call ptr @rt(i32 31, ptr %r4851, ptr %r4852, ptr null, ptr null, ptr null, ptr null)
  %r4854 = load ptr, ptr %b_code
  %r4855 = call ptr @rt(i32 56, ptr %r4851, ptr %r4852, ptr %r4854, ptr null, ptr null, ptr null)
  %r4857 = load ptr, ptr @b_target
  %r4858 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4859 = call ptr @rt(i32 8, ptr %r4857, ptr %r4858, ptr null, ptr null, ptr null, ptr null)
  %r4860 = call i1 @truth(ptr %r4859)
  br i1 %r4860, label %yes4856, label %no4856
yes4856:
  %r4861 = load ptr, ptr %b_result
  %r4862 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4863 = call ptr @rt(i32 31, ptr %r4861, ptr %r4862, ptr null, ptr null, ptr null, ptr null)
  %r4864 = load ptr, ptr %b_x
  %r4865 = call ptr @rt(i32 56, ptr %r4861, ptr %r4862, ptr %r4864, ptr null, ptr null, ptr null)
  %r4866 = load ptr, ptr %b_result
  %r4867 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4868 = call ptr @rt(i32 31, ptr %r4866, ptr %r4867, ptr null, ptr null, ptr null, ptr null)
  %r4869 = load ptr, ptr %b_name
  %r4870 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4871 = call ptr @f_literal(ptr %r4869, ptr %r4870)
  %r4873 = load ptr, ptr @br_error
  %r4874 = icmp ne ptr %r4873, null
  br i1 %r4874, label %error, label %ok4872
ok4872:
  %r4875 = call ptr @rt(i32 56, ptr %r4866, ptr %r4867, ptr %r4871, ptr null, ptr null, ptr null)
  %r4876 = load ptr, ptr %b_code
  %r4878 = call ptr @rt(i32 73, ptr @s4877, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4879 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4880 = load ptr, ptr %b_x
  %r4881 = call ptr @rt(i32 55, ptr %r4879, ptr %r4880, ptr %r4880, ptr null, ptr null, ptr null)
  %r4882 = load ptr, ptr %b_result
  %r4883 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4884 = call ptr @rt(i32 31, ptr %r4882, ptr %r4883, ptr null, ptr null, ptr null, ptr null)
  %r4885 = call ptr @rt(i32 55, ptr %r4879, ptr %r4884, ptr %r4884, ptr null, ptr null, ptr null)
  %r4886 = call ptr @f_runtime(ptr %r4878, ptr %r4879)
  %r4888 = load ptr, ptr @br_error
  %r4889 = icmp ne ptr %r4888, null
  br i1 %r4889, label %error, label %ok4887
ok4887:
  store ptr %r4886, ptr %b_code
  br label %done4856
no4856:
  br label %done4856
done4856:
  br label %done4786
done4786:
  br label %done4713
done4713:
  %r4890 = load ptr, ptr %b_result
  %r4891 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4892 = call ptr @rt(i32 31, ptr %r4890, ptr %r4891, ptr null, ptr null, ptr null, ptr null)
  %r4893 = load ptr, ptr %b_code
  %r4894 = call ptr @rt(i32 56, ptr %r4890, ptr %r4891, ptr %r4893, ptr null, ptr null, ptr null)
  %r4895 = load ptr, ptr %b_result
  ret ptr %r4895
after4896:
  ret ptr null
error:
  ret ptr null
}
@s4909 = private unnamed_addr constant [26 x i8] c"index requires collection\00"
@s4942 = private unnamed_addr constant [7 x i8] c"(int)(\00"
@s5008 = private unnamed_addr constant [6 x i8] c".get(\00"
define ptr @f_index_at(ptr %p0, ptr %p1) {
  %b_obj = alloca ptr
  %b_index = alloca ptr
  %b_ty = alloca ptr
  %b_short_4903 = alloca ptr
  %b_key = alloca ptr
  %b_short_4934 = alloca ptr
  %b_val = alloca ptr
  %b_short_4977 = alloca ptr
  %b_short_4982 = alloca ptr
  store ptr %p0, ptr %b_obj
  store ptr %p1, ptr %b_index
  %r4897 = load ptr, ptr %b_obj
  %r4898 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4899 = call ptr @rt(i32 31, ptr %r4897, ptr %r4898, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4899, ptr %b_ty
  %r4900 = load ptr, ptr %b_ty
  %r4901 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4902 = call ptr @rt(i32 70, ptr %r4900, ptr %r4901, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4902, ptr %b_short_4903
  %r4904 = call i1 @truth(ptr %r4902)
  br i1 %r4904, label %end4903, label %rhs4903
rhs4903:
  %r4905 = load ptr, ptr %b_ty
  %r4906 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4907 = call ptr @rt(i32 70, ptr %r4905, ptr %r4906, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4907, ptr %b_short_4903
  br label %end4903
end4903:
  %r4908 = load ptr, ptr %b_short_4903
  %r4910 = call ptr @rt(i32 73, ptr @s4909, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4911 = call ptr @f_check(ptr %r4908, ptr %r4910)
  %r4913 = load ptr, ptr @br_error
  %r4914 = icmp ne ptr %r4913, null
  br i1 %r4914, label %error, label %ok4912
ok4912:
  %r4915 = load ptr, ptr %b_ty
  %r4916 = call ptr @f_key_of(ptr %r4915)
  %r4918 = load ptr, ptr @br_error
  %r4919 = icmp ne ptr %r4918, null
  br i1 %r4919, label %error, label %ok4917
ok4917:
  %r4920 = load ptr, ptr %b_index
  %r4921 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4922 = call ptr @rt(i32 31, ptr %r4920, ptr %r4921, ptr null, ptr null, ptr null, ptr null)
  %r4923 = call ptr @f_verify(ptr %r4916, ptr %r4922)
  %r4925 = load ptr, ptr @br_error
  %r4926 = icmp ne ptr %r4925, null
  br i1 %r4926, label %error, label %ok4924
ok4924:
  %r4927 = load ptr, ptr %b_index
  %r4928 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4929 = call ptr @rt(i32 31, ptr %r4927, ptr %r4928, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4929, ptr %b_key
  %r4931 = load ptr, ptr @b_target
  %r4932 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4933 = call ptr @rt(i32 8, ptr %r4931, ptr %r4932, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4933, ptr %b_short_4934
  %r4935 = call i1 @truth(ptr %r4933)
  br i1 %r4935, label %rhs4934, label %end4934
rhs4934:
  %r4936 = load ptr, ptr %b_ty
  %r4937 = call ptr @rt(i32 73, ptr @s3542, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4938 = call ptr @rt(i32 70, ptr %r4936, ptr %r4937, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4938, ptr %b_short_4934
  br label %end4934
end4934:
  %r4939 = load ptr, ptr %b_short_4934
  %r4940 = call i1 @truth(ptr %r4939)
  br i1 %r4940, label %yes4930, label %no4930
yes4930:
  %r4941 = load ptr, ptr %b_key
  %r4943 = call ptr @rt(i32 73, ptr @s4942, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4944 = load ptr, ptr %b_key
  %r4945 = call ptr @rt(i32 3, ptr %r4943, ptr %r4944, ptr null, ptr null, ptr null, ptr null)
  %r4946 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4947 = call ptr @rt(i32 3, ptr %r4945, ptr %r4946, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4947, ptr %b_key
  br label %done4930
no4930:
  br label %done4930
done4930:
  %r4948 = load ptr, ptr %b_ty
  %r4949 = call ptr @f_element_of(ptr %r4948)
  %r4951 = load ptr, ptr @br_error
  %r4952 = icmp ne ptr %r4951, null
  br i1 %r4952, label %error, label %ok4950
ok4950:
  %r4953 = load ptr, ptr %b_obj
  %r4954 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4955 = call ptr @rt(i32 31, ptr %r4953, ptr %r4954, ptr null, ptr null, ptr null, ptr null)
  %r4956 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4957 = call ptr @rt(i32 3, ptr %r4955, ptr %r4956, ptr null, ptr null, ptr null, ptr null)
  %r4958 = load ptr, ptr %b_key
  %r4959 = call ptr @rt(i32 3, ptr %r4957, ptr %r4958, ptr null, ptr null, ptr null, ptr null)
  %r4960 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4961 = call ptr @rt(i32 3, ptr %r4959, ptr %r4960, ptr null, ptr null, ptr null, ptr null)
  %r4962 = call ptr @f_Value(ptr %r4949, ptr %r4961)
  %r4964 = load ptr, ptr @br_error
  %r4965 = icmp ne ptr %r4964, null
  br i1 %r4965, label %error, label %ok4963
ok4963:
  store ptr %r4962, ptr %b_val
  %r4966 = load ptr, ptr %b_val
  %r4967 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4968 = call ptr @rt(i32 31, ptr %r4966, ptr %r4967, ptr null, ptr null, ptr null, ptr null)
  %r4969 = load ptr, ptr %b_val
  %r4970 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4971 = call ptr @rt(i32 31, ptr %r4969, ptr %r4970, ptr null, ptr null, ptr null, ptr null)
  %r4972 = call ptr @rt(i32 56, ptr %r4966, ptr %r4967, ptr %r4971, ptr null, ptr null, ptr null)
  %r4974 = load ptr, ptr @b_target
  %r4975 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4976 = call ptr @rt(i32 8, ptr %r4974, ptr %r4975, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4976, ptr %b_short_4977
  %r4978 = call i1 @truth(ptr %r4976)
  br i1 %r4978, label %end4977, label %rhs4977
rhs4977:
  %r4979 = load ptr, ptr @b_target
  %r4980 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4981 = call ptr @rt(i32 0, ptr %r4979, ptr %r4980, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4981, ptr %b_short_4982
  %r4983 = call i1 @truth(ptr %r4981)
  br i1 %r4983, label %rhs4982, label %end4982
rhs4982:
  %r4984 = load ptr, ptr %b_ty
  %r4985 = call ptr @rt(i32 73, ptr @s3540, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4986 = call ptr @rt(i32 70, ptr %r4984, ptr %r4985, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4986, ptr %b_short_4982
  br label %end4982
end4982:
  %r4987 = load ptr, ptr %b_short_4982
  store ptr %r4987, ptr %b_short_4977
  br label %end4977
end4977:
  %r4988 = load ptr, ptr %b_short_4977
  %r4989 = call i1 @truth(ptr %r4988)
  br i1 %r4989, label %yes4973, label %no4973
yes4973:
  %r4990 = load ptr, ptr %b_val
  %r4991 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4992 = call ptr @rt(i32 31, ptr %r4990, ptr %r4991, ptr null, ptr null, ptr null, ptr null)
  %r4993 = load ptr, ptr %b_obj
  %r4994 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4995 = call ptr @rt(i32 31, ptr %r4993, ptr %r4994, ptr null, ptr null, ptr null, ptr null)
  %r4996 = call ptr @rt(i32 56, ptr %r4990, ptr %r4991, ptr %r4995, ptr null, ptr null, ptr null)
  %r4997 = load ptr, ptr %b_val
  %r4998 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r4999 = call ptr @rt(i32 31, ptr %r4997, ptr %r4998, ptr null, ptr null, ptr null, ptr null)
  %r5000 = load ptr, ptr %b_key
  %r5001 = call ptr @rt(i32 56, ptr %r4997, ptr %r4998, ptr %r5000, ptr null, ptr null, ptr null)
  %r5002 = load ptr, ptr %b_val
  %r5003 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5004 = call ptr @rt(i32 31, ptr %r5002, ptr %r5003, ptr null, ptr null, ptr null, ptr null)
  %r5005 = load ptr, ptr %b_obj
  %r5006 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5007 = call ptr @rt(i32 31, ptr %r5005, ptr %r5006, ptr null, ptr null, ptr null, ptr null)
  %r5009 = call ptr @rt(i32 73, ptr @s5008, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5010 = call ptr @rt(i32 3, ptr %r5007, ptr %r5009, ptr null, ptr null, ptr null, ptr null)
  %r5011 = load ptr, ptr %b_key
  %r5012 = call ptr @rt(i32 3, ptr %r5010, ptr %r5011, ptr null, ptr null, ptr null, ptr null)
  %r5013 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5014 = call ptr @rt(i32 3, ptr %r5012, ptr %r5013, ptr null, ptr null, ptr null, ptr null)
  %r5015 = call ptr @rt(i32 56, ptr %r5002, ptr %r5003, ptr %r5014, ptr null, ptr null, ptr null)
  %r5017 = load ptr, ptr @b_target
  %r5018 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5019 = call ptr @rt(i32 8, ptr %r5017, ptr %r5018, ptr null, ptr null, ptr null, ptr null)
  %r5020 = call i1 @truth(ptr %r5019)
  br i1 %r5020, label %yes5016, label %no5016
yes5016:
  %r5021 = load ptr, ptr %b_val
  %r5022 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5023 = call ptr @rt(i32 31, ptr %r5021, ptr %r5022, ptr null, ptr null, ptr null, ptr null)
  %r5024 = call ptr @rt(i32 73, ptr @s4877, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5025 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5026 = load ptr, ptr %b_obj
  %r5027 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5028 = call ptr @rt(i32 31, ptr %r5026, ptr %r5027, ptr null, ptr null, ptr null, ptr null)
  %r5029 = call ptr @rt(i32 55, ptr %r5025, ptr %r5028, ptr %r5028, ptr null, ptr null, ptr null)
  %r5030 = load ptr, ptr %b_key
  %r5031 = call ptr @rt(i32 55, ptr %r5025, ptr %r5030, ptr %r5030, ptr null, ptr null, ptr null)
  %r5032 = call ptr @f_runtime(ptr %r5024, ptr %r5025)
  %r5034 = load ptr, ptr @br_error
  %r5035 = icmp ne ptr %r5034, null
  br i1 %r5035, label %error, label %ok5033
ok5033:
  %r5036 = call ptr @rt(i32 56, ptr %r5021, ptr %r5022, ptr %r5032, ptr null, ptr null, ptr null)
  br label %done5016
no5016:
  br label %done5016
done5016:
  br label %done4973
no4973:
  br label %done4973
done4973:
  %r5037 = load ptr, ptr %b_val
  ret ptr %r5037
after5038:
  ret ptr null
error:
  ret ptr null
}
@s5086 = private unnamed_addr constant [4 x i8] c"not\00"
@s5120 = private unnamed_addr constant [2 x i8] c"!\00"
@s5148 = private unnamed_addr constant [4 x i8] c"neg\00"
@s5235 = private unnamed_addr constant [6 x i8] c"embed\00"
@s5254 = private unnamed_addr constant [31 x i8] c"embed expects a string literal\00"
@s5377 = private unnamed_addr constant [5 x i8] c"self\00"
@s5390 = private unnamed_addr constant [5 x i8] c"this\00"
define ptr @f_primary(ptr %p0) {
  %b_hint = alloca ptr
  %b_token = alloca ptr
  %b_node = alloca ptr
  %b_short_5070 = alloca ptr
  %b_short_5089 = alloca ptr
  %b_arg = alloca ptr
  %b_short_5191 = alloca ptr
  %b_short_5214 = alloca ptr
  %b_short_5238 = alloca ptr
  %b_resource = alloca ptr
  %b_content = alloca ptr
  %b_short_5358 = alloca ptr
  %b_short_5365 = alloca ptr
  %b_short_5410 = alloca ptr
  %b_name = alloca ptr
  %b_idx = alloca ptr
  store ptr %p0, ptr %b_hint
  %r5039 = call ptr @f_take()
  %r5041 = load ptr, ptr @br_error
  %r5042 = icmp ne ptr %r5041, null
  br i1 %r5042, label %error, label %ok5040
ok5040:
  store ptr %r5039, ptr %b_token
  %r5043 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5044 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5045 = call ptr @f_Value(ptr %r5043, ptr %r5044)
  %r5047 = load ptr, ptr @br_error
  %r5048 = icmp ne ptr %r5047, null
  br i1 %r5048, label %error, label %ok5046
ok5046:
  store ptr %r5045, ptr %b_node
  %r5050 = load ptr, ptr %b_token
  %r5051 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5052 = call ptr @rt(i32 8, ptr %r5050, ptr %r5051, ptr null, ptr null, ptr null, ptr null)
  %r5053 = call i1 @truth(ptr %r5052)
  br i1 %r5053, label %yes5049, label %no5049
yes5049:
  %r5054 = load ptr, ptr %b_node
  %r5055 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5056 = load ptr, ptr %b_hint
  %r5057 = call ptr @f_expression(ptr %r5055, ptr %r5056)
  %r5059 = load ptr, ptr @br_error
  %r5060 = icmp ne ptr %r5059, null
  br i1 %r5060, label %error, label %ok5058
ok5058:
  store ptr %r5057, ptr %b_node
  %r5061 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5062 = call ptr @f_need(ptr %r5061)
  %r5064 = load ptr, ptr @br_error
  %r5065 = icmp ne ptr %r5064, null
  br i1 %r5065, label %error, label %ok5063
ok5063:
  br label %done5049
no5049:
  br label %done5049
done5049:
  %r5067 = load ptr, ptr %b_token
  %r5068 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5069 = call ptr @rt(i32 8, ptr %r5067, ptr %r5068, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5069, ptr %b_short_5070
  %r5071 = call i1 @truth(ptr %r5069)
  br i1 %r5071, label %end5070, label %rhs5070
rhs5070:
  %r5072 = load ptr, ptr %b_token
  %r5073 = call ptr @rt(i32 73, ptr @s3498, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5074 = call ptr @rt(i32 8, ptr %r5072, ptr %r5073, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5074, ptr %b_short_5070
  br label %end5070
end5070:
  %r5075 = load ptr, ptr %b_short_5070
  %r5076 = call i1 @truth(ptr %r5075)
  br i1 %r5076, label %yes5066, label %no5066
yes5066:
  %r5077 = load ptr, ptr %b_node
  %r5078 = load ptr, ptr %b_token
  %r5079 = load ptr, ptr %b_hint
  %r5080 = call ptr @f_collection(ptr %r5078, ptr %r5079)
  %r5082 = load ptr, ptr @br_error
  %r5083 = icmp ne ptr %r5082, null
  br i1 %r5083, label %error, label %ok5081
ok5081:
  store ptr %r5080, ptr %b_node
  br label %done5066
no5066:
  br label %done5066
done5066:
  %r5085 = load ptr, ptr %b_token
  %r5087 = call ptr @rt(i32 73, ptr @s5086, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5088 = call ptr @rt(i32 8, ptr %r5085, ptr %r5087, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5088, ptr %b_short_5089
  %r5090 = call i1 @truth(ptr %r5088)
  br i1 %r5090, label %end5089, label %rhs5089
rhs5089:
  %r5091 = load ptr, ptr %b_token
  %r5092 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5093 = call ptr @rt(i32 8, ptr %r5091, ptr %r5092, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5093, ptr %b_short_5089
  br label %end5089
end5089:
  %r5094 = load ptr, ptr %b_short_5089
  %r5095 = call i1 @truth(ptr %r5094)
  br i1 %r5095, label %yes5084, label %no5084
yes5084:
  %r5096 = load ptr, ptr %b_token
  %r5097 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5098 = call ptr @rt(i32 8, ptr %r5096, ptr %r5097, ptr null, ptr null, ptr null, ptr null)
  %r5099 = call ptr @rt(i32 73, ptr @s2086, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5100 = call ptr @rt(i32 73, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5101 = call ptr @f_choose(ptr %r5098, ptr %r5099, ptr %r5100)
  %r5103 = load ptr, ptr @br_error
  %r5104 = icmp ne ptr %r5103, null
  br i1 %r5104, label %error, label %ok5102
ok5102:
  %r5105 = call ptr @rt(i32 24, ptr %r5101, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5106 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5107 = call ptr @f_expression(ptr %r5105, ptr %r5106)
  %r5109 = load ptr, ptr @br_error
  %r5110 = icmp ne ptr %r5109, null
  br i1 %r5110, label %error, label %ok5108
ok5108:
  store ptr %r5107, ptr %b_arg
  %r5111 = load ptr, ptr %b_node
  %r5112 = load ptr, ptr %b_arg
  %r5113 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5114 = call ptr @rt(i32 31, ptr %r5112, ptr %r5113, ptr null, ptr null, ptr null, ptr null)
  %r5115 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5116 = load ptr, ptr %b_token
  %r5117 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5118 = call ptr @rt(i32 8, ptr %r5116, ptr %r5117, ptr null, ptr null, ptr null, ptr null)
  %r5119 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5121 = call ptr @rt(i32 73, ptr @s5120, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5122 = call ptr @f_choose(ptr %r5118, ptr %r5119, ptr %r5121)
  %r5124 = load ptr, ptr @br_error
  %r5125 = icmp ne ptr %r5124, null
  br i1 %r5125, label %error, label %ok5123
ok5123:
  %r5126 = call ptr @rt(i32 3, ptr %r5115, ptr %r5122, ptr null, ptr null, ptr null, ptr null)
  %r5127 = load ptr, ptr %b_arg
  %r5128 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5129 = call ptr @rt(i32 31, ptr %r5127, ptr %r5128, ptr null, ptr null, ptr null, ptr null)
  %r5130 = call ptr @rt(i32 3, ptr %r5126, ptr %r5129, ptr null, ptr null, ptr null, ptr null)
  %r5131 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5132 = call ptr @rt(i32 3, ptr %r5130, ptr %r5131, ptr null, ptr null, ptr null, ptr null)
  %r5133 = call ptr @f_Value(ptr %r5114, ptr %r5132)
  %r5135 = load ptr, ptr @br_error
  %r5136 = icmp ne ptr %r5135, null
  br i1 %r5136, label %error, label %ok5134
ok5134:
  store ptr %r5133, ptr %b_node
  %r5138 = load ptr, ptr @b_target
  %r5139 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5140 = call ptr @rt(i32 8, ptr %r5138, ptr %r5139, ptr null, ptr null, ptr null, ptr null)
  %r5141 = call i1 @truth(ptr %r5140)
  br i1 %r5141, label %yes5137, label %no5137
yes5137:
  %r5142 = load ptr, ptr %b_node
  %r5143 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5144 = call ptr @rt(i32 31, ptr %r5142, ptr %r5143, ptr null, ptr null, ptr null, ptr null)
  %r5145 = load ptr, ptr %b_token
  %r5146 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5147 = call ptr @rt(i32 8, ptr %r5145, ptr %r5146, ptr null, ptr null, ptr null, ptr null)
  %r5149 = call ptr @rt(i32 73, ptr @s5148, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5150 = call ptr @rt(i32 73, ptr @s5086, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5151 = call ptr @f_choose(ptr %r5147, ptr %r5149, ptr %r5150)
  %r5153 = load ptr, ptr @br_error
  %r5154 = icmp ne ptr %r5153, null
  br i1 %r5154, label %error, label %ok5152
ok5152:
  %r5155 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5156 = load ptr, ptr %b_arg
  %r5157 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5158 = call ptr @rt(i32 31, ptr %r5156, ptr %r5157, ptr null, ptr null, ptr null, ptr null)
  %r5159 = call ptr @rt(i32 55, ptr %r5155, ptr %r5158, ptr %r5158, ptr null, ptr null, ptr null)
  %r5160 = call ptr @f_runtime(ptr %r5151, ptr %r5155)
  %r5162 = load ptr, ptr @br_error
  %r5163 = icmp ne ptr %r5162, null
  br i1 %r5163, label %error, label %ok5161
ok5161:
  %r5164 = call ptr @rt(i32 56, ptr %r5142, ptr %r5143, ptr %r5160, ptr null, ptr null, ptr null)
  br label %done5137
no5137:
  br label %done5137
done5137:
  br label %done5084
no5084:
  br label %done5084
done5084:
  %r5166 = load ptr, ptr %b_token
  %r5167 = load ptr, ptr @b_quote
  %r5168 = call ptr @rt(i32 70, ptr %r5166, ptr %r5167, ptr null, ptr null, ptr null, ptr null)
  %r5169 = call i1 @truth(ptr %r5168)
  br i1 %r5169, label %yes5165, label %no5165
yes5165:
  %r5170 = load ptr, ptr %b_node
  %r5171 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5172 = load ptr, ptr %b_token
  %r5173 = call ptr @f_decode(ptr %r5172)
  %r5175 = load ptr, ptr @br_error
  %r5176 = icmp ne ptr %r5175, null
  br i1 %r5176, label %error, label %ok5174
ok5174:
  %r5177 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5178 = call ptr @f_literal(ptr %r5173, ptr %r5177)
  %r5180 = load ptr, ptr @br_error
  %r5181 = icmp ne ptr %r5180, null
  br i1 %r5181, label %error, label %ok5179
ok5179:
  %r5182 = call ptr @f_Value(ptr %r5171, ptr %r5178)
  %r5184 = load ptr, ptr @br_error
  %r5185 = icmp ne ptr %r5184, null
  br i1 %r5185, label %error, label %ok5183
ok5183:
  store ptr %r5182, ptr %b_node
  br label %done5165
no5165:
  br label %done5165
done5165:
  %r5187 = load ptr, ptr %b_token
  %r5188 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5189 = call ptr @rt(i32 21, ptr %r5187, ptr %r5188, ptr null, ptr null, ptr null, ptr null)
  %r5190 = call ptr @rt(i32 38, ptr %r5189, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5190, ptr %b_short_5191
  %r5192 = call i1 @truth(ptr %r5190)
  br i1 %r5192, label %end5191, label %rhs5191
rhs5191:
  %r5193 = load ptr, ptr %b_token
  %r5194 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5195 = call ptr @rt(i32 70, ptr %r5193, ptr %r5194, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5195, ptr %b_short_5191
  br label %end5191
end5191:
  %r5196 = load ptr, ptr %b_short_5191
  %r5197 = call i1 @truth(ptr %r5196)
  br i1 %r5197, label %yes5186, label %no5186
yes5186:
  %r5198 = load ptr, ptr %b_node
  %r5199 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5200 = load ptr, ptr %b_token
  %r5201 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5202 = call ptr @f_literal(ptr %r5200, ptr %r5201)
  %r5204 = load ptr, ptr @br_error
  %r5205 = icmp ne ptr %r5204, null
  br i1 %r5205, label %error, label %ok5203
ok5203:
  %r5206 = call ptr @f_Value(ptr %r5199, ptr %r5202)
  %r5208 = load ptr, ptr @br_error
  %r5209 = icmp ne ptr %r5208, null
  br i1 %r5209, label %error, label %ok5207
ok5207:
  store ptr %r5206, ptr %b_node
  br label %done5186
no5186:
  br label %done5186
done5186:
  %r5211 = load ptr, ptr %b_token
  %r5212 = call ptr @rt(i32 73, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5213 = call ptr @rt(i32 8, ptr %r5211, ptr %r5212, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5213, ptr %b_short_5214
  %r5215 = call i1 @truth(ptr %r5213)
  br i1 %r5215, label %end5214, label %rhs5214
rhs5214:
  %r5216 = load ptr, ptr %b_token
  %r5217 = call ptr @rt(i32 73, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5218 = call ptr @rt(i32 8, ptr %r5216, ptr %r5217, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5218, ptr %b_short_5214
  br label %end5214
end5214:
  %r5219 = load ptr, ptr %b_short_5214
  %r5220 = call i1 @truth(ptr %r5219)
  br i1 %r5220, label %yes5210, label %no5210
yes5210:
  %r5221 = load ptr, ptr %b_node
  %r5222 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5223 = load ptr, ptr %b_token
  %r5224 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5225 = call ptr @f_literal(ptr %r5223, ptr %r5224)
  %r5227 = load ptr, ptr @br_error
  %r5228 = icmp ne ptr %r5227, null
  br i1 %r5228, label %error, label %ok5226
ok5226:
  %r5229 = call ptr @f_Value(ptr %r5222, ptr %r5225)
  %r5231 = load ptr, ptr @br_error
  %r5232 = icmp ne ptr %r5231, null
  br i1 %r5232, label %error, label %ok5230
ok5230:
  store ptr %r5229, ptr %b_node
  br label %done5210
no5210:
  br label %done5210
done5210:
  %r5234 = load ptr, ptr %b_token
  %r5236 = call ptr @rt(i32 73, ptr @s5235, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5237 = call ptr @rt(i32 8, ptr %r5234, ptr %r5236, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5237, ptr %b_short_5238
  %r5239 = call i1 @truth(ptr %r5237)
  br i1 %r5239, label %rhs5238, label %end5238
rhs5238:
  %r5240 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5241 = call ptr @f_eat(ptr %r5240)
  %r5243 = load ptr, ptr @br_error
  %r5244 = icmp ne ptr %r5243, null
  br i1 %r5244, label %error, label %ok5242
ok5242:
  store ptr %r5241, ptr %b_short_5238
  br label %end5238
end5238:
  %r5245 = load ptr, ptr %b_short_5238
  %r5246 = call i1 @truth(ptr %r5245)
  br i1 %r5246, label %yes5233, label %no5233
yes5233:
  %r5247 = call ptr @f_take()
  %r5249 = load ptr, ptr @br_error
  %r5250 = icmp ne ptr %r5249, null
  br i1 %r5250, label %error, label %ok5248
ok5248:
  store ptr %r5247, ptr %b_resource
  %r5251 = load ptr, ptr %b_resource
  %r5252 = load ptr, ptr @b_quote
  %r5253 = call ptr @rt(i32 70, ptr %r5251, ptr %r5252, ptr null, ptr null, ptr null, ptr null)
  %r5255 = call ptr @rt(i32 73, ptr @s5254, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5256 = call ptr @f_check(ptr %r5253, ptr %r5255)
  %r5258 = load ptr, ptr @br_error
  %r5259 = icmp ne ptr %r5258, null
  br i1 %r5259, label %error, label %ok5257
ok5257:
  %r5260 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5261 = call ptr @f_need(ptr %r5260)
  %r5263 = load ptr, ptr @br_error
  %r5264 = icmp ne ptr %r5263, null
  br i1 %r5264, label %error, label %ok5262
ok5262:
  %r5265 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5265, ptr %b_content
  %r5267 = load ptr, ptr @b_mode
  %r5268 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5269 = call ptr @rt(i32 0, ptr %r5267, ptr %r5268, ptr null, ptr null, ptr null, ptr null)
  %r5270 = call i1 @truth(ptr %r5269)
  br i1 %r5270, label %yes5266, label %no5266
yes5266:
  %r5271 = load ptr, ptr %b_content
  %r5272 = load ptr, ptr @b_lines
  %r5273 = load ptr, ptr @b_current
  %r5274 = call ptr @rt(i32 31, ptr %r5272, ptr %r5273, ptr null, ptr null, ptr null, ptr null)
  %r5275 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5276 = call ptr @rt(i32 31, ptr %r5274, ptr %r5275, ptr null, ptr null, ptr null, ptr null)
  %r5277 = call ptr @f_directory(ptr %r5276)
  %r5279 = load ptr, ptr @br_error
  %r5280 = icmp ne ptr %r5279, null
  br i1 %r5280, label %error, label %ok5278
ok5278:
  %r5281 = load ptr, ptr %b_resource
  %r5282 = call ptr @f_decode(ptr %r5281)
  %r5284 = load ptr, ptr @br_error
  %r5285 = icmp ne ptr %r5284, null
  br i1 %r5285, label %error, label %ok5283
ok5283:
  %r5286 = call ptr @rt(i32 3, ptr %r5277, ptr %r5282, ptr null, ptr null, ptr null, ptr null)
  %r5287 = call ptr @rt(i32 58, ptr %r5286, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5289 = load ptr, ptr @br_error
  %r5290 = icmp ne ptr %r5289, null
  br i1 %r5290, label %error, label %ok5288
ok5288:
  store ptr %r5287, ptr %b_content
  br label %done5266
no5266:
  br label %done5266
done5266:
  %r5291 = load ptr, ptr %b_node
  %r5292 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5293 = load ptr, ptr %b_content
  %r5294 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5295 = call ptr @f_literal(ptr %r5293, ptr %r5294)
  %r5297 = load ptr, ptr @br_error
  %r5298 = icmp ne ptr %r5297, null
  br i1 %r5298, label %error, label %ok5296
ok5296:
  %r5299 = call ptr @f_Value(ptr %r5292, ptr %r5295)
  %r5301 = load ptr, ptr @br_error
  %r5302 = icmp ne ptr %r5301, null
  br i1 %r5302, label %error, label %ok5300
ok5300:
  store ptr %r5299, ptr %b_node
  br label %done5233
no5233:
  br label %done5233
done5233:
  %r5304 = load ptr, ptr %b_token
  %r5305 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5306 = call ptr @rt(i32 8, ptr %r5304, ptr %r5305, ptr null, ptr null, ptr null, ptr null)
  %r5307 = call i1 @truth(ptr %r5306)
  br i1 %r5307, label %yes5303, label %no5303
yes5303:
  %r5308 = load ptr, ptr %b_node
  %r5309 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5310 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5311 = call ptr @f_Value(ptr %r5309, ptr %r5310)
  %r5313 = load ptr, ptr @br_error
  %r5314 = icmp ne ptr %r5313, null
  br i1 %r5314, label %error, label %ok5312
ok5312:
  store ptr %r5311, ptr %b_node
  br label %done5303
no5303:
  br label %done5303
done5303:
  %r5316 = load ptr, ptr %b_node
  %r5317 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5318 = call ptr @rt(i32 31, ptr %r5316, ptr %r5317, ptr null, ptr null, ptr null, ptr null)
  %r5319 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5320 = call ptr @rt(i32 8, ptr %r5318, ptr %r5319, ptr null, ptr null, ptr null, ptr null)
  %r5321 = call i1 @truth(ptr %r5320)
  br i1 %r5321, label %yes5315, label %no5315
yes5315:
  %r5323 = load ptr, ptr @b_enums
  %r5324 = load ptr, ptr %b_token
  %r5325 = call ptr @rt(i32 35, ptr %r5323, ptr %r5324, ptr null, ptr null, ptr null, ptr null)
  %r5326 = call i1 @truth(ptr %r5325)
  br i1 %r5326, label %yes5322, label %no5322
yes5322:
  %r5327 = load ptr, ptr %b_node
  %r5328 = load ptr, ptr %b_token
  %r5329 = call ptr @f_variant_node(ptr %r5328)
  %r5331 = load ptr, ptr @br_error
  %r5332 = icmp ne ptr %r5331, null
  br i1 %r5332, label %error, label %ok5330
ok5330:
  store ptr %r5329, ptr %b_node
  br label %done5322
no5322:
  %r5334 = call ptr @f_peek()
  %r5336 = load ptr, ptr @br_error
  %r5337 = icmp ne ptr %r5336, null
  br i1 %r5337, label %error, label %ok5335
ok5335:
  %r5338 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5339 = call ptr @rt(i32 8, ptr %r5334, ptr %r5338, ptr null, ptr null, ptr null, ptr null)
  %r5340 = call i1 @truth(ptr %r5339)
  br i1 %r5340, label %yes5333, label %no5333
yes5333:
  %r5341 = load ptr, ptr %b_node
  %r5342 = load ptr, ptr %b_token
  %r5343 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5344 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5345 = call ptr @f_Value(ptr %r5343, ptr %r5344)
  %r5347 = load ptr, ptr @br_error
  %r5348 = icmp ne ptr %r5347, null
  br i1 %r5348, label %error, label %ok5346
ok5346:
  %r5349 = call ptr @f_call_node(ptr %r5342, ptr %r5345)
  %r5351 = load ptr, ptr @br_error
  %r5352 = icmp ne ptr %r5351, null
  br i1 %r5352, label %error, label %ok5350
ok5350:
  store ptr %r5349, ptr %b_node
  br label %done5333
no5333:
  %r5354 = load ptr, ptr @b_locals
  %r5355 = load ptr, ptr %b_token
  %r5356 = call ptr @rt(i32 35, ptr %r5354, ptr %r5355, ptr null, ptr null, ptr null, ptr null)
  %r5357 = call ptr @rt(i32 50, ptr %r5356, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5357, ptr %b_short_5358
  %r5359 = call i1 @truth(ptr %r5357)
  br i1 %r5359, label %rhs5358, label %end5358
rhs5358:
  %r5360 = load ptr, ptr @b_globals
  %r5361 = load ptr, ptr %b_token
  %r5362 = call ptr @rt(i32 35, ptr %r5360, ptr %r5361, ptr null, ptr null, ptr null, ptr null)
  %r5363 = call ptr @rt(i32 50, ptr %r5362, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5363, ptr %b_short_5358
  br label %end5358
end5358:
  %r5364 = load ptr, ptr %b_short_5358
  store ptr %r5364, ptr %b_short_5365
  %r5366 = call i1 @truth(ptr %r5364)
  br i1 %r5366, label %rhs5365, label %end5365
rhs5365:
  %r5367 = load ptr, ptr @b_fields
  %r5368 = load ptr, ptr @b_owner
  %r5369 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5370 = call ptr @rt(i32 3, ptr %r5368, ptr %r5369, ptr null, ptr null, ptr null, ptr null)
  %r5371 = load ptr, ptr %b_token
  %r5372 = call ptr @rt(i32 3, ptr %r5370, ptr %r5371, ptr null, ptr null, ptr null, ptr null)
  %r5373 = call ptr @rt(i32 35, ptr %r5367, ptr %r5372, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5373, ptr %b_short_5365
  br label %end5365
end5365:
  %r5374 = load ptr, ptr %b_short_5365
  %r5375 = call i1 @truth(ptr %r5374)
  br i1 %r5375, label %yes5353, label %no5353
yes5353:
  %r5376 = load ptr, ptr %b_node
  %r5378 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5379 = call ptr @f_lookup(ptr %r5378)
  %r5381 = load ptr, ptr @br_error
  %r5382 = icmp ne ptr %r5381, null
  br i1 %r5382, label %error, label %ok5380
ok5380:
  %r5383 = load ptr, ptr %b_token
  %r5384 = call ptr @f_property(ptr %r5379, ptr %r5383)
  %r5386 = load ptr, ptr @br_error
  %r5387 = icmp ne ptr %r5386, null
  br i1 %r5387, label %error, label %ok5385
ok5385:
  store ptr %r5384, ptr %b_node
  br label %done5353
no5353:
  %r5388 = load ptr, ptr %b_node
  %r5389 = load ptr, ptr %b_token
  %r5391 = call ptr @rt(i32 73, ptr @s5390, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5392 = call ptr @rt(i32 8, ptr %r5389, ptr %r5391, ptr null, ptr null, ptr null, ptr null)
  %r5393 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5394 = load ptr, ptr %b_token
  %r5395 = call ptr @f_choose(ptr %r5392, ptr %r5393, ptr %r5394)
  %r5397 = load ptr, ptr @br_error
  %r5398 = icmp ne ptr %r5397, null
  br i1 %r5398, label %error, label %ok5396
ok5396:
  %r5399 = call ptr @f_lookup(ptr %r5395)
  %r5401 = load ptr, ptr @br_error
  %r5402 = icmp ne ptr %r5401, null
  br i1 %r5402, label %error, label %ok5400
ok5400:
  store ptr %r5399, ptr %b_node
  br label %done5353
done5353:
  br label %done5333
done5333:
  br label %done5322
done5322:
  br label %done5315
no5315:
  br label %done5315
done5315:
  br label %test5403
test5403:
  %r5404 = call ptr @f_peek()
  %r5406 = load ptr, ptr @br_error
  %r5407 = icmp ne ptr %r5406, null
  br i1 %r5407, label %error, label %ok5405
ok5405:
  %r5408 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5409 = call ptr @rt(i32 8, ptr %r5404, ptr %r5408, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5409, ptr %b_short_5410
  %r5411 = call i1 @truth(ptr %r5409)
  br i1 %r5411, label %end5410, label %rhs5410
rhs5410:
  %r5412 = call ptr @f_peek()
  %r5414 = load ptr, ptr @br_error
  %r5415 = icmp ne ptr %r5414, null
  br i1 %r5415, label %error, label %ok5413
ok5413:
  %r5416 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5417 = call ptr @rt(i32 8, ptr %r5412, ptr %r5416, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5417, ptr %b_short_5410
  br label %end5410
end5410:
  %r5418 = load ptr, ptr %b_short_5410
  %r5419 = call i1 @truth(ptr %r5418)
  br i1 %r5419, label %loop5403, label %exit5403
loop5403:
  %r5421 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5422 = call ptr @f_eat(ptr %r5421)
  %r5424 = load ptr, ptr @br_error
  %r5425 = icmp ne ptr %r5424, null
  br i1 %r5425, label %error, label %ok5423
ok5423:
  %r5426 = call i1 @truth(ptr %r5422)
  br i1 %r5426, label %yes5420, label %no5420
yes5420:
  %r5427 = call ptr @f_ident()
  %r5429 = load ptr, ptr @br_error
  %r5430 = icmp ne ptr %r5429, null
  br i1 %r5430, label %error, label %ok5428
ok5428:
  store ptr %r5427, ptr %b_name
  %r5432 = call ptr @f_peek()
  %r5434 = load ptr, ptr @br_error
  %r5435 = icmp ne ptr %r5434, null
  br i1 %r5435, label %error, label %ok5433
ok5433:
  %r5436 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5437 = call ptr @rt(i32 8, ptr %r5432, ptr %r5436, ptr null, ptr null, ptr null, ptr null)
  %r5438 = call i1 @truth(ptr %r5437)
  br i1 %r5438, label %yes5431, label %no5431
yes5431:
  %r5439 = load ptr, ptr %b_node
  %r5440 = load ptr, ptr %b_name
  %r5441 = load ptr, ptr %b_node
  %r5442 = call ptr @f_call_node(ptr %r5440, ptr %r5441)
  %r5444 = load ptr, ptr @br_error
  %r5445 = icmp ne ptr %r5444, null
  br i1 %r5445, label %error, label %ok5443
ok5443:
  store ptr %r5442, ptr %b_node
  br label %done5431
no5431:
  %r5446 = load ptr, ptr %b_node
  %r5447 = load ptr, ptr %b_node
  %r5448 = load ptr, ptr %b_name
  %r5449 = call ptr @f_property(ptr %r5447, ptr %r5448)
  %r5451 = load ptr, ptr @br_error
  %r5452 = icmp ne ptr %r5451, null
  br i1 %r5452, label %error, label %ok5450
ok5450:
  store ptr %r5449, ptr %b_node
  br label %done5431
done5431:
  br label %done5420
no5420:
  %r5453 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5454 = call ptr @f_need(ptr %r5453)
  %r5456 = load ptr, ptr @br_error
  %r5457 = icmp ne ptr %r5456, null
  br i1 %r5457, label %error, label %ok5455
ok5455:
  %r5458 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5459 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5460 = call ptr @f_expression(ptr %r5458, ptr %r5459)
  %r5462 = load ptr, ptr @br_error
  %r5463 = icmp ne ptr %r5462, null
  br i1 %r5463, label %error, label %ok5461
ok5461:
  store ptr %r5460, ptr %b_idx
  %r5464 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5465 = call ptr @f_need(ptr %r5464)
  %r5467 = load ptr, ptr @br_error
  %r5468 = icmp ne ptr %r5467, null
  br i1 %r5468, label %error, label %ok5466
ok5466:
  %r5469 = load ptr, ptr %b_node
  %r5470 = load ptr, ptr %b_node
  %r5471 = load ptr, ptr %b_idx
  %r5472 = call ptr @f_index_at(ptr %r5470, ptr %r5471)
  %r5474 = load ptr, ptr @br_error
  %r5475 = icmp ne ptr %r5474, null
  br i1 %r5475, label %error, label %ok5473
ok5473:
  store ptr %r5472, ptr %b_node
  br label %done5420
done5420:
  br label %test5403
exit5403:
  %r5476 = load ptr, ptr %b_node
  ret ptr %r5476
after5477:
  ret ptr null
error:
  ret ptr null
}
@s5523 = private unnamed_addr constant [7 x i8] c"short_\00"
@s5545 = private unnamed_addr constant [4 x i8] c"rhs\00"
@s5547 = private unnamed_addr constant [4 x i8] c"end\00"
define ptr @f_expression(ptr %p0, ptr %p1) {
  %b_minimum = alloca ptr
  %b_hint = alloca ptr
  %b_node = alloca ptr
  %b_op = alloca ptr
  %b_short_5506 = alloca ptr
  %b_short_5511 = alloca ptr
  %b_id = alloca ptr
  %b_slot = alloca ptr
  %b_rhs = alloca ptr
  %b_right = alloca ptr
  store ptr %p0, ptr %b_minimum
  store ptr %p1, ptr %b_hint
  %r5478 = load ptr, ptr %b_hint
  %r5479 = call ptr @f_primary(ptr %r5478)
  %r5481 = load ptr, ptr @br_error
  %r5482 = icmp ne ptr %r5481, null
  br i1 %r5482, label %error, label %ok5480
ok5480:
  store ptr %r5479, ptr %b_node
  br label %test5483
test5483:
  %r5484 = call ptr @f_peek()
  %r5486 = load ptr, ptr @br_error
  %r5487 = icmp ne ptr %r5486, null
  br i1 %r5487, label %error, label %ok5485
ok5485:
  %r5488 = call ptr @f_priority(ptr %r5484)
  %r5490 = load ptr, ptr @br_error
  %r5491 = icmp ne ptr %r5490, null
  br i1 %r5491, label %error, label %ok5489
ok5489:
  %r5492 = load ptr, ptr %b_minimum
  %r5493 = call double @br_float(ptr %r5488)
  %r5494 = call double @br_float(ptr %r5492)
  %r5495 = fcmp oge double %r5493, %r5494
  %r5496 = call ptr @br_bool(i1 %r5495)
  %r5497 = call i1 @truth(ptr %r5496)
  br i1 %r5497, label %loop5483, label %exit5483
loop5483:
  %r5498 = call ptr @f_take()
  %r5500 = load ptr, ptr @br_error
  %r5501 = icmp ne ptr %r5500, null
  br i1 %r5501, label %error, label %ok5499
ok5499:
  store ptr %r5498, ptr %b_op
  %r5503 = load ptr, ptr @b_target
  %r5504 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5505 = call ptr @rt(i32 8, ptr %r5503, ptr %r5504, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5505, ptr %b_short_5506
  %r5507 = call i1 @truth(ptr %r5505)
  br i1 %r5507, label %rhs5506, label %end5506
rhs5506:
  %r5508 = load ptr, ptr %b_op
  %r5509 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5510 = call ptr @rt(i32 8, ptr %r5508, ptr %r5509, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5510, ptr %b_short_5511
  %r5512 = call i1 @truth(ptr %r5510)
  br i1 %r5512, label %end5511, label %rhs5511
rhs5511:
  %r5513 = load ptr, ptr %b_op
  %r5514 = call ptr @rt(i32 73, ptr @s2851, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5515 = call ptr @rt(i32 8, ptr %r5513, ptr %r5514, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5515, ptr %b_short_5511
  br label %end5511
end5511:
  %r5516 = load ptr, ptr %b_short_5511
  store ptr %r5516, ptr %b_short_5506
  br label %end5506
end5506:
  %r5517 = load ptr, ptr %b_short_5506
  %r5518 = call i1 @truth(ptr %r5517)
  br i1 %r5518, label %yes5502, label %no5502
yes5502:
  %r5519 = call ptr @f_unique()
  %r5521 = load ptr, ptr @br_error
  %r5522 = icmp ne ptr %r5521, null
  br i1 %r5522, label %error, label %ok5520
ok5520:
  store ptr %r5519, ptr %b_id
  %r5524 = call ptr @rt(i32 73, ptr @s5523, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5525 = load ptr, ptr %b_id
  %r5526 = call ptr @rt(i32 3, ptr %r5524, ptr %r5525, ptr null, ptr null, ptr null, ptr null)
  %r5527 = call ptr @f_local_slot(ptr %r5526)
  %r5529 = load ptr, ptr @br_error
  %r5530 = icmp ne ptr %r5529, null
  br i1 %r5530, label %error, label %ok5528
ok5528:
  store ptr %r5527, ptr %b_slot
  %r5531 = load ptr, ptr %b_slot
  %r5532 = load ptr, ptr %b_node
  %r5533 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5534 = call ptr @rt(i32 31, ptr %r5532, ptr %r5533, ptr null, ptr null, ptr null, ptr null)
  %r5535 = call ptr @f_store(ptr %r5531, ptr %r5534)
  %r5537 = load ptr, ptr @br_error
  %r5538 = icmp ne ptr %r5537, null
  br i1 %r5538, label %error, label %ok5536
ok5536:
  %r5539 = load ptr, ptr %b_node
  %r5540 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5541 = call ptr @rt(i32 31, ptr %r5539, ptr %r5540, ptr null, ptr null, ptr null, ptr null)
  %r5542 = load ptr, ptr %b_op
  %r5543 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5544 = call ptr @rt(i32 8, ptr %r5542, ptr %r5543, ptr null, ptr null, ptr null, ptr null)
  %r5546 = call ptr @rt(i32 73, ptr @s5545, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5548 = call ptr @rt(i32 73, ptr @s5547, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5549 = call ptr @f_choose(ptr %r5544, ptr %r5546, ptr %r5548)
  %r5551 = load ptr, ptr @br_error
  %r5552 = icmp ne ptr %r5551, null
  br i1 %r5552, label %error, label %ok5550
ok5550:
  %r5553 = load ptr, ptr %b_id
  %r5554 = call ptr @rt(i32 3, ptr %r5549, ptr %r5553, ptr null, ptr null, ptr null, ptr null)
  %r5555 = load ptr, ptr %b_op
  %r5556 = call ptr @rt(i32 73, ptr @s2859, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5557 = call ptr @rt(i32 8, ptr %r5555, ptr %r5556, ptr null, ptr null, ptr null, ptr null)
  %r5558 = call ptr @rt(i32 73, ptr @s5547, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5559 = call ptr @rt(i32 73, ptr @s5545, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5560 = call ptr @f_choose(ptr %r5557, ptr %r5558, ptr %r5559)
  %r5562 = load ptr, ptr @br_error
  %r5563 = icmp ne ptr %r5562, null
  br i1 %r5563, label %error, label %ok5561
ok5561:
  %r5564 = load ptr, ptr %b_id
  %r5565 = call ptr @rt(i32 3, ptr %r5560, ptr %r5564, ptr null, ptr null, ptr null, ptr null)
  %r5566 = call ptr @f_branch(ptr %r5541, ptr %r5554, ptr %r5565)
  %r5568 = load ptr, ptr @br_error
  %r5569 = icmp ne ptr %r5568, null
  br i1 %r5569, label %error, label %ok5567
ok5567:
  %r5570 = call ptr @rt(i32 73, ptr @s5545, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5571 = load ptr, ptr %b_id
  %r5572 = call ptr @rt(i32 3, ptr %r5570, ptr %r5571, ptr null, ptr null, ptr null, ptr null)
  %r5573 = call ptr @f_mark_block(ptr %r5572)
  %r5575 = load ptr, ptr @br_error
  %r5576 = icmp ne ptr %r5575, null
  br i1 %r5576, label %error, label %ok5574
ok5574:
  %r5577 = load ptr, ptr %b_op
  %r5578 = call ptr @f_priority(ptr %r5577)
  %r5580 = load ptr, ptr @br_error
  %r5581 = icmp ne ptr %r5580, null
  br i1 %r5581, label %error, label %ok5579
ok5579:
  %r5582 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5583 = call double @br_float(ptr %r5578)
  %r5584 = call double @br_float(ptr %r5582)
  %r5585 = fadd double %r5583, %r5584
  %r5586 = call ptr @br_num(double %r5585)
  %r5587 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5588 = call ptr @f_expression(ptr %r5586, ptr %r5587)
  %r5590 = load ptr, ptr @br_error
  %r5591 = icmp ne ptr %r5590, null
  br i1 %r5591, label %error, label %ok5589
ok5589:
  store ptr %r5588, ptr %b_rhs
  %r5592 = load ptr, ptr %b_slot
  %r5593 = load ptr, ptr %b_rhs
  %r5594 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5595 = call ptr @rt(i32 31, ptr %r5593, ptr %r5594, ptr null, ptr null, ptr null, ptr null)
  %r5596 = call ptr @f_store(ptr %r5592, ptr %r5595)
  %r5598 = load ptr, ptr @br_error
  %r5599 = icmp ne ptr %r5598, null
  br i1 %r5599, label %error, label %ok5597
ok5597:
  %r5600 = call ptr @rt(i32 73, ptr @s5547, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5601 = load ptr, ptr %b_id
  %r5602 = call ptr @rt(i32 3, ptr %r5600, ptr %r5601, ptr null, ptr null, ptr null, ptr null)
  %r5603 = call ptr @f_jump(ptr %r5602)
  %r5605 = load ptr, ptr @br_error
  %r5606 = icmp ne ptr %r5605, null
  br i1 %r5606, label %error, label %ok5604
ok5604:
  %r5607 = call ptr @rt(i32 73, ptr @s5547, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5608 = load ptr, ptr %b_id
  %r5609 = call ptr @rt(i32 3, ptr %r5607, ptr %r5608, ptr null, ptr null, ptr null, ptr null)
  %r5610 = call ptr @f_mark_block(ptr %r5609)
  %r5612 = load ptr, ptr @br_error
  %r5613 = icmp ne ptr %r5612, null
  br i1 %r5613, label %error, label %ok5611
ok5611:
  %r5614 = load ptr, ptr %b_node
  %r5615 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5616 = load ptr, ptr %b_slot
  %r5617 = call ptr @f_load(ptr %r5616)
  %r5619 = load ptr, ptr @br_error
  %r5620 = icmp ne ptr %r5619, null
  br i1 %r5620, label %error, label %ok5618
ok5618:
  %r5621 = call ptr @f_Value(ptr %r5615, ptr %r5617)
  %r5623 = load ptr, ptr @br_error
  %r5624 = icmp ne ptr %r5623, null
  br i1 %r5624, label %error, label %ok5622
ok5622:
  store ptr %r5621, ptr %b_node
  br label %done5502
no5502:
  %r5625 = load ptr, ptr %b_op
  %r5626 = call ptr @f_priority(ptr %r5625)
  %r5628 = load ptr, ptr @br_error
  %r5629 = icmp ne ptr %r5628, null
  br i1 %r5629, label %error, label %ok5627
ok5627:
  %r5630 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5631 = call double @br_float(ptr %r5626)
  %r5632 = call double @br_float(ptr %r5630)
  %r5633 = fadd double %r5631, %r5632
  %r5634 = call ptr @br_num(double %r5633)
  %r5635 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5636 = call ptr @f_expression(ptr %r5634, ptr %r5635)
  %r5638 = load ptr, ptr @br_error
  %r5639 = icmp ne ptr %r5638, null
  br i1 %r5639, label %error, label %ok5637
ok5637:
  store ptr %r5636, ptr %b_right
  %r5640 = load ptr, ptr %b_node
  %r5641 = load ptr, ptr %b_node
  %r5642 = load ptr, ptr %b_op
  %r5643 = load ptr, ptr %b_right
  %r5644 = call ptr @f_binary(ptr %r5641, ptr %r5642, ptr %r5643)
  %r5646 = load ptr, ptr @br_error
  %r5647 = icmp ne ptr %r5646, null
  br i1 %r5647, label %error, label %ok5645
ok5645:
  store ptr %r5644, ptr %b_node
  br label %done5502
done5502:
  br label %test5483
exit5483:
  %r5648 = load ptr, ptr %b_node
  ret ptr %r5648
after5649:
  ret ptr null
error:
  ret ptr null
}
@s5693 = private unnamed_addr constant [6 x i8] c".set(\00"
@s5717 = private unnamed_addr constant [19 x i8] c"invalid assignment\00"
define ptr @f_assign_node(ptr %p0, ptr %p1) {
  %b_dest = alloca ptr
  %b_value = alloca ptr
  %b_unused = alloca ptr
  store ptr %p0, ptr %b_dest
  store ptr %p1, ptr %b_value
  %r5650 = load ptr, ptr %b_dest
  %r5651 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5652 = call ptr @rt(i32 31, ptr %r5650, ptr %r5651, ptr null, ptr null, ptr null, ptr null)
  %r5653 = load ptr, ptr %b_value
  %r5654 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5655 = call ptr @rt(i32 31, ptr %r5653, ptr %r5654, ptr null, ptr null, ptr null, ptr null)
  %r5656 = call ptr @f_verify(ptr %r5652, ptr %r5655)
  %r5658 = load ptr, ptr @br_error
  %r5659 = icmp ne ptr %r5658, null
  br i1 %r5659, label %error, label %ok5657
ok5657:
  %r5661 = load ptr, ptr %b_dest
  %r5662 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5663 = call ptr @rt(i32 31, ptr %r5661, ptr %r5662, ptr null, ptr null, ptr null, ptr null)
  %r5664 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5665 = call ptr @rt(i32 0, ptr %r5663, ptr %r5664, ptr null, ptr null, ptr null, ptr null)
  %r5666 = call i1 @truth(ptr %r5665)
  br i1 %r5666, label %yes5660, label %no5660
yes5660:
  %r5668 = load ptr, ptr @b_target
  %r5669 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5670 = call ptr @rt(i32 8, ptr %r5668, ptr %r5669, ptr null, ptr null, ptr null, ptr null)
  %r5671 = call i1 @truth(ptr %r5670)
  br i1 %r5671, label %yes5667, label %no5667
yes5667:
  %r5672 = call ptr @rt(i32 73, ptr @s3616, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5673 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5674 = load ptr, ptr %b_dest
  %r5675 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5676 = call ptr @rt(i32 31, ptr %r5674, ptr %r5675, ptr null, ptr null, ptr null, ptr null)
  %r5677 = call ptr @rt(i32 55, ptr %r5673, ptr %r5676, ptr %r5676, ptr null, ptr null, ptr null)
  %r5678 = load ptr, ptr %b_dest
  %r5679 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5680 = call ptr @rt(i32 31, ptr %r5678, ptr %r5679, ptr null, ptr null, ptr null, ptr null)
  %r5681 = call ptr @rt(i32 55, ptr %r5673, ptr %r5680, ptr %r5680, ptr null, ptr null, ptr null)
  %r5682 = load ptr, ptr %b_value
  %r5683 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5684 = call ptr @rt(i32 31, ptr %r5682, ptr %r5683, ptr null, ptr null, ptr null, ptr null)
  %r5685 = call ptr @rt(i32 55, ptr %r5673, ptr %r5684, ptr %r5684, ptr null, ptr null, ptr null)
  %r5686 = call ptr @f_runtime(ptr %r5672, ptr %r5673)
  %r5688 = load ptr, ptr @br_error
  %r5689 = icmp ne ptr %r5688, null
  br i1 %r5689, label %error, label %ok5687
ok5687:
  store ptr %r5686, ptr %b_unused
  br label %done5667
no5667:
  %r5690 = load ptr, ptr %b_dest
  %r5691 = call ptr @rt(i32 73, ptr @s998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5692 = call ptr @rt(i32 31, ptr %r5690, ptr %r5691, ptr null, ptr null, ptr null, ptr null)
  %r5694 = call ptr @rt(i32 73, ptr @s5693, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5695 = call ptr @rt(i32 3, ptr %r5692, ptr %r5694, ptr null, ptr null, ptr null, ptr null)
  %r5696 = load ptr, ptr %b_dest
  %r5697 = call ptr @rt(i32 73, ptr @s1003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5698 = call ptr @rt(i32 31, ptr %r5696, ptr %r5697, ptr null, ptr null, ptr null, ptr null)
  %r5699 = call ptr @rt(i32 3, ptr %r5695, ptr %r5698, ptr null, ptr null, ptr null, ptr null)
  %r5700 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5701 = call ptr @rt(i32 3, ptr %r5699, ptr %r5700, ptr null, ptr null, ptr null, ptr null)
  %r5702 = load ptr, ptr %b_value
  %r5703 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5704 = call ptr @rt(i32 31, ptr %r5702, ptr %r5703, ptr null, ptr null, ptr null, ptr null)
  %r5705 = call ptr @rt(i32 3, ptr %r5701, ptr %r5704, ptr null, ptr null, ptr null, ptr null)
  %r5706 = call ptr @rt(i32 73, ptr @s2814, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5707 = call ptr @rt(i32 3, ptr %r5705, ptr %r5706, ptr null, ptr null, ptr null, ptr null)
  %r5708 = call ptr @f_emit(ptr %r5707)
  %r5710 = load ptr, ptr @br_error
  %r5711 = icmp ne ptr %r5710, null
  br i1 %r5711, label %error, label %ok5709
ok5709:
  br label %done5667
done5667:
  br label %done5660
no5660:
  %r5712 = load ptr, ptr %b_dest
  %r5713 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5714 = call ptr @rt(i32 31, ptr %r5712, ptr %r5713, ptr null, ptr null, ptr null, ptr null)
  %r5715 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5716 = call ptr @rt(i32 0, ptr %r5714, ptr %r5715, ptr null, ptr null, ptr null, ptr null)
  %r5718 = call ptr @rt(i32 73, ptr @s5717, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5719 = call ptr @f_check(ptr %r5716, ptr %r5718)
  %r5721 = load ptr, ptr @br_error
  %r5722 = icmp ne ptr %r5721, null
  br i1 %r5722, label %error, label %ok5720
ok5720:
  %r5723 = load ptr, ptr %b_dest
  %r5724 = call ptr @rt(i32 73, ptr @s993, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5725 = call ptr @rt(i32 31, ptr %r5723, ptr %r5724, ptr null, ptr null, ptr null, ptr null)
  %r5726 = load ptr, ptr %b_value
  %r5727 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5728 = call ptr @rt(i32 31, ptr %r5726, ptr %r5727, ptr null, ptr null, ptr null, ptr null)
  %r5729 = call ptr @f_store(ptr %r5725, ptr %r5728)
  %r5731 = load ptr, ptr @br_error
  %r5732 = icmp ne ptr %r5731, null
  br i1 %r5732, label %error, label %ok5730
ok5730:
  br label %done5660
done5660:
  ret ptr null
error:
  ret ptr null
}
@s5779 = private unnamed_addr constant [15 x i8] c"expected value\00"
define ptr @f_binding(ptr %p0) {
  %b_top = alloca ptr
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %b_value = alloca ptr
  %b_short_5773 = alloca ptr
  store ptr %p0, ptr %b_top
  %r5733 = call ptr @f_ident()
  %r5735 = load ptr, ptr @br_error
  %r5736 = icmp ne ptr %r5735, null
  br i1 %r5736, label %error, label %ok5734
ok5734:
  store ptr %r5733, ptr %b_name
  %r5737 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5737, ptr %b_ty
  %r5739 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5740 = call ptr @f_eat(ptr %r5739)
  %r5742 = load ptr, ptr @br_error
  %r5743 = icmp ne ptr %r5742, null
  br i1 %r5743, label %error, label %ok5741
ok5741:
  %r5744 = call i1 @truth(ptr %r5740)
  br i1 %r5744, label %yes5738, label %no5738
yes5738:
  %r5745 = load ptr, ptr %b_ty
  %r5746 = call ptr @f_typename()
  %r5748 = load ptr, ptr @br_error
  %r5749 = icmp ne ptr %r5748, null
  br i1 %r5749, label %error, label %ok5747
ok5747:
  store ptr %r5746, ptr %b_ty
  br label %done5738
no5738:
  br label %done5738
done5738:
  %r5750 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5751 = call ptr @f_need(ptr %r5750)
  %r5753 = load ptr, ptr @br_error
  %r5754 = icmp ne ptr %r5753, null
  br i1 %r5754, label %error, label %ok5752
ok5752:
  %r5755 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5756 = load ptr, ptr %b_ty
  %r5757 = call ptr @f_expression(ptr %r5755, ptr %r5756)
  %r5759 = load ptr, ptr @br_error
  %r5760 = icmp ne ptr %r5759, null
  br i1 %r5760, label %error, label %ok5758
ok5758:
  store ptr %r5757, ptr %b_value
  %r5762 = load ptr, ptr %b_ty
  %r5763 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5764 = call ptr @rt(i32 8, ptr %r5762, ptr %r5763, ptr null, ptr null, ptr null, ptr null)
  %r5765 = call i1 @truth(ptr %r5764)
  br i1 %r5765, label %yes5761, label %no5761
yes5761:
  %r5766 = load ptr, ptr %b_ty
  %r5767 = load ptr, ptr %b_value
  %r5768 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5769 = call ptr @rt(i32 31, ptr %r5767, ptr %r5768, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5769, ptr %b_ty
  br label %done5761
no5761:
  br label %done5761
done5761:
  %r5770 = load ptr, ptr %b_ty
  %r5771 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5772 = call ptr @rt(i32 0, ptr %r5770, ptr %r5771, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5772, ptr %b_short_5773
  %r5774 = call i1 @truth(ptr %r5772)
  br i1 %r5774, label %rhs5773, label %end5773
rhs5773:
  %r5775 = load ptr, ptr %b_ty
  %r5776 = call ptr @rt(i32 73, ptr @s56, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5777 = call ptr @rt(i32 0, ptr %r5775, ptr %r5776, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5777, ptr %b_short_5773
  br label %end5773
end5773:
  %r5778 = load ptr, ptr %b_short_5773
  %r5780 = call ptr @rt(i32 73, ptr @s5779, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5781 = call ptr @f_check(ptr %r5778, ptr %r5780)
  %r5783 = load ptr, ptr @br_error
  %r5784 = icmp ne ptr %r5783, null
  br i1 %r5784, label %error, label %ok5782
ok5782:
  %r5785 = load ptr, ptr %b_ty
  %r5786 = load ptr, ptr %b_value
  %r5787 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5788 = call ptr @rt(i32 31, ptr %r5786, ptr %r5787, ptr null, ptr null, ptr null, ptr null)
  %r5789 = call ptr @f_verify(ptr %r5785, ptr %r5788)
  %r5791 = load ptr, ptr @br_error
  %r5792 = icmp ne ptr %r5791, null
  br i1 %r5792, label %error, label %ok5790
ok5790:
  %r5793 = load ptr, ptr %b_name
  %r5794 = load ptr, ptr %b_ty
  %r5795 = load ptr, ptr %b_value
  %r5796 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5797 = call ptr @rt(i32 31, ptr %r5795, ptr %r5796, ptr null, ptr null, ptr null, ptr null)
  %r5798 = load ptr, ptr %b_top
  %r5799 = call ptr @f_declare(ptr %r5793, ptr %r5794, ptr %r5797, ptr %r5798)
  %r5801 = load ptr, ptr @br_error
  %r5802 = icmp ne ptr %r5801, null
  br i1 %r5802, label %error, label %ok5800
ok5800:
  ret ptr null
error:
  ret ptr null
}
@s5810 = private unnamed_addr constant [22 x i8] c"unknown custom event \00"
@s5850 = private unnamed_addr constant [25 x i8] c" expects fewer arguments\00"
@s5917 = private unnamed_addr constant [19 x i8] c" expects arguments\00"
define ptr @f_trigger_event() {
  %b_name = alloca ptr
  %b_params = alloca ptr
  %b_sig = alloca ptr
  %b_ty = alloca ptr
  %b_item = alloca ptr
  %index5924 = alloca i64
  %b_listener = alloca ptr
  %b_code = alloca ptr
  %r5803 = call ptr @f_ident()
  %r5805 = load ptr, ptr @br_error
  %r5806 = icmp ne ptr %r5805, null
  br i1 %r5806, label %error, label %ok5804
ok5804:
  store ptr %r5803, ptr %b_name
  %r5807 = load ptr, ptr @b_events
  %r5808 = load ptr, ptr %b_name
  %r5809 = call ptr @rt(i32 35, ptr %r5807, ptr %r5808, ptr null, ptr null, ptr null, ptr null)
  %r5811 = call ptr @rt(i32 73, ptr @s5810, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5812 = load ptr, ptr %b_name
  %r5813 = call ptr @rt(i32 3, ptr %r5811, ptr %r5812, ptr null, ptr null, ptr null, ptr null)
  %r5814 = call ptr @f_check(ptr %r5809, ptr %r5813)
  %r5816 = load ptr, ptr @br_error
  %r5817 = icmp ne ptr %r5816, null
  br i1 %r5817, label %error, label %ok5815
ok5815:
  %r5818 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5818, ptr %b_params
  %r5819 = load ptr, ptr @b_functions
  %r5820 = call ptr @rt(i32 73, ptr @s1645, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5821 = load ptr, ptr %b_name
  %r5822 = call ptr @rt(i32 3, ptr %r5820, ptr %r5821, ptr null, ptr null, ptr null, ptr null)
  %r5823 = call ptr @rt(i32 31, ptr %r5819, ptr %r5822, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5823, ptr %b_sig
  %r5825 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5826 = call ptr @f_eat(ptr %r5825)
  %r5828 = load ptr, ptr @br_error
  %r5829 = icmp ne ptr %r5828, null
  br i1 %r5829, label %error, label %ok5827
ok5827:
  %r5830 = call i1 @truth(ptr %r5826)
  br i1 %r5830, label %yes5824, label %no5824
yes5824:
  br label %test5831
test5831:
  %r5832 = call ptr @f_peek()
  %r5834 = load ptr, ptr @br_error
  %r5835 = icmp ne ptr %r5834, null
  br i1 %r5835, label %error, label %ok5833
ok5833:
  %r5836 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5837 = call ptr @rt(i32 0, ptr %r5832, ptr %r5836, ptr null, ptr null, ptr null, ptr null)
  %r5838 = call i1 @truth(ptr %r5837)
  br i1 %r5838, label %loop5831, label %exit5831
loop5831:
  %r5839 = load ptr, ptr %b_params
  %r5840 = call ptr @rt(i32 44, ptr %r5839, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5841 = load ptr, ptr %b_sig
  %r5842 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5843 = call ptr @rt(i32 31, ptr %r5841, ptr %r5842, ptr null, ptr null, ptr null, ptr null)
  %r5844 = call ptr @rt(i32 44, ptr %r5843, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5845 = call double @br_float(ptr %r5840)
  %r5846 = call double @br_float(ptr %r5844)
  %r5847 = fcmp olt double %r5845, %r5846
  %r5848 = call ptr @br_bool(i1 %r5847)
  %r5849 = load ptr, ptr %b_name
  %r5851 = call ptr @rt(i32 73, ptr @s5850, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5852 = call ptr @rt(i32 3, ptr %r5849, ptr %r5851, ptr null, ptr null, ptr null, ptr null)
  %r5853 = call ptr @f_check(ptr %r5848, ptr %r5852)
  %r5855 = load ptr, ptr @br_error
  %r5856 = icmp ne ptr %r5855, null
  br i1 %r5856, label %error, label %ok5854
ok5854:
  %r5857 = load ptr, ptr %b_sig
  %r5858 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5859 = call ptr @rt(i32 31, ptr %r5857, ptr %r5858, ptr null, ptr null, ptr null, ptr null)
  %r5860 = load ptr, ptr %b_params
  %r5861 = call ptr @rt(i32 44, ptr %r5860, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5862 = call ptr @rt(i32 31, ptr %r5859, ptr %r5861, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5862, ptr %b_ty
  %r5863 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5864 = load ptr, ptr %b_ty
  %r5865 = call ptr @f_expression(ptr %r5863, ptr %r5864)
  %r5867 = load ptr, ptr @br_error
  %r5868 = icmp ne ptr %r5867, null
  br i1 %r5868, label %error, label %ok5866
ok5866:
  store ptr %r5865, ptr %b_item
  %r5869 = load ptr, ptr %b_ty
  %r5870 = load ptr, ptr %b_item
  %r5871 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5872 = call ptr @rt(i32 31, ptr %r5870, ptr %r5871, ptr null, ptr null, ptr null, ptr null)
  %r5873 = call ptr @rt(i32 8, ptr %r5869, ptr %r5872, ptr null, ptr null, ptr null, ptr null)
  %r5874 = load ptr, ptr %b_name
  %r5875 = call ptr @rt(i32 73, ptr @s4217, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5876 = call ptr @rt(i32 3, ptr %r5874, ptr %r5875, ptr null, ptr null, ptr null, ptr null)
  %r5877 = load ptr, ptr %b_ty
  %r5878 = call ptr @rt(i32 3, ptr %r5876, ptr %r5877, ptr null, ptr null, ptr null, ptr null)
  %r5879 = call ptr @f_check(ptr %r5873, ptr %r5878)
  %r5881 = load ptr, ptr @br_error
  %r5882 = icmp ne ptr %r5881, null
  br i1 %r5882, label %error, label %ok5880
ok5880:
  %r5883 = load ptr, ptr %b_params
  %r5884 = load ptr, ptr %b_item
  %r5885 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5886 = call ptr @rt(i32 31, ptr %r5884, ptr %r5885, ptr null, ptr null, ptr null, ptr null)
  %r5887 = call ptr @rt(i32 55, ptr %r5883, ptr %r5886, ptr null, ptr null, ptr null, ptr null)
  %r5889 = call ptr @f_peek()
  %r5891 = load ptr, ptr @br_error
  %r5892 = icmp ne ptr %r5891, null
  br i1 %r5892, label %error, label %ok5890
ok5890:
  %r5893 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5894 = call ptr @rt(i32 0, ptr %r5889, ptr %r5893, ptr null, ptr null, ptr null, ptr null)
  %r5895 = call i1 @truth(ptr %r5894)
  br i1 %r5895, label %yes5888, label %no5888
yes5888:
  %r5896 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5897 = call ptr @f_need(ptr %r5896)
  %r5899 = load ptr, ptr @br_error
  %r5900 = icmp ne ptr %r5899, null
  br i1 %r5900, label %error, label %ok5898
ok5898:
  br label %done5888
no5888:
  br label %done5888
done5888:
  br label %test5831
exit5831:
  %r5901 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5902 = call ptr @f_need(ptr %r5901)
  %r5904 = load ptr, ptr @br_error
  %r5905 = icmp ne ptr %r5904, null
  br i1 %r5905, label %error, label %ok5903
ok5903:
  br label %done5824
no5824:
  br label %done5824
done5824:
  %r5906 = load ptr, ptr %b_params
  %r5907 = call ptr @rt(i32 44, ptr %r5906, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5908 = load ptr, ptr %b_sig
  %r5909 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5910 = call ptr @rt(i32 31, ptr %r5908, ptr %r5909, ptr null, ptr null, ptr null, ptr null)
  %r5911 = call ptr @rt(i32 44, ptr %r5910, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5912 = call double @br_float(ptr %r5907)
  %r5913 = call double @br_float(ptr %r5911)
  %r5914 = fcmp oeq double %r5912, %r5913
  %r5915 = call ptr @br_bool(i1 %r5914)
  %r5916 = load ptr, ptr %b_name
  %r5918 = call ptr @rt(i32 73, ptr @s5917, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5919 = call ptr @rt(i32 3, ptr %r5916, ptr %r5918, ptr null, ptr null, ptr null, ptr null)
  %r5920 = call ptr @f_check(ptr %r5915, ptr %r5919)
  %r5922 = load ptr, ptr @br_error
  %r5923 = icmp ne ptr %r5922, null
  br i1 %r5923, label %error, label %ok5921
ok5921:
  %r5925 = load ptr, ptr @b_events
  %r5926 = load ptr, ptr %b_name
  %r5927 = call ptr @rt(i32 31, ptr %r5925, ptr %r5926, ptr null, ptr null, ptr null, ptr null)
  %r5928 = call ptr @rt(i32 68, ptr %r5927, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5929 = call i64 @br_size(ptr %r5928)
  %r5930 = call ptr @br_items(ptr %r5928)
  store i64 0, ptr %index5924
  br label %test5924
test5924:
  %r5931 = load i64, ptr %index5924
  %r5932 = icmp ult i64 %r5931, %r5929
  br i1 %r5932, label %loop5924, label %exit5924
loop5924:
  %r5933 = getelementptr inbounds ptr, ptr %r5930, i64 %r5931
  %r5934 = load ptr, ptr %r5933
  store ptr %r5934, ptr %b_listener
  %r5935 = load ptr, ptr %b_listener
  %r5936 = load ptr, ptr %b_params
  %r5937 = call ptr @f_user_call(ptr %r5935, ptr %r5936)
  %r5939 = load ptr, ptr @br_error
  %r5940 = icmp ne ptr %r5939, null
  br i1 %r5940, label %error, label %ok5938
ok5938:
  store ptr %r5937, ptr %b_code
  %r5942 = load ptr, ptr @b_target
  %r5943 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5944 = call ptr @rt(i32 0, ptr %r5942, ptr %r5943, ptr null, ptr null, ptr null, ptr null)
  %r5945 = call i1 @truth(ptr %r5944)
  br i1 %r5945, label %yes5941, label %no5941
yes5941:
  %r5946 = load ptr, ptr %b_code
  %r5947 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5948 = call ptr @rt(i32 3, ptr %r5946, ptr %r5947, ptr null, ptr null, ptr null, ptr null)
  %r5949 = call ptr @f_emit(ptr %r5948)
  %r5951 = load ptr, ptr @br_error
  %r5952 = icmp ne ptr %r5951, null
  br i1 %r5952, label %error, label %ok5950
ok5950:
  br label %done5941
no5941:
  br label %done5941
done5941:
  %r5953 = load i64, ptr %index5924
  %r5954 = add nuw i64 %r5953, 1
  store i64 %r5954, ptr %index5924
  br label %test5924
exit5924:
  ret ptr null
error:
  ret ptr null
}
@s5977 = private unnamed_addr constant [6 x i8] c"print\00"
@s5983 = private unnamed_addr constant [7 x i8] c"return\00"
@s5990 = private unnamed_addr constant [6 x i8] c"throw\00"
@s6025 = private unnamed_addr constant [11 x i8] c"  ret ptr \00"
@s6035 = private unnamed_addr constant [6 x i8] c"after\00"
@s6046 = private unnamed_addr constant [8 x i8] c"return \00"
@s6078 = private unnamed_addr constant [10 x i8] c"log(show(\00"
@s6084 = private unnamed_addr constant [4 x i8] c"));\00"
@s6120 = private unnamed_addr constant [8 x i8] c"trigger\00"
@s6157 = private unnamed_addr constant [3 x i8] c"to\00"
@s6159 = private unnamed_addr constant [5 x i8] c"from\00"
@s6242 = private unnamed_addr constant [4 x i8] c"set\00"
@s6271 = private unnamed_addr constant [3 x i8] c"+=\00"
@s6278 = private unnamed_addr constant [3 x i8] c"-=\00"
@s6352 = private unnamed_addr constant [18 x i8] c"unexpected token \00"
define ptr @f_simple() {
  %b_keyword = alloca ptr
  %b_short_5980 = alloca ptr
  %b_short_5987 = alloca ptr
  %b_value = alloca ptr
  %b_unused = alloca ptr
  %b_raised = alloca ptr
  %b_short_6135 = alloca ptr
  %b_item = alloca ptr
  %b_dest = alloca ptr
  %b_effect = alloca ptr
  %b_setting = alloca ptr
  %b_left = alloca ptr
  %b_op = alloca ptr
  %b_short_6268 = alloca ptr
  %b_short_6275 = alloca ptr
  %b_short_6282 = alloca ptr
  %b_short_6285 = alloca ptr
  %b_right = alloca ptr
  %b_short_6309 = alloca ptr
  %r5955 = call ptr @f_peek()
  %r5957 = load ptr, ptr @br_error
  %r5958 = icmp ne ptr %r5957, null
  br i1 %r5958, label %error, label %ok5956
ok5956:
  store ptr %r5955, ptr %b_keyword
  %r5960 = load ptr, ptr %b_keyword
  %r5961 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5962 = call ptr @rt(i32 8, ptr %r5960, ptr %r5961, ptr null, ptr null, ptr null, ptr null)
  %r5963 = call i1 @truth(ptr %r5962)
  br i1 %r5963, label %yes5959, label %no5959
yes5959:
  %r5964 = load ptr, ptr @b_at
  %r5965 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5966 = call double @br_float(ptr %r5964)
  %r5967 = call double @br_float(ptr %r5965)
  %r5968 = fadd double %r5966, %r5967
  %r5969 = call ptr @br_num(double %r5968)
  store ptr %r5969, ptr @b_at
  %r5970 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5971 = call ptr @f_binding(ptr %r5970)
  %r5973 = load ptr, ptr @br_error
  %r5974 = icmp ne ptr %r5973, null
  br i1 %r5974, label %error, label %ok5972
ok5972:
  br label %done5959
no5959:
  %r5976 = load ptr, ptr %b_keyword
  %r5978 = call ptr @rt(i32 73, ptr @s5977, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5979 = call ptr @rt(i32 8, ptr %r5976, ptr %r5978, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5979, ptr %b_short_5980
  %r5981 = call i1 @truth(ptr %r5979)
  br i1 %r5981, label %end5980, label %rhs5980
rhs5980:
  %r5982 = load ptr, ptr %b_keyword
  %r5984 = call ptr @rt(i32 73, ptr @s5983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5985 = call ptr @rt(i32 8, ptr %r5982, ptr %r5984, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5985, ptr %b_short_5980
  br label %end5980
end5980:
  %r5986 = load ptr, ptr %b_short_5980
  store ptr %r5986, ptr %b_short_5987
  %r5988 = call i1 @truth(ptr %r5986)
  br i1 %r5988, label %end5987, label %rhs5987
rhs5987:
  %r5989 = load ptr, ptr %b_keyword
  %r5991 = call ptr @rt(i32 73, ptr @s5990, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5992 = call ptr @rt(i32 8, ptr %r5989, ptr %r5991, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5992, ptr %b_short_5987
  br label %end5987
end5987:
  %r5993 = load ptr, ptr %b_short_5987
  %r5994 = call i1 @truth(ptr %r5993)
  br i1 %r5994, label %yes5975, label %no5975
yes5975:
  %r5995 = load ptr, ptr @b_at
  %r5996 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r5997 = call double @br_float(ptr %r5995)
  %r5998 = call double @br_float(ptr %r5996)
  %r5999 = fadd double %r5997, %r5998
  %r6000 = call ptr @br_num(double %r5999)
  store ptr %r6000, ptr @b_at
  %r6001 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6002 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6003 = call ptr @f_expression(ptr %r6001, ptr %r6002)
  %r6005 = load ptr, ptr @br_error
  %r6006 = icmp ne ptr %r6005, null
  br i1 %r6006, label %error, label %ok6004
ok6004:
  store ptr %r6003, ptr %b_value
  %r6008 = load ptr, ptr %b_keyword
  %r6009 = call ptr @rt(i32 73, ptr @s5983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6010 = call ptr @rt(i32 8, ptr %r6008, ptr %r6009, ptr null, ptr null, ptr null, ptr null)
  %r6011 = call i1 @truth(ptr %r6010)
  br i1 %r6011, label %yes6007, label %no6007
yes6007:
  %r6012 = load ptr, ptr @b_return_type
  %r6013 = load ptr, ptr %b_value
  %r6014 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6015 = call ptr @rt(i32 31, ptr %r6013, ptr %r6014, ptr null, ptr null, ptr null, ptr null)
  %r6016 = call ptr @f_verify(ptr %r6012, ptr %r6015)
  %r6018 = load ptr, ptr @br_error
  %r6019 = icmp ne ptr %r6018, null
  br i1 %r6019, label %error, label %ok6017
ok6017:
  %r6021 = load ptr, ptr @b_target
  %r6022 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6023 = call ptr @rt(i32 8, ptr %r6021, ptr %r6022, ptr null, ptr null, ptr null, ptr null)
  %r6024 = call i1 @truth(ptr %r6023)
  br i1 %r6024, label %yes6020, label %no6020
yes6020:
  %r6026 = call ptr @rt(i32 73, ptr @s6025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6027 = load ptr, ptr %b_value
  %r6028 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6029 = call ptr @rt(i32 31, ptr %r6027, ptr %r6028, ptr null, ptr null, ptr null, ptr null)
  %r6030 = call ptr @rt(i32 3, ptr %r6026, ptr %r6029, ptr null, ptr null, ptr null, ptr null)
  %r6031 = call ptr @f_emit(ptr %r6030)
  %r6033 = load ptr, ptr @br_error
  %r6034 = icmp ne ptr %r6033, null
  br i1 %r6034, label %error, label %ok6032
ok6032:
  %r6036 = call ptr @rt(i32 73, ptr @s6035, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6037 = call ptr @f_unique()
  %r6039 = load ptr, ptr @br_error
  %r6040 = icmp ne ptr %r6039, null
  br i1 %r6040, label %error, label %ok6038
ok6038:
  %r6041 = call ptr @rt(i32 3, ptr %r6036, ptr %r6037, ptr null, ptr null, ptr null, ptr null)
  %r6042 = call ptr @f_mark_block(ptr %r6041)
  %r6044 = load ptr, ptr @br_error
  %r6045 = icmp ne ptr %r6044, null
  br i1 %r6045, label %error, label %ok6043
ok6043:
  br label %done6020
no6020:
  %r6047 = call ptr @rt(i32 73, ptr @s6046, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6048 = load ptr, ptr %b_value
  %r6049 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6050 = call ptr @rt(i32 31, ptr %r6048, ptr %r6049, ptr null, ptr null, ptr null, ptr null)
  %r6051 = call ptr @rt(i32 3, ptr %r6047, ptr %r6050, ptr null, ptr null, ptr null, ptr null)
  %r6052 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6053 = call ptr @rt(i32 3, ptr %r6051, ptr %r6052, ptr null, ptr null, ptr null, ptr null)
  %r6054 = call ptr @f_emit(ptr %r6053)
  %r6056 = load ptr, ptr @br_error
  %r6057 = icmp ne ptr %r6056, null
  br i1 %r6057, label %error, label %ok6055
ok6055:
  br label %done6020
done6020:
  br label %done6007
no6007:
  br label %done6007
done6007:
  %r6059 = load ptr, ptr %b_keyword
  %r6060 = call ptr @rt(i32 73, ptr @s5977, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6061 = call ptr @rt(i32 8, ptr %r6059, ptr %r6060, ptr null, ptr null, ptr null, ptr null)
  %r6062 = call i1 @truth(ptr %r6061)
  br i1 %r6062, label %yes6058, label %no6058
yes6058:
  %r6064 = load ptr, ptr @b_target
  %r6065 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6066 = call ptr @rt(i32 8, ptr %r6064, ptr %r6065, ptr null, ptr null, ptr null, ptr null)
  %r6067 = call i1 @truth(ptr %r6066)
  br i1 %r6067, label %yes6063, label %no6063
yes6063:
  %r6068 = call ptr @rt(i32 73, ptr @s5977, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6069 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6070 = load ptr, ptr %b_value
  %r6071 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6072 = call ptr @rt(i32 31, ptr %r6070, ptr %r6071, ptr null, ptr null, ptr null, ptr null)
  %r6073 = call ptr @rt(i32 55, ptr %r6069, ptr %r6072, ptr %r6072, ptr null, ptr null, ptr null)
  %r6074 = call ptr @f_runtime(ptr %r6068, ptr %r6069)
  %r6076 = load ptr, ptr @br_error
  %r6077 = icmp ne ptr %r6076, null
  br i1 %r6077, label %error, label %ok6075
ok6075:
  store ptr %r6074, ptr %b_unused
  br label %done6063
no6063:
  %r6079 = call ptr @rt(i32 73, ptr @s6078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6080 = load ptr, ptr %b_value
  %r6081 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6082 = call ptr @rt(i32 31, ptr %r6080, ptr %r6081, ptr null, ptr null, ptr null, ptr null)
  %r6083 = call ptr @rt(i32 3, ptr %r6079, ptr %r6082, ptr null, ptr null, ptr null, ptr null)
  %r6085 = call ptr @rt(i32 73, ptr @s6084, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6086 = call ptr @rt(i32 3, ptr %r6083, ptr %r6085, ptr null, ptr null, ptr null, ptr null)
  %r6087 = call ptr @f_emit(ptr %r6086)
  %r6089 = load ptr, ptr @br_error
  %r6090 = icmp ne ptr %r6089, null
  br i1 %r6090, label %error, label %ok6088
ok6088:
  br label %done6063
done6063:
  br label %done6058
no6058:
  br label %done6058
done6058:
  %r6092 = load ptr, ptr %b_keyword
  %r6093 = call ptr @rt(i32 73, ptr @s5990, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6094 = call ptr @rt(i32 8, ptr %r6092, ptr %r6093, ptr null, ptr null, ptr null, ptr null)
  %r6095 = call i1 @truth(ptr %r6094)
  br i1 %r6095, label %yes6091, label %no6091
yes6091:
  %r6096 = call ptr @rt(i32 73, ptr @s2492, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6097 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6098 = load ptr, ptr %b_value
  %r6099 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6100 = call ptr @rt(i32 31, ptr %r6098, ptr %r6099, ptr null, ptr null, ptr null, ptr null)
  %r6101 = call ptr @rt(i32 55, ptr %r6097, ptr %r6100, ptr %r6100, ptr null, ptr null, ptr null)
  %r6102 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6103 = call ptr @f_external(ptr %r6096, ptr %r6097, ptr %r6102)
  %r6105 = load ptr, ptr @br_error
  %r6106 = icmp ne ptr %r6105, null
  br i1 %r6106, label %error, label %ok6104
ok6104:
  store ptr %r6103, ptr %b_raised
  %r6108 = load ptr, ptr @b_target
  %r6109 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6110 = call ptr @rt(i32 0, ptr %r6108, ptr %r6109, ptr null, ptr null, ptr null, ptr null)
  %r6111 = call i1 @truth(ptr %r6110)
  br i1 %r6111, label %yes6107, label %no6107
yes6107:
  %r6112 = load ptr, ptr %b_raised
  %r6113 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6114 = call ptr @rt(i32 3, ptr %r6112, ptr %r6113, ptr null, ptr null, ptr null, ptr null)
  %r6115 = call ptr @f_emit(ptr %r6114)
  %r6117 = load ptr, ptr @br_error
  %r6118 = icmp ne ptr %r6117, null
  br i1 %r6118, label %error, label %ok6116
ok6116:
  br label %done6107
no6107:
  br label %done6107
done6107:
  br label %done6091
no6091:
  br label %done6091
done6091:
  br label %done5975
no5975:
  %r6121 = call ptr @rt(i32 73, ptr @s6120, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6122 = call ptr @f_eat(ptr %r6121)
  %r6124 = load ptr, ptr @br_error
  %r6125 = icmp ne ptr %r6124, null
  br i1 %r6125, label %error, label %ok6123
ok6123:
  %r6126 = call i1 @truth(ptr %r6122)
  br i1 %r6126, label %yes6119, label %no6119
yes6119:
  %r6127 = call ptr @f_trigger_event()
  %r6129 = load ptr, ptr @br_error
  %r6130 = icmp ne ptr %r6129, null
  br i1 %r6130, label %error, label %ok6128
ok6128:
  br label %done6119
no6119:
  %r6132 = load ptr, ptr %b_keyword
  %r6133 = call ptr @rt(i32 73, ptr @s3153, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6134 = call ptr @rt(i32 8, ptr %r6132, ptr %r6133, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6134, ptr %b_short_6135
  %r6136 = call i1 @truth(ptr %r6134)
  br i1 %r6136, label %end6135, label %rhs6135
rhs6135:
  %r6137 = load ptr, ptr %b_keyword
  %r6138 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6139 = call ptr @rt(i32 8, ptr %r6137, ptr %r6138, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6139, ptr %b_short_6135
  br label %end6135
end6135:
  %r6140 = load ptr, ptr %b_short_6135
  %r6141 = call i1 @truth(ptr %r6140)
  br i1 %r6141, label %yes6131, label %no6131
yes6131:
  %r6142 = load ptr, ptr @b_at
  %r6143 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6144 = call double @br_float(ptr %r6142)
  %r6145 = call double @br_float(ptr %r6143)
  %r6146 = fadd double %r6144, %r6145
  %r6147 = call ptr @br_num(double %r6146)
  store ptr %r6147, ptr @b_at
  %r6148 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6149 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6150 = call ptr @f_expression(ptr %r6148, ptr %r6149)
  %r6152 = load ptr, ptr @br_error
  %r6153 = icmp ne ptr %r6152, null
  br i1 %r6153, label %error, label %ok6151
ok6151:
  store ptr %r6150, ptr %b_item
  %r6154 = load ptr, ptr %b_keyword
  %r6155 = call ptr @rt(i32 73, ptr @s3153, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6156 = call ptr @rt(i32 8, ptr %r6154, ptr %r6155, ptr null, ptr null, ptr null, ptr null)
  %r6158 = call ptr @rt(i32 73, ptr @s6157, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6160 = call ptr @rt(i32 73, ptr @s6159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6161 = call ptr @f_choose(ptr %r6156, ptr %r6158, ptr %r6160)
  %r6163 = load ptr, ptr @br_error
  %r6164 = icmp ne ptr %r6163, null
  br i1 %r6164, label %error, label %ok6162
ok6162:
  %r6165 = call ptr @f_need(ptr %r6161)
  %r6167 = load ptr, ptr @br_error
  %r6168 = icmp ne ptr %r6167, null
  br i1 %r6168, label %error, label %ok6166
ok6166:
  %r6169 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6170 = call ptr @f_primary(ptr %r6169)
  %r6172 = load ptr, ptr @br_error
  %r6173 = icmp ne ptr %r6172, null
  br i1 %r6173, label %error, label %ok6171
ok6171:
  store ptr %r6170, ptr %b_dest
  %r6175 = load ptr, ptr %b_dest
  %r6176 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6177 = call ptr @rt(i32 31, ptr %r6175, ptr %r6176, ptr null, ptr null, ptr null, ptr null)
  %r6178 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6179 = call ptr @rt(i32 70, ptr %r6177, ptr %r6178, ptr null, ptr null, ptr null, ptr null)
  %r6180 = call i1 @truth(ptr %r6179)
  br i1 %r6180, label %yes6174, label %no6174
yes6174:
  %r6181 = load ptr, ptr %b_dest
  %r6182 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6183 = call ptr @rt(i32 31, ptr %r6181, ptr %r6182, ptr null, ptr null, ptr null, ptr null)
  %r6184 = call ptr @f_element_of(ptr %r6183)
  %r6186 = load ptr, ptr @br_error
  %r6187 = icmp ne ptr %r6186, null
  br i1 %r6187, label %error, label %ok6185
ok6185:
  %r6188 = load ptr, ptr %b_item
  %r6189 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6190 = call ptr @rt(i32 31, ptr %r6188, ptr %r6189, ptr null, ptr null, ptr null, ptr null)
  %r6191 = call ptr @f_verify(ptr %r6184, ptr %r6190)
  %r6193 = load ptr, ptr @br_error
  %r6194 = icmp ne ptr %r6193, null
  br i1 %r6194, label %error, label %ok6192
ok6192:
  %r6195 = load ptr, ptr %b_keyword
  %r6196 = call ptr @rt(i32 73, ptr @s3153, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6197 = call ptr @rt(i32 8, ptr %r6195, ptr %r6196, ptr null, ptr null, ptr null, ptr null)
  %r6198 = call ptr @rt(i32 73, ptr @s3618, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6199 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6200 = call ptr @f_choose(ptr %r6197, ptr %r6198, ptr %r6199)
  %r6202 = load ptr, ptr @br_error
  %r6203 = icmp ne ptr %r6202, null
  br i1 %r6203, label %error, label %ok6201
ok6201:
  %r6204 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6205 = load ptr, ptr %b_dest
  %r6206 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6207 = call ptr @rt(i32 31, ptr %r6205, ptr %r6206, ptr null, ptr null, ptr null, ptr null)
  %r6208 = call ptr @rt(i32 55, ptr %r6204, ptr %r6207, ptr %r6207, ptr null, ptr null, ptr null)
  %r6209 = load ptr, ptr %b_item
  %r6210 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6211 = call ptr @rt(i32 31, ptr %r6209, ptr %r6210, ptr null, ptr null, ptr null, ptr null)
  %r6212 = call ptr @rt(i32 55, ptr %r6204, ptr %r6211, ptr %r6211, ptr null, ptr null, ptr null)
  %r6213 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6214 = call ptr @f_external(ptr %r6200, ptr %r6204, ptr %r6213)
  %r6216 = load ptr, ptr @br_error
  %r6217 = icmp ne ptr %r6216, null
  br i1 %r6217, label %error, label %ok6215
ok6215:
  store ptr %r6214, ptr %b_effect
  %r6219 = load ptr, ptr @b_target
  %r6220 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6221 = call ptr @rt(i32 0, ptr %r6219, ptr %r6220, ptr null, ptr null, ptr null, ptr null)
  %r6222 = call i1 @truth(ptr %r6221)
  br i1 %r6222, label %yes6218, label %no6218
yes6218:
  %r6223 = load ptr, ptr %b_effect
  %r6224 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6225 = call ptr @rt(i32 3, ptr %r6223, ptr %r6224, ptr null, ptr null, ptr null, ptr null)
  %r6226 = call ptr @f_emit(ptr %r6225)
  %r6228 = load ptr, ptr @br_error
  %r6229 = icmp ne ptr %r6228, null
  br i1 %r6229, label %error, label %ok6227
ok6227:
  br label %done6218
no6218:
  br label %done6218
done6218:
  br label %done6174
no6174:
  %r6230 = load ptr, ptr %b_dest
  %r6231 = load ptr, ptr %b_dest
  %r6232 = call ptr @rt(i32 73, ptr @s67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6233 = load ptr, ptr %b_item
  %r6234 = call ptr @f_binary(ptr %r6231, ptr %r6232, ptr %r6233)
  %r6236 = load ptr, ptr @br_error
  %r6237 = icmp ne ptr %r6236, null
  br i1 %r6237, label %error, label %ok6235
ok6235:
  %r6238 = call ptr @f_assign_node(ptr %r6230, ptr %r6234)
  %r6240 = load ptr, ptr @br_error
  %r6241 = icmp ne ptr %r6240, null
  br i1 %r6241, label %error, label %ok6239
ok6239:
  br label %done6174
done6174:
  br label %done6131
no6131:
  %r6243 = call ptr @rt(i32 73, ptr @s6242, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6244 = call ptr @f_eat(ptr %r6243)
  %r6246 = load ptr, ptr @br_error
  %r6247 = icmp ne ptr %r6246, null
  br i1 %r6247, label %error, label %ok6245
ok6245:
  store ptr %r6244, ptr %b_setting
  %r6248 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6249 = call ptr @f_primary(ptr %r6248)
  %r6251 = load ptr, ptr @br_error
  %r6252 = icmp ne ptr %r6251, null
  br i1 %r6252, label %error, label %ok6250
ok6250:
  store ptr %r6249, ptr %b_left
  %r6254 = call ptr @f_peek()
  %r6256 = load ptr, ptr @br_error
  %r6257 = icmp ne ptr %r6256, null
  br i1 %r6257, label %error, label %ok6255
ok6255:
  %r6258 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6259 = call ptr @rt(i32 0, ptr %r6254, ptr %r6258, ptr null, ptr null, ptr null, ptr null)
  %r6260 = call i1 @truth(ptr %r6259)
  br i1 %r6260, label %yes6253, label %no6253
yes6253:
  %r6261 = call ptr @f_take()
  %r6263 = load ptr, ptr @br_error
  %r6264 = icmp ne ptr %r6263, null
  br i1 %r6264, label %error, label %ok6262
ok6262:
  store ptr %r6261, ptr %b_op
  %r6265 = load ptr, ptr %b_op
  %r6266 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6267 = call ptr @rt(i32 8, ptr %r6265, ptr %r6266, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6267, ptr %b_short_6268
  %r6269 = call i1 @truth(ptr %r6267)
  br i1 %r6269, label %end6268, label %rhs6268
rhs6268:
  %r6270 = load ptr, ptr %b_op
  %r6272 = call ptr @rt(i32 73, ptr @s6271, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6273 = call ptr @rt(i32 8, ptr %r6270, ptr %r6272, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6273, ptr %b_short_6268
  br label %end6268
end6268:
  %r6274 = load ptr, ptr %b_short_6268
  store ptr %r6274, ptr %b_short_6275
  %r6276 = call i1 @truth(ptr %r6274)
  br i1 %r6276, label %end6275, label %rhs6275
rhs6275:
  %r6277 = load ptr, ptr %b_op
  %r6279 = call ptr @rt(i32 73, ptr @s6278, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6280 = call ptr @rt(i32 8, ptr %r6277, ptr %r6279, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6280, ptr %b_short_6275
  br label %end6275
end6275:
  %r6281 = load ptr, ptr %b_short_6275
  store ptr %r6281, ptr %b_short_6282
  %r6283 = call i1 @truth(ptr %r6281)
  br i1 %r6283, label %end6282, label %rhs6282
rhs6282:
  %r6284 = load ptr, ptr %b_setting
  store ptr %r6284, ptr %b_short_6285
  %r6286 = call i1 @truth(ptr %r6284)
  br i1 %r6286, label %rhs6285, label %end6285
rhs6285:
  %r6287 = load ptr, ptr %b_op
  %r6288 = call ptr @rt(i32 73, ptr @s6157, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6289 = call ptr @rt(i32 8, ptr %r6287, ptr %r6288, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6289, ptr %b_short_6285
  br label %end6285
end6285:
  %r6290 = load ptr, ptr %b_short_6285
  store ptr %r6290, ptr %b_short_6282
  br label %end6282
end6282:
  %r6291 = load ptr, ptr %b_short_6282
  %r6292 = call ptr @rt(i32 73, ptr @s5717, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6293 = call ptr @f_check(ptr %r6291, ptr %r6292)
  %r6295 = load ptr, ptr @br_error
  %r6296 = icmp ne ptr %r6295, null
  br i1 %r6296, label %error, label %ok6294
ok6294:
  %r6297 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6298 = load ptr, ptr %b_left
  %r6299 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6300 = call ptr @rt(i32 31, ptr %r6298, ptr %r6299, ptr null, ptr null, ptr null, ptr null)
  %r6301 = call ptr @f_expression(ptr %r6297, ptr %r6300)
  %r6303 = load ptr, ptr @br_error
  %r6304 = icmp ne ptr %r6303, null
  br i1 %r6304, label %error, label %ok6302
ok6302:
  store ptr %r6301, ptr %b_right
  %r6306 = load ptr, ptr %b_op
  %r6307 = call ptr @rt(i32 73, ptr @s6271, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6308 = call ptr @rt(i32 8, ptr %r6306, ptr %r6307, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6308, ptr %b_short_6309
  %r6310 = call i1 @truth(ptr %r6308)
  br i1 %r6310, label %end6309, label %rhs6309
rhs6309:
  %r6311 = load ptr, ptr %b_op
  %r6312 = call ptr @rt(i32 73, ptr @s6278, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6313 = call ptr @rt(i32 8, ptr %r6311, ptr %r6312, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6313, ptr %b_short_6309
  br label %end6309
end6309:
  %r6314 = load ptr, ptr %b_short_6309
  %r6315 = call i1 @truth(ptr %r6314)
  br i1 %r6315, label %yes6305, label %no6305
yes6305:
  %r6316 = load ptr, ptr %b_right
  %r6317 = load ptr, ptr %b_left
  %r6318 = load ptr, ptr %b_op
  %r6319 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6320 = call ptr @rt(i32 21, ptr %r6318, ptr %r6319, ptr null, ptr null, ptr null, ptr null)
  %r6321 = load ptr, ptr %b_right
  %r6322 = call ptr @f_binary(ptr %r6317, ptr %r6320, ptr %r6321)
  %r6324 = load ptr, ptr @br_error
  %r6325 = icmp ne ptr %r6324, null
  br i1 %r6325, label %error, label %ok6323
ok6323:
  store ptr %r6322, ptr %b_right
  br label %done6305
no6305:
  br label %done6305
done6305:
  %r6326 = load ptr, ptr %b_left
  %r6327 = load ptr, ptr %b_right
  %r6328 = call ptr @f_assign_node(ptr %r6326, ptr %r6327)
  %r6330 = load ptr, ptr @br_error
  %r6331 = icmp ne ptr %r6330, null
  br i1 %r6331, label %error, label %ok6329
ok6329:
  br label %done6253
no6253:
  %r6333 = load ptr, ptr @b_target
  %r6334 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6335 = call ptr @rt(i32 0, ptr %r6333, ptr %r6334, ptr null, ptr null, ptr null, ptr null)
  %r6336 = call i1 @truth(ptr %r6335)
  br i1 %r6336, label %yes6332, label %no6332
yes6332:
  %r6337 = load ptr, ptr %b_left
  %r6338 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6339 = call ptr @rt(i32 31, ptr %r6337, ptr %r6338, ptr null, ptr null, ptr null, ptr null)
  %r6340 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6341 = call ptr @rt(i32 3, ptr %r6339, ptr %r6340, ptr null, ptr null, ptr null, ptr null)
  %r6342 = call ptr @f_emit(ptr %r6341)
  %r6344 = load ptr, ptr @br_error
  %r6345 = icmp ne ptr %r6344, null
  br i1 %r6345, label %error, label %ok6343
ok6343:
  br label %done6332
no6332:
  br label %done6332
done6332:
  br label %done6253
done6253:
  br label %done6131
done6131:
  br label %done6119
done6119:
  br label %done5975
done5975:
  br label %done5959
done5959:
  %r6346 = call ptr @f_peek()
  %r6348 = load ptr, ptr @br_error
  %r6349 = icmp ne ptr %r6348, null
  br i1 %r6349, label %error, label %ok6347
ok6347:
  %r6350 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6351 = call ptr @rt(i32 8, ptr %r6346, ptr %r6350, ptr null, ptr null, ptr null, ptr null)
  %r6353 = call ptr @rt(i32 73, ptr @s6352, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6354 = call ptr @f_peek()
  %r6356 = load ptr, ptr @br_error
  %r6357 = icmp ne ptr %r6356, null
  br i1 %r6357, label %error, label %ok6355
ok6355:
  %r6358 = call ptr @rt(i32 3, ptr %r6353, ptr %r6354, ptr null, ptr null, ptr null, ptr null)
  %r6359 = call ptr @f_check(ptr %r6351, ptr %r6358)
  %r6361 = load ptr, ptr @br_error
  %r6362 = icmp ne ptr %r6361, null
  br i1 %r6362, label %error, label %ok6360
ok6360:
  %r6363 = call ptr @f_advance()
  %r6365 = load ptr, ptr @br_error
  %r6366 = icmp ne ptr %r6365, null
  br i1 %r6366, label %error, label %ok6364
ok6364:
  ret ptr null
error:
  ret ptr null
}
@s6416 = private unnamed_addr constant [23 x i8] c"expected indented body\00"
define ptr @f_suite(ptr %p0) {
  %b_level = alloca ptr
  %b_short_6378 = alloca ptr
  %b_short_6393 = alloca ptr
  store ptr %p0, ptr %b_level
  %r6367 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6368 = call ptr @f_need(ptr %r6367)
  %r6370 = load ptr, ptr @br_error
  %r6371 = icmp ne ptr %r6370, null
  br i1 %r6371, label %error, label %ok6369
ok6369:
  %r6372 = call ptr @f_peek()
  %r6374 = load ptr, ptr @br_error
  %r6375 = icmp ne ptr %r6374, null
  br i1 %r6375, label %error, label %ok6373
ok6373:
  %r6376 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6377 = call ptr @rt(i32 8, ptr %r6372, ptr %r6376, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6377, ptr %b_short_6378
  %r6379 = call i1 @truth(ptr %r6377)
  br i1 %r6379, label %rhs6378, label %end6378
rhs6378:
  %r6380 = load ptr, ptr @b_current
  %r6381 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6382 = call double @br_float(ptr %r6380)
  %r6383 = call double @br_float(ptr %r6381)
  %r6384 = fadd double %r6382, %r6383
  %r6385 = call ptr @br_num(double %r6384)
  %r6386 = load ptr, ptr @b_lines
  %r6387 = call ptr @rt(i32 44, ptr %r6386, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6388 = call double @br_float(ptr %r6385)
  %r6389 = call double @br_float(ptr %r6387)
  %r6390 = fcmp olt double %r6388, %r6389
  %r6391 = call ptr @br_bool(i1 %r6390)
  store ptr %r6391, ptr %b_short_6378
  br label %end6378
end6378:
  %r6392 = load ptr, ptr %b_short_6378
  store ptr %r6392, ptr %b_short_6393
  %r6394 = call i1 @truth(ptr %r6392)
  br i1 %r6394, label %rhs6393, label %end6393
rhs6393:
  %r6395 = load ptr, ptr @b_lines
  %r6396 = load ptr, ptr @b_current
  %r6397 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6398 = call double @br_float(ptr %r6396)
  %r6399 = call double @br_float(ptr %r6397)
  %r6400 = fadd double %r6398, %r6399
  %r6401 = call ptr @br_num(double %r6400)
  %r6402 = call ptr @rt(i32 31, ptr %r6395, ptr %r6401, ptr null, ptr null, ptr null, ptr null)
  %r6403 = call ptr @rt(i32 73, ptr @s180, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6404 = call ptr @rt(i32 31, ptr %r6402, ptr %r6403, ptr null, ptr null, ptr null, ptr null)
  %r6405 = load ptr, ptr %b_level
  %r6406 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6407 = call double @br_float(ptr %r6405)
  %r6408 = call double @br_float(ptr %r6406)
  %r6409 = fadd double %r6407, %r6408
  %r6410 = call ptr @br_num(double %r6409)
  %r6411 = call double @br_float(ptr %r6404)
  %r6412 = call double @br_float(ptr %r6410)
  %r6413 = fcmp oeq double %r6411, %r6412
  %r6414 = call ptr @br_bool(i1 %r6413)
  store ptr %r6414, ptr %b_short_6393
  br label %end6393
end6393:
  %r6415 = load ptr, ptr %b_short_6393
  %r6417 = call ptr @rt(i32 73, ptr @s6416, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6418 = call ptr @f_check(ptr %r6415, ptr %r6417)
  %r6420 = load ptr, ptr @br_error
  %r6421 = icmp ne ptr %r6420, null
  br i1 %r6421, label %error, label %ok6419
ok6419:
  %r6422 = call ptr @f_advance()
  %r6424 = load ptr, ptr @br_error
  %r6425 = icmp ne ptr %r6424, null
  br i1 %r6425, label %error, label %ok6423
ok6423:
  %r6426 = load ptr, ptr %b_level
  %r6427 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6428 = call double @br_float(ptr %r6426)
  %r6429 = call double @br_float(ptr %r6427)
  %r6430 = fadd double %r6428, %r6429
  %r6431 = call ptr @br_num(double %r6430)
  %r6432 = call ptr @f_block(ptr %r6431)
  %r6434 = load ptr, ptr @br_error
  %r6435 = icmp ne ptr %r6434, null
  br i1 %r6435, label %error, label %ok6433
ok6433:
  ret ptr null
error:
  ret ptr null
}
@s6613 = private unnamed_addr constant [4 x i8] c"yes\00"
@s6617 = private unnamed_addr constant [3 x i8] c"no\00"
@s6632 = private unnamed_addr constant [5 x i8] c"if (\00"
@s6638 = private unnamed_addr constant [4 x i8] c") {\00"
@s6685 = private unnamed_addr constant [5 x i8] c"done\00"
@s6717 = private unnamed_addr constant [5 x i8] c"else\00"
@s6730 = private unnamed_addr constant [7 x i8] c"else {\00"
define ptr @f_condition(ptr %p0) {
  %b_level = alloca ptr
  %b_id = alloca ptr
  %b_cond = alloca ptr
  %b_narrowed = alloca ptr
  %b_old = alloca ptr
  %b_short_6464 = alloca ptr
  %b_narrowed_field = alloca ptr
  %b_original_field = alloca ptr
  %b_short_6527 = alloca ptr
  %b_short_6537 = alloca ptr
  %b_base_name = alloca ptr
  %b_short_6715 = alloca ptr
  store ptr %p0, ptr %b_level
  %r6436 = call ptr @f_unique()
  %r6438 = load ptr, ptr @br_error
  %r6439 = icmp ne ptr %r6438, null
  br i1 %r6439, label %error, label %ok6437
ok6437:
  store ptr %r6436, ptr %b_id
  %r6440 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6441 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6442 = call ptr @f_expression(ptr %r6440, ptr %r6441)
  %r6444 = load ptr, ptr @br_error
  %r6445 = icmp ne ptr %r6444, null
  br i1 %r6445, label %error, label %ok6443
ok6443:
  store ptr %r6442, ptr %b_cond
  %r6446 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6447 = load ptr, ptr %b_cond
  %r6448 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6449 = call ptr @rt(i32 31, ptr %r6447, ptr %r6448, ptr null, ptr null, ptr null, ptr null)
  %r6450 = call ptr @f_verify(ptr %r6446, ptr %r6449)
  %r6452 = load ptr, ptr @br_error
  %r6453 = icmp ne ptr %r6452, null
  br i1 %r6453, label %error, label %ok6451
ok6451:
  %r6454 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6454, ptr %b_narrowed
  %r6455 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6455, ptr %b_old
  %r6457 = call ptr @rt(i32 51, ptr @s929, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6458 = call ptr @f_word(ptr %r6457)
  %r6460 = load ptr, ptr @br_error
  %r6461 = icmp ne ptr %r6460, null
  br i1 %r6461, label %error, label %ok6459
ok6459:
  %r6462 = call ptr @rt(i32 73, ptr @s117, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6463 = call ptr @rt(i32 8, ptr %r6458, ptr %r6462, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6463, ptr %b_short_6464
  %r6465 = call i1 @truth(ptr %r6463)
  br i1 %r6465, label %rhs6464, label %end6464
rhs6464:
  %r6466 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6467 = call ptr @f_word(ptr %r6466)
  %r6469 = load ptr, ptr @br_error
  %r6470 = icmp ne ptr %r6469, null
  br i1 %r6470, label %error, label %ok6468
ok6468:
  %r6471 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6472 = call ptr @rt(i32 8, ptr %r6467, ptr %r6471, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6472, ptr %b_short_6464
  br label %end6464
end6464:
  %r6473 = load ptr, ptr %b_short_6464
  %r6474 = call i1 @truth(ptr %r6473)
  br i1 %r6474, label %yes6456, label %no6456
yes6456:
  %r6475 = load ptr, ptr %b_narrowed
  %r6476 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6477 = call ptr @f_word(ptr %r6476)
  %r6479 = load ptr, ptr @br_error
  %r6480 = icmp ne ptr %r6479, null
  br i1 %r6480, label %error, label %ok6478
ok6478:
  store ptr %r6477, ptr %b_narrowed
  %r6482 = load ptr, ptr @b_locals
  %r6483 = load ptr, ptr %b_narrowed
  %r6484 = call ptr @rt(i32 35, ptr %r6482, ptr %r6483, ptr null, ptr null, ptr null, ptr null)
  %r6485 = call i1 @truth(ptr %r6484)
  br i1 %r6485, label %yes6481, label %no6481
yes6481:
  %r6486 = load ptr, ptr %b_old
  %r6487 = load ptr, ptr @b_locals
  %r6488 = load ptr, ptr %b_narrowed
  %r6489 = call ptr @rt(i32 31, ptr %r6487, ptr %r6488, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6489, ptr %b_old
  %r6490 = load ptr, ptr @b_locals
  %r6491 = load ptr, ptr %b_narrowed
  %r6492 = call ptr @rt(i32 31, ptr %r6490, ptr %r6491, ptr null, ptr null, ptr null, ptr null)
  %r6493 = load ptr, ptr %b_old
  %r6494 = call ptr @f_optional(ptr %r6493)
  %r6496 = load ptr, ptr @br_error
  %r6497 = icmp ne ptr %r6496, null
  br i1 %r6497, label %error, label %ok6495
ok6495:
  %r6498 = call ptr @rt(i32 56, ptr %r6490, ptr %r6491, ptr %r6494, ptr null, ptr null, ptr null)
  br label %done6481
no6481:
  %r6500 = load ptr, ptr @b_globals
  %r6501 = load ptr, ptr %b_narrowed
  %r6502 = call ptr @rt(i32 35, ptr %r6500, ptr %r6501, ptr null, ptr null, ptr null, ptr null)
  %r6503 = call i1 @truth(ptr %r6502)
  br i1 %r6503, label %yes6499, label %no6499
yes6499:
  %r6504 = load ptr, ptr %b_old
  %r6505 = load ptr, ptr @b_globals
  %r6506 = load ptr, ptr %b_narrowed
  %r6507 = call ptr @rt(i32 31, ptr %r6505, ptr %r6506, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6507, ptr %b_old
  %r6508 = load ptr, ptr @b_globals
  %r6509 = load ptr, ptr %b_narrowed
  %r6510 = call ptr @rt(i32 31, ptr %r6508, ptr %r6509, ptr null, ptr null, ptr null, ptr null)
  %r6511 = load ptr, ptr %b_old
  %r6512 = call ptr @f_optional(ptr %r6511)
  %r6514 = load ptr, ptr @br_error
  %r6515 = icmp ne ptr %r6514, null
  br i1 %r6515, label %error, label %ok6513
ok6513:
  %r6516 = call ptr @rt(i32 56, ptr %r6508, ptr %r6509, ptr %r6512, ptr null, ptr null, ptr null)
  br label %done6499
no6499:
  br label %done6499
done6499:
  br label %done6481
done6481:
  br label %done6456
no6456:
  br label %done6456
done6456:
  %r6517 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6517, ptr %b_narrowed_field
  %r6518 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6518, ptr %b_original_field
  %r6520 = call ptr @rt(i32 51, ptr @s929, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6521 = call ptr @f_word(ptr %r6520)
  %r6523 = load ptr, ptr @br_error
  %r6524 = icmp ne ptr %r6523, null
  br i1 %r6524, label %error, label %ok6522
ok6522:
  %r6525 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6526 = call ptr @rt(i32 8, ptr %r6521, ptr %r6525, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6526, ptr %b_short_6527
  %r6528 = call i1 @truth(ptr %r6526)
  br i1 %r6528, label %rhs6527, label %end6527
rhs6527:
  %r6529 = call ptr @rt(i32 51, ptr @s553, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6530 = call ptr @f_word(ptr %r6529)
  %r6532 = load ptr, ptr @br_error
  %r6533 = icmp ne ptr %r6532, null
  br i1 %r6533, label %error, label %ok6531
ok6531:
  %r6534 = call ptr @rt(i32 73, ptr @s117, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6535 = call ptr @rt(i32 8, ptr %r6530, ptr %r6534, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6535, ptr %b_short_6527
  br label %end6527
end6527:
  %r6536 = load ptr, ptr %b_short_6527
  store ptr %r6536, ptr %b_short_6537
  %r6538 = call i1 @truth(ptr %r6536)
  br i1 %r6538, label %rhs6537, label %end6537
rhs6537:
  %r6539 = call ptr @rt(i32 51, ptr @s1202, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6540 = call ptr @f_word(ptr %r6539)
  %r6542 = load ptr, ptr @br_error
  %r6543 = icmp ne ptr %r6542, null
  br i1 %r6543, label %error, label %ok6541
ok6541:
  %r6544 = call ptr @rt(i32 73, ptr @s1308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6545 = call ptr @rt(i32 8, ptr %r6540, ptr %r6544, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6545, ptr %b_short_6537
  br label %end6537
end6537:
  %r6546 = load ptr, ptr %b_short_6537
  %r6547 = call i1 @truth(ptr %r6546)
  br i1 %r6547, label %yes6519, label %no6519
yes6519:
  %r6548 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6549 = call ptr @f_word(ptr %r6548)
  %r6551 = load ptr, ptr @br_error
  %r6552 = icmp ne ptr %r6551, null
  br i1 %r6552, label %error, label %ok6550
ok6550:
  store ptr %r6549, ptr %b_base_name
  %r6554 = load ptr, ptr @b_locals
  %r6555 = load ptr, ptr %b_base_name
  %r6556 = call ptr @rt(i32 35, ptr %r6554, ptr %r6555, ptr null, ptr null, ptr null, ptr null)
  %r6557 = call i1 @truth(ptr %r6556)
  br i1 %r6557, label %yes6553, label %no6553
yes6553:
  %r6558 = load ptr, ptr %b_narrowed_field
  %r6559 = load ptr, ptr @b_locals
  %r6560 = load ptr, ptr %b_base_name
  %r6561 = call ptr @rt(i32 31, ptr %r6559, ptr %r6560, ptr null, ptr null, ptr null, ptr null)
  %r6562 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6563 = call ptr @rt(i32 3, ptr %r6561, ptr %r6562, ptr null, ptr null, ptr null, ptr null)
  %r6564 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6565 = call ptr @f_word(ptr %r6564)
  %r6567 = load ptr, ptr @br_error
  %r6568 = icmp ne ptr %r6567, null
  br i1 %r6568, label %error, label %ok6566
ok6566:
  %r6569 = call ptr @rt(i32 3, ptr %r6563, ptr %r6565, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6569, ptr %b_narrowed_field
  br label %done6553
no6553:
  br label %done6553
done6553:
  %r6571 = load ptr, ptr @b_globals
  %r6572 = load ptr, ptr %b_base_name
  %r6573 = call ptr @rt(i32 35, ptr %r6571, ptr %r6572, ptr null, ptr null, ptr null, ptr null)
  %r6574 = call i1 @truth(ptr %r6573)
  br i1 %r6574, label %yes6570, label %no6570
yes6570:
  %r6575 = load ptr, ptr %b_narrowed_field
  %r6576 = load ptr, ptr @b_globals
  %r6577 = load ptr, ptr %b_base_name
  %r6578 = call ptr @rt(i32 31, ptr %r6576, ptr %r6577, ptr null, ptr null, ptr null, ptr null)
  %r6579 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6580 = call ptr @rt(i32 3, ptr %r6578, ptr %r6579, ptr null, ptr null, ptr null, ptr null)
  %r6581 = call ptr @rt(i32 51, ptr @s2609, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6582 = call ptr @f_word(ptr %r6581)
  %r6584 = load ptr, ptr @br_error
  %r6585 = icmp ne ptr %r6584, null
  br i1 %r6585, label %error, label %ok6583
ok6583:
  %r6586 = call ptr @rt(i32 3, ptr %r6580, ptr %r6582, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6586, ptr %b_narrowed_field
  br label %done6570
no6570:
  br label %done6570
done6570:
  %r6588 = load ptr, ptr @b_fields
  %r6589 = load ptr, ptr %b_narrowed_field
  %r6590 = call ptr @rt(i32 35, ptr %r6588, ptr %r6589, ptr null, ptr null, ptr null, ptr null)
  %r6591 = call i1 @truth(ptr %r6590)
  br i1 %r6591, label %yes6587, label %no6587
yes6587:
  %r6592 = load ptr, ptr %b_original_field
  %r6593 = load ptr, ptr @b_fields
  %r6594 = load ptr, ptr %b_narrowed_field
  %r6595 = call ptr @rt(i32 31, ptr %r6593, ptr %r6594, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6595, ptr %b_original_field
  %r6596 = load ptr, ptr @b_fields
  %r6597 = load ptr, ptr %b_narrowed_field
  %r6598 = call ptr @rt(i32 31, ptr %r6596, ptr %r6597, ptr null, ptr null, ptr null, ptr null)
  %r6599 = load ptr, ptr %b_original_field
  %r6600 = call ptr @f_optional(ptr %r6599)
  %r6602 = load ptr, ptr @br_error
  %r6603 = icmp ne ptr %r6602, null
  br i1 %r6603, label %error, label %ok6601
ok6601:
  %r6604 = call ptr @rt(i32 56, ptr %r6596, ptr %r6597, ptr %r6600, ptr null, ptr null, ptr null)
  br label %done6587
no6587:
  br label %done6587
done6587:
  br label %done6519
no6519:
  br label %done6519
done6519:
  %r6606 = load ptr, ptr @b_target
  %r6607 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6608 = call ptr @rt(i32 8, ptr %r6606, ptr %r6607, ptr null, ptr null, ptr null, ptr null)
  %r6609 = call i1 @truth(ptr %r6608)
  br i1 %r6609, label %yes6605, label %no6605
yes6605:
  %r6610 = load ptr, ptr %b_cond
  %r6611 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6612 = call ptr @rt(i32 31, ptr %r6610, ptr %r6611, ptr null, ptr null, ptr null, ptr null)
  %r6614 = call ptr @rt(i32 73, ptr @s6613, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6615 = load ptr, ptr %b_id
  %r6616 = call ptr @rt(i32 3, ptr %r6614, ptr %r6615, ptr null, ptr null, ptr null, ptr null)
  %r6618 = call ptr @rt(i32 73, ptr @s6617, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6619 = load ptr, ptr %b_id
  %r6620 = call ptr @rt(i32 3, ptr %r6618, ptr %r6619, ptr null, ptr null, ptr null, ptr null)
  %r6621 = call ptr @f_branch(ptr %r6612, ptr %r6616, ptr %r6620)
  %r6623 = load ptr, ptr @br_error
  %r6624 = icmp ne ptr %r6623, null
  br i1 %r6624, label %error, label %ok6622
ok6622:
  %r6625 = call ptr @rt(i32 73, ptr @s6613, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6626 = load ptr, ptr %b_id
  %r6627 = call ptr @rt(i32 3, ptr %r6625, ptr %r6626, ptr null, ptr null, ptr null, ptr null)
  %r6628 = call ptr @f_mark_block(ptr %r6627)
  %r6630 = load ptr, ptr @br_error
  %r6631 = icmp ne ptr %r6630, null
  br i1 %r6631, label %error, label %ok6629
ok6629:
  br label %done6605
no6605:
  %r6633 = call ptr @rt(i32 73, ptr @s6632, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6634 = load ptr, ptr %b_cond
  %r6635 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6636 = call ptr @rt(i32 31, ptr %r6634, ptr %r6635, ptr null, ptr null, ptr null, ptr null)
  %r6637 = call ptr @rt(i32 3, ptr %r6633, ptr %r6636, ptr null, ptr null, ptr null, ptr null)
  %r6639 = call ptr @rt(i32 73, ptr @s6638, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6640 = call ptr @rt(i32 3, ptr %r6637, ptr %r6639, ptr null, ptr null, ptr null, ptr null)
  %r6641 = call ptr @f_emit(ptr %r6640)
  %r6643 = load ptr, ptr @br_error
  %r6644 = icmp ne ptr %r6643, null
  br i1 %r6644, label %error, label %ok6642
ok6642:
  br label %done6605
done6605:
  %r6645 = load ptr, ptr %b_level
  %r6646 = call ptr @f_suite(ptr %r6645)
  %r6648 = load ptr, ptr @br_error
  %r6649 = icmp ne ptr %r6648, null
  br i1 %r6649, label %error, label %ok6647
ok6647:
  %r6651 = load ptr, ptr %b_original_field
  %r6652 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6653 = call ptr @rt(i32 0, ptr %r6651, ptr %r6652, ptr null, ptr null, ptr null, ptr null)
  %r6654 = call i1 @truth(ptr %r6653)
  br i1 %r6654, label %yes6650, label %no6650
yes6650:
  %r6655 = load ptr, ptr @b_fields
  %r6656 = load ptr, ptr %b_narrowed_field
  %r6657 = call ptr @rt(i32 31, ptr %r6655, ptr %r6656, ptr null, ptr null, ptr null, ptr null)
  %r6658 = load ptr, ptr %b_original_field
  %r6659 = call ptr @rt(i32 56, ptr %r6655, ptr %r6656, ptr %r6658, ptr null, ptr null, ptr null)
  br label %done6650
no6650:
  br label %done6650
done6650:
  %r6661 = load ptr, ptr %b_old
  %r6662 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6663 = call ptr @rt(i32 0, ptr %r6661, ptr %r6662, ptr null, ptr null, ptr null, ptr null)
  %r6664 = call i1 @truth(ptr %r6663)
  br i1 %r6664, label %yes6660, label %no6660
yes6660:
  %r6666 = load ptr, ptr @b_locals
  %r6667 = load ptr, ptr %b_narrowed
  %r6668 = call ptr @rt(i32 35, ptr %r6666, ptr %r6667, ptr null, ptr null, ptr null, ptr null)
  %r6669 = call i1 @truth(ptr %r6668)
  br i1 %r6669, label %yes6665, label %no6665
yes6665:
  %r6670 = load ptr, ptr @b_locals
  %r6671 = load ptr, ptr %b_narrowed
  %r6672 = call ptr @rt(i32 31, ptr %r6670, ptr %r6671, ptr null, ptr null, ptr null, ptr null)
  %r6673 = load ptr, ptr %b_old
  %r6674 = call ptr @rt(i32 56, ptr %r6670, ptr %r6671, ptr %r6673, ptr null, ptr null, ptr null)
  br label %done6665
no6665:
  %r6675 = load ptr, ptr @b_globals
  %r6676 = load ptr, ptr %b_narrowed
  %r6677 = call ptr @rt(i32 31, ptr %r6675, ptr %r6676, ptr null, ptr null, ptr null, ptr null)
  %r6678 = load ptr, ptr %b_old
  %r6679 = call ptr @rt(i32 56, ptr %r6675, ptr %r6676, ptr %r6678, ptr null, ptr null, ptr null)
  br label %done6665
done6665:
  br label %done6660
no6660:
  br label %done6660
done6660:
  %r6681 = load ptr, ptr @b_target
  %r6682 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6683 = call ptr @rt(i32 8, ptr %r6681, ptr %r6682, ptr null, ptr null, ptr null, ptr null)
  %r6684 = call i1 @truth(ptr %r6683)
  br i1 %r6684, label %yes6680, label %no6680
yes6680:
  %r6686 = call ptr @rt(i32 73, ptr @s6685, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6687 = load ptr, ptr %b_id
  %r6688 = call ptr @rt(i32 3, ptr %r6686, ptr %r6687, ptr null, ptr null, ptr null, ptr null)
  %r6689 = call ptr @f_jump(ptr %r6688)
  %r6691 = load ptr, ptr @br_error
  %r6692 = icmp ne ptr %r6691, null
  br i1 %r6692, label %error, label %ok6690
ok6690:
  %r6693 = call ptr @rt(i32 73, ptr @s6617, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6694 = load ptr, ptr %b_id
  %r6695 = call ptr @rt(i32 3, ptr %r6693, ptr %r6694, ptr null, ptr null, ptr null, ptr null)
  %r6696 = call ptr @f_mark_block(ptr %r6695)
  %r6698 = load ptr, ptr @br_error
  %r6699 = icmp ne ptr %r6698, null
  br i1 %r6699, label %error, label %ok6697
ok6697:
  br label %done6680
no6680:
  %r6700 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6701 = call ptr @f_emit(ptr %r6700)
  %r6703 = load ptr, ptr @br_error
  %r6704 = icmp ne ptr %r6703, null
  br i1 %r6704, label %error, label %ok6702
ok6702:
  br label %done6680
done6680:
  %r6706 = call ptr @f_depth()
  %r6708 = load ptr, ptr @br_error
  %r6709 = icmp ne ptr %r6708, null
  br i1 %r6709, label %error, label %ok6707
ok6707:
  %r6710 = load ptr, ptr %b_level
  %r6711 = call double @br_float(ptr %r6706)
  %r6712 = call double @br_float(ptr %r6710)
  %r6713 = fcmp oeq double %r6711, %r6712
  %r6714 = call ptr @br_bool(i1 %r6713)
  store ptr %r6714, ptr %b_short_6715
  %r6716 = call i1 @truth(ptr %r6714)
  br i1 %r6716, label %rhs6715, label %end6715
rhs6715:
  %r6718 = call ptr @rt(i32 73, ptr @s6717, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6719 = call ptr @f_eat(ptr %r6718)
  %r6721 = load ptr, ptr @br_error
  %r6722 = icmp ne ptr %r6721, null
  br i1 %r6722, label %error, label %ok6720
ok6720:
  store ptr %r6719, ptr %b_short_6715
  br label %end6715
end6715:
  %r6723 = load ptr, ptr %b_short_6715
  %r6724 = call i1 @truth(ptr %r6723)
  br i1 %r6724, label %yes6705, label %no6705
yes6705:
  %r6726 = load ptr, ptr @b_target
  %r6727 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6728 = call ptr @rt(i32 0, ptr %r6726, ptr %r6727, ptr null, ptr null, ptr null, ptr null)
  %r6729 = call i1 @truth(ptr %r6728)
  br i1 %r6729, label %yes6725, label %no6725
yes6725:
  %r6731 = call ptr @rt(i32 73, ptr @s6730, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6732 = call ptr @f_emit(ptr %r6731)
  %r6734 = load ptr, ptr @br_error
  %r6735 = icmp ne ptr %r6734, null
  br i1 %r6735, label %error, label %ok6733
ok6733:
  br label %done6725
no6725:
  br label %done6725
done6725:
  %r6736 = load ptr, ptr %b_level
  %r6737 = call ptr @f_suite(ptr %r6736)
  %r6739 = load ptr, ptr @br_error
  %r6740 = icmp ne ptr %r6739, null
  br i1 %r6740, label %error, label %ok6738
ok6738:
  %r6742 = load ptr, ptr @b_target
  %r6743 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6744 = call ptr @rt(i32 0, ptr %r6742, ptr %r6743, ptr null, ptr null, ptr null, ptr null)
  %r6745 = call i1 @truth(ptr %r6744)
  br i1 %r6745, label %yes6741, label %no6741
yes6741:
  %r6746 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6747 = call ptr @f_emit(ptr %r6746)
  %r6749 = load ptr, ptr @br_error
  %r6750 = icmp ne ptr %r6749, null
  br i1 %r6750, label %error, label %ok6748
ok6748:
  br label %done6741
no6741:
  br label %done6741
done6741:
  br label %done6705
no6705:
  br label %done6705
done6705:
  %r6752 = load ptr, ptr @b_target
  %r6753 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6754 = call ptr @rt(i32 8, ptr %r6752, ptr %r6753, ptr null, ptr null, ptr null, ptr null)
  %r6755 = call i1 @truth(ptr %r6754)
  br i1 %r6755, label %yes6751, label %no6751
yes6751:
  %r6756 = call ptr @rt(i32 73, ptr @s6685, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6757 = load ptr, ptr %b_id
  %r6758 = call ptr @rt(i32 3, ptr %r6756, ptr %r6757, ptr null, ptr null, ptr null, ptr null)
  %r6759 = call ptr @f_jump(ptr %r6758)
  %r6761 = load ptr, ptr @br_error
  %r6762 = icmp ne ptr %r6761, null
  br i1 %r6762, label %error, label %ok6760
ok6760:
  %r6763 = call ptr @rt(i32 73, ptr @s6685, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6764 = load ptr, ptr %b_id
  %r6765 = call ptr @rt(i32 3, ptr %r6763, ptr %r6764, ptr null, ptr null, ptr null, ptr null)
  %r6766 = call ptr @f_mark_block(ptr %r6765)
  %r6768 = load ptr, ptr @br_error
  %r6769 = icmp ne ptr %r6768, null
  br i1 %r6769, label %error, label %ok6767
ok6767:
  br label %done6751
no6751:
  br label %done6751
done6751:
  ret ptr null
error:
  ret ptr null
}
@s6786 = private unnamed_addr constant [4 x i8] c"for\00"
@s6795 = private unnamed_addr constant [3 x i8] c"in\00"
@s6813 = private unnamed_addr constant [14 x i8] c"expected list\00"
@s6827 = private unnamed_addr constant [9 x i8] c"snapshot\00"
@s6840 = private unnamed_addr constant [23 x i8] c"call i64 @br_size(ptr \00"
@s6853 = private unnamed_addr constant [24 x i8] c"call ptr @br_items(ptr \00"
@s6881 = private unnamed_addr constant [15 x i8] c"foreach(var b_\00"
@s6885 = private unnamed_addr constant [5 x i8] c" in \00"
@s6892 = private unnamed_addr constant [13 x i8] c".ToArray()){\00"
@s6899 = private unnamed_addr constant [13 x i8] c"for(const b_\00"
@s6903 = private unnamed_addr constant [16 x i8] c" of Array.from(\00"
@s6910 = private unnamed_addr constant [4 x i8] c")){\00"
@s6919 = private unnamed_addr constant [5 x i8] c"loop\00"
@s6925 = private unnamed_addr constant [7 x i8] c"repeat\00"
@s6936 = private unnamed_addr constant [6 x i8] c"times\00"
@s6943 = private unnamed_addr constant [6 x i8] c"floor\00"
@s6960 = private unnamed_addr constant [5 x i8] c"for(\00"
@s6972 = private unnamed_addr constant [3 x i8] c" i\00"
@s6977 = private unnamed_addr constant [5 x i8] c"=0,n\00"
@s6986 = private unnamed_addr constant [3 x i8] c";i\00"
@s6991 = private unnamed_addr constant [3 x i8] c"<n\00"
@s6996 = private unnamed_addr constant [5 x i8] c";++i\00"
@s7001 = private unnamed_addr constant [3 x i8] c"){\00"
@s7019 = private unnamed_addr constant [7 x i8] c"%index\00"
@s7027 = private unnamed_addr constant [14 x i8] c" = alloca i64\00"
@s7031 = private unnamed_addr constant [20 x i8] c"  store i64 0, ptr \00"
@s7041 = private unnamed_addr constant [6 x i8] c"while\00"
@s7052 = private unnamed_addr constant [7 x i8] c"index_\00"
@s7071 = private unnamed_addr constant [5 x i8] c"test\00"
@s7107 = private unnamed_addr constant [7 x i8] c"while(\00"
@s7127 = private unnamed_addr constant [15 x i8] c"load i64, ptr \00"
@s7135 = private unnamed_addr constant [14 x i8] c"icmp ult i64 \00"
@s7150 = private unnamed_addr constant [14 x i8] c", label %loop\00"
@s7155 = private unnamed_addr constant [14 x i8] c", label %exit\00"
@s7171 = private unnamed_addr constant [33 x i8] c"getelementptr inbounds ptr, ptr \00"
@s7175 = private unnamed_addr constant [7 x i8] c", i64 \00"
@s7226 = private unnamed_addr constant [5 x i8] c"exit\00"
@s7263 = private unnamed_addr constant [13 x i8] c"add nuw i64 \00"
@s7267 = private unnamed_addr constant [4 x i8] c", 1\00"
@s7274 = private unnamed_addr constant [13 x i8] c"  store i64 \00"
define ptr @f_iteration(ptr %p0, ptr %p1) {
  %b_level = alloca ptr
  %b_kind = alloca ptr
  %b_id = alloca ptr
  %b_index = alloca ptr
  %b_data_ptr = alloca ptr
  %b_limit = alloca ptr
  %b_name = alloca ptr
  %b_values = alloca ptr
  %b_short_6922 = alloca ptr
  %b_count = alloca ptr
  %b_short_7044 = alloca ptr
  %b_test = alloca ptr
  %b_cond = alloca ptr
  %b_position = alloca ptr
  %b_inside = alloca ptr
  %b_cell = alloca ptr
  %b_prev = alloca ptr
  %b_after = alloca ptr
  %b_short_7290 = alloca ptr
  store ptr %p0, ptr %b_level
  store ptr %p1, ptr %b_kind
  %r6770 = call ptr @f_unique()
  %r6772 = load ptr, ptr @br_error
  %r6773 = icmp ne ptr %r6772, null
  br i1 %r6773, label %error, label %ok6771
ok6771:
  store ptr %r6770, ptr %b_id
  %r6774 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6774, ptr %b_index
  %r6775 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6775, ptr %b_data_ptr
  %r6776 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6776, ptr %b_limit
  %r6777 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6777, ptr %b_name
  %r6778 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6779 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6780 = call ptr @f_Value(ptr %r6778, ptr %r6779)
  %r6782 = load ptr, ptr @br_error
  %r6783 = icmp ne ptr %r6782, null
  br i1 %r6783, label %error, label %ok6781
ok6781:
  store ptr %r6780, ptr %b_values
  %r6785 = load ptr, ptr %b_kind
  %r6787 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6788 = call ptr @rt(i32 8, ptr %r6785, ptr %r6787, ptr null, ptr null, ptr null, ptr null)
  %r6789 = call i1 @truth(ptr %r6788)
  br i1 %r6789, label %yes6784, label %no6784
yes6784:
  %r6790 = load ptr, ptr %b_name
  %r6791 = call ptr @f_ident()
  %r6793 = load ptr, ptr @br_error
  %r6794 = icmp ne ptr %r6793, null
  br i1 %r6794, label %error, label %ok6792
ok6792:
  store ptr %r6791, ptr %b_name
  %r6796 = call ptr @rt(i32 73, ptr @s6795, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6797 = call ptr @f_need(ptr %r6796)
  %r6799 = load ptr, ptr @br_error
  %r6800 = icmp ne ptr %r6799, null
  br i1 %r6800, label %error, label %ok6798
ok6798:
  %r6801 = load ptr, ptr %b_values
  %r6802 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6803 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6804 = call ptr @f_expression(ptr %r6802, ptr %r6803)
  %r6806 = load ptr, ptr @br_error
  %r6807 = icmp ne ptr %r6806, null
  br i1 %r6807, label %error, label %ok6805
ok6805:
  store ptr %r6804, ptr %b_values
  %r6808 = load ptr, ptr %b_values
  %r6809 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6810 = call ptr @rt(i32 31, ptr %r6808, ptr %r6809, ptr null, ptr null, ptr null, ptr null)
  %r6811 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6812 = call ptr @rt(i32 70, ptr %r6810, ptr %r6811, ptr null, ptr null, ptr null, ptr null)
  %r6814 = call ptr @rt(i32 73, ptr @s6813, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6815 = call ptr @f_check(ptr %r6812, ptr %r6814)
  %r6817 = load ptr, ptr @br_error
  %r6818 = icmp ne ptr %r6817, null
  br i1 %r6818, label %error, label %ok6816
ok6816:
  %r6820 = load ptr, ptr @b_target
  %r6821 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6822 = call ptr @rt(i32 8, ptr %r6820, ptr %r6821, ptr null, ptr null, ptr null, ptr null)
  %r6823 = call i1 @truth(ptr %r6822)
  br i1 %r6823, label %yes6819, label %no6819
yes6819:
  %r6824 = load ptr, ptr %b_values
  %r6825 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6826 = call ptr @rt(i32 31, ptr %r6824, ptr %r6825, ptr null, ptr null, ptr null, ptr null)
  %r6828 = call ptr @rt(i32 73, ptr @s6827, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6829 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6830 = load ptr, ptr %b_values
  %r6831 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6832 = call ptr @rt(i32 31, ptr %r6830, ptr %r6831, ptr null, ptr null, ptr null, ptr null)
  %r6833 = call ptr @rt(i32 55, ptr %r6829, ptr %r6832, ptr %r6832, ptr null, ptr null, ptr null)
  %r6834 = call ptr @f_runtime(ptr %r6828, ptr %r6829)
  %r6836 = load ptr, ptr @br_error
  %r6837 = icmp ne ptr %r6836, null
  br i1 %r6837, label %error, label %ok6835
ok6835:
  %r6838 = call ptr @rt(i32 56, ptr %r6824, ptr %r6825, ptr %r6834, ptr null, ptr null, ptr null)
  %r6839 = load ptr, ptr %b_limit
  %r6841 = call ptr @rt(i32 73, ptr @s6840, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6842 = load ptr, ptr %b_values
  %r6843 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6844 = call ptr @rt(i32 31, ptr %r6842, ptr %r6843, ptr null, ptr null, ptr null, ptr null)
  %r6845 = call ptr @rt(i32 3, ptr %r6841, ptr %r6844, ptr null, ptr null, ptr null, ptr null)
  %r6846 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6847 = call ptr @rt(i32 3, ptr %r6845, ptr %r6846, ptr null, ptr null, ptr null, ptr null)
  %r6848 = call ptr @f_ins(ptr %r6847)
  %r6850 = load ptr, ptr @br_error
  %r6851 = icmp ne ptr %r6850, null
  br i1 %r6851, label %error, label %ok6849
ok6849:
  store ptr %r6848, ptr %b_limit
  %r6852 = load ptr, ptr %b_data_ptr
  %r6854 = call ptr @rt(i32 73, ptr @s6853, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6855 = load ptr, ptr %b_values
  %r6856 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6857 = call ptr @rt(i32 31, ptr %r6855, ptr %r6856, ptr null, ptr null, ptr null, ptr null)
  %r6858 = call ptr @rt(i32 3, ptr %r6854, ptr %r6857, ptr null, ptr null, ptr null, ptr null)
  %r6859 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6860 = call ptr @rt(i32 3, ptr %r6858, ptr %r6859, ptr null, ptr null, ptr null, ptr null)
  %r6861 = call ptr @f_ins(ptr %r6860)
  %r6863 = load ptr, ptr @br_error
  %r6864 = icmp ne ptr %r6863, null
  br i1 %r6864, label %error, label %ok6862
ok6862:
  store ptr %r6861, ptr %b_data_ptr
  br label %done6819
no6819:
  %r6865 = load ptr, ptr @b_locals
  %r6866 = load ptr, ptr %b_name
  %r6867 = call ptr @rt(i32 31, ptr %r6865, ptr %r6866, ptr null, ptr null, ptr null, ptr null)
  %r6868 = load ptr, ptr %b_values
  %r6869 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6870 = call ptr @rt(i32 31, ptr %r6868, ptr %r6869, ptr null, ptr null, ptr null, ptr null)
  %r6871 = call ptr @f_element_of(ptr %r6870)
  %r6873 = load ptr, ptr @br_error
  %r6874 = icmp ne ptr %r6873, null
  br i1 %r6874, label %error, label %ok6872
ok6872:
  %r6875 = call ptr @rt(i32 56, ptr %r6865, ptr %r6866, ptr %r6871, ptr null, ptr null, ptr null)
  %r6877 = load ptr, ptr @b_target
  %r6878 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6879 = call ptr @rt(i32 8, ptr %r6877, ptr %r6878, ptr null, ptr null, ptr null, ptr null)
  %r6880 = call i1 @truth(ptr %r6879)
  br i1 %r6880, label %yes6876, label %no6876
yes6876:
  %r6882 = call ptr @rt(i32 73, ptr @s6881, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6883 = load ptr, ptr %b_name
  %r6884 = call ptr @rt(i32 3, ptr %r6882, ptr %r6883, ptr null, ptr null, ptr null, ptr null)
  %r6886 = call ptr @rt(i32 73, ptr @s6885, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6887 = call ptr @rt(i32 3, ptr %r6884, ptr %r6886, ptr null, ptr null, ptr null, ptr null)
  %r6888 = load ptr, ptr %b_values
  %r6889 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6890 = call ptr @rt(i32 31, ptr %r6888, ptr %r6889, ptr null, ptr null, ptr null, ptr null)
  %r6891 = call ptr @rt(i32 3, ptr %r6887, ptr %r6890, ptr null, ptr null, ptr null, ptr null)
  %r6893 = call ptr @rt(i32 73, ptr @s6892, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6894 = call ptr @rt(i32 3, ptr %r6891, ptr %r6893, ptr null, ptr null, ptr null, ptr null)
  %r6895 = call ptr @f_emit(ptr %r6894)
  %r6897 = load ptr, ptr @br_error
  %r6898 = icmp ne ptr %r6897, null
  br i1 %r6898, label %error, label %ok6896
ok6896:
  br label %done6876
no6876:
  %r6900 = call ptr @rt(i32 73, ptr @s6899, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6901 = load ptr, ptr %b_name
  %r6902 = call ptr @rt(i32 3, ptr %r6900, ptr %r6901, ptr null, ptr null, ptr null, ptr null)
  %r6904 = call ptr @rt(i32 73, ptr @s6903, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6905 = call ptr @rt(i32 3, ptr %r6902, ptr %r6904, ptr null, ptr null, ptr null, ptr null)
  %r6906 = load ptr, ptr %b_values
  %r6907 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6908 = call ptr @rt(i32 31, ptr %r6906, ptr %r6907, ptr null, ptr null, ptr null, ptr null)
  %r6909 = call ptr @rt(i32 3, ptr %r6905, ptr %r6908, ptr null, ptr null, ptr null, ptr null)
  %r6911 = call ptr @rt(i32 73, ptr @s6910, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6912 = call ptr @rt(i32 3, ptr %r6909, ptr %r6911, ptr null, ptr null, ptr null, ptr null)
  %r6913 = call ptr @f_emit(ptr %r6912)
  %r6915 = load ptr, ptr @br_error
  %r6916 = icmp ne ptr %r6915, null
  br i1 %r6916, label %error, label %ok6914
ok6914:
  br label %done6876
done6876:
  br label %done6819
done6819:
  br label %done6784
no6784:
  br label %done6784
done6784:
  %r6918 = load ptr, ptr %b_kind
  %r6920 = call ptr @rt(i32 73, ptr @s6919, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6921 = call ptr @rt(i32 8, ptr %r6918, ptr %r6920, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6921, ptr %b_short_6922
  %r6923 = call i1 @truth(ptr %r6921)
  br i1 %r6923, label %end6922, label %rhs6922
rhs6922:
  %r6924 = load ptr, ptr %b_kind
  %r6926 = call ptr @rt(i32 73, ptr @s6925, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6927 = call ptr @rt(i32 8, ptr %r6924, ptr %r6926, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6927, ptr %b_short_6922
  br label %end6922
end6922:
  %r6928 = load ptr, ptr %b_short_6922
  %r6929 = call i1 @truth(ptr %r6928)
  br i1 %r6929, label %yes6917, label %no6917
yes6917:
  %r6930 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6931 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6932 = call ptr @f_expression(ptr %r6930, ptr %r6931)
  %r6934 = load ptr, ptr @br_error
  %r6935 = icmp ne ptr %r6934, null
  br i1 %r6935, label %error, label %ok6933
ok6933:
  store ptr %r6932, ptr %b_count
  %r6937 = call ptr @rt(i32 73, ptr @s6936, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6938 = call ptr @f_need(ptr %r6937)
  %r6940 = load ptr, ptr @br_error
  %r6941 = icmp ne ptr %r6940, null
  br i1 %r6941, label %error, label %ok6939
ok6939:
  %r6942 = load ptr, ptr %b_limit
  %r6944 = call ptr @rt(i32 73, ptr @s6943, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6945 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6946 = load ptr, ptr %b_count
  %r6947 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6948 = call ptr @rt(i32 31, ptr %r6946, ptr %r6947, ptr null, ptr null, ptr null, ptr null)
  %r6949 = call ptr @rt(i32 55, ptr %r6945, ptr %r6948, ptr %r6948, ptr null, ptr null, ptr null)
  %r6950 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6951 = call ptr @f_external(ptr %r6944, ptr %r6945, ptr %r6950)
  %r6953 = load ptr, ptr @br_error
  %r6954 = icmp ne ptr %r6953, null
  br i1 %r6954, label %error, label %ok6952
ok6952:
  store ptr %r6951, ptr %b_limit
  %r6956 = load ptr, ptr @b_target
  %r6957 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6958 = call ptr @rt(i32 0, ptr %r6956, ptr %r6957, ptr null, ptr null, ptr null, ptr null)
  %r6959 = call i1 @truth(ptr %r6958)
  br i1 %r6959, label %yes6955, label %no6955
yes6955:
  %r6961 = call ptr @rt(i32 73, ptr @s6960, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6962 = load ptr, ptr @b_target
  %r6963 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6964 = call ptr @rt(i32 8, ptr %r6962, ptr %r6963, ptr null, ptr null, ptr null, ptr null)
  %r6965 = call ptr @rt(i32 73, ptr @s2583, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6966 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6967 = call ptr @f_choose(ptr %r6964, ptr %r6965, ptr %r6966)
  %r6969 = load ptr, ptr @br_error
  %r6970 = icmp ne ptr %r6969, null
  br i1 %r6970, label %error, label %ok6968
ok6968:
  %r6971 = call ptr @rt(i32 3, ptr %r6961, ptr %r6967, ptr null, ptr null, ptr null, ptr null)
  %r6973 = call ptr @rt(i32 73, ptr @s6972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6974 = call ptr @rt(i32 3, ptr %r6971, ptr %r6973, ptr null, ptr null, ptr null, ptr null)
  %r6975 = load ptr, ptr %b_id
  %r6976 = call ptr @rt(i32 3, ptr %r6974, ptr %r6975, ptr null, ptr null, ptr null, ptr null)
  %r6978 = call ptr @rt(i32 73, ptr @s6977, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6979 = call ptr @rt(i32 3, ptr %r6976, ptr %r6978, ptr null, ptr null, ptr null, ptr null)
  %r6980 = load ptr, ptr %b_id
  %r6981 = call ptr @rt(i32 3, ptr %r6979, ptr %r6980, ptr null, ptr null, ptr null, ptr null)
  %r6982 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6983 = call ptr @rt(i32 3, ptr %r6981, ptr %r6982, ptr null, ptr null, ptr null, ptr null)
  %r6984 = load ptr, ptr %b_limit
  %r6985 = call ptr @rt(i32 3, ptr %r6983, ptr %r6984, ptr null, ptr null, ptr null, ptr null)
  %r6987 = call ptr @rt(i32 73, ptr @s6986, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6988 = call ptr @rt(i32 3, ptr %r6985, ptr %r6987, ptr null, ptr null, ptr null, ptr null)
  %r6989 = load ptr, ptr %b_id
  %r6990 = call ptr @rt(i32 3, ptr %r6988, ptr %r6989, ptr null, ptr null, ptr null, ptr null)
  %r6992 = call ptr @rt(i32 73, ptr @s6991, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6993 = call ptr @rt(i32 3, ptr %r6990, ptr %r6992, ptr null, ptr null, ptr null, ptr null)
  %r6994 = load ptr, ptr %b_id
  %r6995 = call ptr @rt(i32 3, ptr %r6993, ptr %r6994, ptr null, ptr null, ptr null, ptr null)
  %r6997 = call ptr @rt(i32 73, ptr @s6996, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r6998 = call ptr @rt(i32 3, ptr %r6995, ptr %r6997, ptr null, ptr null, ptr null, ptr null)
  %r6999 = load ptr, ptr %b_id
  %r7000 = call ptr @rt(i32 3, ptr %r6998, ptr %r6999, ptr null, ptr null, ptr null, ptr null)
  %r7002 = call ptr @rt(i32 73, ptr @s7001, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7003 = call ptr @rt(i32 3, ptr %r7000, ptr %r7002, ptr null, ptr null, ptr null, ptr null)
  %r7004 = call ptr @f_emit(ptr %r7003)
  %r7006 = load ptr, ptr @br_error
  %r7007 = icmp ne ptr %r7006, null
  br i1 %r7007, label %error, label %ok7005
ok7005:
  br label %done6955
no6955:
  br label %done6955
done6955:
  br label %done6917
no6917:
  br label %done6917
done6917:
  %r7009 = load ptr, ptr @b_target
  %r7010 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7011 = call ptr @rt(i32 8, ptr %r7009, ptr %r7010, ptr null, ptr null, ptr null, ptr null)
  %r7012 = call i1 @truth(ptr %r7011)
  br i1 %r7012, label %yes7008, label %no7008
yes7008:
  %r7014 = load ptr, ptr %b_kind
  %r7015 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7016 = call ptr @rt(i32 8, ptr %r7014, ptr %r7015, ptr null, ptr null, ptr null, ptr null)
  %r7017 = call i1 @truth(ptr %r7016)
  br i1 %r7017, label %yes7013, label %no7013
yes7013:
  %r7018 = load ptr, ptr %b_index
  %r7020 = call ptr @rt(i32 73, ptr @s7019, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7021 = load ptr, ptr %b_id
  %r7022 = call ptr @rt(i32 3, ptr %r7020, ptr %r7021, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7022, ptr %b_index
  %r7023 = load ptr, ptr @b_prologue
  %r7024 = call ptr @rt(i32 73, ptr @s2052, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7025 = load ptr, ptr %b_index
  %r7026 = call ptr @rt(i32 3, ptr %r7024, ptr %r7025, ptr null, ptr null, ptr null, ptr null)
  %r7028 = call ptr @rt(i32 73, ptr @s7027, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7029 = call ptr @rt(i32 3, ptr %r7026, ptr %r7028, ptr null, ptr null, ptr null, ptr null)
  %r7030 = call ptr @rt(i32 55, ptr %r7023, ptr %r7029, ptr null, ptr null, ptr null, ptr null)
  %r7032 = call ptr @rt(i32 73, ptr @s7031, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7033 = load ptr, ptr %b_index
  %r7034 = call ptr @rt(i32 3, ptr %r7032, ptr %r7033, ptr null, ptr null, ptr null, ptr null)
  %r7035 = call ptr @f_emit(ptr %r7034)
  %r7037 = load ptr, ptr @br_error
  %r7038 = icmp ne ptr %r7037, null
  br i1 %r7038, label %error, label %ok7036
ok7036:
  br label %done7013
no7013:
  br label %done7013
done7013:
  %r7040 = load ptr, ptr %b_kind
  %r7042 = call ptr @rt(i32 73, ptr @s7041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7043 = call ptr @rt(i32 0, ptr %r7040, ptr %r7042, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7043, ptr %b_short_7044
  %r7045 = call i1 @truth(ptr %r7043)
  br i1 %r7045, label %rhs7044, label %end7044
rhs7044:
  %r7046 = load ptr, ptr %b_kind
  %r7047 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7048 = call ptr @rt(i32 0, ptr %r7046, ptr %r7047, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7048, ptr %b_short_7044
  br label %end7044
end7044:
  %r7049 = load ptr, ptr %b_short_7044
  %r7050 = call i1 @truth(ptr %r7049)
  br i1 %r7050, label %yes7039, label %no7039
yes7039:
  %r7051 = load ptr, ptr %b_index
  %r7053 = call ptr @rt(i32 73, ptr @s7052, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7054 = load ptr, ptr %b_id
  %r7055 = call ptr @rt(i32 3, ptr %r7053, ptr %r7054, ptr null, ptr null, ptr null, ptr null)
  %r7056 = call ptr @f_local_slot(ptr %r7055)
  %r7058 = load ptr, ptr @br_error
  %r7059 = icmp ne ptr %r7058, null
  br i1 %r7059, label %error, label %ok7057
ok7057:
  store ptr %r7056, ptr %b_index
  %r7060 = load ptr, ptr %b_index
  %r7061 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7062 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7063 = call ptr @f_literal(ptr %r7061, ptr %r7062)
  %r7065 = load ptr, ptr @br_error
  %r7066 = icmp ne ptr %r7065, null
  br i1 %r7066, label %error, label %ok7064
ok7064:
  %r7067 = call ptr @f_store(ptr %r7060, ptr %r7063)
  %r7069 = load ptr, ptr @br_error
  %r7070 = icmp ne ptr %r7069, null
  br i1 %r7070, label %error, label %ok7068
ok7068:
  br label %done7039
no7039:
  br label %done7039
done7039:
  %r7072 = call ptr @rt(i32 73, ptr @s7071, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7073 = load ptr, ptr %b_id
  %r7074 = call ptr @rt(i32 3, ptr %r7072, ptr %r7073, ptr null, ptr null, ptr null, ptr null)
  %r7075 = call ptr @f_jump(ptr %r7074)
  %r7077 = load ptr, ptr @br_error
  %r7078 = icmp ne ptr %r7077, null
  br i1 %r7078, label %error, label %ok7076
ok7076:
  %r7079 = call ptr @rt(i32 73, ptr @s7071, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7080 = load ptr, ptr %b_id
  %r7081 = call ptr @rt(i32 3, ptr %r7079, ptr %r7080, ptr null, ptr null, ptr null, ptr null)
  %r7082 = call ptr @f_mark_block(ptr %r7081)
  %r7084 = load ptr, ptr @br_error
  %r7085 = icmp ne ptr %r7084, null
  br i1 %r7085, label %error, label %ok7083
ok7083:
  br label %done7008
no7008:
  br label %done7008
done7008:
  %r7086 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7086, ptr %b_test
  %r7088 = load ptr, ptr %b_kind
  %r7089 = call ptr @rt(i32 73, ptr @s7041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7090 = call ptr @rt(i32 8, ptr %r7088, ptr %r7089, ptr null, ptr null, ptr null, ptr null)
  %r7091 = call i1 @truth(ptr %r7090)
  br i1 %r7091, label %yes7087, label %no7087
yes7087:
  %r7092 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7093 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7094 = call ptr @f_expression(ptr %r7092, ptr %r7093)
  %r7096 = load ptr, ptr @br_error
  %r7097 = icmp ne ptr %r7096, null
  br i1 %r7097, label %error, label %ok7095
ok7095:
  store ptr %r7094, ptr %b_cond
  %r7098 = load ptr, ptr %b_test
  %r7099 = load ptr, ptr %b_cond
  %r7100 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7101 = call ptr @rt(i32 31, ptr %r7099, ptr %r7100, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7101, ptr %b_test
  %r7103 = load ptr, ptr @b_target
  %r7104 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7105 = call ptr @rt(i32 0, ptr %r7103, ptr %r7104, ptr null, ptr null, ptr null, ptr null)
  %r7106 = call i1 @truth(ptr %r7105)
  br i1 %r7106, label %yes7102, label %no7102
yes7102:
  %r7108 = call ptr @rt(i32 73, ptr @s7107, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7109 = load ptr, ptr %b_test
  %r7110 = call ptr @rt(i32 3, ptr %r7108, ptr %r7109, ptr null, ptr null, ptr null, ptr null)
  %r7111 = call ptr @rt(i32 73, ptr @s7001, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7112 = call ptr @rt(i32 3, ptr %r7110, ptr %r7111, ptr null, ptr null, ptr null, ptr null)
  %r7113 = call ptr @f_emit(ptr %r7112)
  %r7115 = load ptr, ptr @br_error
  %r7116 = icmp ne ptr %r7115, null
  br i1 %r7116, label %error, label %ok7114
ok7114:
  br label %done7102
no7102:
  br label %done7102
done7102:
  br label %done7087
no7087:
  br label %done7087
done7087:
  %r7118 = load ptr, ptr @b_target
  %r7119 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7120 = call ptr @rt(i32 8, ptr %r7118, ptr %r7119, ptr null, ptr null, ptr null, ptr null)
  %r7121 = call i1 @truth(ptr %r7120)
  br i1 %r7121, label %yes7117, label %no7117
yes7117:
  %r7123 = load ptr, ptr %b_kind
  %r7124 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7125 = call ptr @rt(i32 8, ptr %r7123, ptr %r7124, ptr null, ptr null, ptr null, ptr null)
  %r7126 = call i1 @truth(ptr %r7125)
  br i1 %r7126, label %yes7122, label %no7122
yes7122:
  %r7128 = call ptr @rt(i32 73, ptr @s7127, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7129 = load ptr, ptr %b_index
  %r7130 = call ptr @rt(i32 3, ptr %r7128, ptr %r7129, ptr null, ptr null, ptr null, ptr null)
  %r7131 = call ptr @f_ins(ptr %r7130)
  %r7133 = load ptr, ptr @br_error
  %r7134 = icmp ne ptr %r7133, null
  br i1 %r7134, label %error, label %ok7132
ok7132:
  store ptr %r7131, ptr %b_position
  %r7136 = call ptr @rt(i32 73, ptr @s7135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7137 = load ptr, ptr %b_position
  %r7138 = call ptr @rt(i32 3, ptr %r7136, ptr %r7137, ptr null, ptr null, ptr null, ptr null)
  %r7139 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7140 = call ptr @rt(i32 3, ptr %r7138, ptr %r7139, ptr null, ptr null, ptr null, ptr null)
  %r7141 = load ptr, ptr %b_limit
  %r7142 = call ptr @rt(i32 3, ptr %r7140, ptr %r7141, ptr null, ptr null, ptr null, ptr null)
  %r7143 = call ptr @f_ins(ptr %r7142)
  %r7145 = load ptr, ptr @br_error
  %r7146 = icmp ne ptr %r7145, null
  br i1 %r7146, label %error, label %ok7144
ok7144:
  store ptr %r7143, ptr %b_inside
  %r7147 = call ptr @rt(i32 73, ptr @s2220, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7148 = load ptr, ptr %b_inside
  %r7149 = call ptr @rt(i32 3, ptr %r7147, ptr %r7148, ptr null, ptr null, ptr null, ptr null)
  %r7151 = call ptr @rt(i32 73, ptr @s7150, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7152 = call ptr @rt(i32 3, ptr %r7149, ptr %r7151, ptr null, ptr null, ptr null, ptr null)
  %r7153 = load ptr, ptr %b_id
  %r7154 = call ptr @rt(i32 3, ptr %r7152, ptr %r7153, ptr null, ptr null, ptr null, ptr null)
  %r7156 = call ptr @rt(i32 73, ptr @s7155, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7157 = call ptr @rt(i32 3, ptr %r7154, ptr %r7156, ptr null, ptr null, ptr null, ptr null)
  %r7158 = load ptr, ptr %b_id
  %r7159 = call ptr @rt(i32 3, ptr %r7157, ptr %r7158, ptr null, ptr null, ptr null, ptr null)
  %r7160 = call ptr @f_emit(ptr %r7159)
  %r7162 = load ptr, ptr @br_error
  %r7163 = icmp ne ptr %r7162, null
  br i1 %r7163, label %error, label %ok7161
ok7161:
  %r7164 = call ptr @rt(i32 73, ptr @s6919, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7165 = load ptr, ptr %b_id
  %r7166 = call ptr @rt(i32 3, ptr %r7164, ptr %r7165, ptr null, ptr null, ptr null, ptr null)
  %r7167 = call ptr @f_mark_block(ptr %r7166)
  %r7169 = load ptr, ptr @br_error
  %r7170 = icmp ne ptr %r7169, null
  br i1 %r7170, label %error, label %ok7168
ok7168:
  %r7172 = call ptr @rt(i32 73, ptr @s7171, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7173 = load ptr, ptr %b_data_ptr
  %r7174 = call ptr @rt(i32 3, ptr %r7172, ptr %r7173, ptr null, ptr null, ptr null, ptr null)
  %r7176 = call ptr @rt(i32 73, ptr @s7175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7177 = call ptr @rt(i32 3, ptr %r7174, ptr %r7176, ptr null, ptr null, ptr null, ptr null)
  %r7178 = load ptr, ptr %b_position
  %r7179 = call ptr @rt(i32 3, ptr %r7177, ptr %r7178, ptr null, ptr null, ptr null, ptr null)
  %r7180 = call ptr @f_ins(ptr %r7179)
  %r7182 = load ptr, ptr @br_error
  %r7183 = icmp ne ptr %r7182, null
  br i1 %r7183, label %error, label %ok7181
ok7181:
  store ptr %r7180, ptr %b_cell
  %r7184 = load ptr, ptr %b_name
  %r7185 = load ptr, ptr %b_values
  %r7186 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7187 = call ptr @rt(i32 31, ptr %r7185, ptr %r7186, ptr null, ptr null, ptr null, ptr null)
  %r7188 = call ptr @f_element_of(ptr %r7187)
  %r7190 = load ptr, ptr @br_error
  %r7191 = icmp ne ptr %r7190, null
  br i1 %r7191, label %error, label %ok7189
ok7189:
  %r7192 = load ptr, ptr %b_cell
  %r7193 = call ptr @f_load(ptr %r7192)
  %r7195 = load ptr, ptr @br_error
  %r7196 = icmp ne ptr %r7195, null
  br i1 %r7196, label %error, label %ok7194
ok7194:
  %r7197 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7198 = call ptr @f_declare(ptr %r7184, ptr %r7188, ptr %r7193, ptr %r7197)
  %r7200 = load ptr, ptr @br_error
  %r7201 = icmp ne ptr %r7200, null
  br i1 %r7201, label %error, label %ok7199
ok7199:
  br label %done7122
no7122:
  %r7203 = load ptr, ptr %b_kind
  %r7204 = call ptr @rt(i32 73, ptr @s7041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7205 = call ptr @rt(i32 0, ptr %r7203, ptr %r7204, ptr null, ptr null, ptr null, ptr null)
  %r7206 = call i1 @truth(ptr %r7205)
  br i1 %r7206, label %yes7202, label %no7202
yes7202:
  %r7207 = load ptr, ptr %b_test
  %r7208 = call ptr @rt(i32 73, ptr @s92, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7209 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7210 = load ptr, ptr %b_index
  %r7211 = call ptr @f_load(ptr %r7210)
  %r7213 = load ptr, ptr @br_error
  %r7214 = icmp ne ptr %r7213, null
  br i1 %r7214, label %error, label %ok7212
ok7212:
  %r7215 = call ptr @rt(i32 55, ptr %r7209, ptr %r7211, ptr %r7211, ptr null, ptr null, ptr null)
  %r7216 = load ptr, ptr %b_limit
  %r7217 = call ptr @rt(i32 55, ptr %r7209, ptr %r7216, ptr %r7216, ptr null, ptr null, ptr null)
  %r7218 = call ptr @f_runtime(ptr %r7208, ptr %r7209)
  %r7220 = load ptr, ptr @br_error
  %r7221 = icmp ne ptr %r7220, null
  br i1 %r7221, label %error, label %ok7219
ok7219:
  store ptr %r7218, ptr %b_test
  br label %done7202
no7202:
  br label %done7202
done7202:
  %r7222 = load ptr, ptr %b_test
  %r7223 = call ptr @rt(i32 73, ptr @s6919, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7224 = load ptr, ptr %b_id
  %r7225 = call ptr @rt(i32 3, ptr %r7223, ptr %r7224, ptr null, ptr null, ptr null, ptr null)
  %r7227 = call ptr @rt(i32 73, ptr @s7226, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7228 = load ptr, ptr %b_id
  %r7229 = call ptr @rt(i32 3, ptr %r7227, ptr %r7228, ptr null, ptr null, ptr null, ptr null)
  %r7230 = call ptr @f_branch(ptr %r7222, ptr %r7225, ptr %r7229)
  %r7232 = load ptr, ptr @br_error
  %r7233 = icmp ne ptr %r7232, null
  br i1 %r7233, label %error, label %ok7231
ok7231:
  %r7234 = call ptr @rt(i32 73, ptr @s6919, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7235 = load ptr, ptr %b_id
  %r7236 = call ptr @rt(i32 3, ptr %r7234, ptr %r7235, ptr null, ptr null, ptr null, ptr null)
  %r7237 = call ptr @f_mark_block(ptr %r7236)
  %r7239 = load ptr, ptr @br_error
  %r7240 = icmp ne ptr %r7239, null
  br i1 %r7240, label %error, label %ok7238
ok7238:
  br label %done7122
done7122:
  br label %done7117
no7117:
  br label %done7117
done7117:
  %r7241 = load ptr, ptr %b_level
  %r7242 = call ptr @f_suite(ptr %r7241)
  %r7244 = load ptr, ptr @br_error
  %r7245 = icmp ne ptr %r7244, null
  br i1 %r7245, label %error, label %ok7243
ok7243:
  %r7247 = load ptr, ptr @b_target
  %r7248 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7249 = call ptr @rt(i32 8, ptr %r7247, ptr %r7248, ptr null, ptr null, ptr null, ptr null)
  %r7250 = call i1 @truth(ptr %r7249)
  br i1 %r7250, label %yes7246, label %no7246
yes7246:
  %r7252 = load ptr, ptr %b_kind
  %r7253 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7254 = call ptr @rt(i32 8, ptr %r7252, ptr %r7253, ptr null, ptr null, ptr null, ptr null)
  %r7255 = call i1 @truth(ptr %r7254)
  br i1 %r7255, label %yes7251, label %no7251
yes7251:
  %r7256 = call ptr @rt(i32 73, ptr @s7127, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7257 = load ptr, ptr %b_index
  %r7258 = call ptr @rt(i32 3, ptr %r7256, ptr %r7257, ptr null, ptr null, ptr null, ptr null)
  %r7259 = call ptr @f_ins(ptr %r7258)
  %r7261 = load ptr, ptr @br_error
  %r7262 = icmp ne ptr %r7261, null
  br i1 %r7262, label %error, label %ok7260
ok7260:
  store ptr %r7259, ptr %b_prev
  %r7264 = call ptr @rt(i32 73, ptr @s7263, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7265 = load ptr, ptr %b_prev
  %r7266 = call ptr @rt(i32 3, ptr %r7264, ptr %r7265, ptr null, ptr null, ptr null, ptr null)
  %r7268 = call ptr @rt(i32 73, ptr @s7267, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7269 = call ptr @rt(i32 3, ptr %r7266, ptr %r7268, ptr null, ptr null, ptr null, ptr null)
  %r7270 = call ptr @f_ins(ptr %r7269)
  %r7272 = load ptr, ptr @br_error
  %r7273 = icmp ne ptr %r7272, null
  br i1 %r7273, label %error, label %ok7271
ok7271:
  store ptr %r7270, ptr %b_after
  %r7275 = call ptr @rt(i32 73, ptr @s7274, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7276 = load ptr, ptr %b_after
  %r7277 = call ptr @rt(i32 3, ptr %r7275, ptr %r7276, ptr null, ptr null, ptr null, ptr null)
  %r7278 = call ptr @rt(i32 73, ptr @s2110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7279 = call ptr @rt(i32 3, ptr %r7277, ptr %r7278, ptr null, ptr null, ptr null, ptr null)
  %r7280 = load ptr, ptr %b_index
  %r7281 = call ptr @rt(i32 3, ptr %r7279, ptr %r7280, ptr null, ptr null, ptr null, ptr null)
  %r7282 = call ptr @f_emit(ptr %r7281)
  %r7284 = load ptr, ptr @br_error
  %r7285 = icmp ne ptr %r7284, null
  br i1 %r7285, label %error, label %ok7283
ok7283:
  br label %done7251
no7251:
  br label %done7251
done7251:
  %r7287 = load ptr, ptr %b_kind
  %r7288 = call ptr @rt(i32 73, ptr @s7041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7289 = call ptr @rt(i32 0, ptr %r7287, ptr %r7288, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7289, ptr %b_short_7290
  %r7291 = call i1 @truth(ptr %r7289)
  br i1 %r7291, label %rhs7290, label %end7290
rhs7290:
  %r7292 = load ptr, ptr %b_kind
  %r7293 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7294 = call ptr @rt(i32 0, ptr %r7292, ptr %r7293, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7294, ptr %b_short_7290
  br label %end7290
end7290:
  %r7295 = load ptr, ptr %b_short_7290
  %r7296 = call i1 @truth(ptr %r7295)
  br i1 %r7296, label %yes7286, label %no7286
yes7286:
  %r7297 = load ptr, ptr %b_index
  %r7298 = call ptr @rt(i32 73, ptr @s67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7299 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7300 = load ptr, ptr %b_index
  %r7301 = call ptr @f_load(ptr %r7300)
  %r7303 = load ptr, ptr @br_error
  %r7304 = icmp ne ptr %r7303, null
  br i1 %r7304, label %error, label %ok7302
ok7302:
  %r7305 = call ptr @rt(i32 55, ptr %r7299, ptr %r7301, ptr %r7301, ptr null, ptr null, ptr null)
  %r7306 = call ptr @rt(i32 73, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7307 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7308 = call ptr @f_literal(ptr %r7306, ptr %r7307)
  %r7310 = load ptr, ptr @br_error
  %r7311 = icmp ne ptr %r7310, null
  br i1 %r7311, label %error, label %ok7309
ok7309:
  %r7312 = call ptr @rt(i32 55, ptr %r7299, ptr %r7308, ptr %r7308, ptr null, ptr null, ptr null)
  %r7313 = call ptr @f_runtime(ptr %r7298, ptr %r7299)
  %r7315 = load ptr, ptr @br_error
  %r7316 = icmp ne ptr %r7315, null
  br i1 %r7316, label %error, label %ok7314
ok7314:
  %r7317 = call ptr @f_store(ptr %r7297, ptr %r7313)
  %r7319 = load ptr, ptr @br_error
  %r7320 = icmp ne ptr %r7319, null
  br i1 %r7320, label %error, label %ok7318
ok7318:
  br label %done7286
no7286:
  br label %done7286
done7286:
  %r7321 = call ptr @rt(i32 73, ptr @s7071, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7322 = load ptr, ptr %b_id
  %r7323 = call ptr @rt(i32 3, ptr %r7321, ptr %r7322, ptr null, ptr null, ptr null, ptr null)
  %r7324 = call ptr @f_jump(ptr %r7323)
  %r7326 = load ptr, ptr @br_error
  %r7327 = icmp ne ptr %r7326, null
  br i1 %r7327, label %error, label %ok7325
ok7325:
  %r7328 = call ptr @rt(i32 73, ptr @s7226, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7329 = load ptr, ptr %b_id
  %r7330 = call ptr @rt(i32 3, ptr %r7328, ptr %r7329, ptr null, ptr null, ptr null, ptr null)
  %r7331 = call ptr @f_mark_block(ptr %r7330)
  %r7333 = load ptr, ptr @br_error
  %r7334 = icmp ne ptr %r7333, null
  br i1 %r7334, label %error, label %ok7332
ok7332:
  br label %done7246
no7246:
  %r7335 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7336 = call ptr @f_emit(ptr %r7335)
  %r7338 = load ptr, ptr @br_error
  %r7339 = icmp ne ptr %r7338, null
  br i1 %r7339, label %error, label %ok7337
ok7337:
  br label %done7246
done7246:
  ret ptr null
error:
  ret ptr null
}
@s7351 = private unnamed_addr constant [20 x i8] c"match requires enum\00"
@s7370 = private unnamed_addr constant [8 x i8] c"matched\00"
@s7377 = private unnamed_addr constant [5 x i8] c"var \00"
@s7379 = private unnamed_addr constant [5 x i8] c"let \00"
@s7426 = private unnamed_addr constant [5 x i8] c"case\00"
@s7448 = private unnamed_addr constant [11 x i8] c"wrong enum\00"
@s7470 = private unnamed_addr constant [6 x i8] c"else \00"
@s7486 = private unnamed_addr constant [19 x i8] c"invalid match case\00"
@s7515 = private unnamed_addr constant [16 x i8] c"unknown variant\00"
@s7527 = private unnamed_addr constant [7 x i8] c"tag_is\00"
@s7548 = private unnamed_addr constant [5 x i8] c".tag\00"
@s7554 = private unnamed_addr constant [9 x i8] c".tag ?? \00"
@s7565 = private unnamed_addr constant [5 x i8] c" == \00"
@s7593 = private unnamed_addr constant [5 x i8] c"skip\00"
@s7649 = private unnamed_addr constant [26 x i8] c"payload bindings required\00"
@s7689 = private unnamed_addr constant [14 x i8] c"payload arity\00"
@s7705 = private unnamed_addr constant [7 x i8] c".data[\00"
@s7848 = private unnamed_addr constant [21 x i8] c"non-exhaustive match\00"
define ptr @f_match_cases(ptr %p0) {
  %b_level = alloca ptr
  %b_obj = alloca ptr
  %b_id = alloca ptr
  %b_value = alloca ptr
  %b_seen = alloca ptr
  %b_wildcard = alloca ptr
  %b_skip = alloca ptr
  %b_key = alloca ptr
  %b_arm = alloca ptr
  %b_prefix = alloca ptr
  %b_short_7479 = alloca ptr
  %b_cond = alloca ptr
  %b_short_7622 = alloca ptr
  %b_sig = alloca ptr
  %b_pos = alloca ptr
  %b_name = alloca ptr
  %b_ty = alloca ptr
  %b_code = alloca ptr
  %b_short_7833 = alloca ptr
  store ptr %p0, ptr %b_level
  %r7340 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7341 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7342 = call ptr @f_expression(ptr %r7340, ptr %r7341)
  %r7344 = load ptr, ptr @br_error
  %r7345 = icmp ne ptr %r7344, null
  br i1 %r7345, label %error, label %ok7343
ok7343:
  store ptr %r7342, ptr %b_obj
  %r7346 = load ptr, ptr @b_enums
  %r7347 = load ptr, ptr %b_obj
  %r7348 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7349 = call ptr @rt(i32 31, ptr %r7347, ptr %r7348, ptr null, ptr null, ptr null, ptr null)
  %r7350 = call ptr @rt(i32 35, ptr %r7346, ptr %r7349, ptr null, ptr null, ptr null, ptr null)
  %r7352 = call ptr @rt(i32 73, ptr @s7351, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7353 = call ptr @f_check(ptr %r7350, ptr %r7352)
  %r7355 = load ptr, ptr @br_error
  %r7356 = icmp ne ptr %r7355, null
  br i1 %r7356, label %error, label %ok7354
ok7354:
  %r7357 = call ptr @f_unique()
  %r7359 = load ptr, ptr @br_error
  %r7360 = icmp ne ptr %r7359, null
  br i1 %r7360, label %error, label %ok7358
ok7358:
  store ptr %r7357, ptr %b_id
  %r7361 = load ptr, ptr %b_obj
  %r7362 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7363 = call ptr @rt(i32 31, ptr %r7361, ptr %r7362, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7363, ptr %b_value
  %r7365 = load ptr, ptr @b_target
  %r7366 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7367 = call ptr @rt(i32 0, ptr %r7365, ptr %r7366, ptr null, ptr null, ptr null, ptr null)
  %r7368 = call i1 @truth(ptr %r7367)
  br i1 %r7368, label %yes7364, label %no7364
yes7364:
  %r7369 = load ptr, ptr %b_value
  %r7371 = call ptr @rt(i32 73, ptr @s7370, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7372 = load ptr, ptr %b_id
  %r7373 = call ptr @rt(i32 3, ptr %r7371, ptr %r7372, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7373, ptr %b_value
  %r7374 = load ptr, ptr @b_target
  %r7375 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7376 = call ptr @rt(i32 8, ptr %r7374, ptr %r7375, ptr null, ptr null, ptr null, ptr null)
  %r7378 = call ptr @rt(i32 73, ptr @s7377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7380 = call ptr @rt(i32 73, ptr @s7379, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7381 = call ptr @f_choose(ptr %r7376, ptr %r7378, ptr %r7380)
  %r7383 = load ptr, ptr @br_error
  %r7384 = icmp ne ptr %r7383, null
  br i1 %r7384, label %error, label %ok7382
ok7382:
  %r7385 = load ptr, ptr %b_value
  %r7386 = call ptr @rt(i32 3, ptr %r7381, ptr %r7385, ptr null, ptr null, ptr null, ptr null)
  %r7387 = call ptr @rt(i32 73, ptr @s2056, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7388 = call ptr @rt(i32 3, ptr %r7386, ptr %r7387, ptr null, ptr null, ptr null, ptr null)
  %r7389 = load ptr, ptr %b_obj
  %r7390 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7391 = call ptr @rt(i32 31, ptr %r7389, ptr %r7390, ptr null, ptr null, ptr null, ptr null)
  %r7392 = call ptr @rt(i32 3, ptr %r7388, ptr %r7391, ptr null, ptr null, ptr null, ptr null)
  %r7393 = call ptr @rt(i32 73, ptr @s1067, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7394 = call ptr @rt(i32 3, ptr %r7392, ptr %r7393, ptr null, ptr null, ptr null, ptr null)
  %r7395 = call ptr @f_emit(ptr %r7394)
  %r7397 = load ptr, ptr @br_error
  %r7398 = icmp ne ptr %r7397, null
  br i1 %r7398, label %error, label %ok7396
ok7396:
  br label %done7364
no7364:
  br label %done7364
done7364:
  %r7399 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7400 = call ptr @f_need(ptr %r7399)
  %r7402 = load ptr, ptr @br_error
  %r7403 = icmp ne ptr %r7402, null
  br i1 %r7403, label %error, label %ok7401
ok7401:
  %r7404 = call ptr @f_advance()
  %r7406 = load ptr, ptr @br_error
  %r7407 = icmp ne ptr %r7406, null
  br i1 %r7407, label %error, label %ok7405
ok7405:
  %r7408 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7408, ptr %b_seen
  %r7409 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7409, ptr %b_wildcard
  br label %test7410
test7410:
  %r7411 = call ptr @f_depth()
  %r7413 = load ptr, ptr @br_error
  %r7414 = icmp ne ptr %r7413, null
  br i1 %r7414, label %error, label %ok7412
ok7412:
  %r7415 = load ptr, ptr %b_level
  %r7416 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7417 = call double @br_float(ptr %r7415)
  %r7418 = call double @br_float(ptr %r7416)
  %r7419 = fadd double %r7417, %r7418
  %r7420 = call ptr @br_num(double %r7419)
  %r7421 = call double @br_float(ptr %r7411)
  %r7422 = call double @br_float(ptr %r7420)
  %r7423 = fcmp oeq double %r7421, %r7422
  %r7424 = call ptr @br_bool(i1 %r7423)
  %r7425 = call i1 @truth(ptr %r7424)
  br i1 %r7425, label %loop7410, label %exit7410
loop7410:
  %r7427 = call ptr @rt(i32 73, ptr @s7426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7428 = call ptr @f_eat(ptr %r7427)
  %r7430 = load ptr, ptr @br_error
  %r7431 = icmp ne ptr %r7430, null
  br i1 %r7431, label %error, label %ok7429
ok7429:
  store ptr %r7428, ptr %b_skip
  %r7432 = call ptr @f_ident()
  %r7434 = load ptr, ptr @br_error
  %r7435 = icmp ne ptr %r7434, null
  br i1 %r7435, label %error, label %ok7433
ok7433:
  store ptr %r7432, ptr %b_key
  %r7437 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7438 = call ptr @f_eat(ptr %r7437)
  %r7440 = load ptr, ptr @br_error
  %r7441 = icmp ne ptr %r7440, null
  br i1 %r7441, label %error, label %ok7439
ok7439:
  %r7442 = call i1 @truth(ptr %r7438)
  br i1 %r7442, label %yes7436, label %no7436
yes7436:
  %r7443 = load ptr, ptr %b_key
  %r7444 = load ptr, ptr %b_obj
  %r7445 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7446 = call ptr @rt(i32 31, ptr %r7444, ptr %r7445, ptr null, ptr null, ptr null, ptr null)
  %r7447 = call ptr @rt(i32 8, ptr %r7443, ptr %r7446, ptr null, ptr null, ptr null, ptr null)
  %r7449 = call ptr @rt(i32 73, ptr @s7448, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7450 = call ptr @f_check(ptr %r7447, ptr %r7449)
  %r7452 = load ptr, ptr @br_error
  %r7453 = icmp ne ptr %r7452, null
  br i1 %r7453, label %error, label %ok7451
ok7451:
  %r7454 = load ptr, ptr %b_key
  %r7455 = call ptr @f_ident()
  %r7457 = load ptr, ptr @br_error
  %r7458 = icmp ne ptr %r7457, null
  br i1 %r7458, label %error, label %ok7456
ok7456:
  store ptr %r7455, ptr %b_key
  br label %done7436
no7436:
  br label %done7436
done7436:
  %r7459 = call ptr @f_unique()
  %r7461 = load ptr, ptr @br_error
  %r7462 = icmp ne ptr %r7461, null
  br i1 %r7462, label %error, label %ok7460
ok7460:
  store ptr %r7459, ptr %b_arm
  %r7463 = load ptr, ptr %b_seen
  %r7464 = call ptr @rt(i32 44, ptr %r7463, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7465 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7466 = call double @br_float(ptr %r7464)
  %r7467 = call double @br_float(ptr %r7465)
  %r7468 = fcmp ogt double %r7466, %r7467
  %r7469 = call ptr @br_bool(i1 %r7468)
  %r7471 = call ptr @rt(i32 73, ptr @s7470, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7472 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7473 = call ptr @f_choose(ptr %r7469, ptr %r7471, ptr %r7472)
  %r7475 = load ptr, ptr @br_error
  %r7476 = icmp ne ptr %r7475, null
  br i1 %r7476, label %error, label %ok7474
ok7474:
  store ptr %r7473, ptr %b_prefix
  %r7477 = load ptr, ptr %b_wildcard
  %r7478 = call ptr @rt(i32 50, ptr %r7477, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7478, ptr %b_short_7479
  %r7480 = call i1 @truth(ptr %r7478)
  br i1 %r7480, label %rhs7479, label %end7479
rhs7479:
  %r7481 = load ptr, ptr %b_seen
  %r7482 = load ptr, ptr %b_key
  %r7483 = call ptr @rt(i32 35, ptr %r7481, ptr %r7482, ptr null, ptr null, ptr null, ptr null)
  %r7484 = call ptr @rt(i32 50, ptr %r7483, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7484, ptr %b_short_7479
  br label %end7479
end7479:
  %r7485 = load ptr, ptr %b_short_7479
  %r7487 = call ptr @rt(i32 73, ptr @s7486, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7488 = call ptr @f_check(ptr %r7485, ptr %r7487)
  %r7490 = load ptr, ptr @br_error
  %r7491 = icmp ne ptr %r7490, null
  br i1 %r7491, label %error, label %ok7489
ok7489:
  %r7492 = load ptr, ptr %b_seen
  %r7493 = load ptr, ptr %b_key
  %r7494 = call ptr @rt(i32 31, ptr %r7492, ptr %r7493, ptr null, ptr null, ptr null, ptr null)
  %r7495 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7496 = call ptr @rt(i32 56, ptr %r7492, ptr %r7493, ptr %r7495, ptr null, ptr null, ptr null)
  %r7497 = load ptr, ptr %b_wildcard
  %r7498 = load ptr, ptr %b_key
  %r7499 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7500 = call ptr @rt(i32 8, ptr %r7498, ptr %r7499, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7500, ptr %b_wildcard
  %r7501 = call ptr @rt(i32 73, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7501, ptr %b_cond
  %r7503 = load ptr, ptr %b_wildcard
  %r7504 = call ptr @rt(i32 50, ptr %r7503, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7505 = call i1 @truth(ptr %r7504)
  br i1 %r7505, label %yes7502, label %no7502
yes7502:
  %r7506 = load ptr, ptr @b_functions
  %r7507 = load ptr, ptr %b_obj
  %r7508 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7509 = call ptr @rt(i32 31, ptr %r7507, ptr %r7508, ptr null, ptr null, ptr null, ptr null)
  %r7510 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7511 = call ptr @rt(i32 3, ptr %r7509, ptr %r7510, ptr null, ptr null, ptr null, ptr null)
  %r7512 = load ptr, ptr %b_key
  %r7513 = call ptr @rt(i32 3, ptr %r7511, ptr %r7512, ptr null, ptr null, ptr null, ptr null)
  %r7514 = call ptr @rt(i32 35, ptr %r7506, ptr %r7513, ptr null, ptr null, ptr null, ptr null)
  %r7516 = call ptr @rt(i32 73, ptr @s7515, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7517 = call ptr @f_check(ptr %r7514, ptr %r7516)
  %r7519 = load ptr, ptr @br_error
  %r7520 = icmp ne ptr %r7519, null
  br i1 %r7520, label %error, label %ok7518
ok7518:
  %r7522 = load ptr, ptr @b_target
  %r7523 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7524 = call ptr @rt(i32 8, ptr %r7522, ptr %r7523, ptr null, ptr null, ptr null, ptr null)
  %r7525 = call i1 @truth(ptr %r7524)
  br i1 %r7525, label %yes7521, label %no7521
yes7521:
  %r7526 = load ptr, ptr %b_cond
  %r7528 = call ptr @rt(i32 73, ptr @s7527, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7529 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7530 = load ptr, ptr %b_value
  %r7531 = call ptr @rt(i32 55, ptr %r7529, ptr %r7530, ptr %r7530, ptr null, ptr null, ptr null)
  %r7532 = load ptr, ptr %b_key
  %r7533 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7534 = call ptr @f_literal(ptr %r7532, ptr %r7533)
  %r7536 = load ptr, ptr @br_error
  %r7537 = icmp ne ptr %r7536, null
  br i1 %r7537, label %error, label %ok7535
ok7535:
  %r7538 = call ptr @rt(i32 55, ptr %r7529, ptr %r7534, ptr %r7534, ptr null, ptr null, ptr null)
  %r7539 = call ptr @f_runtime(ptr %r7528, ptr %r7529)
  %r7541 = load ptr, ptr @br_error
  %r7542 = icmp ne ptr %r7541, null
  br i1 %r7542, label %error, label %ok7540
ok7540:
  store ptr %r7539, ptr %b_cond
  br label %done7521
no7521:
  %r7543 = load ptr, ptr %b_cond
  %r7544 = load ptr, ptr @b_target
  %r7545 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7546 = call ptr @rt(i32 8, ptr %r7544, ptr %r7545, ptr null, ptr null, ptr null, ptr null)
  %r7547 = load ptr, ptr %b_value
  %r7549 = call ptr @rt(i32 73, ptr @s7548, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7550 = call ptr @rt(i32 3, ptr %r7547, ptr %r7549, ptr null, ptr null, ptr null, ptr null)
  %r7551 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7552 = load ptr, ptr %b_value
  %r7553 = call ptr @rt(i32 3, ptr %r7551, ptr %r7552, ptr null, ptr null, ptr null, ptr null)
  %r7555 = call ptr @rt(i32 73, ptr @s7554, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7556 = call ptr @rt(i32 3, ptr %r7553, ptr %r7555, ptr null, ptr null, ptr null, ptr null)
  %r7557 = load ptr, ptr %b_value
  %r7558 = call ptr @rt(i32 3, ptr %r7556, ptr %r7557, ptr null, ptr null, ptr null, ptr null)
  %r7559 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7560 = call ptr @rt(i32 3, ptr %r7558, ptr %r7559, ptr null, ptr null, ptr null, ptr null)
  %r7561 = call ptr @f_choose(ptr %r7546, ptr %r7550, ptr %r7560)
  %r7563 = load ptr, ptr @br_error
  %r7564 = icmp ne ptr %r7563, null
  br i1 %r7564, label %error, label %ok7562
ok7562:
  %r7566 = call ptr @rt(i32 73, ptr @s7565, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7567 = call ptr @rt(i32 3, ptr %r7561, ptr %r7566, ptr null, ptr null, ptr null, ptr null)
  %r7568 = load ptr, ptr %b_key
  %r7569 = call ptr @f_quoted(ptr %r7568)
  %r7571 = load ptr, ptr @br_error
  %r7572 = icmp ne ptr %r7571, null
  br i1 %r7572, label %error, label %ok7570
ok7570:
  %r7573 = call ptr @rt(i32 3, ptr %r7567, ptr %r7569, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7573, ptr %b_cond
  br label %done7521
done7521:
  br label %done7502
no7502:
  br label %done7502
done7502:
  %r7575 = load ptr, ptr @b_target
  %r7576 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7577 = call ptr @rt(i32 8, ptr %r7575, ptr %r7576, ptr null, ptr null, ptr null, ptr null)
  %r7578 = call i1 @truth(ptr %r7577)
  br i1 %r7578, label %yes7574, label %no7574
yes7574:
  %r7580 = load ptr, ptr %b_wildcard
  %r7581 = call i1 @truth(ptr %r7580)
  br i1 %r7581, label %yes7579, label %no7579
yes7579:
  %r7582 = call ptr @rt(i32 73, ptr @s7426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7583 = load ptr, ptr %b_arm
  %r7584 = call ptr @rt(i32 3, ptr %r7582, ptr %r7583, ptr null, ptr null, ptr null, ptr null)
  %r7585 = call ptr @f_jump(ptr %r7584)
  %r7587 = load ptr, ptr @br_error
  %r7588 = icmp ne ptr %r7587, null
  br i1 %r7588, label %error, label %ok7586
ok7586:
  br label %done7579
no7579:
  %r7589 = load ptr, ptr %b_cond
  %r7590 = call ptr @rt(i32 73, ptr @s7426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7591 = load ptr, ptr %b_arm
  %r7592 = call ptr @rt(i32 3, ptr %r7590, ptr %r7591, ptr null, ptr null, ptr null, ptr null)
  %r7594 = call ptr @rt(i32 73, ptr @s7593, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7595 = load ptr, ptr %b_arm
  %r7596 = call ptr @rt(i32 3, ptr %r7594, ptr %r7595, ptr null, ptr null, ptr null, ptr null)
  %r7597 = call ptr @f_branch(ptr %r7589, ptr %r7592, ptr %r7596)
  %r7599 = load ptr, ptr @br_error
  %r7600 = icmp ne ptr %r7599, null
  br i1 %r7600, label %error, label %ok7598
ok7598:
  br label %done7579
done7579:
  %r7601 = call ptr @rt(i32 73, ptr @s7426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7602 = load ptr, ptr %b_arm
  %r7603 = call ptr @rt(i32 3, ptr %r7601, ptr %r7602, ptr null, ptr null, ptr null, ptr null)
  %r7604 = call ptr @f_mark_block(ptr %r7603)
  %r7606 = load ptr, ptr @br_error
  %r7607 = icmp ne ptr %r7606, null
  br i1 %r7607, label %error, label %ok7605
ok7605:
  br label %done7574
no7574:
  %r7608 = load ptr, ptr %b_prefix
  %r7609 = call ptr @rt(i32 73, ptr @s6632, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7610 = call ptr @rt(i32 3, ptr %r7608, ptr %r7609, ptr null, ptr null, ptr null, ptr null)
  %r7611 = load ptr, ptr %b_cond
  %r7612 = call ptr @rt(i32 3, ptr %r7610, ptr %r7611, ptr null, ptr null, ptr null, ptr null)
  %r7613 = call ptr @rt(i32 73, ptr @s7001, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7614 = call ptr @rt(i32 3, ptr %r7612, ptr %r7613, ptr null, ptr null, ptr null, ptr null)
  %r7615 = call ptr @f_emit(ptr %r7614)
  %r7617 = load ptr, ptr @br_error
  %r7618 = icmp ne ptr %r7617, null
  br i1 %r7618, label %error, label %ok7616
ok7616:
  br label %done7574
done7574:
  %r7620 = load ptr, ptr %b_wildcard
  %r7621 = call ptr @rt(i32 50, ptr %r7620, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7621, ptr %b_short_7622
  %r7623 = call i1 @truth(ptr %r7621)
  br i1 %r7623, label %rhs7622, label %end7622
rhs7622:
  %r7624 = call ptr @f_peek()
  %r7626 = load ptr, ptr @br_error
  %r7627 = icmp ne ptr %r7626, null
  br i1 %r7627, label %error, label %ok7625
ok7625:
  %r7628 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7629 = call ptr @rt(i32 0, ptr %r7624, ptr %r7628, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7629, ptr %b_short_7622
  br label %end7622
end7622:
  %r7630 = load ptr, ptr %b_short_7622
  %r7631 = call i1 @truth(ptr %r7630)
  br i1 %r7631, label %yes7619, label %no7619
yes7619:
  %r7632 = load ptr, ptr @b_functions
  %r7633 = load ptr, ptr %b_obj
  %r7634 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7635 = call ptr @rt(i32 31, ptr %r7633, ptr %r7634, ptr null, ptr null, ptr null, ptr null)
  %r7636 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7637 = call ptr @rt(i32 3, ptr %r7635, ptr %r7636, ptr null, ptr null, ptr null, ptr null)
  %r7638 = load ptr, ptr %b_key
  %r7639 = call ptr @rt(i32 3, ptr %r7637, ptr %r7638, ptr null, ptr null, ptr null, ptr null)
  %r7640 = call ptr @rt(i32 31, ptr %r7632, ptr %r7639, ptr null, ptr null, ptr null, ptr null)
  %r7641 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7642 = call ptr @rt(i32 31, ptr %r7640, ptr %r7641, ptr null, ptr null, ptr null, ptr null)
  %r7643 = call ptr @rt(i32 44, ptr %r7642, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7644 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7645 = call double @br_float(ptr %r7643)
  %r7646 = call double @br_float(ptr %r7644)
  %r7647 = fcmp oeq double %r7645, %r7646
  %r7648 = call ptr @br_bool(i1 %r7647)
  %r7650 = call ptr @rt(i32 73, ptr @s7649, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7651 = call ptr @f_check(ptr %r7648, ptr %r7650)
  %r7653 = load ptr, ptr @br_error
  %r7654 = icmp ne ptr %r7653, null
  br i1 %r7654, label %error, label %ok7652
ok7652:
  br label %done7619
no7619:
  br label %done7619
done7619:
  %r7656 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7657 = call ptr @f_eat(ptr %r7656)
  %r7659 = load ptr, ptr @br_error
  %r7660 = icmp ne ptr %r7659, null
  br i1 %r7660, label %error, label %ok7658
ok7658:
  %r7661 = call i1 @truth(ptr %r7657)
  br i1 %r7661, label %yes7655, label %no7655
yes7655:
  %r7662 = load ptr, ptr @b_functions
  %r7663 = load ptr, ptr %b_obj
  %r7664 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7665 = call ptr @rt(i32 31, ptr %r7663, ptr %r7664, ptr null, ptr null, ptr null, ptr null)
  %r7666 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7667 = call ptr @rt(i32 3, ptr %r7665, ptr %r7666, ptr null, ptr null, ptr null, ptr null)
  %r7668 = load ptr, ptr %b_key
  %r7669 = call ptr @rt(i32 3, ptr %r7667, ptr %r7668, ptr null, ptr null, ptr null, ptr null)
  %r7670 = call ptr @rt(i32 31, ptr %r7662, ptr %r7669, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7670, ptr %b_sig
  %r7671 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7671, ptr %b_pos
  br label %test7672
test7672:
  %r7673 = call ptr @f_peek()
  %r7675 = load ptr, ptr @br_error
  %r7676 = icmp ne ptr %r7675, null
  br i1 %r7676, label %error, label %ok7674
ok7674:
  %r7677 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7678 = call ptr @rt(i32 0, ptr %r7673, ptr %r7677, ptr null, ptr null, ptr null, ptr null)
  %r7679 = call i1 @truth(ptr %r7678)
  br i1 %r7679, label %loop7672, label %exit7672
loop7672:
  %r7680 = load ptr, ptr %b_pos
  %r7681 = load ptr, ptr %b_sig
  %r7682 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7683 = call ptr @rt(i32 31, ptr %r7681, ptr %r7682, ptr null, ptr null, ptr null, ptr null)
  %r7684 = call ptr @rt(i32 44, ptr %r7683, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7685 = call double @br_float(ptr %r7680)
  %r7686 = call double @br_float(ptr %r7684)
  %r7687 = fcmp olt double %r7685, %r7686
  %r7688 = call ptr @br_bool(i1 %r7687)
  %r7690 = call ptr @rt(i32 73, ptr @s7689, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7691 = call ptr @f_check(ptr %r7688, ptr %r7690)
  %r7693 = load ptr, ptr @br_error
  %r7694 = icmp ne ptr %r7693, null
  br i1 %r7694, label %error, label %ok7692
ok7692:
  %r7695 = call ptr @f_ident()
  %r7697 = load ptr, ptr @br_error
  %r7698 = icmp ne ptr %r7697, null
  br i1 %r7698, label %error, label %ok7696
ok7696:
  store ptr %r7695, ptr %b_name
  %r7699 = load ptr, ptr %b_sig
  %r7700 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7701 = call ptr @rt(i32 31, ptr %r7699, ptr %r7700, ptr null, ptr null, ptr null, ptr null)
  %r7702 = load ptr, ptr %b_pos
  %r7703 = call ptr @rt(i32 31, ptr %r7701, ptr %r7702, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7703, ptr %b_ty
  %r7704 = load ptr, ptr %b_value
  %r7706 = call ptr @rt(i32 73, ptr @s7705, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7707 = call ptr @rt(i32 3, ptr %r7704, ptr %r7706, ptr null, ptr null, ptr null, ptr null)
  %r7708 = load ptr, ptr %b_pos
  %r7709 = call ptr @rt(i32 71, ptr %r7708, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7710 = call ptr @rt(i32 3, ptr %r7707, ptr %r7709, ptr null, ptr null, ptr null, ptr null)
  %r7711 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7712 = call ptr @rt(i32 3, ptr %r7710, ptr %r7711, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7712, ptr %b_code
  %r7714 = load ptr, ptr @b_target
  %r7715 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7716 = call ptr @rt(i32 8, ptr %r7714, ptr %r7715, ptr null, ptr null, ptr null, ptr null)
  %r7717 = call i1 @truth(ptr %r7716)
  br i1 %r7717, label %yes7713, label %no7713
yes7713:
  %r7718 = load ptr, ptr %b_code
  %r7719 = call ptr @rt(i32 73, ptr @s2506, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7720 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7721 = load ptr, ptr %b_value
  %r7722 = call ptr @rt(i32 55, ptr %r7720, ptr %r7721, ptr %r7721, ptr null, ptr null, ptr null)
  %r7723 = load ptr, ptr %b_pos
  %r7724 = call ptr @rt(i32 71, ptr %r7723, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7725 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7726 = call ptr @f_literal(ptr %r7724, ptr %r7725)
  %r7728 = load ptr, ptr @br_error
  %r7729 = icmp ne ptr %r7728, null
  br i1 %r7729, label %error, label %ok7727
ok7727:
  %r7730 = call ptr @rt(i32 55, ptr %r7720, ptr %r7726, ptr %r7726, ptr null, ptr null, ptr null)
  %r7731 = call ptr @f_runtime(ptr %r7719, ptr %r7720)
  %r7733 = load ptr, ptr @br_error
  %r7734 = icmp ne ptr %r7733, null
  br i1 %r7734, label %error, label %ok7732
ok7732:
  store ptr %r7731, ptr %b_code
  br label %done7713
no7713:
  br label %done7713
done7713:
  %r7736 = load ptr, ptr @b_target
  %r7737 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7738 = call ptr @rt(i32 8, ptr %r7736, ptr %r7737, ptr null, ptr null, ptr null, ptr null)
  %r7739 = call i1 @truth(ptr %r7738)
  br i1 %r7739, label %yes7735, label %no7735
yes7735:
  %r7740 = load ptr, ptr %b_code
  %r7741 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7742 = load ptr, ptr %b_ty
  %r7743 = call ptr @f_cs_type(ptr %r7742)
  %r7745 = load ptr, ptr @br_error
  %r7746 = icmp ne ptr %r7745, null
  br i1 %r7746, label %error, label %ok7744
ok7744:
  %r7747 = call ptr @rt(i32 3, ptr %r7741, ptr %r7743, ptr null, ptr null, ptr null, ptr null)
  %r7748 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7749 = call ptr @rt(i32 3, ptr %r7747, ptr %r7748, ptr null, ptr null, ptr null, ptr null)
  %r7750 = load ptr, ptr %b_code
  %r7751 = call ptr @rt(i32 3, ptr %r7749, ptr %r7750, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7751, ptr %b_code
  br label %done7735
no7735:
  br label %done7735
done7735:
  %r7752 = load ptr, ptr %b_name
  %r7753 = load ptr, ptr %b_ty
  %r7754 = load ptr, ptr %b_code
  %r7755 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7756 = call ptr @f_declare(ptr %r7752, ptr %r7753, ptr %r7754, ptr %r7755)
  %r7758 = load ptr, ptr @br_error
  %r7759 = icmp ne ptr %r7758, null
  br i1 %r7759, label %error, label %ok7757
ok7757:
  %r7760 = load ptr, ptr %b_pos
  %r7761 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7762 = call double @br_float(ptr %r7760)
  %r7763 = call double @br_float(ptr %r7761)
  %r7764 = fadd double %r7762, %r7763
  %r7765 = call ptr @br_num(double %r7764)
  store ptr %r7765, ptr %b_pos
  %r7767 = call ptr @f_peek()
  %r7769 = load ptr, ptr @br_error
  %r7770 = icmp ne ptr %r7769, null
  br i1 %r7770, label %error, label %ok7768
ok7768:
  %r7771 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7772 = call ptr @rt(i32 0, ptr %r7767, ptr %r7771, ptr null, ptr null, ptr null, ptr null)
  %r7773 = call i1 @truth(ptr %r7772)
  br i1 %r7773, label %yes7766, label %no7766
yes7766:
  %r7774 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7775 = call ptr @f_need(ptr %r7774)
  %r7777 = load ptr, ptr @br_error
  %r7778 = icmp ne ptr %r7777, null
  br i1 %r7778, label %error, label %ok7776
ok7776:
  br label %done7766
no7766:
  br label %done7766
done7766:
  br label %test7672
exit7672:
  %r7779 = call ptr @rt(i32 73, ptr @s1357, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7780 = call ptr @f_need(ptr %r7779)
  %r7782 = load ptr, ptr @br_error
  %r7783 = icmp ne ptr %r7782, null
  br i1 %r7783, label %error, label %ok7781
ok7781:
  %r7784 = load ptr, ptr %b_pos
  %r7785 = load ptr, ptr %b_sig
  %r7786 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7787 = call ptr @rt(i32 31, ptr %r7785, ptr %r7786, ptr null, ptr null, ptr null, ptr null)
  %r7788 = call ptr @rt(i32 44, ptr %r7787, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7789 = call double @br_float(ptr %r7784)
  %r7790 = call double @br_float(ptr %r7788)
  %r7791 = fcmp oeq double %r7789, %r7790
  %r7792 = call ptr @br_bool(i1 %r7791)
  %r7793 = call ptr @rt(i32 73, ptr @s7689, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7794 = call ptr @f_check(ptr %r7792, ptr %r7793)
  %r7796 = load ptr, ptr @br_error
  %r7797 = icmp ne ptr %r7796, null
  br i1 %r7797, label %error, label %ok7795
ok7795:
  br label %done7655
no7655:
  br label %done7655
done7655:
  %r7798 = load ptr, ptr %b_level
  %r7799 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7800 = call double @br_float(ptr %r7798)
  %r7801 = call double @br_float(ptr %r7799)
  %r7802 = fadd double %r7800, %r7801
  %r7803 = call ptr @br_num(double %r7802)
  %r7804 = call ptr @f_suite(ptr %r7803)
  %r7806 = load ptr, ptr @br_error
  %r7807 = icmp ne ptr %r7806, null
  br i1 %r7807, label %error, label %ok7805
ok7805:
  %r7809 = load ptr, ptr @b_target
  %r7810 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7811 = call ptr @rt(i32 8, ptr %r7809, ptr %r7810, ptr null, ptr null, ptr null, ptr null)
  %r7812 = call i1 @truth(ptr %r7811)
  br i1 %r7812, label %yes7808, label %no7808
yes7808:
  %r7813 = call ptr @rt(i32 73, ptr @s7370, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7814 = load ptr, ptr %b_id
  %r7815 = call ptr @rt(i32 3, ptr %r7813, ptr %r7814, ptr null, ptr null, ptr null, ptr null)
  %r7816 = call ptr @f_jump(ptr %r7815)
  %r7818 = load ptr, ptr @br_error
  %r7819 = icmp ne ptr %r7818, null
  br i1 %r7819, label %error, label %ok7817
ok7817:
  %r7820 = call ptr @rt(i32 73, ptr @s7593, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7821 = load ptr, ptr %b_arm
  %r7822 = call ptr @rt(i32 3, ptr %r7820, ptr %r7821, ptr null, ptr null, ptr null, ptr null)
  %r7823 = call ptr @f_mark_block(ptr %r7822)
  %r7825 = load ptr, ptr @br_error
  %r7826 = icmp ne ptr %r7825, null
  br i1 %r7826, label %error, label %ok7824
ok7824:
  br label %done7808
no7808:
  %r7827 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7828 = call ptr @f_emit(ptr %r7827)
  %r7830 = load ptr, ptr @br_error
  %r7831 = icmp ne ptr %r7830, null
  br i1 %r7831, label %error, label %ok7829
ok7829:
  br label %done7808
done7808:
  br label %test7410
exit7410:
  %r7832 = load ptr, ptr %b_wildcard
  store ptr %r7832, ptr %b_short_7833
  %r7834 = call i1 @truth(ptr %r7832)
  br i1 %r7834, label %end7833, label %rhs7833
rhs7833:
  %r7835 = load ptr, ptr %b_seen
  %r7836 = call ptr @rt(i32 44, ptr %r7835, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7837 = load ptr, ptr @b_enums
  %r7838 = load ptr, ptr %b_obj
  %r7839 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7840 = call ptr @rt(i32 31, ptr %r7838, ptr %r7839, ptr null, ptr null, ptr null, ptr null)
  %r7841 = call ptr @rt(i32 31, ptr %r7837, ptr %r7840, ptr null, ptr null, ptr null, ptr null)
  %r7842 = call ptr @rt(i32 44, ptr %r7841, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7843 = call double @br_float(ptr %r7836)
  %r7844 = call double @br_float(ptr %r7842)
  %r7845 = fcmp oeq double %r7843, %r7844
  %r7846 = call ptr @br_bool(i1 %r7845)
  store ptr %r7846, ptr %b_short_7833
  br label %end7833
end7833:
  %r7847 = load ptr, ptr %b_short_7833
  %r7849 = call ptr @rt(i32 73, ptr @s7848, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7850 = call ptr @f_check(ptr %r7847, ptr %r7849)
  %r7852 = load ptr, ptr @br_error
  %r7853 = icmp ne ptr %r7852, null
  br i1 %r7853, label %error, label %ok7851
ok7851:
  %r7855 = load ptr, ptr @b_target
  %r7856 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7857 = call ptr @rt(i32 8, ptr %r7855, ptr %r7856, ptr null, ptr null, ptr null, ptr null)
  %r7858 = call i1 @truth(ptr %r7857)
  br i1 %r7858, label %yes7854, label %no7854
yes7854:
  %r7859 = call ptr @rt(i32 73, ptr @s7370, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7860 = load ptr, ptr %b_id
  %r7861 = call ptr @rt(i32 3, ptr %r7859, ptr %r7860, ptr null, ptr null, ptr null, ptr null)
  %r7862 = call ptr @f_jump(ptr %r7861)
  %r7864 = load ptr, ptr @br_error
  %r7865 = icmp ne ptr %r7864, null
  br i1 %r7865, label %error, label %ok7863
ok7863:
  %r7866 = call ptr @rt(i32 73, ptr @s7370, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7867 = load ptr, ptr %b_id
  %r7868 = call ptr @rt(i32 3, ptr %r7866, ptr %r7867, ptr null, ptr null, ptr null, ptr null)
  %r7869 = call ptr @f_mark_block(ptr %r7868)
  %r7871 = load ptr, ptr @br_error
  %r7872 = icmp ne ptr %r7871, null
  br i1 %r7872, label %error, label %ok7870
ok7870:
  br label %done7854
no7854:
  br label %done7854
done7854:
  ret ptr null
error:
  ret ptr null
}
@s7879 = private unnamed_addr constant [6 x i8] c"catch\00"
@s7888 = private unnamed_addr constant [6 x i8] c"try {\00"
@s7916 = private unnamed_addr constant [15 x i8] c"expected catch\00"
@s7931 = private unnamed_addr constant [7 x i8] c"resume\00"
@s7946 = private unnamed_addr constant [10 x i8] c"@br_error\00"
@s7966 = private unnamed_addr constant [35 x i8] c"} catch(System.Exception problem){\00"
@s7968 = private unnamed_addr constant [18 x i8] c"} catch(problem){\00"
@s7983 = private unnamed_addr constant [16 x i8] c"problem.Message\00"
@s7985 = private unnamed_addr constant [16 x i8] c"problem.message\00"
define ptr @f_recovery(ptr %p0) {
  %b_level = alloca ptr
  %b_id = alloca ptr
  %b_old = alloca ptr
  %b_short_7908 = alloca ptr
  %b_name = alloca ptr
  store ptr %p0, ptr %b_level
  %r7873 = call ptr @f_unique()
  %r7875 = load ptr, ptr @br_error
  %r7876 = icmp ne ptr %r7875, null
  br i1 %r7876, label %error, label %ok7874
ok7874:
  store ptr %r7873, ptr %b_id
  %r7877 = load ptr, ptr @b_handler
  store ptr %r7877, ptr %b_old
  %r7878 = load ptr, ptr @b_handler
  %r7880 = call ptr @rt(i32 73, ptr @s7879, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7881 = load ptr, ptr %b_id
  %r7882 = call ptr @rt(i32 3, ptr %r7880, ptr %r7881, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7882, ptr @b_handler
  %r7884 = load ptr, ptr @b_target
  %r7885 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7886 = call ptr @rt(i32 0, ptr %r7884, ptr %r7885, ptr null, ptr null, ptr null, ptr null)
  %r7887 = call i1 @truth(ptr %r7886)
  br i1 %r7887, label %yes7883, label %no7883
yes7883:
  %r7889 = call ptr @rt(i32 73, ptr @s7888, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7890 = call ptr @f_emit(ptr %r7889)
  %r7892 = load ptr, ptr @br_error
  %r7893 = icmp ne ptr %r7892, null
  br i1 %r7893, label %error, label %ok7891
ok7891:
  br label %done7883
no7883:
  br label %done7883
done7883:
  %r7894 = load ptr, ptr %b_level
  %r7895 = call ptr @f_suite(ptr %r7894)
  %r7897 = load ptr, ptr @br_error
  %r7898 = icmp ne ptr %r7897, null
  br i1 %r7898, label %error, label %ok7896
ok7896:
  %r7899 = call ptr @f_depth()
  %r7901 = load ptr, ptr @br_error
  %r7902 = icmp ne ptr %r7901, null
  br i1 %r7902, label %error, label %ok7900
ok7900:
  %r7903 = load ptr, ptr %b_level
  %r7904 = call double @br_float(ptr %r7899)
  %r7905 = call double @br_float(ptr %r7903)
  %r7906 = fcmp oeq double %r7904, %r7905
  %r7907 = call ptr @br_bool(i1 %r7906)
  store ptr %r7907, ptr %b_short_7908
  %r7909 = call i1 @truth(ptr %r7907)
  br i1 %r7909, label %rhs7908, label %end7908
rhs7908:
  %r7910 = call ptr @rt(i32 73, ptr @s7879, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7911 = call ptr @f_eat(ptr %r7910)
  %r7913 = load ptr, ptr @br_error
  %r7914 = icmp ne ptr %r7913, null
  br i1 %r7914, label %error, label %ok7912
ok7912:
  store ptr %r7911, ptr %b_short_7908
  br label %end7908
end7908:
  %r7915 = load ptr, ptr %b_short_7908
  %r7917 = call ptr @rt(i32 73, ptr @s7916, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7918 = call ptr @f_check(ptr %r7915, ptr %r7917)
  %r7920 = load ptr, ptr @br_error
  %r7921 = icmp ne ptr %r7920, null
  br i1 %r7921, label %error, label %ok7919
ok7919:
  %r7922 = call ptr @f_ident()
  %r7924 = load ptr, ptr @br_error
  %r7925 = icmp ne ptr %r7924, null
  br i1 %r7925, label %error, label %ok7923
ok7923:
  store ptr %r7922, ptr %b_name
  %r7927 = load ptr, ptr @b_target
  %r7928 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7929 = call ptr @rt(i32 8, ptr %r7927, ptr %r7928, ptr null, ptr null, ptr null, ptr null)
  %r7930 = call i1 @truth(ptr %r7929)
  br i1 %r7930, label %yes7926, label %no7926
yes7926:
  %r7932 = call ptr @rt(i32 73, ptr @s7931, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7933 = load ptr, ptr %b_id
  %r7934 = call ptr @rt(i32 3, ptr %r7932, ptr %r7933, ptr null, ptr null, ptr null, ptr null)
  %r7935 = call ptr @f_jump(ptr %r7934)
  %r7937 = load ptr, ptr @br_error
  %r7938 = icmp ne ptr %r7937, null
  br i1 %r7938, label %error, label %ok7936
ok7936:
  %r7939 = load ptr, ptr @b_handler
  %r7940 = call ptr @f_mark_block(ptr %r7939)
  %r7942 = load ptr, ptr @br_error
  %r7943 = icmp ne ptr %r7942, null
  br i1 %r7943, label %error, label %ok7941
ok7941:
  %r7944 = load ptr, ptr %b_name
  %r7945 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7947 = call ptr @rt(i32 73, ptr @s7946, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7948 = call ptr @f_load(ptr %r7947)
  %r7950 = load ptr, ptr @br_error
  %r7951 = icmp ne ptr %r7950, null
  br i1 %r7951, label %error, label %ok7949
ok7949:
  %r7952 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7953 = call ptr @f_declare(ptr %r7944, ptr %r7945, ptr %r7948, ptr %r7952)
  %r7955 = load ptr, ptr @br_error
  %r7956 = icmp ne ptr %r7955, null
  br i1 %r7956, label %error, label %ok7954
ok7954:
  %r7957 = call ptr @rt(i32 73, ptr @s7946, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7958 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7959 = call ptr @f_store(ptr %r7957, ptr %r7958)
  %r7961 = load ptr, ptr @br_error
  %r7962 = icmp ne ptr %r7961, null
  br i1 %r7962, label %error, label %ok7960
ok7960:
  br label %done7926
no7926:
  %r7963 = load ptr, ptr @b_target
  %r7964 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7965 = call ptr @rt(i32 8, ptr %r7963, ptr %r7964, ptr null, ptr null, ptr null, ptr null)
  %r7967 = call ptr @rt(i32 73, ptr @s7966, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7969 = call ptr @rt(i32 73, ptr @s7968, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7970 = call ptr @f_choose(ptr %r7965, ptr %r7967, ptr %r7969)
  %r7972 = load ptr, ptr @br_error
  %r7973 = icmp ne ptr %r7972, null
  br i1 %r7973, label %error, label %ok7971
ok7971:
  %r7974 = call ptr @f_emit(ptr %r7970)
  %r7976 = load ptr, ptr @br_error
  %r7977 = icmp ne ptr %r7976, null
  br i1 %r7977, label %error, label %ok7975
ok7975:
  %r7978 = load ptr, ptr %b_name
  %r7979 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7980 = load ptr, ptr @b_target
  %r7981 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7982 = call ptr @rt(i32 8, ptr %r7980, ptr %r7981, ptr null, ptr null, ptr null, ptr null)
  %r7984 = call ptr @rt(i32 73, ptr @s7983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7986 = call ptr @rt(i32 73, ptr @s7985, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7987 = call ptr @f_choose(ptr %r7982, ptr %r7984, ptr %r7986)
  %r7989 = load ptr, ptr @br_error
  %r7990 = icmp ne ptr %r7989, null
  br i1 %r7990, label %error, label %ok7988
ok7988:
  %r7991 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r7992 = call ptr @f_declare(ptr %r7978, ptr %r7979, ptr %r7987, ptr %r7991)
  %r7994 = load ptr, ptr @br_error
  %r7995 = icmp ne ptr %r7994, null
  br i1 %r7995, label %error, label %ok7993
ok7993:
  br label %done7926
done7926:
  %r7996 = load ptr, ptr @b_handler
  %r7997 = load ptr, ptr %b_old
  store ptr %r7997, ptr @b_handler
  %r7998 = load ptr, ptr %b_level
  %r7999 = call ptr @f_suite(ptr %r7998)
  %r8001 = load ptr, ptr @br_error
  %r8002 = icmp ne ptr %r8001, null
  br i1 %r8002, label %error, label %ok8000
ok8000:
  %r8004 = load ptr, ptr @b_target
  %r8005 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8006 = call ptr @rt(i32 8, ptr %r8004, ptr %r8005, ptr null, ptr null, ptr null, ptr null)
  %r8007 = call i1 @truth(ptr %r8006)
  br i1 %r8007, label %yes8003, label %no8003
yes8003:
  %r8008 = call ptr @rt(i32 73, ptr @s7931, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8009 = load ptr, ptr %b_id
  %r8010 = call ptr @rt(i32 3, ptr %r8008, ptr %r8009, ptr null, ptr null, ptr null, ptr null)
  %r8011 = call ptr @f_jump(ptr %r8010)
  %r8013 = load ptr, ptr @br_error
  %r8014 = icmp ne ptr %r8013, null
  br i1 %r8014, label %error, label %ok8012
ok8012:
  %r8015 = call ptr @rt(i32 73, ptr @s7931, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8016 = load ptr, ptr %b_id
  %r8017 = call ptr @rt(i32 3, ptr %r8015, ptr %r8016, ptr null, ptr null, ptr null, ptr null)
  %r8018 = call ptr @f_mark_block(ptr %r8017)
  %r8020 = load ptr, ptr @br_error
  %r8021 = icmp ne ptr %r8020, null
  br i1 %r8021, label %error, label %ok8019
ok8019:
  br label %done8003
no8003:
  %r8022 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8023 = call ptr @f_emit(ptr %r8022)
  %r8025 = load ptr, ptr @br_error
  %r8026 = icmp ne ptr %r8025, null
  br i1 %r8026, label %error, label %ok8024
ok8024:
  br label %done8003
done8003:
  ret ptr null
error:
  ret ptr null
}
@s8043 = private unnamed_addr constant [3 x i8] c"if\00"
@s8091 = private unnamed_addr constant [6 x i8] c"match\00"
@s8104 = private unnamed_addr constant [4 x i8] c"try\00"
@s8129 = private unnamed_addr constant [23 x i8] c"unexpected indentation\00"
define ptr @f_block(ptr %p0) {
  %b_level = alloca ptr
  %b_keyword = alloca ptr
  %b_short_8059 = alloca ptr
  %b_short_8065 = alloca ptr
  %b_short_8071 = alloca ptr
  store ptr %p0, ptr %b_level
  br label %test8027
test8027:
  %r8028 = call ptr @f_depth()
  %r8030 = load ptr, ptr @br_error
  %r8031 = icmp ne ptr %r8030, null
  br i1 %r8031, label %error, label %ok8029
ok8029:
  %r8032 = load ptr, ptr %b_level
  %r8033 = call double @br_float(ptr %r8028)
  %r8034 = call double @br_float(ptr %r8032)
  %r8035 = fcmp oeq double %r8033, %r8034
  %r8036 = call ptr @br_bool(i1 %r8035)
  %r8037 = call i1 @truth(ptr %r8036)
  br i1 %r8037, label %loop8027, label %exit8027
loop8027:
  %r8038 = call ptr @f_peek()
  %r8040 = load ptr, ptr @br_error
  %r8041 = icmp ne ptr %r8040, null
  br i1 %r8041, label %error, label %ok8039
ok8039:
  store ptr %r8038, ptr %b_keyword
  %r8044 = call ptr @rt(i32 73, ptr @s8043, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8045 = call ptr @f_eat(ptr %r8044)
  %r8047 = load ptr, ptr @br_error
  %r8048 = icmp ne ptr %r8047, null
  br i1 %r8048, label %error, label %ok8046
ok8046:
  %r8049 = call i1 @truth(ptr %r8045)
  br i1 %r8049, label %yes8042, label %no8042
yes8042:
  %r8050 = load ptr, ptr %b_level
  %r8051 = call ptr @f_condition(ptr %r8050)
  %r8053 = load ptr, ptr @br_error
  %r8054 = icmp ne ptr %r8053, null
  br i1 %r8054, label %error, label %ok8052
ok8052:
  br label %done8042
no8042:
  %r8056 = load ptr, ptr %b_keyword
  %r8057 = call ptr @rt(i32 73, ptr @s6919, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8058 = call ptr @rt(i32 8, ptr %r8056, ptr %r8057, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8058, ptr %b_short_8059
  %r8060 = call i1 @truth(ptr %r8058)
  br i1 %r8060, label %end8059, label %rhs8059
rhs8059:
  %r8061 = load ptr, ptr %b_keyword
  %r8062 = call ptr @rt(i32 73, ptr @s6925, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8063 = call ptr @rt(i32 8, ptr %r8061, ptr %r8062, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8063, ptr %b_short_8059
  br label %end8059
end8059:
  %r8064 = load ptr, ptr %b_short_8059
  store ptr %r8064, ptr %b_short_8065
  %r8066 = call i1 @truth(ptr %r8064)
  br i1 %r8066, label %end8065, label %rhs8065
rhs8065:
  %r8067 = load ptr, ptr %b_keyword
  %r8068 = call ptr @rt(i32 73, ptr @s7041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8069 = call ptr @rt(i32 8, ptr %r8067, ptr %r8068, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8069, ptr %b_short_8065
  br label %end8065
end8065:
  %r8070 = load ptr, ptr %b_short_8065
  store ptr %r8070, ptr %b_short_8071
  %r8072 = call i1 @truth(ptr %r8070)
  br i1 %r8072, label %end8071, label %rhs8071
rhs8071:
  %r8073 = load ptr, ptr %b_keyword
  %r8074 = call ptr @rt(i32 73, ptr @s6786, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8075 = call ptr @rt(i32 8, ptr %r8073, ptr %r8074, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8075, ptr %b_short_8071
  br label %end8071
end8071:
  %r8076 = load ptr, ptr %b_short_8071
  %r8077 = call i1 @truth(ptr %r8076)
  br i1 %r8077, label %yes8055, label %no8055
yes8055:
  %r8078 = load ptr, ptr @b_at
  %r8079 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8080 = call double @br_float(ptr %r8078)
  %r8081 = call double @br_float(ptr %r8079)
  %r8082 = fadd double %r8080, %r8081
  %r8083 = call ptr @br_num(double %r8082)
  store ptr %r8083, ptr @b_at
  %r8084 = load ptr, ptr %b_level
  %r8085 = load ptr, ptr %b_keyword
  %r8086 = call ptr @f_iteration(ptr %r8084, ptr %r8085)
  %r8088 = load ptr, ptr @br_error
  %r8089 = icmp ne ptr %r8088, null
  br i1 %r8089, label %error, label %ok8087
ok8087:
  br label %done8055
no8055:
  %r8092 = call ptr @rt(i32 73, ptr @s8091, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8093 = call ptr @f_eat(ptr %r8092)
  %r8095 = load ptr, ptr @br_error
  %r8096 = icmp ne ptr %r8095, null
  br i1 %r8096, label %error, label %ok8094
ok8094:
  %r8097 = call i1 @truth(ptr %r8093)
  br i1 %r8097, label %yes8090, label %no8090
yes8090:
  %r8098 = load ptr, ptr %b_level
  %r8099 = call ptr @f_match_cases(ptr %r8098)
  %r8101 = load ptr, ptr @br_error
  %r8102 = icmp ne ptr %r8101, null
  br i1 %r8102, label %error, label %ok8100
ok8100:
  br label %done8090
no8090:
  %r8105 = call ptr @rt(i32 73, ptr @s8104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8106 = call ptr @f_eat(ptr %r8105)
  %r8108 = load ptr, ptr @br_error
  %r8109 = icmp ne ptr %r8108, null
  br i1 %r8109, label %error, label %ok8107
ok8107:
  %r8110 = call i1 @truth(ptr %r8106)
  br i1 %r8110, label %yes8103, label %no8103
yes8103:
  %r8111 = load ptr, ptr %b_level
  %r8112 = call ptr @f_recovery(ptr %r8111)
  %r8114 = load ptr, ptr @br_error
  %r8115 = icmp ne ptr %r8114, null
  br i1 %r8115, label %error, label %ok8113
ok8113:
  br label %done8103
no8103:
  %r8116 = call ptr @f_simple()
  %r8118 = load ptr, ptr @br_error
  %r8119 = icmp ne ptr %r8118, null
  br i1 %r8119, label %error, label %ok8117
ok8117:
  br label %done8103
done8103:
  br label %done8090
done8090:
  br label %done8055
done8055:
  br label %done8042
done8042:
  br label %test8027
exit8027:
  %r8120 = call ptr @f_depth()
  %r8122 = load ptr, ptr @br_error
  %r8123 = icmp ne ptr %r8122, null
  br i1 %r8123, label %error, label %ok8121
ok8121:
  %r8124 = load ptr, ptr %b_level
  %r8125 = call double @br_float(ptr %r8120)
  %r8126 = call double @br_float(ptr %r8124)
  %r8127 = fcmp olt double %r8125, %r8126
  %r8128 = call ptr @br_bool(i1 %r8127)
  %r8130 = call ptr @rt(i32 73, ptr @s8129, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8131 = call ptr @f_check(ptr %r8128, ptr %r8130)
  %r8133 = load ptr, ptr @br_error
  %r8134 = icmp ne ptr %r8133, null
  br i1 %r8134, label %error, label %ok8132
ok8132:
  ret ptr null
error:
  ret ptr null
}
@s8148 = private unnamed_addr constant [6 x i8] c"error\00"
@s8234 = private unnamed_addr constant [7 x i8] c"ptr %p\00"
@s8245 = private unnamed_addr constant [3 x i8] c"%p\00"
@s8308 = private unnamed_addr constant [13 x i8] c"define ptr @\00"
define ptr @f_begin_fn(ptr %p0, ptr %p1, ptr %p2) {
  %b_name = alloca ptr
  %b_sig = alloca ptr
  %b_ctor = alloca ptr
  %b_params = alloca ptr
  %b_keys = alloca ptr
  %b_types = alloca ptr
  %b_short_8159 = alloca ptr
  %index8173 = alloca i64
  %b_k = alloca ptr
  %index8189 = alloca i64
  %b_ty = alloca ptr
  %b_index = alloca ptr
  %index8206 = alloca i64
  %b_param = alloca ptr
  %b_kind = alloca ptr
  %b_start = alloca ptr
  store ptr %p0, ptr %b_name
  store ptr %p1, ptr %b_sig
  store ptr %p2, ptr %b_ctor
  %r8135 = load ptr, ptr @b_owner
  %r8136 = load ptr, ptr %b_sig
  %r8137 = call ptr @rt(i32 73, ptr @s1041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8138 = call ptr @rt(i32 31, ptr %r8136, ptr %r8137, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8138, ptr @b_owner
  %r8139 = load ptr, ptr @b_locals
  %r8140 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8140, ptr @b_locals
  %r8141 = load ptr, ptr @b_slots
  %r8142 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8142, ptr @b_slots
  %r8143 = load ptr, ptr @b_prologue
  %r8144 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8144, ptr @b_prologue
  %r8145 = load ptr, ptr @b_output
  %r8146 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8146, ptr @b_output
  %r8147 = load ptr, ptr @b_handler
  %r8149 = call ptr @rt(i32 73, ptr @s8148, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8149, ptr @b_handler
  %r8150 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8150, ptr %b_params
  %r8151 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8151, ptr %b_keys
  %r8152 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8152, ptr %b_types
  %r8154 = load ptr, ptr %b_sig
  %r8155 = call ptr @rt(i32 73, ptr @s1041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8156 = call ptr @rt(i32 31, ptr %r8154, ptr %r8155, ptr null, ptr null, ptr null, ptr null)
  %r8157 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8158 = call ptr @rt(i32 0, ptr %r8156, ptr %r8157, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8158, ptr %b_short_8159
  %r8160 = call i1 @truth(ptr %r8158)
  br i1 %r8160, label %rhs8159, label %end8159
rhs8159:
  %r8161 = load ptr, ptr %b_ctor
  %r8162 = call ptr @rt(i32 50, ptr %r8161, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8162, ptr %b_short_8159
  br label %end8159
end8159:
  %r8163 = load ptr, ptr %b_short_8159
  %r8164 = call i1 @truth(ptr %r8163)
  br i1 %r8164, label %yes8153, label %no8153
yes8153:
  %r8165 = load ptr, ptr %b_keys
  %r8166 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8167 = call ptr @rt(i32 55, ptr %r8165, ptr %r8166, ptr null, ptr null, ptr null, ptr null)
  %r8168 = load ptr, ptr %b_types
  %r8169 = load ptr, ptr %b_sig
  %r8170 = call ptr @rt(i32 73, ptr @s1041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8171 = call ptr @rt(i32 31, ptr %r8169, ptr %r8170, ptr null, ptr null, ptr null, ptr null)
  %r8172 = call ptr @rt(i32 55, ptr %r8168, ptr %r8171, ptr null, ptr null, ptr null, ptr null)
  br label %done8153
no8153:
  br label %done8153
done8153:
  %r8174 = load ptr, ptr %b_sig
  %r8175 = call ptr @rt(i32 73, ptr @s1020, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8176 = call ptr @rt(i32 31, ptr %r8174, ptr %r8175, ptr null, ptr null, ptr null, ptr null)
  %r8177 = call ptr @rt(i32 68, ptr %r8176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8178 = call i64 @br_size(ptr %r8177)
  %r8179 = call ptr @br_items(ptr %r8177)
  store i64 0, ptr %index8173
  br label %test8173
test8173:
  %r8180 = load i64, ptr %index8173
  %r8181 = icmp ult i64 %r8180, %r8178
  br i1 %r8181, label %loop8173, label %exit8173
loop8173:
  %r8182 = getelementptr inbounds ptr, ptr %r8179, i64 %r8180
  %r8183 = load ptr, ptr %r8182
  store ptr %r8183, ptr %b_k
  %r8184 = load ptr, ptr %b_keys
  %r8185 = load ptr, ptr %b_k
  %r8186 = call ptr @rt(i32 55, ptr %r8184, ptr %r8185, ptr null, ptr null, ptr null, ptr null)
  %r8187 = load i64, ptr %index8173
  %r8188 = add nuw i64 %r8187, 1
  store i64 %r8188, ptr %index8173
  br label %test8173
exit8173:
  %r8190 = load ptr, ptr %b_sig
  %r8191 = call ptr @rt(i32 73, ptr @s1025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8192 = call ptr @rt(i32 31, ptr %r8190, ptr %r8191, ptr null, ptr null, ptr null, ptr null)
  %r8193 = call ptr @rt(i32 68, ptr %r8192, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8194 = call i64 @br_size(ptr %r8193)
  %r8195 = call ptr @br_items(ptr %r8193)
  store i64 0, ptr %index8189
  br label %test8189
test8189:
  %r8196 = load i64, ptr %index8189
  %r8197 = icmp ult i64 %r8196, %r8194
  br i1 %r8197, label %loop8189, label %exit8189
loop8189:
  %r8198 = getelementptr inbounds ptr, ptr %r8195, i64 %r8196
  %r8199 = load ptr, ptr %r8198
  store ptr %r8199, ptr %b_ty
  %r8200 = load ptr, ptr %b_types
  %r8201 = load ptr, ptr %b_ty
  %r8202 = call ptr @rt(i32 55, ptr %r8200, ptr %r8201, ptr null, ptr null, ptr null, ptr null)
  %r8203 = load i64, ptr %index8189
  %r8204 = add nuw i64 %r8203, 1
  store i64 %r8204, ptr %index8189
  br label %test8189
exit8189:
  %r8205 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8205, ptr %b_index
  %r8207 = load ptr, ptr %b_keys
  %r8208 = call ptr @rt(i32 68, ptr %r8207, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8209 = call i64 @br_size(ptr %r8208)
  %r8210 = call ptr @br_items(ptr %r8208)
  store i64 0, ptr %index8206
  br label %test8206
test8206:
  %r8211 = load i64, ptr %index8206
  %r8212 = icmp ult i64 %r8211, %r8209
  br i1 %r8212, label %loop8206, label %exit8206
loop8206:
  %r8213 = getelementptr inbounds ptr, ptr %r8210, i64 %r8211
  %r8214 = load ptr, ptr %r8213
  store ptr %r8214, ptr %b_param
  %r8215 = load ptr, ptr %b_types
  %r8216 = load ptr, ptr %b_index
  %r8217 = call ptr @rt(i32 31, ptr %r8215, ptr %r8216, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8217, ptr %b_kind
  %r8218 = load ptr, ptr @b_locals
  %r8219 = load ptr, ptr %b_param
  %r8220 = call ptr @rt(i32 31, ptr %r8218, ptr %r8219, ptr null, ptr null, ptr null, ptr null)
  %r8221 = load ptr, ptr %b_kind
  %r8222 = call ptr @rt(i32 56, ptr %r8218, ptr %r8219, ptr %r8221, ptr null, ptr null, ptr null)
  %r8223 = load ptr, ptr @b_symbols
  %r8224 = load ptr, ptr %b_param
  %r8225 = call ptr @rt(i32 31, ptr %r8223, ptr %r8224, ptr null, ptr null, ptr null, ptr null)
  %r8226 = load ptr, ptr %b_kind
  %r8227 = call ptr @rt(i32 56, ptr %r8223, ptr %r8224, ptr %r8226, ptr null, ptr null, ptr null)
  %r8229 = load ptr, ptr @b_target
  %r8230 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8231 = call ptr @rt(i32 8, ptr %r8229, ptr %r8230, ptr null, ptr null, ptr null, ptr null)
  %r8232 = call i1 @truth(ptr %r8231)
  br i1 %r8232, label %yes8228, label %no8228
yes8228:
  %r8233 = load ptr, ptr %b_params
  %r8235 = call ptr @rt(i32 73, ptr @s8234, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8236 = load ptr, ptr %b_index
  %r8237 = call ptr @rt(i32 71, ptr %r8236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8238 = call ptr @rt(i32 3, ptr %r8235, ptr %r8237, ptr null, ptr null, ptr null, ptr null)
  %r8239 = call ptr @rt(i32 55, ptr %r8233, ptr %r8238, ptr null, ptr null, ptr null, ptr null)
  %r8240 = load ptr, ptr %b_param
  %r8241 = call ptr @f_local_slot(ptr %r8240)
  %r8243 = load ptr, ptr @br_error
  %r8244 = icmp ne ptr %r8243, null
  br i1 %r8244, label %error, label %ok8242
ok8242:
  %r8246 = call ptr @rt(i32 73, ptr @s8245, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8247 = load ptr, ptr %b_index
  %r8248 = call ptr @rt(i32 71, ptr %r8247, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8249 = call ptr @rt(i32 3, ptr %r8246, ptr %r8248, ptr null, ptr null, ptr null, ptr null)
  %r8250 = call ptr @f_store(ptr %r8241, ptr %r8249)
  %r8252 = load ptr, ptr @br_error
  %r8253 = icmp ne ptr %r8252, null
  br i1 %r8253, label %error, label %ok8251
ok8251:
  br label %done8228
no8228:
  %r8254 = load ptr, ptr %b_params
  %r8255 = load ptr, ptr @b_target
  %r8256 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8257 = call ptr @rt(i32 8, ptr %r8255, ptr %r8256, ptr null, ptr null, ptr null, ptr null)
  %r8258 = load ptr, ptr %b_kind
  %r8259 = call ptr @f_cs_type(ptr %r8258)
  %r8261 = load ptr, ptr @br_error
  %r8262 = icmp ne ptr %r8261, null
  br i1 %r8262, label %error, label %ok8260
ok8260:
  %r8263 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8264 = call ptr @rt(i32 3, ptr %r8259, ptr %r8263, ptr null, ptr null, ptr null, ptr null)
  %r8265 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8266 = call ptr @f_choose(ptr %r8257, ptr %r8264, ptr %r8265)
  %r8268 = load ptr, ptr @br_error
  %r8269 = icmp ne ptr %r8268, null
  br i1 %r8269, label %error, label %ok8267
ok8267:
  %r8270 = call ptr @rt(i32 73, ptr @s3298, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8271 = call ptr @rt(i32 3, ptr %r8266, ptr %r8270, ptr null, ptr null, ptr null, ptr null)
  %r8272 = load ptr, ptr %b_param
  %r8273 = call ptr @rt(i32 3, ptr %r8271, ptr %r8272, ptr null, ptr null, ptr null, ptr null)
  %r8274 = call ptr @rt(i32 55, ptr %r8254, ptr %r8273, ptr null, ptr null, ptr null, ptr null)
  br label %done8228
done8228:
  %r8275 = load ptr, ptr %b_index
  %r8276 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8277 = call double @br_float(ptr %r8275)
  %r8278 = call double @br_float(ptr %r8276)
  %r8279 = fadd double %r8277, %r8278
  %r8280 = call ptr @br_num(double %r8279)
  store ptr %r8280, ptr %b_index
  %r8281 = load i64, ptr %index8206
  %r8282 = add nuw i64 %r8281, 1
  store i64 %r8282, ptr %index8206
  br label %test8206
exit8206:
  %r8283 = load ptr, ptr @b_target
  %r8284 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8285 = call ptr @rt(i32 8, ptr %r8283, ptr %r8284, ptr null, ptr null, ptr null, ptr null)
  %r8286 = load ptr, ptr %b_sig
  %r8287 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8288 = call ptr @rt(i32 31, ptr %r8286, ptr %r8287, ptr null, ptr null, ptr null, ptr null)
  %r8289 = call ptr @f_cs_type(ptr %r8288)
  %r8291 = load ptr, ptr @br_error
  %r8292 = icmp ne ptr %r8291, null
  br i1 %r8292, label %error, label %ok8290
ok8290:
  %r8293 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8294 = call ptr @f_choose(ptr %r8285, ptr %r8289, ptr %r8293)
  %r8296 = load ptr, ptr @br_error
  %r8297 = icmp ne ptr %r8296, null
  br i1 %r8297, label %error, label %ok8295
ok8295:
  %r8298 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8299 = call ptr @rt(i32 3, ptr %r8294, ptr %r8298, ptr null, ptr null, ptr null, ptr null)
  %r8300 = load ptr, ptr %b_name
  %r8301 = call ptr @rt(i32 3, ptr %r8299, ptr %r8300, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8301, ptr %b_start
  %r8303 = load ptr, ptr @b_target
  %r8304 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8305 = call ptr @rt(i32 8, ptr %r8303, ptr %r8304, ptr null, ptr null, ptr null, ptr null)
  %r8306 = call i1 @truth(ptr %r8305)
  br i1 %r8306, label %yes8302, label %no8302
yes8302:
  %r8307 = load ptr, ptr %b_start
  %r8309 = call ptr @rt(i32 73, ptr @s8308, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8310 = load ptr, ptr %b_name
  %r8311 = call ptr @rt(i32 3, ptr %r8309, ptr %r8310, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8311, ptr %b_start
  br label %done8302
no8302:
  br label %done8302
done8302:
  %r8312 = load ptr, ptr @b_declaration_start
  %r8313 = load ptr, ptr %b_start
  %r8314 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8315 = call ptr @rt(i32 3, ptr %r8313, ptr %r8314, ptr null, ptr null, ptr null, ptr null)
  %r8316 = load ptr, ptr %b_params
  %r8317 = call ptr @rt(i32 73, ptr @s1939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8318 = call ptr @rt(i32 40, ptr %r8316, ptr %r8317, ptr null, ptr null, ptr null, ptr null)
  %r8319 = call ptr @rt(i32 3, ptr %r8315, ptr %r8318, ptr null, ptr null, ptr null, ptr null)
  %r8320 = call ptr @rt(i32 73, ptr @s6638, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8321 = call ptr @rt(i32 3, ptr %r8319, ptr %r8320, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8321, ptr @b_declaration_start
  ret ptr null
error:
  ret ptr null
}
@s8339 = private unnamed_addr constant [15 x i8] c"  ret ptr null\00"
define ptr @f_finish_fn(ptr %p0) {
  %b_result = alloca ptr
  store ptr %p0, ptr %b_result
  %r8323 = load ptr, ptr @b_target
  %r8324 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8325 = call ptr @rt(i32 8, ptr %r8323, ptr %r8324, ptr null, ptr null, ptr null, ptr null)
  %r8326 = call i1 @truth(ptr %r8325)
  br i1 %r8326, label %yes8322, label %no8322
yes8322:
  %r8327 = call ptr @rt(i32 73, ptr @s6025, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8328 = load ptr, ptr %b_result
  %r8329 = call ptr @rt(i32 3, ptr %r8327, ptr %r8328, ptr null, ptr null, ptr null, ptr null)
  %r8330 = call ptr @f_emit(ptr %r8329)
  %r8332 = load ptr, ptr @br_error
  %r8333 = icmp ne ptr %r8332, null
  br i1 %r8333, label %error, label %ok8331
ok8331:
  %r8334 = call ptr @rt(i32 73, ptr @s8148, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8335 = call ptr @f_mark_block(ptr %r8334)
  %r8337 = load ptr, ptr @br_error
  %r8338 = icmp ne ptr %r8337, null
  br i1 %r8338, label %error, label %ok8336
ok8336:
  %r8340 = call ptr @rt(i32 73, ptr @s8339, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8341 = call ptr @f_emit(ptr %r8340)
  %r8343 = load ptr, ptr @br_error
  %r8344 = icmp ne ptr %r8343, null
  br i1 %r8344, label %error, label %ok8342
ok8342:
  br label %done8322
no8322:
  br label %done8322
done8322:
  %r8345 = load ptr, ptr @b_header
  %r8346 = load ptr, ptr @b_declaration_start
  %r8347 = call ptr @rt(i32 55, ptr %r8345, ptr %r8346, ptr null, ptr null, ptr null, ptr null)
  %r8348 = load ptr, ptr @b_header
  %r8349 = load ptr, ptr @b_prologue
  %r8350 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8351 = call ptr @rt(i32 40, ptr %r8349, ptr %r8350, ptr null, ptr null, ptr null, ptr null)
  %r8352 = call ptr @rt(i32 55, ptr %r8348, ptr %r8351, ptr null, ptr null, ptr null, ptr null)
  %r8353 = load ptr, ptr @b_header
  %r8354 = load ptr, ptr @b_output
  %r8355 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8356 = call ptr @rt(i32 40, ptr %r8354, ptr %r8355, ptr null, ptr null, ptr null, ptr null)
  %r8357 = call ptr @rt(i32 55, ptr %r8353, ptr %r8356, ptr null, ptr null, ptr null, ptr null)
  %r8358 = load ptr, ptr @b_header
  %r8359 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8360 = call ptr @rt(i32 55, ptr %r8358, ptr %r8359, ptr null, ptr null, ptr null, ptr null)
  ret ptr null
error:
  ret ptr null
}
@s8381 = private unnamed_addr constant [3 x i8] c"()\00"
@s8409 = private unnamed_addr constant [3 x i8] c"{}\00"
@s8436 = private unnamed_addr constant [21 x i8] c"public sealed class \00"
@s8440 = private unnamed_addr constant [4 x i8] c" {\0A\00"
@s8588 = private unnamed_addr constant [10 x i8] c"new Map()\00"
@s8590 = private unnamed_addr constant [3 x i8] c"[]\00"
@s8694 = private unnamed_addr constant [4 x i8] c" b_\00"
@s8699 = private unnamed_addr constant [3 x i8] c";\0A\00"
@s8748 = private unnamed_addr constant [10 x i8] c"b_self.f_\00"
@s8752 = private unnamed_addr constant [19 x i8] c" = (...args) => f_\00"
@s8761 = private unnamed_addr constant [18 x i8] c"(b_self,...args);\00"
@s8811 = private unnamed_addr constant [15 x i8] c"return b_self;\00"
define ptr @f_factory(ptr %p0) {
  %b_name = alloca ptr
  %b_sig = alloca ptr
  %b_instance = alloca ptr
  %b_empty = alloca ptr
  %b_short_8401 = alloca ptr
  %b_obj = alloca ptr
  %b_declaration = alloca ptr
  %b_short_8464 = alloca ptr
  %b_short_8473 = alloca ptr
  %b_short_8482 = alloca ptr
  %b_skip = alloca ptr
  %b_field = alloca ptr
  %b_ty = alloca ptr
  %b_val = alloca ptr
  %b_item = alloca ptr
  %b_short_8576 = alloca ptr
  %b_mapping = alloca ptr
  %b_empty2 = alloca ptr
  %b_short_8634 = alloca ptr
  %b_zero = alloca ptr
  %b_args0 = alloca ptr
  %b_short_8712 = alloca ptr
  %b_short_8720 = alloca ptr
  %b_short_8730 = alloca ptr
  %b_short_8735 = alloca ptr
  %b_method = alloca ptr
  store ptr %p0, ptr %b_name
  %r8361 = load ptr, ptr @b_functions
  %r8362 = load ptr, ptr %b_name
  %r8363 = call ptr @rt(i32 31, ptr %r8361, ptr %r8362, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8363, ptr %b_sig
  %r8364 = load ptr, ptr %b_sig
  %r8365 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8366 = call ptr @rt(i32 31, ptr %r8364, ptr %r8365, ptr null, ptr null, ptr null, ptr null)
  %r8367 = load ptr, ptr %b_name
  %r8368 = call ptr @rt(i32 56, ptr %r8364, ptr %r8365, ptr %r8367, ptr null, ptr null, ptr null)
  %r8369 = call ptr @rt(i32 73, ptr @s2525, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8370 = load ptr, ptr %b_name
  %r8371 = call ptr @rt(i32 3, ptr %r8369, ptr %r8370, ptr null, ptr null, ptr null, ptr null)
  %r8372 = load ptr, ptr %b_sig
  %r8373 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8374 = call ptr @f_begin_fn(ptr %r8371, ptr %r8372, ptr %r8373)
  %r8376 = load ptr, ptr @br_error
  %r8377 = icmp ne ptr %r8376, null
  br i1 %r8377, label %error, label %ok8375
ok8375:
  %r8378 = call ptr @rt(i32 73, ptr @s3753, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8379 = load ptr, ptr %b_name
  %r8380 = call ptr @rt(i32 3, ptr %r8378, ptr %r8379, ptr null, ptr null, ptr null, ptr null)
  %r8382 = call ptr @rt(i32 73, ptr @s8381, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8383 = call ptr @rt(i32 3, ptr %r8380, ptr %r8382, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8383, ptr %b_instance
  %r8385 = load ptr, ptr @b_target
  %r8386 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8387 = call ptr @rt(i32 8, ptr %r8385, ptr %r8386, ptr null, ptr null, ptr null, ptr null)
  %r8388 = call i1 @truth(ptr %r8387)
  br i1 %r8388, label %yes8384, label %no8384
yes8384:
  %r8389 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8389, ptr %b_empty
  %r8390 = load ptr, ptr %b_instance
  %r8391 = call ptr @rt(i32 73, ptr @s3540, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8392 = load ptr, ptr %b_empty
  %r8393 = call ptr @f_runtime(ptr %r8391, ptr %r8392)
  %r8395 = load ptr, ptr @br_error
  %r8396 = icmp ne ptr %r8395, null
  br i1 %r8396, label %error, label %ok8394
ok8394:
  store ptr %r8393, ptr %b_instance
  br label %done8384
no8384:
  br label %done8384
done8384:
  %r8398 = load ptr, ptr @b_target
  %r8399 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8400 = call ptr @rt(i32 8, ptr %r8398, ptr %r8399, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8400, ptr %b_short_8401
  %r8402 = call i1 @truth(ptr %r8400)
  br i1 %r8402, label %end8401, label %rhs8401
rhs8401:
  %r8403 = load ptr, ptr @b_target
  %r8404 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8405 = call ptr @rt(i32 8, ptr %r8403, ptr %r8404, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8405, ptr %b_short_8401
  br label %end8401
end8401:
  %r8406 = load ptr, ptr %b_short_8401
  %r8407 = call i1 @truth(ptr %r8406)
  br i1 %r8407, label %yes8397, label %no8397
yes8397:
  %r8408 = load ptr, ptr %b_instance
  %r8410 = call ptr @rt(i32 73, ptr @s8409, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8410, ptr %b_instance
  br label %done8397
no8397:
  br label %done8397
done8397:
  %r8411 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8412 = load ptr, ptr %b_name
  %r8413 = load ptr, ptr %b_instance
  %r8414 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8415 = call ptr @f_declare(ptr %r8411, ptr %r8412, ptr %r8413, ptr %r8414)
  %r8417 = load ptr, ptr @br_error
  %r8418 = icmp ne ptr %r8417, null
  br i1 %r8418, label %error, label %ok8416
ok8416:
  %r8419 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8420 = call ptr @f_lookup(ptr %r8419)
  %r8422 = load ptr, ptr @br_error
  %r8423 = icmp ne ptr %r8422, null
  br i1 %r8423, label %error, label %ok8421
ok8421:
  store ptr %r8420, ptr %b_obj
  %r8424 = load ptr, ptr @b_classes
  %r8425 = load ptr, ptr %b_name
  %r8426 = call ptr @rt(i32 31, ptr %r8424, ptr %r8425, ptr null, ptr null, ptr null, ptr null)
  %r8427 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8428 = call double @br_float(ptr %r8426)
  %r8429 = call double @br_float(ptr %r8427)
  %r8430 = fadd double %r8428, %r8429
  %r8431 = call ptr @br_num(double %r8430)
  %r8432 = call ptr @f_go(ptr %r8431)
  %r8434 = load ptr, ptr @br_error
  %r8435 = icmp ne ptr %r8434, null
  br i1 %r8435, label %error, label %ok8433
ok8433:
  %r8437 = call ptr @rt(i32 73, ptr @s8436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8438 = load ptr, ptr %b_name
  %r8439 = call ptr @rt(i32 3, ptr %r8437, ptr %r8438, ptr null, ptr null, ptr null, ptr null)
  %r8441 = call ptr @rt(i32 73, ptr @s8440, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8442 = call ptr @rt(i32 3, ptr %r8439, ptr %r8441, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8442, ptr %b_declaration
  br label %test8443
test8443:
  %r8444 = call ptr @f_depth()
  %r8446 = load ptr, ptr @br_error
  %r8447 = icmp ne ptr %r8446, null
  br i1 %r8447, label %error, label %ok8445
ok8445:
  %r8448 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8449 = call double @br_float(ptr %r8444)
  %r8450 = call double @br_float(ptr %r8448)
  %r8451 = fcmp ogt double %r8449, %r8450
  %r8452 = call ptr @br_bool(i1 %r8451)
  %r8453 = call i1 @truth(ptr %r8452)
  br i1 %r8453, label %loop8443, label %exit8443
loop8443:
  %r8455 = call ptr @f_depth()
  %r8457 = load ptr, ptr @br_error
  %r8458 = icmp ne ptr %r8457, null
  br i1 %r8458, label %error, label %ok8456
ok8456:
  %r8459 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8460 = call double @br_float(ptr %r8455)
  %r8461 = call double @br_float(ptr %r8459)
  %r8462 = fcmp oeq double %r8460, %r8461
  %r8463 = call ptr @br_bool(i1 %r8462)
  store ptr %r8463, ptr %b_short_8464
  %r8465 = call i1 @truth(ptr %r8463)
  br i1 %r8465, label %rhs8464, label %end8464
rhs8464:
  %r8466 = call ptr @f_peek()
  %r8468 = load ptr, ptr @br_error
  %r8469 = icmp ne ptr %r8468, null
  br i1 %r8469, label %error, label %ok8467
ok8467:
  %r8470 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8471 = call ptr @rt(i32 0, ptr %r8466, ptr %r8470, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8471, ptr %b_short_8464
  br label %end8464
end8464:
  %r8472 = load ptr, ptr %b_short_8464
  store ptr %r8472, ptr %b_short_8473
  %r8474 = call i1 @truth(ptr %r8472)
  br i1 %r8474, label %rhs8473, label %end8473
rhs8473:
  %r8475 = call ptr @f_peek()
  %r8477 = load ptr, ptr @br_error
  %r8478 = icmp ne ptr %r8477, null
  br i1 %r8478, label %error, label %ok8476
ok8476:
  %r8479 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8480 = call ptr @rt(i32 0, ptr %r8475, ptr %r8479, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8480, ptr %b_short_8473
  br label %end8473
end8473:
  %r8481 = load ptr, ptr %b_short_8473
  store ptr %r8481, ptr %b_short_8482
  %r8483 = call i1 @truth(ptr %r8481)
  br i1 %r8483, label %rhs8482, label %end8482
rhs8482:
  %r8484 = call ptr @f_peek()
  %r8486 = load ptr, ptr @br_error
  %r8487 = icmp ne ptr %r8486, null
  br i1 %r8487, label %error, label %ok8485
ok8485:
  %r8488 = call ptr @rt(i32 73, ptr @s1794, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8489 = call ptr @rt(i32 0, ptr %r8484, ptr %r8488, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8489, ptr %b_short_8482
  br label %end8482
end8482:
  %r8490 = load ptr, ptr %b_short_8482
  %r8491 = call i1 @truth(ptr %r8490)
  br i1 %r8491, label %yes8454, label %no8454
yes8454:
  %r8492 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8493 = call ptr @f_eat(ptr %r8492)
  %r8495 = load ptr, ptr @br_error
  %r8496 = icmp ne ptr %r8495, null
  br i1 %r8496, label %error, label %ok8494
ok8494:
  store ptr %r8493, ptr %b_skip
  %r8497 = call ptr @f_ident()
  %r8499 = load ptr, ptr @br_error
  %r8500 = icmp ne ptr %r8499, null
  br i1 %r8500, label %error, label %ok8498
ok8498:
  store ptr %r8497, ptr %b_field
  %r8501 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8502 = call ptr @f_need(ptr %r8501)
  %r8504 = load ptr, ptr @br_error
  %r8505 = icmp ne ptr %r8504, null
  br i1 %r8505, label %error, label %ok8503
ok8503:
  %r8506 = call ptr @f_typename()
  %r8508 = load ptr, ptr @br_error
  %r8509 = icmp ne ptr %r8508, null
  br i1 %r8509, label %error, label %ok8507
ok8507:
  store ptr %r8506, ptr %b_ty
  %r8510 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8510, ptr %b_val
  %r8512 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8513 = call ptr @f_eat(ptr %r8512)
  %r8515 = load ptr, ptr @br_error
  %r8516 = icmp ne ptr %r8515, null
  br i1 %r8516, label %error, label %ok8514
ok8514:
  %r8517 = call i1 @truth(ptr %r8513)
  br i1 %r8517, label %yes8511, label %no8511
yes8511:
  %r8518 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8519 = load ptr, ptr %b_ty
  %r8520 = call ptr @f_expression(ptr %r8518, ptr %r8519)
  %r8522 = load ptr, ptr @br_error
  %r8523 = icmp ne ptr %r8522, null
  br i1 %r8523, label %error, label %ok8521
ok8521:
  store ptr %r8520, ptr %b_item
  %r8524 = load ptr, ptr %b_ty
  %r8525 = load ptr, ptr %b_item
  %r8526 = call ptr @rt(i32 73, ptr @s983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8527 = call ptr @rt(i32 31, ptr %r8525, ptr %r8526, ptr null, ptr null, ptr null, ptr null)
  %r8528 = call ptr @f_verify(ptr %r8524, ptr %r8527)
  %r8530 = load ptr, ptr @br_error
  %r8531 = icmp ne ptr %r8530, null
  br i1 %r8531, label %error, label %ok8529
ok8529:
  %r8532 = load ptr, ptr %b_val
  %r8533 = load ptr, ptr %b_item
  %r8534 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8535 = call ptr @rt(i32 31, ptr %r8533, ptr %r8534, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8535, ptr %b_val
  br label %done8511
no8511:
  %r8537 = load ptr, ptr %b_ty
  %r8538 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8539 = call ptr @rt(i32 8, ptr %r8537, ptr %r8538, ptr null, ptr null, ptr null, ptr null)
  %r8540 = call i1 @truth(ptr %r8539)
  br i1 %r8540, label %yes8536, label %no8536
yes8536:
  %r8541 = load ptr, ptr %b_val
  %r8542 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8543 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8544 = call ptr @f_literal(ptr %r8542, ptr %r8543)
  %r8546 = load ptr, ptr @br_error
  %r8547 = icmp ne ptr %r8546, null
  br i1 %r8547, label %error, label %ok8545
ok8545:
  store ptr %r8544, ptr %b_val
  br label %done8536
no8536:
  br label %done8536
done8536:
  %r8549 = load ptr, ptr %b_ty
  %r8550 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8551 = call ptr @rt(i32 8, ptr %r8549, ptr %r8550, ptr null, ptr null, ptr null, ptr null)
  %r8552 = call i1 @truth(ptr %r8551)
  br i1 %r8552, label %yes8548, label %no8548
yes8548:
  %r8553 = load ptr, ptr %b_val
  %r8554 = call ptr @rt(i32 73, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8555 = call ptr @rt(i32 73, ptr @s2673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8556 = call ptr @f_literal(ptr %r8554, ptr %r8555)
  %r8558 = load ptr, ptr @br_error
  %r8559 = icmp ne ptr %r8558, null
  br i1 %r8559, label %error, label %ok8557
ok8557:
  store ptr %r8556, ptr %b_val
  br label %done8548
no8548:
  br label %done8548
done8548:
  %r8561 = load ptr, ptr %b_ty
  %r8562 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8563 = call ptr @rt(i32 8, ptr %r8561, ptr %r8562, ptr null, ptr null, ptr null, ptr null)
  %r8564 = call i1 @truth(ptr %r8563)
  br i1 %r8564, label %yes8560, label %no8560
yes8560:
  %r8565 = load ptr, ptr %b_val
  %r8566 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8567 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8568 = call ptr @f_literal(ptr %r8566, ptr %r8567)
  %r8570 = load ptr, ptr @br_error
  %r8571 = icmp ne ptr %r8570, null
  br i1 %r8571, label %error, label %ok8569
ok8569:
  store ptr %r8568, ptr %b_val
  br label %done8560
no8560:
  br label %done8560
done8560:
  %r8573 = load ptr, ptr %b_ty
  %r8574 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8575 = call ptr @rt(i32 70, ptr %r8573, ptr %r8574, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8575, ptr %b_short_8576
  %r8577 = call i1 @truth(ptr %r8575)
  br i1 %r8577, label %end8576, label %rhs8576
rhs8576:
  %r8578 = load ptr, ptr %b_ty
  %r8579 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8580 = call ptr @rt(i32 70, ptr %r8578, ptr %r8579, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8580, ptr %b_short_8576
  br label %end8576
end8576:
  %r8581 = load ptr, ptr %b_short_8576
  %r8582 = call i1 @truth(ptr %r8581)
  br i1 %r8582, label %yes8572, label %no8572
yes8572:
  %r8583 = load ptr, ptr %b_ty
  %r8584 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8585 = call ptr @rt(i32 70, ptr %r8583, ptr %r8584, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8585, ptr %b_mapping
  %r8586 = load ptr, ptr %b_val
  %r8587 = load ptr, ptr %b_mapping
  %r8589 = call ptr @rt(i32 73, ptr @s8588, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8591 = call ptr @rt(i32 73, ptr @s8590, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8592 = call ptr @f_choose(ptr %r8587, ptr %r8589, ptr %r8591)
  %r8594 = load ptr, ptr @br_error
  %r8595 = icmp ne ptr %r8594, null
  br i1 %r8595, label %error, label %ok8593
ok8593:
  store ptr %r8592, ptr %b_val
  %r8597 = load ptr, ptr @b_target
  %r8598 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8599 = call ptr @rt(i32 8, ptr %r8597, ptr %r8598, ptr null, ptr null, ptr null, ptr null)
  %r8600 = call i1 @truth(ptr %r8599)
  br i1 %r8600, label %yes8596, label %no8596
yes8596:
  %r8601 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8601, ptr %b_empty2
  %r8602 = load ptr, ptr %b_val
  %r8603 = load ptr, ptr %b_mapping
  %r8604 = call ptr @rt(i32 73, ptr @s3540, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8605 = call ptr @rt(i32 73, ptr @s3542, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8606 = call ptr @f_choose(ptr %r8603, ptr %r8604, ptr %r8605)
  %r8608 = load ptr, ptr @br_error
  %r8609 = icmp ne ptr %r8608, null
  br i1 %r8609, label %error, label %ok8607
ok8607:
  %r8610 = load ptr, ptr %b_empty2
  %r8611 = call ptr @f_runtime(ptr %r8606, ptr %r8610)
  %r8613 = load ptr, ptr @br_error
  %r8614 = icmp ne ptr %r8613, null
  br i1 %r8614, label %error, label %ok8612
ok8612:
  store ptr %r8611, ptr %b_val
  br label %done8596
no8596:
  br label %done8596
done8596:
  %r8616 = load ptr, ptr @b_target
  %r8617 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8618 = call ptr @rt(i32 8, ptr %r8616, ptr %r8617, ptr null, ptr null, ptr null, ptr null)
  %r8619 = call i1 @truth(ptr %r8618)
  br i1 %r8619, label %yes8615, label %no8615
yes8615:
  %r8620 = load ptr, ptr %b_val
  %r8621 = call ptr @rt(i32 73, ptr @s3753, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8622 = load ptr, ptr %b_ty
  %r8623 = call ptr @f_cs_type(ptr %r8622)
  %r8625 = load ptr, ptr @br_error
  %r8626 = icmp ne ptr %r8625, null
  br i1 %r8626, label %error, label %ok8624
ok8624:
  %r8627 = call ptr @rt(i32 3, ptr %r8621, ptr %r8623, ptr null, ptr null, ptr null, ptr null)
  %r8628 = call ptr @rt(i32 73, ptr @s8381, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8629 = call ptr @rt(i32 3, ptr %r8627, ptr %r8628, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8629, ptr %b_val
  br label %done8615
no8615:
  br label %done8615
done8615:
  br label %done8572
no8572:
  br label %done8572
done8572:
  %r8631 = load ptr, ptr %b_ty
  %r8632 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8633 = call ptr @rt(i32 8, ptr %r8631, ptr %r8632, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8633, ptr %b_short_8634
  %r8635 = call i1 @truth(ptr %r8633)
  br i1 %r8635, label %end8634, label %rhs8634
rhs8634:
  %r8636 = load ptr, ptr %b_ty
  %r8637 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8638 = call ptr @rt(i32 8, ptr %r8636, ptr %r8637, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8638, ptr %b_short_8634
  br label %end8634
end8634:
  %r8639 = load ptr, ptr %b_short_8634
  %r8640 = call i1 @truth(ptr %r8639)
  br i1 %r8640, label %yes8630, label %no8630
yes8630:
  %r8641 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8642 = call ptr @rt(i32 73, ptr @s1236, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8643 = call ptr @f_literal(ptr %r8641, ptr %r8642)
  %r8645 = load ptr, ptr @br_error
  %r8646 = icmp ne ptr %r8645, null
  br i1 %r8646, label %error, label %ok8644
ok8644:
  store ptr %r8643, ptr %b_zero
  %r8647 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8648 = load ptr, ptr %b_zero
  %r8649 = call ptr @rt(i32 55, ptr %r8647, ptr %r8648, ptr %r8648, ptr null, ptr null, ptr null)
  %r8650 = load ptr, ptr %b_zero
  %r8651 = call ptr @rt(i32 55, ptr %r8647, ptr %r8650, ptr %r8650, ptr null, ptr null, ptr null)
  store ptr %r8647, ptr %b_args0
  %r8653 = load ptr, ptr %b_ty
  %r8654 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8655 = call ptr @rt(i32 8, ptr %r8653, ptr %r8654, ptr null, ptr null, ptr null, ptr null)
  %r8656 = call i1 @truth(ptr %r8655)
  br i1 %r8656, label %yes8652, label %no8652
yes8652:
  %r8657 = load ptr, ptr %b_args0
  %r8658 = load ptr, ptr %b_zero
  %r8659 = call ptr @rt(i32 55, ptr %r8657, ptr %r8658, ptr null, ptr null, ptr null, ptr null)
  br label %done8652
no8652:
  br label %done8652
done8652:
  %r8660 = load ptr, ptr %b_val
  %r8661 = load ptr, ptr %b_ty
  %r8662 = load ptr, ptr %b_args0
  %r8663 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8664 = call ptr @f_external(ptr %r8661, ptr %r8662, ptr %r8663)
  %r8666 = load ptr, ptr @br_error
  %r8667 = icmp ne ptr %r8666, null
  br i1 %r8667, label %error, label %ok8665
ok8665:
  store ptr %r8664, ptr %b_val
  br label %done8630
no8630:
  br label %done8630
done8630:
  br label %done8511
done8511:
  %r8668 = load ptr, ptr %b_obj
  %r8669 = load ptr, ptr %b_field
  %r8670 = call ptr @f_property(ptr %r8668, ptr %r8669)
  %r8672 = load ptr, ptr @br_error
  %r8673 = icmp ne ptr %r8672, null
  br i1 %r8673, label %error, label %ok8671
ok8671:
  %r8674 = load ptr, ptr %b_ty
  %r8675 = load ptr, ptr %b_val
  %r8676 = call ptr @f_Value(ptr %r8674, ptr %r8675)
  %r8678 = load ptr, ptr @br_error
  %r8679 = icmp ne ptr %r8678, null
  br i1 %r8679, label %error, label %ok8677
ok8677:
  %r8680 = call ptr @f_assign_node(ptr %r8670, ptr %r8676)
  %r8682 = load ptr, ptr @br_error
  %r8683 = icmp ne ptr %r8682, null
  br i1 %r8683, label %error, label %ok8681
ok8681:
  %r8684 = load ptr, ptr %b_declaration
  %r8685 = load ptr, ptr %b_declaration
  %r8686 = call ptr @rt(i32 73, ptr @s3437, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8687 = call ptr @rt(i32 3, ptr %r8685, ptr %r8686, ptr null, ptr null, ptr null, ptr null)
  %r8688 = load ptr, ptr %b_ty
  %r8689 = call ptr @f_cs_type(ptr %r8688)
  %r8691 = load ptr, ptr @br_error
  %r8692 = icmp ne ptr %r8691, null
  br i1 %r8692, label %error, label %ok8690
ok8690:
  %r8693 = call ptr @rt(i32 3, ptr %r8687, ptr %r8689, ptr null, ptr null, ptr null, ptr null)
  %r8695 = call ptr @rt(i32 73, ptr @s8694, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8696 = call ptr @rt(i32 3, ptr %r8693, ptr %r8695, ptr null, ptr null, ptr null, ptr null)
  %r8697 = load ptr, ptr %b_field
  %r8698 = call ptr @rt(i32 3, ptr %r8696, ptr %r8697, ptr null, ptr null, ptr null, ptr null)
  %r8700 = call ptr @rt(i32 73, ptr @s8699, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8701 = call ptr @rt(i32 3, ptr %r8698, ptr %r8700, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8701, ptr %b_declaration
  br label %done8454
no8454:
  br label %done8454
done8454:
  %r8703 = call ptr @f_depth()
  %r8705 = load ptr, ptr @br_error
  %r8706 = icmp ne ptr %r8705, null
  br i1 %r8706, label %error, label %ok8704
ok8704:
  %r8707 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8708 = call double @br_float(ptr %r8703)
  %r8709 = call double @br_float(ptr %r8707)
  %r8710 = fcmp oeq double %r8708, %r8709
  %r8711 = call ptr @br_bool(i1 %r8710)
  store ptr %r8711, ptr %b_short_8712
  %r8713 = call i1 @truth(ptr %r8711)
  br i1 %r8713, label %rhs8712, label %end8712
rhs8712:
  %r8714 = call ptr @f_peek()
  %r8716 = load ptr, ptr @br_error
  %r8717 = icmp ne ptr %r8716, null
  br i1 %r8717, label %error, label %ok8715
ok8715:
  %r8718 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8719 = call ptr @rt(i32 8, ptr %r8714, ptr %r8718, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8719, ptr %b_short_8720
  %r8721 = call i1 @truth(ptr %r8719)
  br i1 %r8721, label %end8720, label %rhs8720
rhs8720:
  %r8722 = call ptr @f_peek()
  %r8724 = load ptr, ptr @br_error
  %r8725 = icmp ne ptr %r8724, null
  br i1 %r8725, label %error, label %ok8723
ok8723:
  %r8726 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8727 = call ptr @rt(i32 8, ptr %r8722, ptr %r8726, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8727, ptr %b_short_8720
  br label %end8720
end8720:
  %r8728 = load ptr, ptr %b_short_8720
  store ptr %r8728, ptr %b_short_8712
  br label %end8712
end8712:
  %r8729 = load ptr, ptr %b_short_8712
  store ptr %r8729, ptr %b_short_8730
  %r8731 = call i1 @truth(ptr %r8729)
  br i1 %r8731, label %rhs8730, label %end8730
rhs8730:
  %r8732 = load ptr, ptr @b_target
  %r8733 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8734 = call ptr @rt(i32 8, ptr %r8732, ptr %r8733, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8734, ptr %b_short_8735
  %r8736 = call i1 @truth(ptr %r8734)
  br i1 %r8736, label %end8735, label %rhs8735
rhs8735:
  %r8737 = load ptr, ptr @b_target
  %r8738 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8739 = call ptr @rt(i32 8, ptr %r8737, ptr %r8738, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8739, ptr %b_short_8735
  br label %end8735
end8735:
  %r8740 = load ptr, ptr %b_short_8735
  store ptr %r8740, ptr %b_short_8730
  br label %end8730
end8730:
  %r8741 = load ptr, ptr %b_short_8730
  %r8742 = call i1 @truth(ptr %r8741)
  br i1 %r8742, label %yes8702, label %no8702
yes8702:
  %r8743 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8744 = call ptr @f_word(ptr %r8743)
  %r8746 = load ptr, ptr @br_error
  %r8747 = icmp ne ptr %r8746, null
  br i1 %r8747, label %error, label %ok8745
ok8745:
  store ptr %r8744, ptr %b_method
  %r8749 = call ptr @rt(i32 73, ptr @s8748, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8750 = load ptr, ptr %b_method
  %r8751 = call ptr @rt(i32 3, ptr %r8749, ptr %r8750, ptr null, ptr null, ptr null, ptr null)
  %r8753 = call ptr @rt(i32 73, ptr @s8752, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8754 = call ptr @rt(i32 3, ptr %r8751, ptr %r8753, ptr null, ptr null, ptr null, ptr null)
  %r8755 = load ptr, ptr %b_name
  %r8756 = call ptr @rt(i32 3, ptr %r8754, ptr %r8755, ptr null, ptr null, ptr null, ptr null)
  %r8757 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8758 = call ptr @rt(i32 3, ptr %r8756, ptr %r8757, ptr null, ptr null, ptr null, ptr null)
  %r8759 = load ptr, ptr %b_method
  %r8760 = call ptr @rt(i32 3, ptr %r8758, ptr %r8759, ptr null, ptr null, ptr null, ptr null)
  %r8762 = call ptr @rt(i32 73, ptr @s8761, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8763 = call ptr @rt(i32 3, ptr %r8760, ptr %r8762, ptr null, ptr null, ptr null, ptr null)
  %r8764 = call ptr @f_emit(ptr %r8763)
  %r8766 = load ptr, ptr @br_error
  %r8767 = icmp ne ptr %r8766, null
  br i1 %r8767, label %error, label %ok8765
ok8765:
  br label %done8702
no8702:
  br label %done8702
done8702:
  %r8768 = call ptr @f_advance()
  %r8770 = load ptr, ptr @br_error
  %r8771 = icmp ne ptr %r8770, null
  br i1 %r8771, label %error, label %ok8769
ok8769:
  br label %test8443
exit8443:
  %r8773 = load ptr, ptr %b_sig
  %r8774 = call ptr @rt(i32 73, ptr @s1036, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8775 = call ptr @rt(i32 31, ptr %r8773, ptr %r8774, ptr null, ptr null, ptr null, ptr null)
  %r8776 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8777 = call double @br_float(ptr %r8775)
  %r8778 = call double @br_float(ptr %r8776)
  %r8779 = fcmp oge double %r8777, %r8778
  %r8780 = call ptr @br_bool(i1 %r8779)
  %r8781 = call i1 @truth(ptr %r8780)
  br i1 %r8781, label %yes8772, label %no8772
yes8772:
  %r8782 = load ptr, ptr %b_sig
  %r8783 = call ptr @rt(i32 73, ptr @s1036, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8784 = call ptr @rt(i32 31, ptr %r8782, ptr %r8783, ptr null, ptr null, ptr null, ptr null)
  %r8785 = call ptr @f_go(ptr %r8784)
  %r8787 = load ptr, ptr @br_error
  %r8788 = icmp ne ptr %r8787, null
  br i1 %r8788, label %error, label %ok8786
ok8786:
  %r8789 = load ptr, ptr @b_at
  %r8790 = load ptr, ptr @b_lines
  %r8791 = load ptr, ptr @b_current
  %r8792 = call ptr @rt(i32 31, ptr %r8790, ptr %r8791, ptr null, ptr null, ptr null, ptr null)
  %r8793 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8794 = call ptr @rt(i32 31, ptr %r8792, ptr %r8793, ptr null, ptr null, ptr null, ptr null)
  %r8795 = call ptr @rt(i32 44, ptr %r8794, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8796 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8797 = call double @br_float(ptr %r8795)
  %r8798 = call double @br_float(ptr %r8796)
  %r8799 = fsub double %r8797, %r8798
  %r8800 = call ptr @br_num(double %r8799)
  store ptr %r8800, ptr @b_at
  %r8801 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8802 = call ptr @f_suite(ptr %r8801)
  %r8804 = load ptr, ptr @br_error
  %r8805 = icmp ne ptr %r8804, null
  br i1 %r8805, label %error, label %ok8803
ok8803:
  br label %done8772
no8772:
  br label %done8772
done8772:
  %r8807 = load ptr, ptr @b_target
  %r8808 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8809 = call ptr @rt(i32 0, ptr %r8807, ptr %r8808, ptr null, ptr null, ptr null, ptr null)
  %r8810 = call i1 @truth(ptr %r8809)
  br i1 %r8810, label %yes8806, label %no8806
yes8806:
  %r8812 = call ptr @rt(i32 73, ptr @s8811, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8813 = call ptr @f_emit(ptr %r8812)
  %r8815 = load ptr, ptr @br_error
  %r8816 = icmp ne ptr %r8815, null
  br i1 %r8816, label %error, label %ok8814
ok8814:
  br label %done8806
no8806:
  br label %done8806
done8806:
  %r8817 = load ptr, ptr %b_obj
  %r8818 = call ptr @rt(i32 73, ptr @s988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8819 = call ptr @rt(i32 31, ptr %r8817, ptr %r8818, ptr null, ptr null, ptr null, ptr null)
  %r8820 = call ptr @f_finish_fn(ptr %r8819)
  %r8822 = load ptr, ptr @br_error
  %r8823 = icmp ne ptr %r8822, null
  br i1 %r8823, label %error, label %ok8821
ok8821:
  %r8825 = load ptr, ptr @b_target
  %r8826 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8827 = call ptr @rt(i32 8, ptr %r8825, ptr %r8826, ptr null, ptr null, ptr null, ptr null)
  %r8828 = call i1 @truth(ptr %r8827)
  br i1 %r8828, label %yes8824, label %no8824
yes8824:
  %r8829 = load ptr, ptr @b_header
  %r8830 = load ptr, ptr %b_declaration
  %r8831 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8832 = call ptr @rt(i32 3, ptr %r8830, ptr %r8831, ptr null, ptr null, ptr null, ptr null)
  %r8833 = call ptr @rt(i32 55, ptr %r8829, ptr %r8832, ptr null, ptr null, ptr null, ptr null)
  br label %done8824
no8824:
  br label %done8824
done8824:
  ret ptr null
error:
  ret ptr null
}
@s8844 = private unnamed_addr constant [477 x i8] c"declare ptr @rt(i32,ptr,ptr,ptr,ptr,ptr,ptr)\0Adeclare i64 @br_size(ptr nocapture readonly) nounwind memory(argmem: read)\0Adeclare ptr @br_items(ptr nocapture readonly) nounwind memory(argmem: read)\0Adeclare double @br_float(ptr nocapture readonly) nounwind memory(argmem: read)\0Adeclare ptr @br_num(double)\0Adeclare ptr @br_bool(i1) nounwind memory(none)\0Adeclare i1 @truth(ptr nocapture readonly) nounwind memory(argmem: read)\0Adeclare ptr @root(ptr)\0A@br_error = external global ptr\00"
@s8851 = private unnamed_addr constant [8 x i8] c"br_init\00"
@s8978 = private unnamed_addr constant [52 x i8] c" { public string tag; public object[] data; public \00"
@s8983 = private unnamed_addr constant [87 x i8] c"(string t, params object[] d){tag=t;data=d;} public override string ToString()=>tag; }\00"
@s9015 = private unnamed_addr constant [9 x i8] c"const E_\00"
@s9019 = private unnamed_addr constant [3 x i8] c"={\00"
@s9026 = private unnamed_addr constant [3 x i8] c"};\00"
@s9162 = private unnamed_addr constant [31 x i8] c"end typed function with return\00"
@s9194 = private unnamed_addr constant [7 x i8] c"packet\00"
@s9219 = private unnamed_addr constant [9 x i8] c"ptr %arg\00"
@s9233 = private unnamed_addr constant [19 x i8] c"define ptr @event_\00"
@s9241 = private unnamed_addr constant [18 x i8] c"){ ret ptr null }\00"
@s9248 = private unnamed_addr constant [32 x i8] c"define i32 @br_game(){ ret i32 \00"
@s9266 = private unnamed_addr constant [3 x i8] c" }\00"
@s9291 = private unnamed_addr constant [18 x i8] c"expected on start\00"
@s9301 = private unnamed_addr constant [25 x i8] c"void Awake(){br_init();}\00"
@s9303 = private unnamed_addr constant [11 x i8] c"br_init();\00"
define ptr @f_generate() {
  %b_start = alloca ptr
  %b_short_8883 = alloca ptr
  %b_pos = alloca ptr
  %b_encountered = alloca ptr
  %b_parent = alloca ptr
  %b_keyword = alloca ptr
  %b_name = alloca ptr
  %b_short_8962 = alloca ptr
  %b_members = alloca ptr
  %index8988 = alloca i64
  %b_variant = alloca ptr
  %b_short_9039 = alloca ptr
  %b_short_9045 = alloca ptr
  %b_key = alloca ptr
  %b_symbol = alloca ptr
  %b_sig = alloca ptr
  %b_level = alloca ptr
  %index9184 = alloca i64
  %b_hook = alloca ptr
  %b_short_9207 = alloca ptr
  %b_short_9213 = alloca ptr
  %b_param = alloca ptr
  %b_short_9253 = alloca ptr
  %b_short_9273 = alloca ptr
  %b_short_9279 = alloca ptr
  %b_short_9285 = alloca ptr
  %r8834 = call ptr @f_scan()
  %r8836 = load ptr, ptr @br_error
  %r8837 = icmp ne ptr %r8836, null
  br i1 %r8837, label %error, label %ok8835
ok8835:
  %r8839 = load ptr, ptr @b_target
  %r8840 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8841 = call ptr @rt(i32 8, ptr %r8839, ptr %r8840, ptr null, ptr null, ptr null, ptr null)
  %r8842 = call i1 @truth(ptr %r8841)
  br i1 %r8842, label %yes8838, label %no8838
yes8838:
  %r8843 = load ptr, ptr @b_header
  %r8845 = call ptr @rt(i32 73, ptr @s8844, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8846 = call ptr @rt(i32 55, ptr %r8843, ptr %r8845, ptr null, ptr null, ptr null, ptr null)
  br label %done8838
no8838:
  br label %done8838
done8838:
  %r8847 = call ptr @f_Signature()
  %r8849 = load ptr, ptr @br_error
  %r8850 = icmp ne ptr %r8849, null
  br i1 %r8850, label %error, label %ok8848
ok8848:
  store ptr %r8847, ptr %b_start
  %r8852 = call ptr @rt(i32 73, ptr @s8851, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8853 = load ptr, ptr %b_start
  %r8854 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8855 = call ptr @f_begin_fn(ptr %r8852, ptr %r8853, ptr %r8854)
  %r8857 = load ptr, ptr @br_error
  %r8858 = icmp ne ptr %r8857, null
  br i1 %r8858, label %error, label %ok8856
ok8856:
  %r8859 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8860 = call ptr @f_go(ptr %r8859)
  %r8862 = load ptr, ptr @br_error
  %r8863 = icmp ne ptr %r8862, null
  br i1 %r8863, label %error, label %ok8861
ok8861:
  br label %test8864
test8864:
  %r8865 = load ptr, ptr @b_current
  %r8866 = load ptr, ptr @b_lines
  %r8867 = call ptr @rt(i32 44, ptr %r8866, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8868 = call double @br_float(ptr %r8865)
  %r8869 = call double @br_float(ptr %r8867)
  %r8870 = fcmp olt double %r8868, %r8869
  %r8871 = call ptr @br_bool(i1 %r8870)
  %r8872 = call i1 @truth(ptr %r8871)
  br i1 %r8872, label %loop8864, label %exit8864
loop8864:
  %r8874 = call ptr @f_depth()
  %r8876 = load ptr, ptr @br_error
  %r8877 = icmp ne ptr %r8876, null
  br i1 %r8877, label %error, label %ok8875
ok8875:
  %r8878 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8879 = call double @br_float(ptr %r8874)
  %r8880 = call double @br_float(ptr %r8878)
  %r8881 = fcmp oeq double %r8879, %r8880
  %r8882 = call ptr @br_bool(i1 %r8881)
  store ptr %r8882, ptr %b_short_8883
  %r8884 = call i1 @truth(ptr %r8882)
  br i1 %r8884, label %rhs8883, label %end8883
rhs8883:
  %r8885 = call ptr @rt(i32 73, ptr @s1681, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8886 = call ptr @f_eat(ptr %r8885)
  %r8888 = load ptr, ptr @br_error
  %r8889 = icmp ne ptr %r8888, null
  br i1 %r8889, label %error, label %ok8887
ok8887:
  store ptr %r8886, ptr %b_short_8883
  br label %end8883
end8883:
  %r8890 = load ptr, ptr %b_short_8883
  %r8891 = call i1 @truth(ptr %r8890)
  br i1 %r8891, label %yes8873, label %no8873
yes8873:
  %r8892 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8893 = call ptr @f_binding(ptr %r8892)
  %r8895 = load ptr, ptr @br_error
  %r8896 = icmp ne ptr %r8895, null
  br i1 %r8896, label %error, label %ok8894
ok8894:
  br label %done8873
no8873:
  br label %done8873
done8873:
  %r8897 = call ptr @f_advance()
  %r8899 = load ptr, ptr @br_error
  %r8900 = icmp ne ptr %r8899, null
  br i1 %r8900, label %error, label %ok8898
ok8898:
  br label %test8864
exit8864:
  %r8901 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8902 = call ptr @f_finish_fn(ptr %r8901)
  %r8904 = load ptr, ptr @br_error
  %r8905 = icmp ne ptr %r8904, null
  br i1 %r8905, label %error, label %ok8903
ok8903:
  %r8906 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8906, ptr %b_pos
  %r8907 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8907, ptr %b_encountered
  %r8908 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8908, ptr %b_parent
  br label %test8909
test8909:
  %r8910 = load ptr, ptr %b_pos
  %r8911 = load ptr, ptr @b_lines
  %r8912 = call ptr @rt(i32 44, ptr %r8911, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8913 = call double @br_float(ptr %r8910)
  %r8914 = call double @br_float(ptr %r8912)
  %r8915 = fcmp olt double %r8913, %r8914
  %r8916 = call ptr @br_bool(i1 %r8915)
  %r8917 = call i1 @truth(ptr %r8916)
  br i1 %r8917, label %loop8909, label %exit8909
loop8909:
  %r8918 = load ptr, ptr %b_pos
  %r8919 = call ptr @f_go(ptr %r8918)
  %r8921 = load ptr, ptr @br_error
  %r8922 = icmp ne ptr %r8921, null
  br i1 %r8922, label %error, label %ok8920
ok8920:
  %r8923 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8924 = call ptr @f_word(ptr %r8923)
  %r8926 = load ptr, ptr @br_error
  %r8927 = icmp ne ptr %r8926, null
  br i1 %r8927, label %error, label %ok8925
ok8925:
  store ptr %r8924, ptr %b_keyword
  %r8928 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8929 = call ptr @f_word(ptr %r8928)
  %r8931 = load ptr, ptr @br_error
  %r8932 = icmp ne ptr %r8931, null
  br i1 %r8932, label %error, label %ok8930
ok8930:
  store ptr %r8929, ptr %b_name
  %r8934 = call ptr @f_depth()
  %r8936 = load ptr, ptr @br_error
  %r8937 = icmp ne ptr %r8936, null
  br i1 %r8937, label %error, label %ok8935
ok8935:
  %r8938 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8939 = call double @br_float(ptr %r8934)
  %r8940 = call double @br_float(ptr %r8938)
  %r8941 = fcmp oeq double %r8939, %r8940
  %r8942 = call ptr @br_bool(i1 %r8941)
  %r8943 = call i1 @truth(ptr %r8942)
  br i1 %r8943, label %yes8933, label %no8933
yes8933:
  %r8944 = load ptr, ptr %b_parent
  %r8945 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8945, ptr %b_parent
  %r8947 = load ptr, ptr %b_keyword
  %r8948 = call ptr @rt(i32 73, ptr @s1467, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8949 = call ptr @rt(i32 8, ptr %r8947, ptr %r8948, ptr null, ptr null, ptr null, ptr null)
  %r8950 = call i1 @truth(ptr %r8949)
  br i1 %r8950, label %yes8946, label %no8946
yes8946:
  %r8951 = load ptr, ptr %b_parent
  %r8952 = load ptr, ptr %b_name
  store ptr %r8952, ptr %b_parent
  %r8953 = load ptr, ptr %b_name
  %r8954 = call ptr @f_factory(ptr %r8953)
  %r8956 = load ptr, ptr @br_error
  %r8957 = icmp ne ptr %r8956, null
  br i1 %r8957, label %error, label %ok8955
ok8955:
  br label %done8946
no8946:
  br label %done8946
done8946:
  %r8959 = load ptr, ptr %b_keyword
  %r8960 = call ptr @rt(i32 73, ptr @s1473, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8961 = call ptr @rt(i32 8, ptr %r8959, ptr %r8960, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8961, ptr %b_short_8962
  %r8963 = call i1 @truth(ptr %r8961)
  br i1 %r8963, label %rhs8962, label %end8962
rhs8962:
  %r8964 = load ptr, ptr @b_target
  %r8965 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8966 = call ptr @rt(i32 0, ptr %r8964, ptr %r8965, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8966, ptr %b_short_8962
  br label %end8962
end8962:
  %r8967 = load ptr, ptr %b_short_8962
  %r8968 = call i1 @truth(ptr %r8967)
  br i1 %r8968, label %yes8958, label %no8958
yes8958:
  %r8970 = load ptr, ptr @b_target
  %r8971 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8972 = call ptr @rt(i32 8, ptr %r8970, ptr %r8971, ptr null, ptr null, ptr null, ptr null)
  %r8973 = call i1 @truth(ptr %r8972)
  br i1 %r8973, label %yes8969, label %no8969
yes8969:
  %r8974 = load ptr, ptr @b_header
  %r8975 = call ptr @rt(i32 73, ptr @s8436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8976 = load ptr, ptr %b_name
  %r8977 = call ptr @rt(i32 3, ptr %r8975, ptr %r8976, ptr null, ptr null, ptr null, ptr null)
  %r8979 = call ptr @rt(i32 73, ptr @s8978, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8980 = call ptr @rt(i32 3, ptr %r8977, ptr %r8979, ptr null, ptr null, ptr null, ptr null)
  %r8981 = load ptr, ptr %b_name
  %r8982 = call ptr @rt(i32 3, ptr %r8980, ptr %r8981, ptr null, ptr null, ptr null, ptr null)
  %r8984 = call ptr @rt(i32 73, ptr @s8983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8985 = call ptr @rt(i32 3, ptr %r8982, ptr %r8984, ptr null, ptr null, ptr null, ptr null)
  %r8986 = call ptr @rt(i32 55, ptr %r8974, ptr %r8985, ptr null, ptr null, ptr null, ptr null)
  br label %done8969
no8969:
  %r8987 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8987, ptr %b_members
  %r8989 = load ptr, ptr @b_enums
  %r8990 = load ptr, ptr %b_name
  %r8991 = call ptr @rt(i32 31, ptr %r8989, ptr %r8990, ptr null, ptr null, ptr null, ptr null)
  %r8992 = call ptr @rt(i32 68, ptr %r8991, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r8993 = call i64 @br_size(ptr %r8992)
  %r8994 = call ptr @br_items(ptr %r8992)
  store i64 0, ptr %index8988
  br label %test8988
test8988:
  %r8995 = load i64, ptr %index8988
  %r8996 = icmp ult i64 %r8995, %r8993
  br i1 %r8996, label %loop8988, label %exit8988
loop8988:
  %r8997 = getelementptr inbounds ptr, ptr %r8994, i64 %r8995
  %r8998 = load ptr, ptr %r8997
  store ptr %r8998, ptr %b_variant
  %r8999 = load ptr, ptr %b_members
  %r9000 = call ptr @rt(i32 73, ptr @s3202, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9001 = load ptr, ptr %b_variant
  %r9002 = call ptr @rt(i32 3, ptr %r9000, ptr %r9001, ptr null, ptr null, ptr null, ptr null)
  %r9003 = call ptr @rt(i32 73, ptr @s1078, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9004 = call ptr @rt(i32 3, ptr %r9002, ptr %r9003, ptr null, ptr null, ptr null, ptr null)
  %r9005 = load ptr, ptr %b_variant
  %r9006 = call ptr @f_quoted(ptr %r9005)
  %r9008 = load ptr, ptr @br_error
  %r9009 = icmp ne ptr %r9008, null
  br i1 %r9009, label %error, label %ok9007
ok9007:
  %r9010 = call ptr @rt(i32 3, ptr %r9004, ptr %r9006, ptr null, ptr null, ptr null, ptr null)
  %r9011 = call ptr @rt(i32 55, ptr %r8999, ptr %r9010, ptr null, ptr null, ptr null, ptr null)
  %r9012 = load i64, ptr %index8988
  %r9013 = add nuw i64 %r9012, 1
  store i64 %r9013, ptr %index8988
  br label %test8988
exit8988:
  %r9014 = load ptr, ptr @b_header
  %r9016 = call ptr @rt(i32 73, ptr @s9015, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9017 = load ptr, ptr %b_name
  %r9018 = call ptr @rt(i32 3, ptr %r9016, ptr %r9017, ptr null, ptr null, ptr null, ptr null)
  %r9020 = call ptr @rt(i32 73, ptr @s9019, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9021 = call ptr @rt(i32 3, ptr %r9018, ptr %r9020, ptr null, ptr null, ptr null, ptr null)
  %r9022 = load ptr, ptr %b_members
  %r9023 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9024 = call ptr @rt(i32 40, ptr %r9022, ptr %r9023, ptr null, ptr null, ptr null, ptr null)
  %r9025 = call ptr @rt(i32 3, ptr %r9021, ptr %r9024, ptr null, ptr null, ptr null, ptr null)
  %r9027 = call ptr @rt(i32 73, ptr @s9026, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9028 = call ptr @rt(i32 3, ptr %r9025, ptr %r9027, ptr null, ptr null, ptr null, ptr null)
  %r9029 = call ptr @rt(i32 55, ptr %r9014, ptr %r9028, ptr null, ptr null, ptr null, ptr null)
  br label %done8969
done8969:
  br label %done8958
no8958:
  br label %done8958
done8958:
  br label %done8933
no8933:
  br label %done8933
done8933:
  %r9030 = load ptr, ptr %b_pos
  %r9031 = call ptr @f_go(ptr %r9030)
  %r9033 = load ptr, ptr @br_error
  %r9034 = icmp ne ptr %r9033, null
  br i1 %r9034, label %error, label %ok9032
ok9032:
  %r9036 = load ptr, ptr %b_keyword
  %r9037 = call ptr @rt(i32 73, ptr @s1532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9038 = call ptr @rt(i32 8, ptr %r9036, ptr %r9037, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9038, ptr %b_short_9039
  %r9040 = call i1 @truth(ptr %r9038)
  br i1 %r9040, label %end9039, label %rhs9039
rhs9039:
  %r9041 = load ptr, ptr %b_keyword
  %r9042 = call ptr @rt(i32 73, ptr @s1538, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9043 = call ptr @rt(i32 8, ptr %r9041, ptr %r9042, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9043, ptr %b_short_9039
  br label %end9039
end9039:
  %r9044 = load ptr, ptr %b_short_9039
  store ptr %r9044, ptr %b_short_9045
  %r9046 = call i1 @truth(ptr %r9044)
  br i1 %r9046, label %end9045, label %rhs9045
rhs9045:
  %r9047 = load ptr, ptr %b_keyword
  %r9048 = call ptr @rt(i32 73, ptr @s1572, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9049 = call ptr @rt(i32 8, ptr %r9047, ptr %r9048, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9049, ptr %b_short_9045
  br label %end9045
end9045:
  %r9050 = load ptr, ptr %b_short_9045
  %r9051 = call i1 @truth(ptr %r9050)
  br i1 %r9051, label %yes9035, label %no9035
yes9035:
  %r9052 = load ptr, ptr %b_parent
  %r9053 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9054 = call ptr @rt(i32 8, ptr %r9052, ptr %r9053, ptr null, ptr null, ptr null, ptr null)
  %r9055 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9056 = load ptr, ptr %b_parent
  %r9057 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9058 = call ptr @rt(i32 3, ptr %r9056, ptr %r9057, ptr null, ptr null, ptr null, ptr null)
  %r9059 = call ptr @f_choose(ptr %r9054, ptr %r9055, ptr %r9058)
  %r9061 = load ptr, ptr @br_error
  %r9062 = icmp ne ptr %r9061, null
  br i1 %r9062, label %error, label %ok9060
ok9060:
  %r9063 = load ptr, ptr %b_name
  %r9064 = call ptr @rt(i32 3, ptr %r9059, ptr %r9063, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9064, ptr %b_key
  %r9065 = call ptr @rt(i32 73, ptr @s2525, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9066 = load ptr, ptr %b_key
  %r9067 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9068 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9069 = call ptr @rt(i32 61, ptr %r9066, ptr %r9067, ptr %r9068, ptr null, ptr null, ptr null)
  %r9070 = call ptr @rt(i32 3, ptr %r9065, ptr %r9069, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9070, ptr %b_symbol
  %r9072 = load ptr, ptr %b_keyword
  %r9073 = call ptr @rt(i32 73, ptr @s1572, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9074 = call ptr @rt(i32 8, ptr %r9072, ptr %r9073, ptr null, ptr null, ptr null, ptr null)
  %r9075 = call i1 @truth(ptr %r9074)
  br i1 %r9075, label %yes9071, label %no9071
yes9071:
  %r9077 = load ptr, ptr %b_encountered
  %r9078 = load ptr, ptr %b_name
  %r9079 = call ptr @rt(i32 35, ptr %r9077, ptr %r9078, ptr null, ptr null, ptr null, ptr null)
  %r9080 = call ptr @rt(i32 50, ptr %r9079, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9081 = call i1 @truth(ptr %r9080)
  br i1 %r9081, label %yes9076, label %no9076
yes9076:
  %r9082 = load ptr, ptr %b_encountered
  %r9083 = load ptr, ptr %b_name
  %r9084 = call ptr @rt(i32 31, ptr %r9082, ptr %r9083, ptr null, ptr null, ptr null, ptr null)
  %r9085 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9086 = call ptr @rt(i32 56, ptr %r9082, ptr %r9083, ptr %r9085, ptr null, ptr null, ptr null)
  br label %done9076
no9076:
  br label %done9076
done9076:
  %r9087 = load ptr, ptr %b_key
  %r9088 = load ptr, ptr @b_events
  %r9089 = load ptr, ptr %b_name
  %r9090 = call ptr @rt(i32 31, ptr %r9088, ptr %r9089, ptr null, ptr null, ptr null, ptr null)
  %r9091 = load ptr, ptr %b_encountered
  %r9092 = load ptr, ptr %b_name
  %r9093 = call ptr @rt(i32 31, ptr %r9091, ptr %r9092, ptr null, ptr null, ptr null, ptr null)
  %r9094 = call ptr @rt(i32 31, ptr %r9090, ptr %r9093, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9094, ptr %b_key
  %r9095 = load ptr, ptr %b_encountered
  %r9096 = load ptr, ptr %b_name
  %r9097 = call ptr @rt(i32 31, ptr %r9095, ptr %r9096, ptr null, ptr null, ptr null, ptr null)
  %r9098 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9099 = call double @br_float(ptr %r9097)
  %r9100 = call double @br_float(ptr %r9098)
  %r9101 = fadd double %r9099, %r9100
  %r9102 = call ptr @br_num(double %r9101)
  %r9103 = call ptr @rt(i32 56, ptr %r9095, ptr %r9096, ptr %r9102, ptr null, ptr null, ptr null)
  %r9104 = load ptr, ptr %b_symbol
  %r9105 = load ptr, ptr %b_key
  store ptr %r9105, ptr %b_symbol
  br label %done9071
no9071:
  br label %done9071
done9071:
  %r9106 = load ptr, ptr @b_functions
  %r9107 = load ptr, ptr %b_key
  %r9108 = call ptr @rt(i32 31, ptr %r9106, ptr %r9107, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9108, ptr %b_sig
  %r9109 = load ptr, ptr %b_symbol
  %r9110 = load ptr, ptr %b_sig
  %r9111 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9112 = call ptr @f_begin_fn(ptr %r9109, ptr %r9110, ptr %r9111)
  %r9114 = load ptr, ptr @br_error
  %r9115 = icmp ne ptr %r9114, null
  br i1 %r9115, label %error, label %ok9113
ok9113:
  %r9116 = load ptr, ptr @b_return_type
  %r9117 = load ptr, ptr %b_sig
  %r9118 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9119 = call ptr @rt(i32 31, ptr %r9117, ptr %r9118, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9119, ptr @b_return_type
  %r9120 = load ptr, ptr @b_at
  %r9121 = load ptr, ptr @b_lines
  %r9122 = load ptr, ptr @b_current
  %r9123 = call ptr @rt(i32 31, ptr %r9121, ptr %r9122, ptr null, ptr null, ptr null, ptr null)
  %r9124 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9125 = call ptr @rt(i32 31, ptr %r9123, ptr %r9124, ptr null, ptr null, ptr null, ptr null)
  %r9126 = call ptr @rt(i32 44, ptr %r9125, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9127 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9128 = call double @br_float(ptr %r9126)
  %r9129 = call double @br_float(ptr %r9127)
  %r9130 = fsub double %r9128, %r9129
  %r9131 = call ptr @br_num(double %r9130)
  store ptr %r9131, ptr @b_at
  %r9132 = call ptr @f_depth()
  %r9134 = load ptr, ptr @br_error
  %r9135 = icmp ne ptr %r9134, null
  br i1 %r9135, label %error, label %ok9133
ok9133:
  store ptr %r9132, ptr %b_level
  %r9136 = load ptr, ptr %b_level
  %r9137 = call ptr @f_suite(ptr %r9136)
  %r9139 = load ptr, ptr @br_error
  %r9140 = icmp ne ptr %r9139, null
  br i1 %r9140, label %error, label %ok9138
ok9138:
  %r9142 = load ptr, ptr %b_sig
  %r9143 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9144 = call ptr @rt(i32 31, ptr %r9142, ptr %r9143, ptr null, ptr null, ptr null, ptr null)
  %r9145 = call ptr @rt(i32 73, ptr @s56, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9146 = call ptr @rt(i32 0, ptr %r9144, ptr %r9145, ptr null, ptr null, ptr null, ptr null)
  %r9147 = call i1 @truth(ptr %r9146)
  br i1 %r9147, label %yes9141, label %no9141
yes9141:
  %r9148 = load ptr, ptr @b_lines
  %r9149 = load ptr, ptr @b_current
  %r9150 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9151 = call double @br_float(ptr %r9149)
  %r9152 = call double @br_float(ptr %r9150)
  %r9153 = fsub double %r9151, %r9152
  %r9154 = call ptr @br_num(double %r9153)
  %r9155 = call ptr @rt(i32 31, ptr %r9148, ptr %r9154, ptr null, ptr null, ptr null, ptr null)
  %r9156 = call ptr @rt(i32 73, ptr @s185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9157 = call ptr @rt(i32 31, ptr %r9155, ptr %r9156, ptr null, ptr null, ptr null, ptr null)
  %r9158 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9159 = call ptr @rt(i32 31, ptr %r9157, ptr %r9158, ptr null, ptr null, ptr null, ptr null)
  %r9160 = call ptr @rt(i32 73, ptr @s5983, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9161 = call ptr @rt(i32 8, ptr %r9159, ptr %r9160, ptr null, ptr null, ptr null, ptr null)
  %r9163 = call ptr @rt(i32 73, ptr @s9162, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9164 = call ptr @f_check(ptr %r9161, ptr %r9163)
  %r9166 = load ptr, ptr @br_error
  %r9167 = icmp ne ptr %r9166, null
  br i1 %r9167, label %error, label %ok9165
ok9165:
  br label %done9141
no9141:
  br label %done9141
done9141:
  %r9168 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9169 = call ptr @f_finish_fn(ptr %r9168)
  %r9171 = load ptr, ptr @br_error
  %r9172 = icmp ne ptr %r9171, null
  br i1 %r9172, label %error, label %ok9170
ok9170:
  br label %done9035
no9035:
  br label %done9035
done9035:
  %r9173 = load ptr, ptr %b_pos
  %r9174 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9175 = call double @br_float(ptr %r9173)
  %r9176 = call double @br_float(ptr %r9174)
  %r9177 = fadd double %r9175, %r9176
  %r9178 = call ptr @br_num(double %r9177)
  store ptr %r9178, ptr %b_pos
  br label %test8909
exit8909:
  %r9180 = load ptr, ptr @b_target
  %r9181 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9182 = call ptr @rt(i32 8, ptr %r9180, ptr %r9181, ptr null, ptr null, ptr null, ptr null)
  %r9183 = call i1 @truth(ptr %r9182)
  br i1 %r9183, label %yes9179, label %no9179
yes9179:
  %r9185 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9186 = call ptr @rt(i32 73, ptr @s2700, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9187 = call ptr @rt(i32 55, ptr %r9185, ptr %r9186, ptr %r9186, ptr null, ptr null, ptr null)
  %r9188 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9189 = call ptr @rt(i32 55, ptr %r9185, ptr %r9188, ptr %r9188, ptr null, ptr null, ptr null)
  %r9190 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9191 = call ptr @rt(i32 55, ptr %r9185, ptr %r9190, ptr %r9190, ptr null, ptr null, ptr null)
  %r9192 = call ptr @rt(i32 73, ptr @s1599, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9193 = call ptr @rt(i32 55, ptr %r9185, ptr %r9192, ptr %r9192, ptr null, ptr null, ptr null)
  %r9195 = call ptr @rt(i32 73, ptr @s9194, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9196 = call ptr @rt(i32 55, ptr %r9185, ptr %r9195, ptr %r9195, ptr null, ptr null, ptr null)
  %r9197 = call ptr @rt(i32 68, ptr %r9185, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9198 = call i64 @br_size(ptr %r9197)
  %r9199 = call ptr @br_items(ptr %r9197)
  store i64 0, ptr %index9184
  br label %test9184
test9184:
  %r9200 = load i64, ptr %index9184
  %r9201 = icmp ult i64 %r9200, %r9198
  br i1 %r9201, label %loop9184, label %exit9184
loop9184:
  %r9202 = getelementptr inbounds ptr, ptr %r9199, i64 %r9200
  %r9203 = load ptr, ptr %r9202
  store ptr %r9203, ptr %b_hook
  %r9204 = load ptr, ptr %b_hook
  %r9205 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9206 = call ptr @rt(i32 8, ptr %r9204, ptr %r9205, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9206, ptr %b_short_9207
  %r9208 = call i1 @truth(ptr %r9206)
  br i1 %r9208, label %end9207, label %rhs9207
rhs9207:
  %r9209 = load ptr, ptr %b_hook
  %r9210 = call ptr @rt(i32 73, ptr @s1599, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9211 = call ptr @rt(i32 8, ptr %r9209, ptr %r9210, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9211, ptr %b_short_9207
  br label %end9207
end9207:
  %r9212 = load ptr, ptr %b_short_9207
  store ptr %r9212, ptr %b_short_9213
  %r9214 = call i1 @truth(ptr %r9212)
  br i1 %r9214, label %end9213, label %rhs9213
rhs9213:
  %r9215 = load ptr, ptr %b_hook
  %r9216 = call ptr @rt(i32 73, ptr @s9194, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9217 = call ptr @rt(i32 8, ptr %r9215, ptr %r9216, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9217, ptr %b_short_9213
  br label %end9213
end9213:
  %r9218 = load ptr, ptr %b_short_9213
  %r9220 = call ptr @rt(i32 73, ptr @s9219, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9221 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9222 = call ptr @f_choose(ptr %r9218, ptr %r9220, ptr %r9221)
  %r9224 = load ptr, ptr @br_error
  %r9225 = icmp ne ptr %r9224, null
  br i1 %r9225, label %error, label %ok9223
ok9223:
  store ptr %r9222, ptr %b_param
  %r9227 = load ptr, ptr @b_events
  %r9228 = load ptr, ptr %b_hook
  %r9229 = call ptr @rt(i32 35, ptr %r9227, ptr %r9228, ptr null, ptr null, ptr null, ptr null)
  %r9230 = call ptr @rt(i32 50, ptr %r9229, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9231 = call i1 @truth(ptr %r9230)
  br i1 %r9231, label %yes9226, label %no9226
yes9226:
  %r9232 = load ptr, ptr @b_header
  %r9234 = call ptr @rt(i32 73, ptr @s9233, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9235 = load ptr, ptr %b_hook
  %r9236 = call ptr @rt(i32 3, ptr %r9234, ptr %r9235, ptr null, ptr null, ptr null, ptr null)
  %r9237 = call ptr @rt(i32 73, ptr @s1345, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9238 = call ptr @rt(i32 3, ptr %r9236, ptr %r9237, ptr null, ptr null, ptr null, ptr null)
  %r9239 = load ptr, ptr %b_param
  %r9240 = call ptr @rt(i32 3, ptr %r9238, ptr %r9239, ptr null, ptr null, ptr null, ptr null)
  %r9242 = call ptr @rt(i32 73, ptr @s9241, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9243 = call ptr @rt(i32 3, ptr %r9240, ptr %r9242, ptr null, ptr null, ptr null, ptr null)
  %r9244 = call ptr @rt(i32 55, ptr %r9232, ptr %r9243, ptr null, ptr null, ptr null, ptr null)
  br label %done9226
no9226:
  br label %done9226
done9226:
  %r9245 = load i64, ptr %index9184
  %r9246 = add nuw i64 %r9245, 1
  store i64 %r9246, ptr %index9184
  br label %test9184
exit9184:
  %r9247 = load ptr, ptr @b_header
  %r9249 = call ptr @rt(i32 73, ptr @s9248, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9250 = load ptr, ptr @b_events
  %r9251 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9252 = call ptr @rt(i32 35, ptr %r9250, ptr %r9251, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9252, ptr %b_short_9253
  %r9254 = call i1 @truth(ptr %r9252)
  br i1 %r9254, label %end9253, label %rhs9253
rhs9253:
  %r9255 = load ptr, ptr @b_events
  %r9256 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9257 = call ptr @rt(i32 35, ptr %r9255, ptr %r9256, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9257, ptr %b_short_9253
  br label %end9253
end9253:
  %r9258 = load ptr, ptr %b_short_9253
  %r9259 = call ptr @rt(i32 73, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9260 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9261 = call ptr @f_choose(ptr %r9258, ptr %r9259, ptr %r9260)
  %r9263 = load ptr, ptr @br_error
  %r9264 = icmp ne ptr %r9263, null
  br i1 %r9264, label %error, label %ok9262
ok9262:
  %r9265 = call ptr @rt(i32 3, ptr %r9249, ptr %r9261, ptr null, ptr null, ptr null, ptr null)
  %r9267 = call ptr @rt(i32 73, ptr @s9266, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9268 = call ptr @rt(i32 3, ptr %r9265, ptr %r9267, ptr null, ptr null, ptr null, ptr null)
  %r9269 = call ptr @rt(i32 55, ptr %r9247, ptr %r9268, ptr null, ptr null, ptr null, ptr null)
  %r9270 = load ptr, ptr @b_events
  %r9271 = call ptr @rt(i32 73, ptr @s2700, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9272 = call ptr @rt(i32 35, ptr %r9270, ptr %r9271, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9272, ptr %b_short_9273
  %r9274 = call i1 @truth(ptr %r9272)
  br i1 %r9274, label %end9273, label %rhs9273
rhs9273:
  %r9275 = load ptr, ptr @b_events
  %r9276 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9277 = call ptr @rt(i32 35, ptr %r9275, ptr %r9276, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9277, ptr %b_short_9273
  br label %end9273
end9273:
  %r9278 = load ptr, ptr %b_short_9273
  store ptr %r9278, ptr %b_short_9279
  %r9280 = call i1 @truth(ptr %r9278)
  br i1 %r9280, label %end9279, label %rhs9279
rhs9279:
  %r9281 = load ptr, ptr @b_events
  %r9282 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9283 = call ptr @rt(i32 35, ptr %r9281, ptr %r9282, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9283, ptr %b_short_9279
  br label %end9279
end9279:
  %r9284 = load ptr, ptr %b_short_9279
  store ptr %r9284, ptr %b_short_9285
  %r9286 = call i1 @truth(ptr %r9284)
  br i1 %r9286, label %end9285, label %rhs9285
rhs9285:
  %r9287 = load ptr, ptr @b_mode
  %r9288 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9289 = call ptr @rt(i32 8, ptr %r9287, ptr %r9288, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9289, ptr %b_short_9285
  br label %end9285
end9285:
  %r9290 = load ptr, ptr %b_short_9285
  %r9292 = call ptr @rt(i32 73, ptr @s9291, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9293 = call ptr @f_check(ptr %r9290, ptr %r9292)
  %r9295 = load ptr, ptr @br_error
  %r9296 = icmp ne ptr %r9295, null
  br i1 %r9296, label %error, label %ok9294
ok9294:
  br label %done9179
no9179:
  %r9297 = load ptr, ptr @b_header
  %r9298 = load ptr, ptr @b_target
  %r9299 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9300 = call ptr @rt(i32 8, ptr %r9298, ptr %r9299, ptr null, ptr null, ptr null, ptr null)
  %r9302 = call ptr @rt(i32 73, ptr @s9301, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9304 = call ptr @rt(i32 73, ptr @s9303, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9305 = call ptr @f_choose(ptr %r9300, ptr %r9302, ptr %r9304)
  %r9307 = load ptr, ptr @br_error
  %r9308 = icmp ne ptr %r9307, null
  br i1 %r9308, label %error, label %ok9306
ok9306:
  %r9309 = call ptr @rt(i32 55, ptr %r9297, ptr %r9305, ptr null, ptr null, ptr null, ptr null)
  br label %done9179
done9179:
  ret ptr null
error:
  ret ptr null
}
@s9311 = private unnamed_addr constant [6 x i8] c"macos\00"
@s9314 = private unnamed_addr constant [2 x i8] c"o\00"
@s9317 = private unnamed_addr constant [8 x i8] c"windows\00"
@s9320 = private unnamed_addr constant [2 x i8] c"w\00"
@s9322 = private unnamed_addr constant [2 x i8] c"e\00"
@s9332 = private unnamed_addr constant [5 x i8] c"e-m:\00"
@s9336 = private unnamed_addr constant [35 x i8] c"-p270:32:32-p271:32:32-p272:64:64-\00"
@s9346 = private unnamed_addr constant [19 x i8] c"i8:8:32-i16:16:32-\00"
@s9351 = private unnamed_addr constant [17 x i8] c"i64:64-i128:128-\00"
@s9355 = private unnamed_addr constant [6 x i8] c"arm64\00"
@s9358 = private unnamed_addr constant [17 x i8] c"n32:64-S128-Fn32\00"
@s9360 = private unnamed_addr constant [25 x i8] c"f80:128-n8:16:32:64-S128\00"
@s9367 = private unnamed_addr constant [21 x i8] c"target datalayout = \00"
@s9375 = private unnamed_addr constant [18 x i8] c"\0Atarget triple = \00"
define ptr @f_target_header() {
  %b_format = alloca ptr
  %b_layout = alloca ptr
  %r9310 = load ptr, ptr @b_machine
  %r9312 = call ptr @rt(i32 73, ptr @s9311, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9313 = call ptr @rt(i32 70, ptr %r9310, ptr %r9312, ptr null, ptr null, ptr null, ptr null)
  %r9315 = call ptr @rt(i32 73, ptr @s9314, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9316 = load ptr, ptr @b_machine
  %r9318 = call ptr @rt(i32 73, ptr @s9317, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9319 = call ptr @rt(i32 70, ptr %r9316, ptr %r9318, ptr null, ptr null, ptr null, ptr null)
  %r9321 = call ptr @rt(i32 73, ptr @s9320, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9323 = call ptr @rt(i32 73, ptr @s9322, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9324 = call ptr @f_choose(ptr %r9319, ptr %r9321, ptr %r9323)
  %r9326 = load ptr, ptr @br_error
  %r9327 = icmp ne ptr %r9326, null
  br i1 %r9327, label %error, label %ok9325
ok9325:
  %r9328 = call ptr @f_choose(ptr %r9313, ptr %r9315, ptr %r9324)
  %r9330 = load ptr, ptr @br_error
  %r9331 = icmp ne ptr %r9330, null
  br i1 %r9331, label %error, label %ok9329
ok9329:
  store ptr %r9328, ptr %b_format
  %r9333 = call ptr @rt(i32 73, ptr @s9332, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9334 = load ptr, ptr %b_format
  %r9335 = call ptr @rt(i32 3, ptr %r9333, ptr %r9334, ptr null, ptr null, ptr null, ptr null)
  %r9337 = call ptr @rt(i32 73, ptr @s9336, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9338 = call ptr @rt(i32 3, ptr %r9335, ptr %r9337, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9338, ptr %b_layout
  %r9340 = load ptr, ptr @b_machine
  %r9341 = call ptr @rt(i32 73, ptr @s156, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9342 = call ptr @rt(i32 8, ptr %r9340, ptr %r9341, ptr null, ptr null, ptr null, ptr null)
  %r9343 = call i1 @truth(ptr %r9342)
  br i1 %r9343, label %yes9339, label %no9339
yes9339:
  %r9344 = load ptr, ptr %b_layout
  %r9345 = load ptr, ptr %b_layout
  %r9347 = call ptr @rt(i32 73, ptr @s9346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9348 = call ptr @rt(i32 3, ptr %r9345, ptr %r9347, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9348, ptr %b_layout
  br label %done9339
no9339:
  br label %done9339
done9339:
  %r9349 = load ptr, ptr %b_layout
  %r9350 = load ptr, ptr %b_layout
  %r9352 = call ptr @rt(i32 73, ptr @s9351, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9353 = call ptr @rt(i32 3, ptr %r9350, ptr %r9352, ptr null, ptr null, ptr null, ptr null)
  %r9354 = load ptr, ptr @b_machine
  %r9356 = call ptr @rt(i32 73, ptr @s9355, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9357 = call ptr @rt(i32 26, ptr %r9354, ptr %r9356, ptr null, ptr null, ptr null, ptr null)
  %r9359 = call ptr @rt(i32 73, ptr @s9358, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9361 = call ptr @rt(i32 73, ptr @s9360, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9362 = call ptr @f_choose(ptr %r9357, ptr %r9359, ptr %r9361)
  %r9364 = load ptr, ptr @br_error
  %r9365 = icmp ne ptr %r9364, null
  br i1 %r9365, label %error, label %ok9363
ok9363:
  %r9366 = call ptr @rt(i32 3, ptr %r9353, ptr %r9362, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9366, ptr %b_layout
  %r9368 = call ptr @rt(i32 73, ptr @s9367, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9369 = load ptr, ptr %b_layout
  %r9370 = call ptr @f_quoted(ptr %r9369)
  %r9372 = load ptr, ptr @br_error
  %r9373 = icmp ne ptr %r9372, null
  br i1 %r9373, label %error, label %ok9371
ok9371:
  %r9374 = call ptr @rt(i32 3, ptr %r9368, ptr %r9370, ptr null, ptr null, ptr null, ptr null)
  %r9376 = call ptr @rt(i32 73, ptr @s9375, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9377 = call ptr @rt(i32 3, ptr %r9374, ptr %r9376, ptr null, ptr null, ptr null, ptr null)
  %r9378 = load ptr, ptr @b_targets
  %r9379 = load ptr, ptr @b_machine
  %r9380 = call ptr @rt(i32 31, ptr %r9378, ptr %r9379, ptr null, ptr null, ptr null, ptr null)
  %r9381 = call ptr @f_quoted(ptr %r9380)
  %r9383 = load ptr, ptr @br_error
  %r9384 = icmp ne ptr %r9383, null
  br i1 %r9384, label %error, label %ok9382
ok9382:
  %r9385 = call ptr @rt(i32 3, ptr %r9377, ptr %r9381, ptr null, ptr null, ptr null, ptr null)
  %r9386 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9387 = call ptr @rt(i32 3, ptr %r9385, ptr %r9386, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r9387
after9388:
  ret ptr null
error:
  ret ptr null
}
@s9407 = private unnamed_addr constant [5 x i8] c".exe\00"
@s9418 = private unnamed_addr constant [4 x i8] c".ll\00"
@s9423 = private unnamed_addr constant [5 x i8] c"llvm\00"
@s9445 = private unnamed_addr constant [10 x i8] c"--target=\00"
@s9471 = private unnamed_addr constant [21 x i8] c"-Wno-override-module\00"
@s9473 = private unnamed_addr constant [7 x i8] c"clang \00"
@s9491 = private unnamed_addr constant [7 x i8] c"object\00"
@s9496 = private unnamed_addr constant [8 x i8] c" -c -o \00"
@s9511 = private unnamed_addr constant [28 x i8] c"LLVM object emission failed\00"
@s9519 = private unnamed_addr constant [13 x i8] c"/breeze_rt.c\00"
@s9522 = private unnamed_addr constant [20179 x i8] c"#define _GNU_SOURCE 1\0A// Breeze native value ABI. A process arena is swept at frame boundaries.\0A// Only slots registered by br_init survive the sweep, including object cycles.\0A#include <ctype.h>\0A#include <limits.h>\0A#include <math.h>\0A#include <stdbool.h>\0A#include <stdint.h>\0A\0A#include <stdio.h>\0A#include <stdlib.h>\0A#include <string.h>\0A#include <sys/stat.h>\0A#include \22platform.h\22\0A#include \22json.h\22\0Atypedef struct Cell *V;\0Aenum Kind { NUM, BBOOL, TEXT, LIST, MAP, TAG, VECTOR };\0Astruct Cell {\0A  V next;\0A  int type, mark;\0A  double x;\0A  char *s;\0A  size_t n;\0A  union {\0A    struct {\0A      size_t cap;\0A      V *data;\0A    };\0A    char small[16];\0A    struct {\0A      V parent;\0A      size_t offset;\0A    } view;\0A  };\0A  bool borrowed;\0A};\0Astatic V arena, **roots;\0A// Batch small allocations into pages. Sweep unreachable cells onto a freelist.\0Aenum { PAGE_SIZE = 2048 };\0Astruct Page {\0A  struct Page *prev;\0A  size_t used;\0A  struct Cell cells[PAGE_SIZE];\0A};\0Astatic struct Page *pages;\0Astatic V reusable;\0Astatic struct Cell flags[2] = {{.type = BBOOL}, {.type = BBOOL, .x = 1}};\0Astatic struct Cell ascii[128];\0Astatic char chars[128][2];\0Astatic V character(unsigned char c) {\0A  chars[c][0] = (char)c;\0A  ascii[c].type = TEXT;\0A  ascii[c].n = c != 0;\0A  ascii[c].s = chars[c];\0A  return &ascii[c];\0A}\0A\0Astatic size_t nroots;\0AV br_error;\0Astatic V cli;\0Astatic bool streaming;\0Aextern V event_packet(V);\0A\0Astatic V create(int kind) {\0A  V v = reusable;\0A  if (v) {\0A    reusable = v->next;\0A    memset(v, 0, sizeof *v);\0A  } else {\0A    if (!pages || pages->used == PAGE_SIZE) {\0A      struct Page *page = calloc(1, sizeof *page);\0A      if (!page)\0A        abort();\0A      page->prev = pages;\0A      pages = page;\0A    }\0A    v = &pages->cells[pages->used++];\0A  }\0A  v->type = kind;\0A  v->next = arena;\0A  arena = v;\0A  return v;\0A}\0AV root(V *slot) {\0A  roots = realloc(roots, (nroots + 1) * sizeof *roots);\0A  roots[nroots++] = slot;\0A  return NULL;\0A}\0Astatic void mark(V v) {\0A  if (!v || v->mark)\0A    return;\0A  v->mark = 1;\0A  if (v->type == TEXT) {\0A    if (v->borrowed)\0A      mark(v->view.parent);\0A    return;\0A  }\0A  for (size_t i = 0; i < v->n; i++)\0A    mark(v->data[i]);\0A}\0Astatic void collect(bool all) {\0A  if (!all) {\0A    mark(cli);\0A    mark(br_error);\0A    for (size_t i = 0; i < nroots; i++)\0A      mark(*roots[i]);\0A  }\0A  V *p = &arena;\0A  while (*p) {\0A    V v = *p;\0A    if (v->mark) {\0A      v->mark = 0;\0A      p = &v->next;\0A    } else {\0A      *p = v->next;\0A      if (v->type != TEXT)\0A        free(v->data);\0A      if (v->s && v->s != v->small && !v->borrowed)\0A        free(v->s);\0A      v->next = reusable;\0A      reusable = v;\0A    }\0A  }\0A}\0Astatic V num(double x) {\0A  V v = create(NUM);\0A  v->x = x;\0A  return v;\0A}\0Astatic V br_boolean(bool x) { return &flags[x]; }\0Abool truth(V v) { return v && (v->type != BBOOL || v->x != 0); }\0Astatic V owned(char *s) {\0A  V v = create(TEXT);\0A  v->s = s;\0A  v->n = strlen(s);\0A  return v;\0A}\0Astatic V text(const char *s) {\0A  if ((unsigned char)*s < 128 && (!*s || !s[1]))\0A    return character(*s);\0A  return owned(strdup(s));\0A}\0Astatic V literal_string(char *s) {\0A  // LLVM literals have static storage. Avoid duplicating them per loop\0A  // iteration.\0A  static struct Cell pool[8192];\0A  size_t pos = ((uintptr_t)s * 2654435761u) % 8192;\0A  V v = &pool[pos];\0A  if (v->s == s)\0A    return v;\0A  if (v->s && v->s != s)\0A    return text(s);\0A  v->type = TEXT;\0A  v->s = s;\0A  v->n = strlen(s);\0A  return v;\0A}\0AV br_num(double x) { return num(x); }\0Adouble br_float(V v) { return v ? v->x : 0; }\0AV br_bool(bool b) { return br_boolean(b); }\0Astatic V error(const char *msg) {\0A  if (!br_error)\0A    br_error = text(msg);\0A  return NULL;\0A}\0Astatic const char *str(V v) {\0A  if (!v)\0A    return \22none\22;\0A  if (v->type == BBOOL)\0A    return v->x ? \22true\22 : \22false\22;\0A  if (v->type == TEXT && v->borrowed) {\0A    char *copy = strndup(v->s, v->n);\0A    v->s = copy;\0A    v->borrowed = false;\0A  }\0A  if (v->type == NUM && !v->s) {\0A    v->s = malloc(48);\0A    snprintf(v->s, 48, \22%.15g\22, v->x);\0A  }\0A  if (v->s)\0A    return v->s;\0A  return \22[object]\22;\0A}\0A// Views keep the backing cell alive. Only C APIs requiring a terminator\0A// materialize.\0Astatic V slice_text(V a, size_t from, size_t n) {\0A  if (!n)\0A    return character(0);\0A  if (n == 1 && (unsigned char)a->s[from] < 128)\0A    return character(a->s[from]);\0A  if (!from && n == a->n)\0A    return a;\0A  V v = create(TEXT);\0A  v->s = a->s + from;\0A  v->n = n;\0A  v->borrowed = true;\0A  v->view.parent = a->borrowed ? a->view.parent : a;\0A  v->view.offset = (a->borrowed ? a->view.offset : 0) + from;\0A  return v;\0A}\0Asize_t br_size(V v) { return v->n; }\0AV *br_items(V v) { return v->data; }\0Astatic void reserve(V v, size_t n) {\0A  if (n <= v->cap)\0A    return;\0A  if (n > SIZE_MAX / sizeof(V))\0A    abort();\0A  V *next = realloc(v->data, n * sizeof(V));\0A  if (!next)\0A    abort();\0A  v->data = next;\0A  v->cap = n;\0A}\0Astatic V push(V v, V x) {\0A  if (v->n == v->cap) {\0A    reserve(v, v->cap ? v->cap * 2 : 8);\0A  }\0A  v->data[v->n++] = x;\0A  return v;\0A}\0Astatic bool eq(V a, V b) {\0A  if (a == b)\0A    return true;\0A  if (!a || !b || a->type != b->type)\0A    return false;\0A  if (a->type == TEXT)\0A    return a->n == b->n && !memcmp(a->s, b->s, a->n);\0A  if (a->type == TAG)\0A    return strcmp(a->s, b->s) == 0;\0A  return (a->type == NUM || a->type == BBOOL) && a->x == b->x;\0A}\0Astatic long indexof(V v, V k) {\0A  if (v->type == MAP) {\0A    for (size_t i = 0; i < v->n; i += 2)\0A      if (eq(v->data[i], k))\0A        return i + 1;\0A    return -1;\0A  }\0A  if (!k || k->x < 0 || k->x >= v->n || k->x != floor(k->x))\0A    return -1;\0A  return (long)k->x;\0A}\0Astatic V join(V v, const char *sep) {\0A  size_t len = 1, sl = strlen(sep);\0A  for (size_t i = 0; i < v->n; i++)\0A    len += strlen(str(v->data[i])) + sl;\0A  char *s = malloc(len), *p = s;\0A  for (size_t i = 0; i < v->n; i++) {\0A    if (i) {\0A      memcpy(p, sep, sl);\0A      p += sl;\0A    }\0A    const char *x = str(v->data[i]);\0A    size_t n = strlen(x);\0A    memcpy(p, x, n);\0A    p += n;\0A  }\0A  *p = 0;\0A  return owned(s);\0A}\0Astatic V split(const char *s, const char *sep) {\0A  V out = create(LIST);\0A  size_t n = strlen(sep);\0A  if (!n) {\0A    reserve(out, strlen(s));\0A    while (*s) {\0A      const char *p = s++;\0A      while ((*s & 192) == 128)\0A        s++;\0A      push(out, s - p == 1 && (unsigned char)*p < 128\0A                    ? character(*p)\0A                    : owned(strndup(p, s - p)));\0A    }\0A    return out;\0A  }\0A  const char *p;\0A  while ((p = strstr(s, sep))) {\0A    push(out, owned(strndup(s, p - s)));\0A    s = p + n;\0A  }\0A  return push(out, text(s));\0A}\0Aextern V br_init(void), event_start(void), event_update(V), event_draw(void),\0A    event_collide(V);\0Aextern int br_game(void);\0A#if !defined(BR_GL) && !defined(BR_COCOA)\0Astatic void window_run(void) {\0A  fprintf(stderr, \22This build has no window backend.\5Cn\22);\0A  exit(1);\0A}\0Astatic bool window_key(const char *key) {\0A  return getenv(\22BRZ_HEADLESS_FRAMES\22) && !strcmp(key, \22space\22);\0A}\0Astatic void window_box(double x, double y, double w, double h, const char *s) {}\0Astatic void window_label(const char *s, double x, double y, double size,\0A                         const char *c) {}\0A#else\0Aextern void window_run(void);\0Aextern bool window_key(const char *);\0Aextern void window_box(double, double, double, double, const char *);\0Aextern void window_label(const char *, double, double, double, const char *);\0A#endif\0Astruct Rect {\0A  double x, y, w, h;\0A};\0Astruct Solid {\0A  struct Rect r;\0A  char *name;\0A  bool contact;\0A};\0Astatic struct Rect body;\0Astatic struct Solid *solids;\0Astatic size_t nsolids;\0Astatic double vx, vy, gravity = 9.81;\0Astatic bool grounded;\0Astatic void step(double dt) {\0A  int steps = (int)ceil(dt * 120);\0A  if (!steps || body.w == 0)\0A    return;\0A  dt /= steps;\0A  for (int j = 0; j < steps; j++) {\0A    double oldx = body.x, oldy = body.y;\0A    vy -= gravity * dt;\0A    body.x += vx * dt;\0A    body.y += vy * dt;\0A    grounded = false;\0A    for (size_t i = 0; i < nsolids; i++) {\0A      struct Solid *s = solids + i;\0A      struct Rect r = s->r;\0A      double w = (r.w + body.w) / 2, h = (r.h + body.h) / 2;\0A      bool hit = false;\0A      if (fabs(body.x - r.x) < w) {\0A        if (oldy >= r.y + h && body.y <= r.y + h) {\0A          body.y = r.y + h;\0A          grounded = true;\0A          vy = 0;\0A          hit = true;\0A        }\0A        if (oldy <= r.y - h && body.y >= r.y - h) {\0A          body.y = r.y - h;\0A          vy = 0;\0A          hit = true;\0A        }\0A      }\0A      if (fabs(body.y - r.y) < h) {\0A        if (oldx <= r.x - w && body.x >= r.x - w) {\0A          body.x = r.x - w;\0A          vx = 0;\0A          hit = true;\0A        }\0A        if (oldx >= r.x + w && body.x <= r.x + w) {\0A          body.x = r.x + w;\0A          vx = 0;\0A          hit = true;\0A        }\0A      }\0A      bool enter = hit && !s->contact;\0A      s->contact = hit;\0A      if (enter)\0A        event_collide(text(s->name));\0A    }\0A  }\0A}\0Astatic void report(void) {\0A  if (br_error) {\0A    fprintf(stderr, \22%s\5Cn\22, str(br_error));\0A    exit(1);\0A  }\0A}\0Avoid breeze_frame(double dt) {\0A  event_update(num(dt));\0A  report();\0A  step(dt);\0A  report();\0A  event_draw();\0A  report();\0A  collect(false);\0A}\0Aenum Opcode {\0A#define OP(tag, spelling) tag,\0A#include \22ops.def\22\0A#undef OP\0A};\0A#define X(v) ((v) ? (v)->x : 0)\0A#ifdef BR_GL\0A#include \22graphics.h\22\0A#endif\0AV rt(int op, V a, V b, V c, V d, V e, V f) {\0A  if (op == BR_asset) {\0A    FILE *in = fopen(str(a), \22rb\22);\0A    if (!in)\0A      return error(str(a));\0A    const char *alphabet =\0A        \22ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\22;\0A    fseek(in, 0, SEEK_END);\0A    long len = ftell(in);\0A    rewind(in);\0A    if (len < 0 || len > 64 * 1024 * 1024) {\0A      fclose(in);\0A      return error(\22invalid texture size\22);\0A    }\0A    char *out = malloc(24 + 4 * ((len + 2) / 3));\0A    strcpy(out, \22data:image/png;base64,\22);\0A    char *p = out + strlen(out);\0A    for (long i = 0; i < len; i += 3) {\0A      unsigned x = (unsigned)fgetc(in) << 16;\0A      if (i + 1 < len)\0A        x |= (unsigned)fgetc(in) << 8;\0A      if (i + 2 < len)\0A        x |= (unsigned)fgetc(in);\0A      for (int j = 0; j < 4; j++)\0A        *p++ = (i + j > len) ? '=' : alphabet[(x >> (18 - 6 * j)) & 63];\0A    }\0A    *p = 0;\0A    fclose(in);\0A    return owned(out);\0A  }\0A  if (op == BR_texture)\0A    return a;\0A  if (op == BR_drawtext)\0A    op = BR_label;\0A  if (op >= BR_camera) {\0A#ifdef BR_GL\0A    graphics(op, a, b, c, d, e, f);\0A#endif\0A    return NULL;\0A  }\0A  if (op == BR_text)\0A    return literal_string((char *)a);\0A  if (op == BR_number)\0A    return num(strtod((char *)a, NULL));\0A  if (op == BR_bool)\0A    return br_boolean(!strcmp((char *)a, \22true\22));\0A  if (op == BR_equal)\0A    return br_boolean(eq(a, b));\0A  if (op == BR_unequal)\0A    return br_boolean(!eq(a, b));\0A  if (op == BR_not)\0A    return br_boolean(!truth(a));\0A  if (op == BR_list)\0A    return create(LIST);\0A  if (op == BR_map)\0A    return create(MAP);\0A  if (op == BR_variant) {\0A    V v = owned(strdup(str(a)));\0A    v->type = TAG;\0A    v->n = 0;\0A    return v;\0A  }\0A  if (op == BR_tag_is)\0A    return br_boolean(!strcmp(str(a), str(b)));\0A  if (op == BR_args)\0A    return cli;\0A  if (op == BR_print) {\0A    puts(str(a));\0A    return NULL;\0A  }\0A  if (op == BR_warn) {\0A    fprintf(stderr, \22%s\5Cn\22, str(a));\0A    return NULL;\0A  }\0A  if (op == BR_exit)\0A    exit((int)X(a));\0A  if (op == BR_fail)\0A    return error(str(a));\0A  if (op == BR_str)\0A    return text(str(a));\0A  if (op == BR_host)\0A    return text(host_target());\0A  if (op == BR_time)\0A    return num(seconds());\0A  if (op == BR_exe_dir) {\0A    char buf[PATH_MAX];\0A    return program_dir(buf) ? text(buf) : error(\22cannot locate executable\22);\0A  }\0A  if (op == BR_temp_dir) {\0A    char buf[PATH_MAX];\0A    return scratch(buf) ? text(buf)\0A                        : error(\22cannot create temporary directory\22);\0A  }\0A  if (op == BR_json_field)\0A    return owned(br_json(str(a), str(b)));\0A  if (op == BR_listen) {\0A    streaming = true;\0A    return NULL;\0A  }\0A  if (op == BR_read_packet) {\0A    char line[1024];\0A    size_t len = 0;\0A    while (fgets(line, sizeof line, stdin)) {\0A      if (*line == '\5Cr' || *line == '\5Cn')\0A        break;\0A      if (!strncasecmp(line, \22Content-Length:\22, 15))\0A        len = strtoul(line + 15, NULL, 10);\0A    }\0A    if (len > 32000000 || !len)\0A      return text(\22\22);\0A    char *s = calloc(len + 1, 1);\0A    if (fread(s, 1, len, stdin) != len)\0A      s[0] = 0;\0A    return owned(s);\0A  }\0A  if (op == BR_send_packet) {\0A    printf(\22Content-Length: %zu\5Cr\5Cn\5Cr\5Cn%s\22, strlen(str(a)), str(a));\0A    fflush(stdout);\0A    return NULL;\0A  }\0A  if (op == BR_is_grounded)\0A    return br_boolean(grounded);\0A  if (op == BR_body_x)\0A    return num(body.x);\0A  if (op == BR_body_y)\0A    return num(body.y);\0A  if (!a)\0A    return error(\22unexpected none\22);\0A  if (op == BR_held)\0A    return br_boolean(window_key(str(a)));\0A  if (op == BR_box) {\0A    window_box(X(a), X(b), X(c), X(d), str(e));\0A    return NULL;\0A  }\0A  if (op == BR_clear) {\0A    window_box(0, 0, 960, 540, str(a));\0A    return NULL;\0A  }\0A  if (op == BR_label) {\0A    window_label(str(a), X(b), X(c), X(d), str(e));\0A    return NULL;\0A  }\0A  if (op == BR_body) {\0A    body = (struct Rect){X(a), X(b), X(c), X(d)};\0A    vx = vy = 0;\0A    return NULL;\0A  }\0A  if (op == BR_platform) {\0A    solids = realloc(solids, (nsolids + 1) * sizeof *solids);\0A    solids[nsolids++] =\0A        (struct Solid){{X(b), X(c), X(d), X(e)}, strdup(str(a)), false};\0A    return NULL;\0A  }\0A  if (op == BR_set_gravity) {\0A    gravity = X(a);\0A    return NULL;\0A  }\0A  if (op == BR_set_velocity) {\0A    vx = X(a);\0A    vy = X(b);\0A    return NULL;\0A  }\0A  if (op == BR_apply_force) {\0A    vx += X(a);\0A    vy += X(b);\0A    return NULL;\0A  }\0A  if (op == BR_push) {\0A    push(a, b);\0A    return NULL;\0A  }\0A  if (op == BR_pop)\0A    return a->n ? a->data[--a->n] : error(\22empty list\22);\0A  if ((op == BR_get) || (op == BR_field) || (op == BR_has) || (op == BR_put) ||\0A      (op == BR_erase)) {\0A    long i = indexof(a, b);\0A    if (op == BR_has)\0A      return br_boolean(i >= 0);\0A    if (op == BR_put) {\0A      if (i >= 0)\0A        a->data[i] = c;\0A      else if (a->type == MAP)\0A        push(push(a, b), c);\0A      else\0A        return error(\22list index out of bounds\22);\0A      return NULL;\0A    }\0A    if (op == BR_erase) {\0A      if (i >= 0) {\0A        memmove(a->data + i - 1, a->data + i + 1, (a->n - i - 1) * sizeof(V));\0A        a->n -= 2;\0A      }\0A      return NULL;\0A    }\0A    if (i < 0)\0A      return (op == BR_get) ? error(\22missing index\22) : NULL;\0A    return a->data[i];\0A  }\0A  if (op == BR_remove) {\0A    for (size_t i = 0; i < a->n; i++)\0A      if (eq(a->data[i], b)) {\0A        a->n--;\0A        memmove(a->data + i, a->data + i + 1, (a->n - i) * sizeof(V));\0A        break;\0A      }\0A    return NULL;\0A  }\0A  if ((op == BR_keys) || (op == BR_snapshot)) {\0A    V list = create(LIST);\0A    reserve(list, a->n);\0A    if (op == BR_snapshot) {\0A      list->n = a->n;\0A      if (a->n)\0A        memcpy(list->data, a->data, sizeof(V) * a->n);\0A      return list;\0A    }\0A    for (size_t i = 0; i < a->n; i += (op == BR_keys) ? 2 : 1)\0A      push(list, a->data[i]);\0A    return list;\0A  }\0A  if (op == BR_join_text)\0A    return join(a, str(b));\0A  if ((op == BR_vec2) || (op == BR_vec3)) {\0A    V v = push(push(create(VECTOR), a), b);\0A    if (c)\0A      push(v, c);\0A    return v;\0A  }\0A  if (a->type == VECTOR) {\0A    if ((op == BR_x) || (op == BR_y) || (op == BR_z))\0A      return a->data[op - BR_x];\0A    double total = 0;\0A    for (size_t i = 0; i < a->n; i++) {\0A      double delta = a->data[i]->x - ((op == BR_distance) ? b->data[i]->x : 0);\0A      total += delta * delta;\0A    }\0A    if ((op == BR_length) || (op == BR_distance))\0A      return num(sqrt(total));\0A    V out = create(VECTOR);\0A    for (size_t i = 0; i < a->n; i++) {\0A      double x = a->data[i]->x,\0A             y = b && b->type == VECTOR ? b->data[i]->x : X(b);\0A      push(out, num((op == BR_normalized) ? (total ? x / sqrt(total) : 0)\0A                    : (op == BR_add)      ? x + y\0A                    : (op == BR_subtract) ? x - y\0A                    : (op == BR_multiply) ? x * y\0A                                          : x / y));\0A    }\0A    return out;\0A  }\0A  if (op == BR_length)\0A    return num(a->type == TEXT ? a->n : a->type == MAP ? a->n / 2 : a->n);\0A  if ((op == BR_add) && a->type == TEXT) {\0A    size_t n = a->n, m = b->n;\0A    if (!m)\0A      return a;\0A    if (!n)\0A      return b;\0A    V v = create(TEXT);\0A    v->n = n + m;\0A    v->s = v->n < sizeof(v->small) ? v->small : malloc(v->n + 1);\0A    memcpy(v->s, a->s, n);\0A    memcpy(v->s + n, b->s, m);\0A    v->s[v->n] = 0;\0A    return v;\0A  }\0A  if (op == BR_add)\0A    return num(X(a) + X(b));\0A  if (op == BR_subtract)\0A    return num(X(a) - X(b));\0A  if (op == BR_multiply)\0A    return num(X(a) * X(b));\0A  if (op == BR_divide)\0A    return num(X(a) / X(b));\0A  if (op == BR_modulo)\0A    return num(fmod(X(a), X(b)));\0A  if (op == BR_neg)\0A    return num(-X(a));\0A  if (op == BR_less)\0A    return br_boolean(X(a) < X(b));\0A  if (op == BR_greater)\0A    return br_boolean(X(a) > X(b));\0A  if (op == BR_le)\0A    return br_boolean(X(a) <= X(b));\0A  if (op == BR_ge)\0A    return br_boolean(X(a) >= X(b));\0A  if (op == BR_abs)\0A    return num(fabs(X(a)));\0A  if (op == BR_floor)\0A    return num(floor(X(a)));\0A  if (op == BR_sin)\0A    return num(sin(X(a)));\0A  if (op == BR_random)\0A    return num(X(a) +\0A               (X(b) - X(a)) * ((double)rand() / ((double)RAND_MAX + 1)));\0A  const char *s = a->type == TEXT ? a->s : str(a);\0A  size_t n = a->type == TEXT ? a->n : strlen(s);\0A  if (op == BR_byte_count)\0A    return num(n);\0A  if (op == BR_decimal)\0A    return num(strtod(str(a), NULL));\0A  if (op == BR_is_alpha)\0A    return br_boolean(n == 1 && isalpha((unsigned char)*s));\0A  if (op == BR_is_digit)\0A    return br_boolean(n == 1 && isdigit((unsigned char)*s));\0A  if (op == BR_char_at)\0A    return X(b) >= 0 && X(b) < n ? slice_text(a, (size_t)X(b), 1) : text(\22\22);\0A  if (op == BR_slice) {\0A    long i = X(b), j = X(c);\0A    if (i < 0 || j < i || (size_t)j > n)\0A      return error(\22invalid slice\22);\0A    return slice_text(a, i, j - i);\0A  }\0A  if (op == BR_trim) {\0A    while (n && isspace((unsigned char)*s)) {\0A      s++;\0A      n--;\0A    }\0A    while (n && isspace((unsigned char)s[n - 1]))\0A      n--;\0A    return slice_text(a, s - a->s, n);\0A  }\0A  s = str(a);\0A  if (op == BR_contains)\0A    return br_boolean(strstr(s, str(b)) != NULL);\0A  if (op == BR_starts_with)\0A    return br_boolean(strncmp(s, str(b), strlen(str(b))) == 0);\0A  if (op == BR_ends_with) {\0A    size_t m = strlen(str(b));\0A    return br_boolean(m <= n && !strcmp(s + n - m, str(b)));\0A  }\0A  if (op == BR_split)\0A    return split(s, str(b));\0A  if (op == BR_replace)\0A    return join(split(s, str(b)), str(c));\0A  if (op == BR_file_exists) {\0A    struct stat st;\0A    return br_boolean(!stat(s, &st) && S_ISREG(st.st_mode));\0A  }\0A  if (op == BR_absolute) {\0A    char path[PATH_MAX];\0A    return text(absolute_path(s, path) ? path : s);\0A  }\0A  if (op == BR_run_command) {\0A    return num(exec_shell(s));\0A  }\0A  if (op == BR_read_file) {\0A    FILE *f = fopen(s, \22rb\22);\0A    if (!f)\0A      return error(s);\0A    if (fseek(f, 0, SEEK_END) || ftell(f) < 0) {\0A      fclose(f);\0A      return error(s);\0A    }\0A    size_t size = ftell(f);\0A    rewind(f);\0A    char *buf = malloc(size + 1);\0A    size_t used = fread(buf, 1, size, f);\0A    buf[used] = 0;\0A    fclose(f);\0A    return owned(buf);\0A  }\0A  if (op == BR_write_file) {\0A    FILE *f = fopen(s, \22wb\22);\0A    if (!f)\0A      return error(s);\0A    int rc = fputs(str(b), f);\0A    if (fclose(f) || rc < 0)\0A      return error(s);\0A    return NULL;\0A  }\0A  return error(\22unsupported operation\22);\0A}\0Aint main(int argc, char **argv) {\0A#ifdef _WIN32\0A  _setmode(_fileno(stdin), _O_BINARY);\0A  _setmode(_fileno(stdout), _O_BINARY);\0A#endif\0A  srand((unsigned)(seconds() * 1e6));\0A  cli = create(LIST);\0A  for (int i = 1; i < argc; i++)\0A    push(cli, text(argv[i]));\0A  br_init();\0A  report();\0A  event_start();\0A  report();\0A  while (streaming) {\0A    V packet = rt(BR_read_packet, NULL, NULL, NULL, NULL, NULL, NULL);\0A    if (!packet->s[0])\0A      break;\0A    event_packet(packet);\0A    report();\0A    collect(false);\0A  }\0A  if (br_game()) {\0A    const char *limit = getenv(\22BRZ_HEADLESS_FRAMES\22);\0A    if (limit) {\0A      for (int i = 0; i < atoi(limit); i++)\0A        breeze_frame(1. / 60);\0A    } else\0A      window_run();\0A  }\0A  collect(true);\0A  free(roots);\0A  while (pages) {\0A    struct Page *prev = pages->prev;\0A    free(pages);\0A    pages = prev;\0A  }\0A  for (size_t i = 0; i < nsolids; i++)\0A    free(solids[i].name);\0A  free(solids);\0A  return 0;\0A}\0A\00"
@s9529 = private unnamed_addr constant [12 x i8] c"/platform.h\00"
@s9532 = private unnamed_addr constant [3171 x i8] c"// Host services used by generated code. Windows uses the MSYS2 CLANG64\0A// toolchain.\0A#pragma once\0A#include <time.h>\0A#ifdef _WIN32\0A#include <windows.h>\0A#include <io.h>\0A#include <process.h>\0A#include <fcntl.h>\0A#include <direct.h>\0A#undef TEXT\0Astatic char *br_strndup(const char *p, size_t n) {\0A  char *s = malloc(n + 1);\0A  memcpy(s, p, n);\0A  s[n] = 0;\0A  return s;\0A}\0A#define strndup br_strndup\0A#define strncasecmp _strnicmp\0A#ifndef PATH_MAX\0A#define PATH_MAX 4096\0A#endif\0Astatic char *forward(char *path) {\0A  for (char *s = path; *s; s++)\0A    if (*s == '\5C\5C')\0A      *s = '/';\0A  return path;\0A}\0Astatic char *absolute_path(const char *path, char *buf) {\0A  return _fullpath(buf, path, PATH_MAX) ? forward(buf) : NULL;\0A}\0Astatic int exec_shell(const char *cmd) {\0A  // Avoid a second round of quoting through cmd.exe.\0A  char dir[MAX_PATH], path[MAX_PATH];\0A  if (!GetTempPathA(sizeof dir, dir) || !GetTempFileNameA(dir, \22brz\22, 0, path))\0A    return 1;\0A  FILE *out = fopen(path, \22wb\22);\0A  if (!out) {\0A    DeleteFileA(path);\0A    return 1;\0A  }\0A  fputs(cmd, out);\0A  fclose(out);\0A  char arg[2 * MAX_PATH];\0A  snprintf(arg, sizeof arg, \22\5C\22%s\5C\22\22, forward(path));\0A  int rc = (int)_spawnlp(_P_WAIT, \22sh.exe\22, \22sh.exe\22, arg, NULL);\0A  DeleteFileA(path);\0A  return rc < 0 ? 1 : rc;\0A}\0Astatic const char *host_target(void) { return \22windows-x64\22; }\0Astatic double seconds(void) {\0A  LARGE_INTEGER ticks, freq;\0A  QueryPerformanceCounter(&ticks);\0A  QueryPerformanceFrequency(&freq);\0A  return (double)ticks.QuadPart / freq.QuadPart;\0A}\0A#else\0A#include <sys/wait.h>\0A#include <unistd.h>\0A#ifdef __APPLE__\0A#include <mach-o/dyld.h>\0A#endif\0Astatic char *absolute_path(const char *path, char *buf) {\0A  return realpath(path, buf);\0A}\0Astatic int exec_shell(const char *cmd) {\0A  int rc = system(cmd);\0A  return rc >= 0 && WIFEXITED(rc) ? WEXITSTATUS(rc) : 1;\0A}\0Astatic const char *host_target(void) {\0A#ifdef __APPLE__\0A#if defined(__aarch64__) || defined(__arm64__)\0A  return \22macos-arm64\22;\0A#else\0A  return \22macos-x64\22;\0A#endif\0A#elif defined(__linux__) && defined(__aarch64__)\0A  return \22linux-arm64\22;\0A#elif defined(__linux__) && defined(__x86_64__)\0A  return \22linux-x64\22;\0A#else\0A#error Unsupported Breeze host\0A#endif\0A}\0Astatic double seconds(void) {\0A  struct timespec now;\0A  clock_gettime(CLOCK_MONOTONIC, &now);\0A  return now.tv_sec + now.tv_nsec * 1e-9;\0A}\0A#endif\0Astatic char *program_dir(char *buf) {\0A#ifdef _WIN32\0A  DWORD n = GetModuleFileNameA(NULL, buf, PATH_MAX);\0A  if (!n || n >= PATH_MAX)\0A    return NULL;\0A  forward(buf);\0A#elif defined(__APPLE__)\0A  char path[PATH_MAX];\0A  uint32_t n = sizeof path;\0A  if (_NSGetExecutablePath(path, &n) || !realpath(path, buf))\0A    return NULL;\0A#else\0A  ssize_t n = readlink(\22/proc/self/exe\22, buf, PATH_MAX - 1);\0A  if (n <= 0)\0A    return NULL;\0A  buf[n] = 0;\0A#endif\0A  char *sep = strrchr(buf, '/');\0A  if (!sep)\0A    return NULL;\0A  *sep = 0;\0A  return buf;\0A}\0Astatic char *scratch(char *buf) {\0A#ifdef _WIN32\0A  char dir[MAX_PATH];\0A  if (!GetTempPathA(sizeof dir, dir) || !GetTempFileNameA(dir, \22brz\22, 0, buf))\0A    return NULL;\0A  if (!DeleteFileA(buf) || !CreateDirectoryA(buf, NULL))\0A    return NULL;\0A  return forward(buf);\0A#else\0A  strcpy(buf, \22/tmp/breeze.XXXXXX\22);\0A  return mkdtemp(buf);\0A#endif\0A}\0A\00"
@s9539 = private unnamed_addr constant [8 x i8] c"/json.h\00"
@s9542 = private unnamed_addr constant [3139 x i8] c"// Walk a dotted JSON path without building a DOM. Used by the LSP transport.\0A#pragma once\0Astatic const char *skip_space(const char *p) {\0A  while (isspace((unsigned char)*p))\0A    p++;\0A  return p;\0A}\0Astatic const char *skip_json(const char *p) {\0A  p = skip_space(p);\0A  int depth = 0;\0A  bool quoted = false;\0A  while (*p) {\0A    char ch = *p;\0A    if (quoted) {\0A      if (ch == '\5C\5C' && p[1])\0A        p++;\0A      else if (ch == '\22')\0A        quoted = false;\0A    } else if (ch == '\22')\0A      quoted = true;\0A    else if (ch == '[' || ch == '{')\0A      depth++;\0A    else if (ch == ']' || ch == '}') {\0A      if (!depth)\0A        break;\0A      depth--;\0A    } else if (!depth && (ch == ',' || ch == ':' || isspace((unsigned char)ch)))\0A      break;\0A    p++;\0A  }\0A  return p;\0A}\0Astatic char *decode_json(const char *start, const char *end) {\0A  char *s = malloc(end - start + 1), *out = s;\0A  for (const char *p = start; p < end; p++) {\0A    if (*p != '\5C\5C' || p + 1 == end) {\0A      *out++ = *p;\0A      continue;\0A    }\0A    char c = *++p;\0A    if (c == 'u' && end - p >= 5) {\0A      char code[5] = {0};\0A      memcpy(code, p + 1, 4);\0A      p += 4;\0A      unsigned x = strtoul(code, NULL, 16);\0A      if (x >= 0xd800 && x <= 0xdbff && end - p >= 7 && p[1] == '\5C\5C' &&\0A          p[2] == 'u') {\0A        memcpy(code, p + 3, 4);\0A        unsigned lo = strtoul(code, NULL, 16);\0A        if (lo >= 0xdc00 && lo <= 0xdfff) {\0A          x = 0x10000 + (x - 0xd800) * 1024 + lo - 0xdc00;\0A          p += 6;\0A        }\0A      }\0A      if (x < 128) {\0A        *out++ = x;\0A        continue;\0A      }\0A      if (x >= 65536) {\0A        *out++ = 240 | (x >> 18);\0A        *out++ = 128 | ((x >> 12) & 63);\0A      } else if (x >= 2048)\0A        *out++ = 224 | (x >> 12);\0A      if (x >= 2048)\0A        *out++ = 128 | ((x >> 6) & 63);\0A      else\0A        *out++ = 192 | (x >> 6);\0A      *out++ = 128 | (x & 63);\0A    } else\0A      *out++ = c == 'n'   ? '\5Cn'\0A               : c == 't' ? '\5Ct'\0A               : c == 'r' ? '\5Cr'\0A               : c == 'b' ? '\5Cb'\0A               : c == 'f' ? '\5Cf'\0A                          : c;\0A  }\0A  *out = 0;\0A  return s;\0A}\0Astatic char *br_json(const char *data, const char *key) {\0A  const char *p = skip_space(data), *part = key;\0A  while (*part) {\0A    const char *dot = strchr(part, '.');\0A    size_t n = dot ? (size_t)(dot - part) : strlen(part);\0A    bool array = *p == '[', found = false;\0A    if (!array && *p != '{')\0A      return strdup(\22\22);\0A    p = skip_space(p + 1);\0A    for (int i = 0; *p && *p != '}' && *p != ']'; i++) {\0A      if (array)\0A        found = i == atoi(part);\0A      else {\0A        const char *end = skip_json(p);\0A        found = (size_t)(end - p) == n + 2 && !memcmp(p + 1, part, n);\0A        p = skip_space(end);\0A        if (*p != ':')\0A          break;\0A        p = skip_space(p + 1);\0A      }\0A      if (found)\0A        break;\0A      p = skip_space(skip_json(p));\0A      if (*p != ',')\0A        break;\0A      p = skip_space(p + 1);\0A    }\0A    if (!found)\0A      return strdup(\22\22);\0A    part += n + (dot != NULL);\0A  }\0A  const char *end = skip_json(p);\0A  if (*p == '\22' && end - p >= 2 && strcmp(key, \22id\22))\0A    return decode_json(p + 1, end - 1);\0A  return strndup(p, end - p);\0A}\0A\00"
@s9549 = private unnamed_addr constant [9 x i8] c"/ops.def\00"
@s9574 = private unnamed_addr constant [23 x i8] c" -Wl,-final_output,brz\00"
@s9582 = private unnamed_addr constant [27 x i8] c" -Wl,--no-insert-timestamp\00"
@s9591 = private unnamed_addr constant [5 x i8] c" -lm\00"
@s9616 = private unnamed_addr constant [12 x i8] c"/graphics.h\00"
@s9619 = private unnamed_addr constant [10874 x i8] c"// SDL2 owns the platform window and a compatibility-profile GL context.\0A// Coordinates are right-handed with +Y up. Angles in the public API are\0A// degrees.\0A#pragma once\0A#define SDL_MAIN_HANDLED\0A#define GL_SILENCE_DEPRECATION\0A#include <SDL.h>\0A#include <SDL_image.h>\0A#include <SDL_ttf.h>\0A#include <SDL_opengl.h>\0A\0Atypedef struct {\0A  double x, y, z;\0A} Point;\0Astatic Point point(V v) {\0A  return (Point){v->data[0]->x, v->data[1]->x, v->n > 2 ? v->data[2]->x : 0};\0A}\0Astatic Point sub(Point a, Point b) {\0A  return (Point){a.x - b.x, a.y - b.y, a.z - b.z};\0A}\0Astatic Point cross(Point a, Point b) {\0A  return (Point){a.y * b.z - a.z * b.y, a.z * b.x - a.x * b.z,\0A                 a.x * b.y - a.y * b.x};\0A}\0Astatic Point unit(Point v) {\0A  double n = sqrt(v.x * v.x + v.y * v.y + v.z * v.z);\0A  if (n < 1e-9)\0A    n = 1;\0A  return (Point){v.x / n, v.y / n, v.z / n};\0A}\0Astatic bool drawing;\0Astatic const Uint8 *keyboard;\0Astatic Point light = {-.45, .9, .5};\0Astatic const double pi = 3.141592653589793;\0Astatic void tint(const char *s) {\0A  unsigned long rgb = strtoul(*s == '#' ? s + 1 : s, NULL, 16);\0A  glColor3ub(rgb >> 16, rgb >> 8, rgb);\0A}\0Astatic void overlay(void) {\0A  glDisable(GL_DEPTH_TEST);\0A  glDisable(GL_LIGHTING);\0A  glMatrixMode(GL_PROJECTION);\0A  glLoadIdentity();\0A  glOrtho(0, 960, 540, 0, -1, 1);\0A  glMatrixMode(GL_MODELVIEW);\0A  glLoadIdentity();\0A}\0Astatic void view(Point eye, Point aim, double fov) {\0A  Point z = unit(sub(eye, aim)),\0A        x = unit(\0A            cross(fabs(z.y) > .999 ? (Point){0, 0, 1} : (Point){0, 1, 0}, z)),\0A        y = cross(z, x);\0A  double m[16] = {x.x, y.x, z.x, 0, x.y, y.y, z.y, 0,\0A                  x.z, y.z, z.z, 0, 0,   0,   0,   1};\0A  double top = .1 * tan(fov * pi / 360), right = top * 960. / 540;\0A  glMatrixMode(GL_PROJECTION);\0A  glLoadIdentity();\0A  glFrustum(-right, right, -top, top, .1, 500);\0A  glMatrixMode(GL_MODELVIEW);\0A  glLoadMatrixd(m);\0A  glTranslated(-eye.x, -eye.y, -eye.z);\0A  glEnable(GL_DEPTH_TEST);\0A  glEnable(GL_LIGHTING);\0A  glEnable(GL_LIGHT0);\0A  glEnable(GL_COLOR_MATERIAL);\0A  glEnable(GL_NORMALIZE);\0A  GLfloat ambient[] = {.34, .34, .38, 1}, diffuse[] = {.76, .76, .75, 1};\0A  glLightModelfv(GL_LIGHT_MODEL_AMBIENT, ambient);\0A  glLightfv(GL_LIGHT0, GL_DIFFUSE, diffuse);\0A}\0Astatic void triangle(Point a, Point b, Point c) {\0A  Point n = unit(cross(sub(b, a), sub(c, a)));\0A  glNormal3d(n.x, n.y, n.z);\0A  glVertex3d(a.x, a.y, a.z);\0A  glVertex3d(b.x, b.y, b.z);\0A  glVertex3d(c.x, c.y, c.z);\0A}\0Astatic void cube(void) {\0A  const Point p[] = {{-1, -1, -1}, {1, -1, -1}, {1, 1, -1}, {-1, 1, -1},\0A                     {-1, -1, 1},  {1, -1, 1},  {1, 1, 1},  {-1, 1, 1}};\0A  const int q[][4] = {{4, 5, 6, 7}, {1, 0, 3, 2}, {0, 4, 7, 3},\0A                      {5, 1, 2, 6}, {3, 7, 6, 2}, {0, 1, 5, 4}};\0A  glScaled(.5, .5, .5);\0A  glBegin(GL_TRIANGLES);\0A  for (int i = 0; i < 6; i++) {\0A    const int *f = q[i];\0A    triangle(p[f[0]], p[f[1]], p[f[2]]);\0A    triangle(p[f[0]], p[f[2]], p[f[3]]);\0A  }\0A  glEnd();\0A}\0Astatic void sphere(void) {\0A  for (int j = 0; j < 16; j++) {\0A    glBegin(GL_TRIANGLE_STRIP);\0A    for (int i = 0; i <= 24; i++)\0A      for (int k = 0; k < 2; k++) {\0A        double a = 2 * pi * i / 24, b = pi * ((j + k) / 16. - .5);\0A        double x = cos(a) * cos(b), y = sin(b), z = sin(a) * cos(b);\0A        glNormal3d(x, y, z);\0A        glVertex3d(x, y, z);\0A      }\0A    glEnd();\0A  }\0A}\0Atypedef struct {\0A  GLuint id;\0A  int w, h, size;\0A  char *key;\0A} Image;\0Astatic Image cache[128];\0Astatic int replacement;\0Astatic TTF_Font *font;\0Astatic const char *font_path;\0Astatic SDL_Surface *image_file(const char *path) {\0A  if (strncmp(path, \22data:image/png;base64,\22, 22))\0A    return IMG_Load(path);\0A  const char *chars =\0A      \22ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/\22;\0A  const char *p = path + 22;\0A  unsigned char *bytes = malloc(strlen(p) + 1);\0A  unsigned bits = 0, n = 0, len = 0;\0A  for (; *p && *p != '='; p++) {\0A    const char *pos = strchr(chars, *p);\0A    if (!pos)\0A      break;\0A    bits = (bits << 6) | (unsigned)(pos - chars);\0A    n += 6;\0A    if (n >= 8) {\0A      n -= 8;\0A      bytes[len++] = bits >> n;\0A    }\0A  }\0A  SDL_Surface *surf = IMG_Load_RW(SDL_RWFromConstMem(bytes, len), 1);\0A  free(bytes);\0A  return surf;\0A}\0Astatic Image *texture(const char *key, int size) {\0A  for (int i = 0; i < 128; i++)\0A    if (cache[i].key && size == cache[i].size && !strcmp(cache[i].key, key))\0A      return &cache[i];\0A  SDL_Surface *surface = NULL;\0A  if (size) {\0A    if (!font)\0A      font = TTF_OpenFont(font_path, 32);\0A    if (!font) {\0A      error(\22No suitable font. Set BRZ_FONT to a readable TTF file.\22);\0A      return NULL;\0A    }\0A    TTF_SetFontSize(font, size);\0A    surface =\0A        TTF_RenderUTF8_Blended(font, key, (SDL_Color){255, 255, 255, 255});\0A  } else\0A    surface = image_file(key);\0A  if (!surface) {\0A    error(SDL_GetError());\0A    return NULL;\0A  }\0A  SDL_Surface *pixels =\0A      SDL_ConvertSurfaceFormat(surface, SDL_PIXELFORMAT_RGBA32, 0);\0A  SDL_FreeSurface(surface);\0A  if (!pixels) {\0A    error(SDL_GetError());\0A    return NULL;\0A  }\0A  Image *img = &cache[(replacement++) % 128];\0A  if (img->id)\0A    glDeleteTextures(1, &img->id);\0A  free(img->key);\0A  img->key = strdup(key);\0A  img->size = size;\0A  img->w = pixels->w;\0A  img->h = pixels->h;\0A  glGenTextures(1, &img->id);\0A  glBindTexture(GL_TEXTURE_2D, img->id);\0A  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER,\0A                  size ? GL_LINEAR : GL_NEAREST);\0A  glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER,\0A                  size ? GL_LINEAR : GL_NEAREST);\0A  glTexImage2D(GL_TEXTURE_2D, 0, GL_RGBA, img->w, img->h, 0, GL_RGBA,\0A               GL_UNSIGNED_BYTE, pixels->pixels);\0A  SDL_FreeSurface(pixels);\0A  return img;\0A}\0Astatic void sprite(Image *img, double x, double y, double w, double h,\0A                   double angle, const char *color) {\0A  if (!img)\0A    return;\0A  overlay();\0A  tint(color);\0A  glEnable(GL_TEXTURE_2D);\0A  glBindTexture(GL_TEXTURE_2D, img->id);\0A  glTranslated(x + w / 2, y + h / 2, 0);\0A  glRotated(angle, 0, 0, 1);\0A  glScaled(w / 2, h / 2, 1);\0A  glBegin(GL_QUADS);\0A  glTexCoord2d(0, 0);\0A  glVertex2d(-1, -1);\0A  glTexCoord2d(1, 0);\0A  glVertex2d(1, -1);\0A  glTexCoord2d(1, 1);\0A  glVertex2d(1, 1);\0A  glTexCoord2d(0, 1);\0A  glVertex2d(-1, 1);\0A  glEnd();\0A  glDisable(GL_TEXTURE_2D);\0A}\0Avoid window_label(const char *s, double x, double y, double size,\0A                  const char *color) {\0A  if (!drawing || !*s)\0A    return;\0A  Image *img = texture(s, (int)fmax(1, size));\0A  if (img)\0A    sprite(img, x, y, img->w, img->h, 0, color);\0A}\0Avoid window_box(double x, double y, double w, double h, const char *s) {\0A  if (!drawing)\0A    return;\0A  overlay();\0A  tint(s);\0A  glRectd(x, y, x + w, y + h);\0A}\0Astatic void graphics(int op, V a, V b, V c, V d, V e, V f) {\0A  if (!drawing)\0A    return;\0A  if (op == BR_sprite) {\0A    sprite(texture(str(a), 0), X(b), X(c), X(d), X(e), X(f), \22ffffff\22);\0A    return;\0A  }\0A  if (op == BR_camera) {\0A    view(point(a), point(b), X(c));\0A    return;\0A  }\0A  if (op == BR_light) {\0A    light = unit(point(a));\0A    return;\0A  }\0A  GLfloat direction[] = {light.x, light.y, light.z, 0};\0A  glLightfv(GL_LIGHT0, GL_POSITION, direction);\0A  Point p = point(op == BR_mesh ? b : a);\0A  glPushMatrix();\0A  glTranslated(p.x, p.y, p.z);\0A  if (op == BR_cube || op == BR_mesh) {\0A    Point size = point(op == BR_mesh ? c : b), r = point(op == BR_mesh ? d : c);\0A    glRotated(r.z, 0, 0, 1);\0A    glRotated(r.y, 0, 1, 0);\0A    glRotated(r.x, 1, 0, 0);\0A    glScaled(size.x, size.y, size.z);\0A    tint(str(op == BR_mesh ? e : d));\0A    if (op == BR_cube)\0A      cube();\0A    else {\0A      glBegin(GL_TRIANGLES);\0A      for (size_t i = 0; i + 2 < a->n; i += 3)\0A        triangle(point(a->data[i]), point(a->data[i + 1]),\0A                 point(a->data[i + 2]));\0A      glEnd();\0A    }\0A  } else if (op == BR_sphere) {\0A    tint(str(c));\0A    glScaled(X(b), X(b), X(b));\0A    sphere();\0A  } else if (op == BR_plane) {\0A    Point size = point(b);\0A    tint(str(c));\0A    glScaled(size.x / 2, 1, size.y / 2);\0A    glBegin(GL_QUADS);\0A    glNormal3d(0, 1, 0);\0A    glVertex3d(-1, 0, -1);\0A    glVertex3d(-1, 0, 1);\0A    glVertex3d(1, 0, 1);\0A    glVertex3d(1, 0, -1);\0A    glEnd();\0A  }\0A  glPopMatrix();\0A}\0Abool window_key(const char *s) {\0A  if (!keyboard)\0A    return getenv(\22BRZ_HEADLESS_FRAMES\22) && !strcmp(s, \22space\22);\0A  SDL_Scancode k = SDL_GetScancodeFromName(s);\0A  return k != SDL_SCANCODE_UNKNOWN && keyboard[k];\0A}\0Avoid window_run(void) {\0A  SDL_SetMainReady();\0A  if (SDL_Init(SDL_INIT_VIDEO) || TTF_Init()) {\0A    fprintf(stderr, \22%s\5Cn\22, SDL_GetError());\0A    exit(1);\0A  }\0A  font_path = getenv(\22BRZ_FONT\22);\0A  if (!font_path) {\0A#ifdef __APPLE__\0A    font_path = \22/System/Library/Fonts/Supplemental/Arial Bold.ttf\22;\0A#elif defined(_WIN32)\0A    font_path = \22C:/Windows/Fonts/arialbd.ttf\22;\0A#else\0A    font_path = \22/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf\22;\0A#endif\0A  }\0A  SDL_GL_SetAttribute(SDL_GL_CONTEXT_MAJOR_VERSION, 2);\0A  SDL_GL_SetAttribute(SDL_GL_CONTEXT_MINOR_VERSION, 1);\0A  SDL_GL_SetAttribute(SDL_GL_DEPTH_SIZE, 24);\0A  SDL_GL_SetAttribute(SDL_GL_DOUBLEBUFFER, 1);\0A  SDL_Window *w =\0A      SDL_CreateWindow(\22Breeze\22, SDL_WINDOWPOS_CENTERED, SDL_WINDOWPOS_CENTERED,\0A                       960, 540, SDL_WINDOW_OPENGL);\0A  SDL_GLContext ctx = w ? SDL_GL_CreateContext(w) : NULL;\0A  if (!ctx) {\0A    fprintf(stderr, \22Breeze OpenGL: %s\5Cn\22, SDL_GetError());\0A    exit(1);\0A  }\0A  SDL_GL_SetSwapInterval(1);\0A  glViewport(0, 0, 960, 540);\0A  glEnable(GL_BLEND);\0A  glBlendFunc(GL_SRC_ALPHA, GL_ONE_MINUS_SRC_ALPHA);\0A  keyboard = SDL_GetKeyboardState(NULL);\0A  unsigned frames = 0;\0A  bool run = true;\0A  double prev = seconds();\0A  drawing = true;\0A  const char *limit = getenv(\22BRZ_WINDOW_FRAMES\22);\0A  while (run) {\0A    SDL_Event ev;\0A    while (SDL_PollEvent(&ev))\0A      if (ev.type == SDL_QUIT)\0A        run = false;\0A    if (keyboard[SDL_SCANCODE_ESCAPE])\0A      run = false;\0A    double now = seconds();\0A    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);\0A    breeze_frame(fmin(.05, now - prev));\0A    prev = now;\0A    GLenum status = glGetError();\0A    if (status) {\0A      fprintf(stderr, \22OpenGL error %u\5Cn\22, status);\0A      exit(1);\0A    }\0A    if (limit && ++frames >= (unsigned)atoi(limit)) {\0A      const char *dump = getenv(\22BRZ_FRAME_PNG\22);\0A      if (dump) {\0A        SDL_Surface *pic = SDL_CreateRGBSurfaceWithFormat(\0A            0, 960, 540, 32, SDL_PIXELFORMAT_RGBA32);\0A        for (int row = 0; row < 540; row++)\0A          glReadPixels(0, 539 - row, 960, 1, GL_RGBA, GL_UNSIGNED_BYTE,\0A                       (char *)pic->pixels + row * pic->pitch);\0A        if (IMG_SavePNG(pic, dump))\0A          fprintf(stderr, \22%s\5Cn\22, SDL_GetError());\0A        SDL_FreeSurface(pic);\0A      }\0A      fprintf(stderr, \22OpenGL rendered %u frames\5Cn\22, frames);\0A      run = false;\0A    }\0A    SDL_GL_SwapWindow(w);\0A  }\0A  for (int i = 0; i < 128; i++)\0A    free(cache[i].key);\0A  if (font)\0A    TTF_CloseFont(font);\0A  SDL_GL_DeleteContext(ctx);\0A  SDL_DestroyWindow(w);\0A  TTF_Quit();\0A  IMG_Quit();\0A  SDL_Quit();\0A}\0A\00"
@s9627 = private unnamed_addr constant [65 x i8] c" -DBR_GL $(pkg-config --cflags --libs sdl2 SDL2_image SDL2_ttf) \00"
@s9631 = private unnamed_addr constant [18 x i8] c"-framework OpenGL\00"
@s9634 = private unnamed_addr constant [11 x i8] c"-lopengl32\00"
@s9636 = private unnamed_addr constant [5 x i8] c"-lGL\00"
@s9651 = private unnamed_addr constant [10 x i8] c"/window.m\00"
@s9654 = private unnamed_addr constant [3676 x i8] c"#import <Cocoa/Cocoa.h>\0Aextern void breeze_frame(double dt);\0Astatic bool keys[256], active;\0Astatic double last;\0Astatic NSColor *color(const char *hex) {\0A  unsigned long value = strtoul(*hex == '#' ? hex + 1 : hex, NULL, 16);\0A  return [NSColor colorWithSRGBRed:((value >> 16) & 255) / 255.0\0A                             green:((value >> 8) & 255) / 255.0\0A                              blue:(value & 255) / 255.0\0A                             alpha:1];\0A}\0Abool window_key(const char *s) {\0A  if (getenv(\22BRZ_HEADLESS_FRAMES\22))\0A    return !strcmp(s, \22space\22);\0A  if (!strcmp(s, \22space\22))\0A    return keys[49];\0A  if (!strcmp(s, \22left\22))\0A    return keys[123];\0A  if (!strcmp(s, \22right\22))\0A    return keys[124];\0A  if (!strcmp(s, \22up\22))\0A    return keys[126];\0A  if (!strcmp(s, \22down\22))\0A    return keys[125];\0A  return keys[128 + (tolower(*s) & 127)];\0A}\0Avoid window_box(double x, double y, double w, double h, const char *hex) {\0A  if (!active)\0A    return;\0A  [color(hex) setFill];\0A  NSRectFill(NSMakeRect(x, y, w, h));\0A}\0Avoid window_label(const char *s, double x, double y, double size,\0A                  const char *hex) {\0A  if (!active)\0A    return;\0A  [[NSString stringWithUTF8String:s]\0A         drawAtPoint:NSMakePoint(x, y)\0A      withAttributes:@{\0A        NSFontAttributeName : [NSFont boldSystemFontOfSize:size],\0A        NSForegroundColorAttributeName : color(hex)\0A      }];\0A}\0A@interface BreezeView : NSView\0A@end\0A@implementation BreezeView\0A- (BOOL)isFlipped {\0A  return YES;\0A}\0A- (BOOL)acceptsFirstResponder {\0A  return YES;\0A}\0A- (void)setKey:(NSEvent *)event down:(BOOL)down {\0A  if (event.keyCode < 128)\0A    keys[event.keyCode] = down;\0A  NSString *text = event.charactersIgnoringModifiers.lowercaseString;\0A  if (text.length && [text characterAtIndex:0] < 128)\0A    keys[128 + [text characterAtIndex:0]] = down;\0A}\0A- (void)keyDown:(NSEvent *)event {\0A  if (event.keyCode == 53) {\0A    [self.window close];\0A    return;\0A  }\0A  [self setKey:event down:YES];\0A}\0A- (void)keyUp:(NSEvent *)event {\0A  [self setKey:event down:NO];\0A}\0A- (void)tick:(NSTimer *)timer {\0A  if (!self.window.visible) {\0A    [NSApp terminate:nil];\0A    return;\0A  }\0A  if (!self.window.keyWindow)\0A    memset(keys, 0, sizeof(keys));\0A  [self setNeedsDisplay:YES];\0A}\0A- (void)drawRect:(NSRect)rect {\0A  double now = NSProcessInfo.processInfo.systemUptime;\0A  active = true;\0A  breeze_frame(fmin(.05, now - last));\0A  active = false;\0A  last = now;\0A  static unsigned frames;\0A  const char *limit = getenv(\22BRZ_WINDOW_FRAMES\22);\0A  if (limit && ++frames >= atoi(limit)) {\0A    fprintf(stderr,\22Cocoa rendered %u frames\5Cn\22,frames);\0A    [NSApp terminate:nil];\0A  }\0A}\0A@end\0Avoid window_run(void) {\0A  @autoreleasepool {\0A    [NSApplication sharedApplication];\0A    [NSApp setActivationPolicy:NSApplicationActivationPolicyRegular];\0A    NSRect frame = NSMakeRect(0, 0, 960, 540);\0A    NSWindow *window = [[NSWindow alloc]\0A        initWithContentRect:frame\0A                  styleMask:NSWindowStyleMaskTitled | NSWindowStyleMaskClosable\0A                    backing:NSBackingStoreBuffered\0A                      defer:NO];\0A    window.releasedWhenClosed = NO;\0A    window.title = NSProcessInfo.processInfo.processName;\0A    BreezeView *view = [[BreezeView alloc] initWithFrame:frame];\0A    window.contentView = view;\0A    [window center];\0A    [window makeKeyAndOrderFront:nil];\0A    [window makeFirstResponder:view];\0A    [NSApp activate];\0A    last = NSProcessInfo.processInfo.systemUptime;\0A    [NSTimer scheduledTimerWithTimeInterval:1. / 60\0A                                     target:view\0A                                   selector:@selector(tick:)\0A                                   userInfo:nil\0A                                    repeats:YES];\0A    [NSApp run];\0A  }\0A}\0A\00"
@s9662 = private unnamed_addr constant [13 x i8] c" -DBR_COCOA \00"
@s9673 = private unnamed_addr constant [18 x i8] c" -framework Cocoa\00"
@s9677 = private unnamed_addr constant [5 x i8] c" -o \00"
@s9687 = private unnamed_addr constant [5 x i8] c"(cd \00"
@s9695 = private unnamed_addr constant [79 x i8] c" && rm -f breeze_rt.c window.m ops.def graphics.h platform.h json.h) && rmdir \00"
@s9711 = private unnamed_addr constant [17 x i8] c"link failed for \00"
@s9715 = private unnamed_addr constant [68 x i8] c". Check the target SDK and graphics libraries or use --emit-object.\00"
@s9724 = private unnamed_addr constant [4 x i8] c"run\00"
define ptr @f_link_native(ptr %p0, ptr %p1, ptr %p2) {
  %b_body_text = alloca ptr
  %b_dest = alloca ptr
  %b_params = alloca ptr
  %b_mac = alloca ptr
  %b_win = alloca ptr
  %b_binary = alloca ptr
  %b_short_9398 = alloca ptr
  %b_short_9404 = alloca ptr
  %b_ir = alloca ptr
  %b_flags = alloca ptr
  %b_short_9453 = alloca ptr
  %b_short_9457 = alloca ptr
  %b_short_9463 = alloca ptr
  %b_link = alloca ptr
  %b_temp = alloca ptr
  %b_short_9597 = alloca ptr
  %b_game = alloca ptr
  %b_short_9605 = alloca ptr
  %b_short_9608 = alloca ptr
  %b_status = alloca ptr
  %b_cleanup = alloca ptr
  store ptr %p0, ptr %b_body_text
  store ptr %p1, ptr %b_dest
  store ptr %p2, ptr %b_params
  %r9389 = load ptr, ptr @b_machine
  %r9390 = call ptr @rt(i32 73, ptr @s9311, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9391 = call ptr @rt(i32 70, ptr %r9389, ptr %r9390, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9391, ptr %b_mac
  %r9392 = load ptr, ptr @b_machine
  %r9393 = call ptr @rt(i32 73, ptr @s9317, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9394 = call ptr @rt(i32 70, ptr %r9392, ptr %r9393, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9394, ptr %b_win
  %r9395 = load ptr, ptr %b_dest
  store ptr %r9395, ptr %b_binary
  %r9397 = load ptr, ptr %b_win
  store ptr %r9397, ptr %b_short_9398
  %r9399 = call i1 @truth(ptr %r9397)
  br i1 %r9399, label %rhs9398, label %end9398
rhs9398:
  %r9400 = load ptr, ptr @b_emit_kind
  %r9401 = call ptr @rt(i32 73, ptr @s135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9402 = call ptr @rt(i32 8, ptr %r9400, ptr %r9401, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9402, ptr %b_short_9398
  br label %end9398
end9398:
  %r9403 = load ptr, ptr %b_short_9398
  store ptr %r9403, ptr %b_short_9404
  %r9405 = call i1 @truth(ptr %r9403)
  br i1 %r9405, label %rhs9404, label %end9404
rhs9404:
  %r9406 = load ptr, ptr %b_binary
  %r9408 = call ptr @rt(i32 73, ptr @s9407, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9409 = call ptr @rt(i32 26, ptr %r9406, ptr %r9408, ptr null, ptr null, ptr null, ptr null)
  %r9410 = call ptr @rt(i32 50, ptr %r9409, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9410, ptr %b_short_9404
  br label %end9404
end9404:
  %r9411 = load ptr, ptr %b_short_9404
  %r9412 = call i1 @truth(ptr %r9411)
  br i1 %r9412, label %yes9396, label %no9396
yes9396:
  %r9413 = load ptr, ptr %b_binary
  %r9414 = load ptr, ptr %b_binary
  %r9415 = call ptr @rt(i32 73, ptr @s9407, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9416 = call ptr @rt(i32 3, ptr %r9414, ptr %r9415, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9416, ptr %b_binary
  br label %done9396
no9396:
  br label %done9396
done9396:
  %r9417 = load ptr, ptr %b_dest
  %r9419 = call ptr @rt(i32 73, ptr @s9418, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9420 = call ptr @rt(i32 3, ptr %r9417, ptr %r9419, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9420, ptr %b_ir
  %r9422 = load ptr, ptr @b_emit_kind
  %r9424 = call ptr @rt(i32 73, ptr @s9423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9425 = call ptr @rt(i32 8, ptr %r9422, ptr %r9424, ptr null, ptr null, ptr null, ptr null)
  %r9426 = call i1 @truth(ptr %r9425)
  br i1 %r9426, label %yes9421, label %no9421
yes9421:
  %r9427 = load ptr, ptr %b_ir
  %r9428 = load ptr, ptr %b_dest
  store ptr %r9428, ptr %b_ir
  br label %done9421
no9421:
  br label %done9421
done9421:
  %r9429 = load ptr, ptr %b_ir
  %r9430 = call ptr @f_target_header()
  %r9432 = load ptr, ptr @br_error
  %r9433 = icmp ne ptr %r9432, null
  br i1 %r9433, label %error, label %ok9431
ok9431:
  %r9434 = load ptr, ptr %b_body_text
  %r9435 = call ptr @rt(i32 3, ptr %r9430, ptr %r9434, ptr null, ptr null, ptr null, ptr null)
  %r9436 = call ptr @rt(i32 79, ptr %r9429, ptr %r9435, ptr null, ptr null, ptr null, ptr null)
  %r9438 = load ptr, ptr @br_error
  %r9439 = icmp ne ptr %r9438, null
  br i1 %r9439, label %error, label %ok9437
ok9437:
  %r9441 = load ptr, ptr @b_emit_kind
  %r9442 = call ptr @rt(i32 73, ptr @s9423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9443 = call ptr @rt(i32 0, ptr %r9441, ptr %r9442, ptr null, ptr null, ptr null, ptr null)
  %r9444 = call i1 @truth(ptr %r9443)
  br i1 %r9444, label %yes9440, label %no9440
yes9440:
  %r9446 = call ptr @rt(i32 73, ptr @s9445, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9447 = load ptr, ptr @b_targets
  %r9448 = load ptr, ptr @b_machine
  %r9449 = call ptr @rt(i32 31, ptr %r9447, ptr %r9448, ptr null, ptr null, ptr null, ptr null)
  %r9450 = call ptr @rt(i32 3, ptr %r9446, ptr %r9449, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9450, ptr %b_flags
  %r9452 = load ptr, ptr @b_graphics
  store ptr %r9452, ptr %b_short_9453
  %r9454 = call i1 @truth(ptr %r9452)
  br i1 %r9454, label %rhs9453, label %end9453
rhs9453:
  %r9455 = load ptr, ptr %b_mac
  store ptr %r9455, ptr %b_short_9453
  br label %end9453
end9453:
  %r9456 = load ptr, ptr %b_short_9453
  store ptr %r9456, ptr %b_short_9457
  %r9458 = call i1 @truth(ptr %r9456)
  br i1 %r9458, label %rhs9457, label %end9457
rhs9457:
  %r9459 = load ptr, ptr @b_machine
  %r9460 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9461 = call ptr @rt(i32 8, ptr %r9459, ptr %r9460, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9461, ptr %b_short_9457
  br label %end9457
end9457:
  %r9462 = load ptr, ptr %b_short_9457
  store ptr %r9462, ptr %b_short_9463
  %r9464 = call i1 @truth(ptr %r9462)
  br i1 %r9464, label %rhs9463, label %end9463
rhs9463:
  %r9465 = load ptr, ptr @b_emit_kind
  %r9466 = call ptr @rt(i32 73, ptr @s135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9467 = call ptr @rt(i32 8, ptr %r9465, ptr %r9466, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9467, ptr %b_short_9463
  br label %end9463
end9463:
  %r9468 = load ptr, ptr %b_short_9463
  %r9469 = call i1 @truth(ptr %r9468)
  br i1 %r9469, label %yes9451, label %no9451
yes9451:
  %r9470 = load ptr, ptr %b_flags
  %r9472 = call ptr @rt(i32 73, ptr @s9471, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9472, ptr %b_flags
  br label %done9451
no9451:
  br label %done9451
done9451:
  %r9474 = call ptr @rt(i32 73, ptr @s9473, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9475 = load ptr, ptr %b_flags
  %r9476 = call ptr @rt(i32 3, ptr %r9474, ptr %r9475, ptr null, ptr null, ptr null, ptr null)
  %r9477 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9478 = call ptr @rt(i32 3, ptr %r9476, ptr %r9477, ptr null, ptr null, ptr null, ptr null)
  %r9479 = load ptr, ptr @b_optimize
  %r9480 = call ptr @rt(i32 3, ptr %r9478, ptr %r9479, ptr null, ptr null, ptr null, ptr null)
  %r9481 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9482 = call ptr @rt(i32 3, ptr %r9480, ptr %r9481, ptr null, ptr null, ptr null, ptr null)
  %r9483 = load ptr, ptr %b_ir
  %r9484 = call ptr @f_shell(ptr %r9483)
  %r9486 = load ptr, ptr @br_error
  %r9487 = icmp ne ptr %r9486, null
  br i1 %r9487, label %error, label %ok9485
ok9485:
  %r9488 = call ptr @rt(i32 3, ptr %r9482, ptr %r9484, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9488, ptr %b_link
  %r9490 = load ptr, ptr @b_emit_kind
  %r9492 = call ptr @rt(i32 73, ptr @s9491, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9493 = call ptr @rt(i32 8, ptr %r9490, ptr %r9492, ptr null, ptr null, ptr null, ptr null)
  %r9494 = call i1 @truth(ptr %r9493)
  br i1 %r9494, label %yes9489, label %no9489
yes9489:
  %r9495 = load ptr, ptr %b_link
  %r9497 = call ptr @rt(i32 73, ptr @s9496, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9498 = call ptr @rt(i32 3, ptr %r9495, ptr %r9497, ptr null, ptr null, ptr null, ptr null)
  %r9499 = load ptr, ptr %b_binary
  %r9500 = call ptr @f_shell(ptr %r9499)
  %r9502 = load ptr, ptr @br_error
  %r9503 = icmp ne ptr %r9502, null
  br i1 %r9503, label %error, label %ok9501
ok9501:
  %r9504 = call ptr @rt(i32 3, ptr %r9498, ptr %r9500, ptr null, ptr null, ptr null, ptr null)
  %r9505 = call ptr @rt(i32 62, ptr %r9504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9506 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9507 = call double @br_float(ptr %r9505)
  %r9508 = call double @br_float(ptr %r9506)
  %r9509 = fcmp oeq double %r9507, %r9508
  %r9510 = call ptr @br_bool(i1 %r9509)
  %r9512 = call ptr @rt(i32 73, ptr @s9511, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9513 = call ptr @f_check(ptr %r9510, ptr %r9512)
  %r9515 = load ptr, ptr @br_error
  %r9516 = icmp ne ptr %r9515, null
  br i1 %r9516, label %error, label %ok9514
ok9514:
  br label %done9489
no9489:
  %r9517 = call ptr @rt(i32 83, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9517, ptr %b_temp
  %r9518 = load ptr, ptr %b_temp
  %r9520 = call ptr @rt(i32 73, ptr @s9519, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9521 = call ptr @rt(i32 3, ptr %r9518, ptr %r9520, ptr null, ptr null, ptr null, ptr null)
  %r9523 = call ptr @rt(i32 73, ptr @s9522, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9524 = call ptr @rt(i32 79, ptr %r9521, ptr %r9523, ptr null, ptr null, ptr null, ptr null)
  %r9526 = load ptr, ptr @br_error
  %r9527 = icmp ne ptr %r9526, null
  br i1 %r9527, label %error, label %ok9525
ok9525:
  %r9528 = load ptr, ptr %b_temp
  %r9530 = call ptr @rt(i32 73, ptr @s9529, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9531 = call ptr @rt(i32 3, ptr %r9528, ptr %r9530, ptr null, ptr null, ptr null, ptr null)
  %r9533 = call ptr @rt(i32 73, ptr @s9532, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9534 = call ptr @rt(i32 79, ptr %r9531, ptr %r9533, ptr null, ptr null, ptr null, ptr null)
  %r9536 = load ptr, ptr @br_error
  %r9537 = icmp ne ptr %r9536, null
  br i1 %r9537, label %error, label %ok9535
ok9535:
  %r9538 = load ptr, ptr %b_temp
  %r9540 = call ptr @rt(i32 73, ptr @s9539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9541 = call ptr @rt(i32 3, ptr %r9538, ptr %r9540, ptr null, ptr null, ptr null, ptr null)
  %r9543 = call ptr @rt(i32 73, ptr @s9542, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9544 = call ptr @rt(i32 79, ptr %r9541, ptr %r9543, ptr null, ptr null, ptr null, ptr null)
  %r9546 = load ptr, ptr @br_error
  %r9547 = icmp ne ptr %r9546, null
  br i1 %r9547, label %error, label %ok9545
ok9545:
  %r9548 = load ptr, ptr %b_temp
  %r9550 = call ptr @rt(i32 73, ptr @s9549, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9551 = call ptr @rt(i32 3, ptr %r9548, ptr %r9550, ptr null, ptr null, ptr null, ptr null)
  %r9552 = call ptr @rt(i32 73, ptr @s1881, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9553 = call ptr @rt(i32 79, ptr %r9551, ptr %r9552, ptr null, ptr null, ptr null, ptr null)
  %r9555 = load ptr, ptr @br_error
  %r9556 = icmp ne ptr %r9555, null
  br i1 %r9556, label %error, label %ok9554
ok9554:
  %r9557 = load ptr, ptr %b_link
  %r9558 = load ptr, ptr %b_link
  %r9559 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9560 = call ptr @rt(i32 3, ptr %r9558, ptr %r9559, ptr null, ptr null, ptr null, ptr null)
  %r9561 = load ptr, ptr %b_temp
  %r9562 = call ptr @rt(i32 73, ptr @s9519, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9563 = call ptr @rt(i32 3, ptr %r9561, ptr %r9562, ptr null, ptr null, ptr null, ptr null)
  %r9564 = call ptr @f_shell(ptr %r9563)
  %r9566 = load ptr, ptr @br_error
  %r9567 = icmp ne ptr %r9566, null
  br i1 %r9567, label %error, label %ok9565
ok9565:
  %r9568 = call ptr @rt(i32 3, ptr %r9560, ptr %r9564, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9568, ptr %b_link
  %r9570 = load ptr, ptr %b_mac
  %r9571 = call i1 @truth(ptr %r9570)
  br i1 %r9571, label %yes9569, label %no9569
yes9569:
  %r9572 = load ptr, ptr %b_link
  %r9573 = load ptr, ptr %b_link
  %r9575 = call ptr @rt(i32 73, ptr @s9574, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9576 = call ptr @rt(i32 3, ptr %r9573, ptr %r9575, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9576, ptr %b_link
  br label %done9569
no9569:
  br label %done9569
done9569:
  %r9578 = load ptr, ptr %b_win
  %r9579 = call i1 @truth(ptr %r9578)
  br i1 %r9579, label %yes9577, label %no9577
yes9577:
  %r9580 = load ptr, ptr %b_link
  %r9581 = load ptr, ptr %b_link
  %r9583 = call ptr @rt(i32 73, ptr @s9582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9584 = call ptr @rt(i32 3, ptr %r9581, ptr %r9583, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9584, ptr %b_link
  br label %done9577
no9577:
  br label %done9577
done9577:
  %r9586 = load ptr, ptr %b_win
  %r9587 = call ptr @rt(i32 50, ptr %r9586, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9588 = call i1 @truth(ptr %r9587)
  br i1 %r9588, label %yes9585, label %no9585
yes9585:
  %r9589 = load ptr, ptr %b_link
  %r9590 = load ptr, ptr %b_link
  %r9592 = call ptr @rt(i32 73, ptr @s9591, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9593 = call ptr @rt(i32 3, ptr %r9590, ptr %r9592, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9593, ptr %b_link
  br label %done9585
no9585:
  br label %done9585
done9585:
  %r9594 = load ptr, ptr @b_events
  %r9595 = call ptr @rt(i32 73, ptr @s1582, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9596 = call ptr @rt(i32 35, ptr %r9594, ptr %r9595, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9596, ptr %b_short_9597
  %r9598 = call i1 @truth(ptr %r9596)
  br i1 %r9598, label %end9597, label %rhs9597
rhs9597:
  %r9599 = load ptr, ptr @b_events
  %r9600 = call ptr @rt(i32 73, ptr @s2749, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9601 = call ptr @rt(i32 35, ptr %r9599, ptr %r9600, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9601, ptr %b_short_9597
  br label %end9597
end9597:
  %r9602 = load ptr, ptr %b_short_9597
  store ptr %r9602, ptr %b_game
  %r9604 = load ptr, ptr @b_graphics
  store ptr %r9604, ptr %b_short_9605
  %r9606 = call i1 @truth(ptr %r9604)
  br i1 %r9606, label %end9605, label %rhs9605
rhs9605:
  %r9607 = load ptr, ptr %b_game
  store ptr %r9607, ptr %b_short_9608
  %r9609 = call i1 @truth(ptr %r9607)
  br i1 %r9609, label %rhs9608, label %end9608
rhs9608:
  %r9610 = load ptr, ptr %b_mac
  %r9611 = call ptr @rt(i32 50, ptr %r9610, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9611, ptr %b_short_9608
  br label %end9608
end9608:
  %r9612 = load ptr, ptr %b_short_9608
  store ptr %r9612, ptr %b_short_9605
  br label %end9605
end9605:
  %r9613 = load ptr, ptr %b_short_9605
  %r9614 = call i1 @truth(ptr %r9613)
  br i1 %r9614, label %yes9603, label %no9603
yes9603:
  %r9615 = load ptr, ptr %b_temp
  %r9617 = call ptr @rt(i32 73, ptr @s9616, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9618 = call ptr @rt(i32 3, ptr %r9615, ptr %r9617, ptr null, ptr null, ptr null, ptr null)
  %r9620 = call ptr @rt(i32 73, ptr @s9619, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9621 = call ptr @rt(i32 79, ptr %r9618, ptr %r9620, ptr null, ptr null, ptr null, ptr null)
  %r9623 = load ptr, ptr @br_error
  %r9624 = icmp ne ptr %r9623, null
  br i1 %r9624, label %error, label %ok9622
ok9622:
  %r9625 = load ptr, ptr %b_link
  %r9626 = load ptr, ptr %b_link
  %r9628 = call ptr @rt(i32 73, ptr @s9627, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9629 = call ptr @rt(i32 3, ptr %r9626, ptr %r9628, ptr null, ptr null, ptr null, ptr null)
  %r9630 = load ptr, ptr %b_mac
  %r9632 = call ptr @rt(i32 73, ptr @s9631, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9633 = load ptr, ptr %b_win
  %r9635 = call ptr @rt(i32 73, ptr @s9634, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9637 = call ptr @rt(i32 73, ptr @s9636, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9638 = call ptr @f_choose(ptr %r9633, ptr %r9635, ptr %r9637)
  %r9640 = load ptr, ptr @br_error
  %r9641 = icmp ne ptr %r9640, null
  br i1 %r9641, label %error, label %ok9639
ok9639:
  %r9642 = call ptr @f_choose(ptr %r9630, ptr %r9632, ptr %r9638)
  %r9644 = load ptr, ptr @br_error
  %r9645 = icmp ne ptr %r9644, null
  br i1 %r9645, label %error, label %ok9643
ok9643:
  %r9646 = call ptr @rt(i32 3, ptr %r9629, ptr %r9642, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9646, ptr %b_link
  br label %done9603
no9603:
  %r9648 = load ptr, ptr %b_game
  %r9649 = call i1 @truth(ptr %r9648)
  br i1 %r9649, label %yes9647, label %no9647
yes9647:
  %r9650 = load ptr, ptr %b_temp
  %r9652 = call ptr @rt(i32 73, ptr @s9651, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9653 = call ptr @rt(i32 3, ptr %r9650, ptr %r9652, ptr null, ptr null, ptr null, ptr null)
  %r9655 = call ptr @rt(i32 73, ptr @s9654, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9656 = call ptr @rt(i32 79, ptr %r9653, ptr %r9655, ptr null, ptr null, ptr null, ptr null)
  %r9658 = load ptr, ptr @br_error
  %r9659 = icmp ne ptr %r9658, null
  br i1 %r9659, label %error, label %ok9657
ok9657:
  %r9660 = load ptr, ptr %b_link
  %r9661 = load ptr, ptr %b_link
  %r9663 = call ptr @rt(i32 73, ptr @s9662, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9664 = call ptr @rt(i32 3, ptr %r9661, ptr %r9663, ptr null, ptr null, ptr null, ptr null)
  %r9665 = load ptr, ptr %b_temp
  %r9666 = call ptr @rt(i32 73, ptr @s9651, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9667 = call ptr @rt(i32 3, ptr %r9665, ptr %r9666, ptr null, ptr null, ptr null, ptr null)
  %r9668 = call ptr @f_shell(ptr %r9667)
  %r9670 = load ptr, ptr @br_error
  %r9671 = icmp ne ptr %r9670, null
  br i1 %r9671, label %error, label %ok9669
ok9669:
  %r9672 = call ptr @rt(i32 3, ptr %r9664, ptr %r9668, ptr null, ptr null, ptr null, ptr null)
  %r9674 = call ptr @rt(i32 73, ptr @s9673, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9675 = call ptr @rt(i32 3, ptr %r9672, ptr %r9674, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9675, ptr %b_link
  br label %done9647
no9647:
  br label %done9647
done9647:
  br label %done9603
done9603:
  %r9676 = load ptr, ptr %b_link
  %r9678 = call ptr @rt(i32 73, ptr @s9677, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9679 = call ptr @rt(i32 3, ptr %r9676, ptr %r9678, ptr null, ptr null, ptr null, ptr null)
  %r9680 = load ptr, ptr %b_binary
  %r9681 = call ptr @f_shell(ptr %r9680)
  %r9683 = load ptr, ptr @br_error
  %r9684 = icmp ne ptr %r9683, null
  br i1 %r9684, label %error, label %ok9682
ok9682:
  %r9685 = call ptr @rt(i32 3, ptr %r9679, ptr %r9681, ptr null, ptr null, ptr null, ptr null)
  %r9686 = call ptr @rt(i32 62, ptr %r9685, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9686, ptr %b_status
  %r9688 = call ptr @rt(i32 73, ptr @s9687, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9689 = load ptr, ptr %b_temp
  %r9690 = call ptr @f_shell(ptr %r9689)
  %r9692 = load ptr, ptr @br_error
  %r9693 = icmp ne ptr %r9692, null
  br i1 %r9693, label %error, label %ok9691
ok9691:
  %r9694 = call ptr @rt(i32 3, ptr %r9688, ptr %r9690, ptr null, ptr null, ptr null, ptr null)
  %r9696 = call ptr @rt(i32 73, ptr @s9695, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9697 = call ptr @rt(i32 3, ptr %r9694, ptr %r9696, ptr null, ptr null, ptr null, ptr null)
  %r9698 = load ptr, ptr %b_temp
  %r9699 = call ptr @f_shell(ptr %r9698)
  %r9701 = load ptr, ptr @br_error
  %r9702 = icmp ne ptr %r9701, null
  br i1 %r9702, label %error, label %ok9700
ok9700:
  %r9703 = call ptr @rt(i32 3, ptr %r9697, ptr %r9699, ptr null, ptr null, ptr null, ptr null)
  %r9704 = call ptr @rt(i32 62, ptr %r9703, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9704, ptr %b_cleanup
  %r9705 = load ptr, ptr %b_status
  %r9706 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9707 = call double @br_float(ptr %r9705)
  %r9708 = call double @br_float(ptr %r9706)
  %r9709 = fcmp oeq double %r9707, %r9708
  %r9710 = call ptr @br_bool(i1 %r9709)
  %r9712 = call ptr @rt(i32 73, ptr @s9711, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9713 = load ptr, ptr @b_machine
  %r9714 = call ptr @rt(i32 3, ptr %r9712, ptr %r9713, ptr null, ptr null, ptr null, ptr null)
  %r9716 = call ptr @rt(i32 73, ptr @s9715, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9717 = call ptr @rt(i32 3, ptr %r9714, ptr %r9716, ptr null, ptr null, ptr null, ptr null)
  %r9718 = call ptr @f_check(ptr %r9710, ptr %r9717)
  %r9720 = load ptr, ptr @br_error
  %r9721 = icmp ne ptr %r9720, null
  br i1 %r9721, label %error, label %ok9719
ok9719:
  %r9723 = load ptr, ptr @b_mode
  %r9725 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9726 = call ptr @rt(i32 8, ptr %r9723, ptr %r9725, ptr null, ptr null, ptr null, ptr null)
  %r9727 = call i1 @truth(ptr %r9726)
  br i1 %r9727, label %yes9722, label %no9722
yes9722:
  %r9728 = load ptr, ptr %b_binary
  %r9729 = call ptr @rt(i32 12, ptr %r9728, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9730 = call ptr @f_shell(ptr %r9729)
  %r9732 = load ptr, ptr @br_error
  %r9733 = icmp ne ptr %r9732, null
  br i1 %r9733, label %error, label %ok9731
ok9731:
  %r9734 = load ptr, ptr %b_params
  %r9735 = call ptr @rt(i32 3, ptr %r9730, ptr %r9734, ptr null, ptr null, ptr null, ptr null)
  %r9736 = call ptr @rt(i32 62, ptr %r9735, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9737 = call ptr @rt(i32 29, ptr %r9736, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done9722
no9722:
  br label %done9722
done9722:
  br label %done9489
done9489:
  br label %done9440
no9440:
  br label %done9440
done9440:
  %r9738 = load ptr, ptr %b_binary
  %r9739 = call ptr @rt(i32 54, ptr %r9738, ptr null, ptr null, ptr null, ptr null, ptr null)
  ret ptr null
error:
  ret ptr null
}
@s9740 = private unnamed_addr constant [2 x i8] c"'\00"
@s9744 = private unnamed_addr constant [5 x i8] c"'\5C''\00"
define ptr @f_shell(ptr %p0) {
  %b_path = alloca ptr
  store ptr %p0, ptr %b_path
  %r9741 = call ptr @rt(i32 73, ptr @s9740, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9742 = load ptr, ptr %b_path
  %r9743 = call ptr @rt(i32 73, ptr @s9740, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9745 = call ptr @rt(i32 73, ptr @s9744, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9746 = call ptr @rt(i32 61, ptr %r9742, ptr %r9743, ptr %r9745, ptr null, ptr null, ptr null)
  %r9747 = call ptr @rt(i32 3, ptr %r9741, ptr %r9746, ptr null, ptr null, ptr null, ptr null)
  %r9748 = call ptr @rt(i32 73, ptr @s9740, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9749 = call ptr @rt(i32 3, ptr %r9747, ptr %r9748, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r9749
after9750:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_stem(ptr %p0) {
  %b_path = alloca ptr
  %b_pieces = alloca ptr
  %b_last = alloca ptr
  store ptr %p0, ptr %b_path
  %r9751 = load ptr, ptr %b_path
  %r9752 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9753 = call ptr @rt(i32 69, ptr %r9751, ptr %r9752, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9753, ptr %b_pieces
  %r9754 = load ptr, ptr %b_pieces
  %r9755 = call ptr @rt(i32 53, ptr %r9754, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9757 = load ptr, ptr @br_error
  %r9758 = icmp ne ptr %r9757, null
  br i1 %r9758, label %error, label %ok9756
ok9756:
  store ptr %r9755, ptr %b_last
  %r9759 = load ptr, ptr %b_last
  %r9760 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9761 = call ptr @rt(i32 69, ptr %r9759, ptr %r9760, ptr null, ptr null, ptr null, ptr null)
  %r9762 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9763 = call ptr @rt(i32 31, ptr %r9761, ptr %r9762, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r9763
after9764:
  ret ptr null
error:
  ret ptr null
}
@s9777 = private unnamed_addr constant [6 x i8] c"build\00"
@s9798 = private unnamed_addr constant [45 x i8] c"expected build, run, test, web, unity or lsp\00"
@s9838 = private unnamed_addr constant [3 x i8] c"--\00"
@s9846 = private unnamed_addr constant [9 x i8] c"--target\00"
@s9863 = private unnamed_addr constant [15 x i8] c"missing target\00"
@s9877 = private unnamed_addr constant [4 x i8] c"-O0\00"
@s9883 = private unnamed_addr constant [8 x i8] c"--debug\00"
@s9889 = private unnamed_addr constant [7 x i8] c"-O0 -g\00"
@s9900 = private unnamed_addr constant [12 x i8] c"--emit-llvm\00"
@s9906 = private unnamed_addr constant [14 x i8] c"--emit-object\00"
@s9925 = private unnamed_addr constant [9 x i8] c"--native\00"
@s9933 = private unnamed_addr constant [3 x i8] c"-o\00"
@s9939 = private unnamed_addr constant [9 x i8] c"--output\00"
@s9957 = private unnamed_addr constant [15 x i8] c"missing output\00"
@s10006 = private unnamed_addr constant [20 x i8] c"unsupported target \00"
@s10029 = private unnamed_addr constant [27 x i8] c"run requires a host binary\00"
@s10041 = private unnamed_addr constant [12 x i8] c"breeze.toml\00"
@s10087 = private unnamed_addr constant [6 x i8] c"entry\00"
@s10095 = private unnamed_addr constant [5 x i8] c"name\00"
@s10103 = private unnamed_addr constant [7 x i8] c"target\00"
@s10142 = private unnamed_addr constant [5 x i8] c".brz\00"
@s10145 = private unnamed_addr constant [38 x i8] c"expected a .brz source or breeze.toml\00"
@s10167 = private unnamed_addr constant [6 x i8] c".html\00"
@s10182 = private unnamed_addr constant [3 x i8] c".o\00"
@s10199 = private unnamed_addr constant [4 x i8] c".cs\00"
@s10207 = private unnamed_addr constant [4 x i8] c".js\00"
@s10224 = private unnamed_addr constant [7 x i8] c"build/\00"
@s10244 = private unnamed_addr constant [19 x i8] c"unsafe output path\00"
@s10271 = private unnamed_addr constant [33 x i8] c"expected a C# component filename\00"
@s10293 = private unnamed_addr constant [23 x i8] c"invalid component name\00"
@s10309 = private unnamed_addr constant [22 x i8] c"expected .html output\00"
@s10326 = private unnamed_addr constant [28 x i8] c"command -v clang >/dev/null\00"
@s10334 = private unnamed_addr constant [49 x i8] c"clang missing. Install Clang and the target SDK.\00"
@s10364 = private unnamed_addr constant [10 x i8] c"mkdir -p \00"
@s10378 = private unnamed_addr constant [31 x i8] c"cannot create output directory\00"
@s10433 = private unnamed_addr constant [6 x i8] c"linux\00"
@s10436 = private unnamed_addr constant [10 x i8] c"xdg-open \00"
@s10441 = private unnamed_addr constant [7 x i8] c"start \00"
@s10443 = private unnamed_addr constant [6 x i8] c"open \00"
@s10466 = private unnamed_addr constant [23 x i8] c"could not open browser\00"
define ptr @f_command(ptr %p0) {
  %b_argv = alloca ptr
  %b_short_9780 = alloca ptr
  %b_short_9786 = alloca ptr
  %b_short_9792 = alloca ptr
  %b_src = alloca ptr
  %b_dest = alloca ptr
  %b_params = alloca ptr
  %b_rest = alloca ptr
  %b_force = alloca ptr
  %b_index = alloca ptr
  %b_title = alloca ptr
  %b_arg = alloca ptr
  %b_short_9880 = alloca ptr
  %b_short_9903 = alloca ptr
  %b_short_9936 = alloca ptr
  %b_short_10017 = alloca ptr
  %b_short_10022 = alloca ptr
  %b_short_10039 = alloca ptr
  %index10046 = alloca i64
  %b_raw = alloca ptr
  %b_pair = alloca ptr
  %b_key = alloca ptr
  %b_value = alloca ptr
  %b_short_10115 = alloca ptr
  %b_short_10126 = alloca ptr
  %b_short_10131 = alloca ptr
  %b_suffix = alloca ptr
  %b_short_10213 = alloca ptr
  %b_short_10238 = alloca ptr
  %b_short_10264 = alloca ptr
  %index10277 = alloca i64
  %b_ch = alloca ptr
  %b_short_10319 = alloca ptr
  %b_body_text = alloca ptr
  %b_folder = alloca ptr
  %b_short_10425 = alloca ptr
  store ptr %p0, ptr %b_argv
  %r9765 = load ptr, ptr @b_mode
  %r9766 = load ptr, ptr %b_argv
  %r9767 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9768 = call ptr @rt(i32 31, ptr %r9766, ptr %r9767, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9768, ptr @b_mode
  %r9770 = load ptr, ptr @b_mode
  %r9771 = call ptr @rt(i32 73, ptr @s7071, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9772 = call ptr @rt(i32 8, ptr %r9770, ptr %r9771, ptr null, ptr null, ptr null, ptr null)
  %r9773 = call i1 @truth(ptr %r9772)
  br i1 %r9773, label %yes9769, label %no9769
yes9769:
  %r9774 = load ptr, ptr @b_mode
  %r9775 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9775, ptr @b_mode
  br label %done9769
no9769:
  br label %done9769
done9769:
  %r9776 = load ptr, ptr @b_mode
  %r9778 = call ptr @rt(i32 73, ptr @s9777, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9779 = call ptr @rt(i32 8, ptr %r9776, ptr %r9778, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9779, ptr %b_short_9780
  %r9781 = call i1 @truth(ptr %r9779)
  br i1 %r9781, label %end9780, label %rhs9780
rhs9780:
  %r9782 = load ptr, ptr @b_mode
  %r9783 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9784 = call ptr @rt(i32 8, ptr %r9782, ptr %r9783, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9784, ptr %b_short_9780
  br label %end9780
end9780:
  %r9785 = load ptr, ptr %b_short_9780
  store ptr %r9785, ptr %b_short_9786
  %r9787 = call i1 @truth(ptr %r9785)
  br i1 %r9787, label %end9786, label %rhs9786
rhs9786:
  %r9788 = load ptr, ptr @b_mode
  %r9789 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9790 = call ptr @rt(i32 8, ptr %r9788, ptr %r9789, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9790, ptr %b_short_9786
  br label %end9786
end9786:
  %r9791 = load ptr, ptr %b_short_9786
  store ptr %r9791, ptr %b_short_9792
  %r9793 = call i1 @truth(ptr %r9791)
  br i1 %r9793, label %end9792, label %rhs9792
rhs9792:
  %r9794 = load ptr, ptr @b_mode
  %r9795 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9796 = call ptr @rt(i32 8, ptr %r9794, ptr %r9795, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9796, ptr %b_short_9792
  br label %end9792
end9792:
  %r9797 = load ptr, ptr %b_short_9792
  %r9799 = call ptr @rt(i32 73, ptr @s9798, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9800 = call ptr @f_check(ptr %r9797, ptr %r9799)
  %r9802 = load ptr, ptr @br_error
  %r9803 = icmp ne ptr %r9802, null
  br i1 %r9803, label %error, label %ok9801
ok9801:
  %r9804 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9804, ptr %b_src
  %r9805 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9805, ptr %b_dest
  %r9806 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9806, ptr %b_params
  %r9807 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9807, ptr %b_rest
  %r9808 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9808, ptr %b_force
  %r9809 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9809, ptr %b_index
  %r9810 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9810, ptr %b_title
  br label %test9811
test9811:
  %r9812 = load ptr, ptr %b_index
  %r9813 = load ptr, ptr %b_argv
  %r9814 = call ptr @rt(i32 44, ptr %r9813, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9815 = call double @br_float(ptr %r9812)
  %r9816 = call double @br_float(ptr %r9814)
  %r9817 = fcmp olt double %r9815, %r9816
  %r9818 = call ptr @br_bool(i1 %r9817)
  %r9819 = call i1 @truth(ptr %r9818)
  br i1 %r9819, label %loop9811, label %exit9811
loop9811:
  %r9820 = load ptr, ptr %b_argv
  %r9821 = load ptr, ptr %b_index
  %r9822 = call ptr @rt(i32 31, ptr %r9820, ptr %r9821, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9822, ptr %b_arg
  %r9824 = load ptr, ptr %b_rest
  %r9825 = call i1 @truth(ptr %r9824)
  br i1 %r9825, label %yes9823, label %no9823
yes9823:
  %r9826 = load ptr, ptr %b_params
  %r9827 = load ptr, ptr %b_params
  %r9828 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9829 = call ptr @rt(i32 3, ptr %r9827, ptr %r9828, ptr null, ptr null, ptr null, ptr null)
  %r9830 = load ptr, ptr %b_arg
  %r9831 = call ptr @f_shell(ptr %r9830)
  %r9833 = load ptr, ptr @br_error
  %r9834 = icmp ne ptr %r9833, null
  br i1 %r9834, label %error, label %ok9832
ok9832:
  %r9835 = call ptr @rt(i32 3, ptr %r9829, ptr %r9831, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9835, ptr %b_params
  br label %done9823
no9823:
  %r9837 = load ptr, ptr %b_arg
  %r9839 = call ptr @rt(i32 73, ptr @s9838, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9840 = call ptr @rt(i32 8, ptr %r9837, ptr %r9839, ptr null, ptr null, ptr null, ptr null)
  %r9841 = call i1 @truth(ptr %r9840)
  br i1 %r9841, label %yes9836, label %no9836
yes9836:
  %r9842 = load ptr, ptr %b_rest
  %r9843 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9843, ptr %b_rest
  br label %done9836
no9836:
  br label %done9836
done9836:
  %r9845 = load ptr, ptr %b_arg
  %r9847 = call ptr @rt(i32 73, ptr @s9846, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9848 = call ptr @rt(i32 8, ptr %r9845, ptr %r9847, ptr null, ptr null, ptr null, ptr null)
  %r9849 = call i1 @truth(ptr %r9848)
  br i1 %r9849, label %yes9844, label %no9844
yes9844:
  %r9850 = load ptr, ptr %b_index
  %r9851 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9852 = call double @br_float(ptr %r9850)
  %r9853 = call double @br_float(ptr %r9851)
  %r9854 = fadd double %r9852, %r9853
  %r9855 = call ptr @br_num(double %r9854)
  store ptr %r9855, ptr %b_index
  %r9856 = load ptr, ptr %b_index
  %r9857 = load ptr, ptr %b_argv
  %r9858 = call ptr @rt(i32 44, ptr %r9857, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9859 = call double @br_float(ptr %r9856)
  %r9860 = call double @br_float(ptr %r9858)
  %r9861 = fcmp olt double %r9859, %r9860
  %r9862 = call ptr @br_bool(i1 %r9861)
  %r9864 = call ptr @rt(i32 73, ptr @s9863, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9865 = call ptr @f_check(ptr %r9862, ptr %r9864)
  %r9867 = load ptr, ptr @br_error
  %r9868 = icmp ne ptr %r9867, null
  br i1 %r9868, label %error, label %ok9866
ok9866:
  %r9869 = load ptr, ptr @b_machine
  %r9870 = load ptr, ptr %b_argv
  %r9871 = load ptr, ptr %b_index
  %r9872 = call ptr @rt(i32 31, ptr %r9870, ptr %r9871, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9872, ptr @b_machine
  %r9873 = load ptr, ptr %b_force
  %r9874 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9874, ptr %b_force
  br label %done9844
no9844:
  br label %done9844
done9844:
  %r9876 = load ptr, ptr %b_arg
  %r9878 = call ptr @rt(i32 73, ptr @s9877, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9879 = call ptr @rt(i32 8, ptr %r9876, ptr %r9878, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9879, ptr %b_short_9880
  %r9881 = call i1 @truth(ptr %r9879)
  br i1 %r9881, label %end9880, label %rhs9880
rhs9880:
  %r9882 = load ptr, ptr %b_arg
  %r9884 = call ptr @rt(i32 73, ptr @s9883, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9885 = call ptr @rt(i32 8, ptr %r9882, ptr %r9884, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9885, ptr %b_short_9880
  br label %end9880
end9880:
  %r9886 = load ptr, ptr %b_short_9880
  %r9887 = call i1 @truth(ptr %r9886)
  br i1 %r9887, label %yes9875, label %no9875
yes9875:
  %r9888 = load ptr, ptr @b_optimize
  %r9890 = call ptr @rt(i32 73, ptr @s9889, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9890, ptr @b_optimize
  br label %done9875
no9875:
  br label %done9875
done9875:
  %r9892 = load ptr, ptr %b_arg
  %r9893 = call ptr @rt(i32 73, ptr @s132, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9894 = call ptr @rt(i32 8, ptr %r9892, ptr %r9893, ptr null, ptr null, ptr null, ptr null)
  %r9895 = call i1 @truth(ptr %r9894)
  br i1 %r9895, label %yes9891, label %no9891
yes9891:
  %r9896 = load ptr, ptr @b_optimize
  %r9897 = call ptr @rt(i32 73, ptr @s132, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9897, ptr @b_optimize
  br label %done9891
no9891:
  br label %done9891
done9891:
  %r9899 = load ptr, ptr %b_arg
  %r9901 = call ptr @rt(i32 73, ptr @s9900, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9902 = call ptr @rt(i32 8, ptr %r9899, ptr %r9901, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9902, ptr %b_short_9903
  %r9904 = call i1 @truth(ptr %r9902)
  br i1 %r9904, label %end9903, label %rhs9903
rhs9903:
  %r9905 = load ptr, ptr %b_arg
  %r9907 = call ptr @rt(i32 73, ptr @s9906, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9908 = call ptr @rt(i32 8, ptr %r9905, ptr %r9907, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9908, ptr %b_short_9903
  br label %end9903
end9903:
  %r9909 = load ptr, ptr %b_short_9903
  %r9910 = call i1 @truth(ptr %r9909)
  br i1 %r9910, label %yes9898, label %no9898
yes9898:
  %r9911 = load ptr, ptr @b_emit_kind
  %r9912 = load ptr, ptr %b_arg
  %r9913 = call ptr @rt(i32 73, ptr @s9900, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9914 = call ptr @rt(i32 8, ptr %r9912, ptr %r9913, ptr null, ptr null, ptr null, ptr null)
  %r9915 = call ptr @rt(i32 73, ptr @s9423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9916 = call ptr @rt(i32 73, ptr @s9491, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9917 = call ptr @f_choose(ptr %r9914, ptr %r9915, ptr %r9916)
  %r9919 = load ptr, ptr @br_error
  %r9920 = icmp ne ptr %r9919, null
  br i1 %r9920, label %error, label %ok9918
ok9918:
  store ptr %r9917, ptr @b_emit_kind
  %r9921 = load ptr, ptr %b_force
  %r9922 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9922, ptr %b_force
  br label %done9898
no9898:
  br label %done9898
done9898:
  %r9924 = load ptr, ptr %b_arg
  %r9926 = call ptr @rt(i32 73, ptr @s9925, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9927 = call ptr @rt(i32 8, ptr %r9924, ptr %r9926, ptr null, ptr null, ptr null, ptr null)
  %r9928 = call i1 @truth(ptr %r9927)
  br i1 %r9928, label %yes9923, label %no9923
yes9923:
  %r9929 = load ptr, ptr %b_force
  %r9930 = call ptr @rt(i32 18, ptr @s510, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9930, ptr %b_force
  br label %done9923
no9923:
  br label %done9923
done9923:
  %r9932 = load ptr, ptr %b_arg
  %r9934 = call ptr @rt(i32 73, ptr @s9933, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9935 = call ptr @rt(i32 8, ptr %r9932, ptr %r9934, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9935, ptr %b_short_9936
  %r9937 = call i1 @truth(ptr %r9935)
  br i1 %r9937, label %end9936, label %rhs9936
rhs9936:
  %r9938 = load ptr, ptr %b_arg
  %r9940 = call ptr @rt(i32 73, ptr @s9939, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9941 = call ptr @rt(i32 8, ptr %r9938, ptr %r9940, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9941, ptr %b_short_9936
  br label %end9936
end9936:
  %r9942 = load ptr, ptr %b_short_9936
  %r9943 = call i1 @truth(ptr %r9942)
  br i1 %r9943, label %yes9931, label %no9931
yes9931:
  %r9944 = load ptr, ptr %b_index
  %r9945 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9946 = call double @br_float(ptr %r9944)
  %r9947 = call double @br_float(ptr %r9945)
  %r9948 = fadd double %r9946, %r9947
  %r9949 = call ptr @br_num(double %r9948)
  store ptr %r9949, ptr %b_index
  %r9950 = load ptr, ptr %b_index
  %r9951 = load ptr, ptr %b_argv
  %r9952 = call ptr @rt(i32 44, ptr %r9951, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9953 = call double @br_float(ptr %r9950)
  %r9954 = call double @br_float(ptr %r9952)
  %r9955 = fcmp olt double %r9953, %r9954
  %r9956 = call ptr @br_bool(i1 %r9955)
  %r9958 = call ptr @rt(i32 73, ptr @s9957, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9959 = call ptr @f_check(ptr %r9956, ptr %r9958)
  %r9961 = load ptr, ptr @br_error
  %r9962 = icmp ne ptr %r9961, null
  br i1 %r9962, label %error, label %ok9960
ok9960:
  %r9963 = load ptr, ptr %b_dest
  %r9964 = load ptr, ptr %b_argv
  %r9965 = load ptr, ptr %b_index
  %r9966 = call ptr @rt(i32 31, ptr %r9964, ptr %r9965, ptr null, ptr null, ptr null, ptr null)
  store ptr %r9966, ptr %b_dest
  br label %done9931
no9931:
  br label %done9931
done9931:
  %r9968 = load ptr, ptr %b_arg
  %r9969 = call ptr @rt(i32 73, ptr @s72, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9970 = call ptr @rt(i32 70, ptr %r9968, ptr %r9969, ptr null, ptr null, ptr null, ptr null)
  %r9971 = call ptr @rt(i32 50, ptr %r9970, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9972 = call i1 @truth(ptr %r9971)
  br i1 %r9972, label %yes9967, label %no9967
yes9967:
  %r9973 = load ptr, ptr %b_src
  %r9974 = load ptr, ptr %b_arg
  store ptr %r9974, ptr %b_src
  br label %done9967
no9967:
  br label %done9967
done9967:
  br label %done9823
done9823:
  %r9975 = load ptr, ptr %b_index
  %r9976 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9977 = call double @br_float(ptr %r9975)
  %r9978 = call double @br_float(ptr %r9976)
  %r9979 = fadd double %r9977, %r9978
  %r9980 = call ptr @br_num(double %r9979)
  store ptr %r9980, ptr %b_index
  br label %test9811
exit9811:
  %r9982 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9983 = call ptr @rt(i32 73, ptr @s151, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9984 = call ptr @rt(i32 8, ptr %r9982, ptr %r9983, ptr null, ptr null, ptr null, ptr null)
  %r9985 = call i1 @truth(ptr %r9984)
  br i1 %r9985, label %yes9981, label %no9981
yes9981:
  %r9986 = load ptr, ptr %b_src
  %r9987 = load ptr, ptr %b_src
  %r9988 = call ptr @rt(i32 73, ptr @s21, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9989 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9990 = call ptr @rt(i32 61, ptr %r9987, ptr %r9988, ptr %r9989, ptr null, ptr null, ptr null)
  store ptr %r9990, ptr %b_src
  %r9991 = load ptr, ptr %b_dest
  %r9992 = load ptr, ptr %b_dest
  %r9993 = call ptr @rt(i32 73, ptr @s21, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9994 = call ptr @rt(i32 73, ptr @s82, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9995 = call ptr @rt(i32 61, ptr %r9992, ptr %r9993, ptr %r9994, ptr null, ptr null, ptr null)
  store ptr %r9995, ptr %b_dest
  br label %done9981
no9981:
  br label %done9981
done9981:
  %r9997 = load ptr, ptr @b_machine
  %r9998 = call ptr @rt(i32 73, ptr @s129, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r9999 = call ptr @rt(i32 8, ptr %r9997, ptr %r9998, ptr null, ptr null, ptr null, ptr null)
  %r10000 = call i1 @truth(ptr %r9999)
  br i1 %r10000, label %yes9996, label %no9996
yes9996:
  %r10001 = load ptr, ptr @b_machine
  %r10002 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10002, ptr @b_machine
  br label %done9996
no9996:
  br label %done9996
done9996:
  %r10003 = load ptr, ptr @b_targets
  %r10004 = load ptr, ptr @b_machine
  %r10005 = call ptr @rt(i32 35, ptr %r10003, ptr %r10004, ptr null, ptr null, ptr null, ptr null)
  %r10007 = call ptr @rt(i32 73, ptr @s10006, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10008 = load ptr, ptr @b_machine
  %r10009 = call ptr @rt(i32 3, ptr %r10007, ptr %r10008, ptr null, ptr null, ptr null, ptr null)
  %r10010 = call ptr @f_check(ptr %r10005, ptr %r10009)
  %r10012 = load ptr, ptr @br_error
  %r10013 = icmp ne ptr %r10012, null
  br i1 %r10013, label %error, label %ok10011
ok10011:
  %r10014 = load ptr, ptr @b_mode
  %r10015 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10016 = call ptr @rt(i32 0, ptr %r10014, ptr %r10015, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10016, ptr %b_short_10017
  %r10018 = call i1 @truth(ptr %r10016)
  br i1 %r10018, label %end10017, label %rhs10017
rhs10017:
  %r10019 = load ptr, ptr @b_machine
  %r10020 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10021 = call ptr @rt(i32 8, ptr %r10019, ptr %r10020, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10021, ptr %b_short_10022
  %r10023 = call i1 @truth(ptr %r10021)
  br i1 %r10023, label %rhs10022, label %end10022
rhs10022:
  %r10024 = load ptr, ptr @b_emit_kind
  %r10025 = call ptr @rt(i32 73, ptr @s135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10026 = call ptr @rt(i32 8, ptr %r10024, ptr %r10025, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10026, ptr %b_short_10022
  br label %end10022
end10022:
  %r10027 = load ptr, ptr %b_short_10022
  store ptr %r10027, ptr %b_short_10017
  br label %end10017
end10017:
  %r10028 = load ptr, ptr %b_short_10017
  %r10030 = call ptr @rt(i32 73, ptr @s10029, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10031 = call ptr @f_check(ptr %r10028, ptr %r10030)
  %r10033 = load ptr, ptr @br_error
  %r10034 = icmp ne ptr %r10033, null
  br i1 %r10034, label %error, label %ok10032
ok10032:
  %r10036 = load ptr, ptr %b_src
  %r10037 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10038 = call ptr @rt(i32 8, ptr %r10036, ptr %r10037, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10038, ptr %b_short_10039
  %r10040 = call i1 @truth(ptr %r10038)
  br i1 %r10040, label %rhs10039, label %end10039
rhs10039:
  %r10042 = call ptr @rt(i32 73, ptr @s10041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10043 = call ptr @rt(i32 32, ptr %r10042, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10043, ptr %b_short_10039
  br label %end10039
end10039:
  %r10044 = load ptr, ptr %b_short_10039
  %r10045 = call i1 @truth(ptr %r10044)
  br i1 %r10045, label %yes10035, label %no10035
yes10035:
  %r10047 = call ptr @rt(i32 73, ptr @s10041, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10048 = call ptr @rt(i32 58, ptr %r10047, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10050 = load ptr, ptr @br_error
  %r10051 = icmp ne ptr %r10050, null
  br i1 %r10051, label %error, label %ok10049
ok10049:
  %r10052 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10053 = call ptr @rt(i32 69, ptr %r10048, ptr %r10052, ptr null, ptr null, ptr null, ptr null)
  %r10054 = call ptr @rt(i32 68, ptr %r10053, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10055 = call i64 @br_size(ptr %r10054)
  %r10056 = call ptr @br_items(ptr %r10054)
  store i64 0, ptr %index10046
  br label %test10046
test10046:
  %r10057 = load i64, ptr %index10046
  %r10058 = icmp ult i64 %r10057, %r10055
  br i1 %r10058, label %loop10046, label %exit10046
loop10046:
  %r10059 = getelementptr inbounds ptr, ptr %r10056, i64 %r10057
  %r10060 = load ptr, ptr %r10059
  store ptr %r10060, ptr %b_raw
  %r10061 = load ptr, ptr %b_raw
  %r10062 = call ptr @rt(i32 73, ptr @s742, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10063 = call ptr @rt(i32 69, ptr %r10061, ptr %r10062, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10063, ptr %b_pair
  %r10065 = load ptr, ptr %b_pair
  %r10066 = call ptr @rt(i32 44, ptr %r10065, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10067 = call ptr @rt(i32 51, ptr @s929, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10068 = call double @br_float(ptr %r10066)
  %r10069 = call double @br_float(ptr %r10067)
  %r10070 = fcmp oeq double %r10068, %r10069
  %r10071 = call ptr @br_bool(i1 %r10070)
  %r10072 = call i1 @truth(ptr %r10071)
  br i1 %r10072, label %yes10064, label %no10064
yes10064:
  %r10073 = load ptr, ptr %b_pair
  %r10074 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10075 = call ptr @rt(i32 31, ptr %r10073, ptr %r10074, ptr null, ptr null, ptr null, ptr null)
  %r10076 = call ptr @rt(i32 74, ptr %r10075, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10076, ptr %b_key
  %r10077 = load ptr, ptr %b_pair
  %r10078 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10079 = call ptr @rt(i32 31, ptr %r10077, ptr %r10078, ptr null, ptr null, ptr null, ptr null)
  %r10080 = call ptr @rt(i32 74, ptr %r10079, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10081 = call ptr @f_decode(ptr %r10080)
  %r10083 = load ptr, ptr @br_error
  %r10084 = icmp ne ptr %r10083, null
  br i1 %r10084, label %error, label %ok10082
ok10082:
  store ptr %r10081, ptr %b_value
  %r10086 = load ptr, ptr %b_key
  %r10088 = call ptr @rt(i32 73, ptr @s10087, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10089 = call ptr @rt(i32 8, ptr %r10086, ptr %r10088, ptr null, ptr null, ptr null, ptr null)
  %r10090 = call i1 @truth(ptr %r10089)
  br i1 %r10090, label %yes10085, label %no10085
yes10085:
  %r10091 = load ptr, ptr %b_src
  %r10092 = load ptr, ptr %b_value
  store ptr %r10092, ptr %b_src
  br label %done10085
no10085:
  br label %done10085
done10085:
  %r10094 = load ptr, ptr %b_key
  %r10096 = call ptr @rt(i32 73, ptr @s10095, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10097 = call ptr @rt(i32 8, ptr %r10094, ptr %r10096, ptr null, ptr null, ptr null, ptr null)
  %r10098 = call i1 @truth(ptr %r10097)
  br i1 %r10098, label %yes10093, label %no10093
yes10093:
  %r10099 = load ptr, ptr %b_title
  %r10100 = load ptr, ptr %b_value
  store ptr %r10100, ptr %b_title
  br label %done10093
no10093:
  br label %done10093
done10093:
  %r10102 = load ptr, ptr %b_key
  %r10104 = call ptr @rt(i32 73, ptr @s10103, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10105 = call ptr @rt(i32 8, ptr %r10102, ptr %r10104, ptr null, ptr null, ptr null, ptr null)
  %r10106 = call i1 @truth(ptr %r10105)
  br i1 %r10106, label %yes10101, label %no10101
yes10101:
  %r10107 = load ptr, ptr @b_target
  %r10108 = load ptr, ptr %b_value
  store ptr %r10108, ptr @b_target
  br label %done10101
no10101:
  br label %done10101
done10101:
  br label %done10064
no10064:
  br label %done10064
done10064:
  %r10109 = load i64, ptr %index10046
  %r10110 = add nuw i64 %r10109, 1
  store i64 %r10110, ptr %index10046
  br label %test10046
exit10046:
  br label %done10035
no10035:
  br label %done10035
done10035:
  %r10112 = load ptr, ptr @b_mode
  %r10113 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10114 = call ptr @rt(i32 8, ptr %r10112, ptr %r10113, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10114, ptr %b_short_10115
  %r10116 = call i1 @truth(ptr %r10114)
  br i1 %r10116, label %end10115, label %rhs10115
rhs10115:
  %r10117 = load ptr, ptr @b_mode
  %r10118 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10119 = call ptr @rt(i32 8, ptr %r10117, ptr %r10118, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10119, ptr %b_short_10115
  br label %end10115
end10115:
  %r10120 = load ptr, ptr %b_short_10115
  %r10121 = call i1 @truth(ptr %r10120)
  br i1 %r10121, label %yes10111, label %no10111
yes10111:
  %r10122 = load ptr, ptr @b_target
  %r10123 = load ptr, ptr @b_mode
  store ptr %r10123, ptr @b_target
  br label %done10111
no10111:
  br label %done10111
done10111:
  %r10125 = load ptr, ptr %b_force
  store ptr %r10125, ptr %b_short_10126
  %r10127 = call i1 @truth(ptr %r10125)
  br i1 %r10127, label %end10126, label %rhs10126
rhs10126:
  %r10128 = load ptr, ptr @b_target
  %r10129 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10130 = call ptr @rt(i32 8, ptr %r10128, ptr %r10129, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10130, ptr %b_short_10131
  %r10132 = call i1 @truth(ptr %r10130)
  br i1 %r10132, label %rhs10131, label %end10131
rhs10131:
  %r10133 = load ptr, ptr @b_mode
  %r10134 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10135 = call ptr @rt(i32 8, ptr %r10133, ptr %r10134, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10135, ptr %b_short_10131
  br label %end10131
end10131:
  %r10136 = load ptr, ptr %b_short_10131
  store ptr %r10136, ptr %b_short_10126
  br label %end10126
end10126:
  %r10137 = load ptr, ptr %b_short_10126
  %r10138 = call i1 @truth(ptr %r10137)
  br i1 %r10138, label %yes10124, label %no10124
yes10124:
  %r10139 = load ptr, ptr @b_target
  %r10140 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10140, ptr @b_target
  br label %done10124
no10124:
  br label %done10124
done10124:
  %r10141 = load ptr, ptr %b_src
  %r10143 = call ptr @rt(i32 73, ptr @s10142, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10144 = call ptr @rt(i32 26, ptr %r10141, ptr %r10143, ptr null, ptr null, ptr null, ptr null)
  %r10146 = call ptr @rt(i32 73, ptr @s10145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10147 = call ptr @f_check(ptr %r10144, ptr %r10146)
  %r10149 = load ptr, ptr @br_error
  %r10150 = icmp ne ptr %r10149, null
  br i1 %r10150, label %error, label %ok10148
ok10148:
  %r10152 = load ptr, ptr %b_title
  %r10153 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10154 = call ptr @rt(i32 8, ptr %r10152, ptr %r10153, ptr null, ptr null, ptr null, ptr null)
  %r10155 = call i1 @truth(ptr %r10154)
  br i1 %r10155, label %yes10151, label %no10151
yes10151:
  %r10156 = load ptr, ptr %b_title
  %r10157 = load ptr, ptr %b_src
  %r10158 = call ptr @f_stem(ptr %r10157)
  %r10160 = load ptr, ptr @br_error
  %r10161 = icmp ne ptr %r10160, null
  br i1 %r10161, label %error, label %ok10159
ok10159:
  store ptr %r10158, ptr %b_title
  br label %done10151
no10151:
  br label %done10151
done10151:
  %r10163 = load ptr, ptr %b_dest
  %r10164 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10165 = call ptr @rt(i32 8, ptr %r10163, ptr %r10164, ptr null, ptr null, ptr null, ptr null)
  %r10166 = call i1 @truth(ptr %r10165)
  br i1 %r10166, label %yes10162, label %no10162
yes10162:
  %r10168 = call ptr @rt(i32 73, ptr @s10167, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10168, ptr %b_suffix
  %r10170 = load ptr, ptr @b_target
  %r10171 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10172 = call ptr @rt(i32 8, ptr %r10170, ptr %r10171, ptr null, ptr null, ptr null, ptr null)
  %r10173 = call i1 @truth(ptr %r10172)
  br i1 %r10173, label %yes10169, label %no10169
yes10169:
  %r10174 = load ptr, ptr %b_suffix
  %r10175 = load ptr, ptr @b_emit_kind
  %r10176 = call ptr @rt(i32 73, ptr @s9423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10177 = call ptr @rt(i32 8, ptr %r10175, ptr %r10176, ptr null, ptr null, ptr null, ptr null)
  %r10178 = call ptr @rt(i32 73, ptr @s9418, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10179 = load ptr, ptr @b_emit_kind
  %r10180 = call ptr @rt(i32 73, ptr @s9491, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10181 = call ptr @rt(i32 8, ptr %r10179, ptr %r10180, ptr null, ptr null, ptr null, ptr null)
  %r10183 = call ptr @rt(i32 73, ptr @s10182, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10184 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10185 = call ptr @f_choose(ptr %r10181, ptr %r10183, ptr %r10184)
  %r10187 = load ptr, ptr @br_error
  %r10188 = icmp ne ptr %r10187, null
  br i1 %r10188, label %error, label %ok10186
ok10186:
  %r10189 = call ptr @f_choose(ptr %r10177, ptr %r10178, ptr %r10185)
  %r10191 = load ptr, ptr @br_error
  %r10192 = icmp ne ptr %r10191, null
  br i1 %r10192, label %error, label %ok10190
ok10190:
  store ptr %r10189, ptr %b_suffix
  br label %done10169
no10169:
  br label %done10169
done10169:
  %r10194 = load ptr, ptr @b_target
  %r10195 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10196 = call ptr @rt(i32 8, ptr %r10194, ptr %r10195, ptr null, ptr null, ptr null, ptr null)
  %r10197 = call i1 @truth(ptr %r10196)
  br i1 %r10197, label %yes10193, label %no10193
yes10193:
  %r10198 = load ptr, ptr %b_suffix
  %r10200 = call ptr @rt(i32 73, ptr @s10199, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10200, ptr %b_suffix
  br label %done10193
no10193:
  br label %done10193
done10193:
  %r10202 = load ptr, ptr @b_target
  %r10203 = call ptr @rt(i32 73, ptr @s2439, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10204 = call ptr @rt(i32 8, ptr %r10202, ptr %r10203, ptr null, ptr null, ptr null, ptr null)
  %r10205 = call i1 @truth(ptr %r10204)
  br i1 %r10205, label %yes10201, label %no10201
yes10201:
  %r10206 = load ptr, ptr %b_suffix
  %r10208 = call ptr @rt(i32 73, ptr @s10207, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10208, ptr %b_suffix
  br label %done10201
no10201:
  br label %done10201
done10201:
  %r10209 = load ptr, ptr %b_dest
  %r10210 = load ptr, ptr @b_mode
  %r10211 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10212 = call ptr @rt(i32 8, ptr %r10210, ptr %r10211, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10212, ptr %b_short_10213
  %r10214 = call i1 @truth(ptr %r10212)
  br i1 %r10214, label %end10213, label %rhs10213
rhs10213:
  %r10215 = load ptr, ptr @b_mode
  %r10216 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10217 = call ptr @rt(i32 8, ptr %r10215, ptr %r10216, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10217, ptr %b_short_10213
  br label %end10213
end10213:
  %r10218 = load ptr, ptr %b_short_10213
  %r10219 = load ptr, ptr %b_src
  %r10220 = call ptr @f_directory(ptr %r10219)
  %r10222 = load ptr, ptr @br_error
  %r10223 = icmp ne ptr %r10222, null
  br i1 %r10223, label %error, label %ok10221
ok10221:
  %r10225 = call ptr @rt(i32 73, ptr @s10224, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10226 = call ptr @f_choose(ptr %r10218, ptr %r10220, ptr %r10225)
  %r10228 = load ptr, ptr @br_error
  %r10229 = icmp ne ptr %r10228, null
  br i1 %r10229, label %error, label %ok10227
ok10227:
  %r10230 = load ptr, ptr %b_title
  %r10231 = call ptr @rt(i32 3, ptr %r10226, ptr %r10230, ptr null, ptr null, ptr null, ptr null)
  %r10232 = load ptr, ptr %b_suffix
  %r10233 = call ptr @rt(i32 3, ptr %r10231, ptr %r10232, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10233, ptr %b_dest
  br label %done10162
no10162:
  br label %done10162
done10162:
  %r10234 = load ptr, ptr %b_dest
  %r10235 = call ptr @rt(i32 73, ptr @s10142, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10236 = call ptr @rt(i32 26, ptr %r10234, ptr %r10235, ptr null, ptr null, ptr null, ptr null)
  %r10237 = call ptr @rt(i32 50, ptr %r10236, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10237, ptr %b_short_10238
  %r10239 = call i1 @truth(ptr %r10237)
  br i1 %r10239, label %rhs10238, label %end10238
rhs10238:
  %r10240 = load ptr, ptr %b_dest
  %r10241 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10242 = call ptr @rt(i32 0, ptr %r10240, ptr %r10241, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10242, ptr %b_short_10238
  br label %end10238
end10238:
  %r10243 = load ptr, ptr %b_short_10238
  %r10245 = call ptr @rt(i32 73, ptr @s10244, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10246 = call ptr @f_check(ptr %r10243, ptr %r10245)
  %r10248 = load ptr, ptr @br_error
  %r10249 = icmp ne ptr %r10248, null
  br i1 %r10249, label %error, label %ok10247
ok10247:
  %r10250 = load ptr, ptr @b_component
  %r10251 = load ptr, ptr %b_dest
  %r10252 = call ptr @f_stem(ptr %r10251)
  %r10254 = load ptr, ptr @br_error
  %r10255 = icmp ne ptr %r10254, null
  br i1 %r10255, label %error, label %ok10253
ok10253:
  store ptr %r10252, ptr @b_component
  %r10257 = load ptr, ptr @b_target
  %r10258 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10259 = call ptr @rt(i32 8, ptr %r10257, ptr %r10258, ptr null, ptr null, ptr null, ptr null)
  %r10260 = call i1 @truth(ptr %r10259)
  br i1 %r10260, label %yes10256, label %no10256
yes10256:
  %r10261 = load ptr, ptr %b_dest
  %r10262 = call ptr @rt(i32 73, ptr @s10199, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10263 = call ptr @rt(i32 26, ptr %r10261, ptr %r10262, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10263, ptr %b_short_10264
  %r10265 = call i1 @truth(ptr %r10263)
  br i1 %r10265, label %rhs10264, label %end10264
rhs10264:
  %r10266 = load ptr, ptr @b_component
  %r10267 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10268 = call ptr @rt(i32 21, ptr %r10266, ptr %r10267, ptr null, ptr null, ptr null, ptr null)
  %r10269 = call ptr @rt(i32 37, ptr %r10268, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10269, ptr %b_short_10264
  br label %end10264
end10264:
  %r10270 = load ptr, ptr %b_short_10264
  %r10272 = call ptr @rt(i32 73, ptr @s10271, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10273 = call ptr @f_check(ptr %r10270, ptr %r10272)
  %r10275 = load ptr, ptr @br_error
  %r10276 = icmp ne ptr %r10275, null
  br i1 %r10276, label %error, label %ok10274
ok10274:
  %r10278 = load ptr, ptr @b_component
  %r10279 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10280 = call ptr @rt(i32 69, ptr %r10278, ptr %r10279, ptr null, ptr null, ptr null, ptr null)
  %r10281 = call ptr @rt(i32 68, ptr %r10280, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10282 = call i64 @br_size(ptr %r10281)
  %r10283 = call ptr @br_items(ptr %r10281)
  store i64 0, ptr %index10277
  br label %test10277
test10277:
  %r10284 = load i64, ptr %index10277
  %r10285 = icmp ult i64 %r10284, %r10282
  br i1 %r10285, label %loop10277, label %exit10277
loop10277:
  %r10286 = getelementptr inbounds ptr, ptr %r10283, i64 %r10284
  %r10287 = load ptr, ptr %r10286
  store ptr %r10287, ptr %b_ch
  %r10288 = load ptr, ptr %b_ch
  %r10289 = call ptr @f_word_char(ptr %r10288)
  %r10291 = load ptr, ptr @br_error
  %r10292 = icmp ne ptr %r10291, null
  br i1 %r10292, label %error, label %ok10290
ok10290:
  %r10294 = call ptr @rt(i32 73, ptr @s10293, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10295 = call ptr @f_check(ptr %r10289, ptr %r10294)
  %r10297 = load ptr, ptr @br_error
  %r10298 = icmp ne ptr %r10297, null
  br i1 %r10298, label %error, label %ok10296
ok10296:
  %r10299 = load i64, ptr %index10277
  %r10300 = add nuw i64 %r10299, 1
  store i64 %r10300, ptr %index10277
  br label %test10277
exit10277:
  br label %done10256
no10256:
  br label %done10256
done10256:
  %r10302 = load ptr, ptr @b_target
  %r10303 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10304 = call ptr @rt(i32 8, ptr %r10302, ptr %r10303, ptr null, ptr null, ptr null, ptr null)
  %r10305 = call i1 @truth(ptr %r10304)
  br i1 %r10305, label %yes10301, label %no10301
yes10301:
  %r10306 = load ptr, ptr %b_dest
  %r10307 = call ptr @rt(i32 73, ptr @s10167, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10308 = call ptr @rt(i32 26, ptr %r10306, ptr %r10307, ptr null, ptr null, ptr null, ptr null)
  %r10310 = call ptr @rt(i32 73, ptr @s10309, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10311 = call ptr @f_check(ptr %r10308, ptr %r10310)
  %r10313 = load ptr, ptr @br_error
  %r10314 = icmp ne ptr %r10313, null
  br i1 %r10314, label %error, label %ok10312
ok10312:
  br label %done10301
no10301:
  br label %done10301
done10301:
  %r10316 = load ptr, ptr @b_target
  %r10317 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10318 = call ptr @rt(i32 8, ptr %r10316, ptr %r10317, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10318, ptr %b_short_10319
  %r10320 = call i1 @truth(ptr %r10318)
  br i1 %r10320, label %rhs10319, label %end10319
rhs10319:
  %r10321 = load ptr, ptr @b_emit_kind
  %r10322 = call ptr @rt(i32 73, ptr @s9423, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10323 = call ptr @rt(i32 0, ptr %r10321, ptr %r10322, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10323, ptr %b_short_10319
  br label %end10319
end10319:
  %r10324 = load ptr, ptr %b_short_10319
  %r10325 = call i1 @truth(ptr %r10324)
  br i1 %r10325, label %yes10315, label %no10315
yes10315:
  %r10327 = call ptr @rt(i32 73, ptr @s10326, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10328 = call ptr @rt(i32 62, ptr %r10327, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10329 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10330 = call double @br_float(ptr %r10328)
  %r10331 = call double @br_float(ptr %r10329)
  %r10332 = fcmp oeq double %r10330, %r10331
  %r10333 = call ptr @br_bool(i1 %r10332)
  %r10335 = call ptr @rt(i32 73, ptr @s10334, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10336 = call ptr @f_check(ptr %r10333, ptr %r10335)
  %r10338 = load ptr, ptr @br_error
  %r10339 = icmp ne ptr %r10338, null
  br i1 %r10339, label %error, label %ok10337
ok10337:
  br label %done10315
no10315:
  br label %done10315
done10315:
  %r10340 = load ptr, ptr %b_src
  %r10341 = call ptr @f_load_file(ptr %r10340)
  %r10343 = load ptr, ptr @br_error
  %r10344 = icmp ne ptr %r10343, null
  br i1 %r10344, label %error, label %ok10342
ok10342:
  %r10345 = call ptr @f_generate()
  %r10347 = load ptr, ptr @br_error
  %r10348 = icmp ne ptr %r10347, null
  br i1 %r10348, label %error, label %ok10346
ok10346:
  %r10349 = load ptr, ptr @b_header
  %r10350 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10351 = call ptr @rt(i32 40, ptr %r10349, ptr %r10350, ptr null, ptr null, ptr null, ptr null)
  %r10352 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10353 = call ptr @rt(i32 3, ptr %r10351, ptr %r10352, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10353, ptr %b_body_text
  %r10354 = load ptr, ptr %b_dest
  %r10355 = call ptr @f_directory(ptr %r10354)
  %r10357 = load ptr, ptr @br_error
  %r10358 = icmp ne ptr %r10357, null
  br i1 %r10358, label %error, label %ok10356
ok10356:
  store ptr %r10355, ptr %b_folder
  %r10360 = load ptr, ptr %b_folder
  %r10361 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10362 = call ptr @rt(i32 0, ptr %r10360, ptr %r10361, ptr null, ptr null, ptr null, ptr null)
  %r10363 = call i1 @truth(ptr %r10362)
  br i1 %r10363, label %yes10359, label %no10359
yes10359:
  %r10365 = call ptr @rt(i32 73, ptr @s10364, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10366 = load ptr, ptr %b_folder
  %r10367 = call ptr @f_shell(ptr %r10366)
  %r10369 = load ptr, ptr @br_error
  %r10370 = icmp ne ptr %r10369, null
  br i1 %r10370, label %error, label %ok10368
ok10368:
  %r10371 = call ptr @rt(i32 3, ptr %r10365, ptr %r10367, ptr null, ptr null, ptr null, ptr null)
  %r10372 = call ptr @rt(i32 62, ptr %r10371, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10373 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10374 = call double @br_float(ptr %r10372)
  %r10375 = call double @br_float(ptr %r10373)
  %r10376 = fcmp oeq double %r10374, %r10375
  %r10377 = call ptr @br_bool(i1 %r10376)
  %r10379 = call ptr @rt(i32 73, ptr @s10378, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10380 = call ptr @f_check(ptr %r10377, ptr %r10379)
  %r10382 = load ptr, ptr @br_error
  %r10383 = icmp ne ptr %r10382, null
  br i1 %r10383, label %error, label %ok10381
ok10381:
  br label %done10359
no10359:
  br label %done10359
done10359:
  %r10385 = load ptr, ptr @b_target
  %r10386 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10387 = call ptr @rt(i32 8, ptr %r10385, ptr %r10386, ptr null, ptr null, ptr null, ptr null)
  %r10388 = call i1 @truth(ptr %r10387)
  br i1 %r10388, label %yes10384, label %no10384
yes10384:
  %r10389 = load ptr, ptr %b_body_text
  %r10390 = load ptr, ptr %b_dest
  %r10391 = load ptr, ptr %b_params
  %r10392 = call ptr @f_link_native(ptr %r10389, ptr %r10390, ptr %r10391)
  %r10394 = load ptr, ptr @br_error
  %r10395 = icmp ne ptr %r10394, null
  br i1 %r10395, label %error, label %ok10393
ok10393:
  br label %done10384
no10384:
  %r10397 = load ptr, ptr @b_target
  %r10398 = call ptr @rt(i32 73, ptr @s2176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10399 = call ptr @rt(i32 8, ptr %r10397, ptr %r10398, ptr null, ptr null, ptr null, ptr null)
  %r10400 = call i1 @truth(ptr %r10399)
  br i1 %r10400, label %yes10396, label %no10396
yes10396:
  %r10401 = load ptr, ptr %b_dest
  %r10402 = load ptr, ptr %b_body_text
  %r10403 = call ptr @f_unity_export(ptr %r10402)
  %r10405 = load ptr, ptr @br_error
  %r10406 = icmp ne ptr %r10405, null
  br i1 %r10406, label %error, label %ok10404
ok10404:
  %r10407 = call ptr @rt(i32 79, ptr %r10401, ptr %r10403, ptr null, ptr null, ptr null, ptr null)
  %r10409 = load ptr, ptr @br_error
  %r10410 = icmp ne ptr %r10409, null
  br i1 %r10410, label %error, label %ok10408
ok10408:
  br label %done10396
no10396:
  %r10411 = load ptr, ptr %b_dest
  %r10412 = load ptr, ptr %b_body_text
  %r10413 = call ptr @f_web_export(ptr %r10412)
  %r10415 = load ptr, ptr @br_error
  %r10416 = icmp ne ptr %r10415, null
  br i1 %r10416, label %error, label %ok10414
ok10414:
  %r10417 = call ptr @rt(i32 79, ptr %r10411, ptr %r10413, ptr null, ptr null, ptr null, ptr null)
  %r10419 = load ptr, ptr @br_error
  %r10420 = icmp ne ptr %r10419, null
  br i1 %r10420, label %error, label %ok10418
ok10418:
  %r10422 = load ptr, ptr @b_mode
  %r10423 = call ptr @rt(i32 73, ptr @s9724, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10424 = call ptr @rt(i32 8, ptr %r10422, ptr %r10423, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10424, ptr %b_short_10425
  %r10426 = call i1 @truth(ptr %r10424)
  br i1 %r10426, label %rhs10425, label %end10425
rhs10425:
  %r10427 = load ptr, ptr @b_target
  %r10428 = call ptr @rt(i32 73, ptr @s4135, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10429 = call ptr @rt(i32 8, ptr %r10427, ptr %r10428, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10429, ptr %b_short_10425
  br label %end10425
end10425:
  %r10430 = load ptr, ptr %b_short_10425
  %r10431 = call i1 @truth(ptr %r10430)
  br i1 %r10431, label %yes10421, label %no10421
yes10421:
  %r10432 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10434 = call ptr @rt(i32 73, ptr @s10433, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10435 = call ptr @rt(i32 70, ptr %r10432, ptr %r10434, ptr null, ptr null, ptr null, ptr null)
  %r10437 = call ptr @rt(i32 73, ptr @s10436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10438 = call ptr @rt(i32 84, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10439 = call ptr @rt(i32 73, ptr @s9317, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10440 = call ptr @rt(i32 70, ptr %r10438, ptr %r10439, ptr null, ptr null, ptr null, ptr null)
  %r10442 = call ptr @rt(i32 73, ptr @s10441, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10444 = call ptr @rt(i32 73, ptr @s10443, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10445 = call ptr @f_choose(ptr %r10440, ptr %r10442, ptr %r10444)
  %r10447 = load ptr, ptr @br_error
  %r10448 = icmp ne ptr %r10447, null
  br i1 %r10448, label %error, label %ok10446
ok10446:
  %r10449 = call ptr @f_choose(ptr %r10435, ptr %r10437, ptr %r10445)
  %r10451 = load ptr, ptr @br_error
  %r10452 = icmp ne ptr %r10451, null
  br i1 %r10452, label %error, label %ok10450
ok10450:
  %r10453 = load ptr, ptr %b_dest
  %r10454 = call ptr @rt(i32 12, ptr %r10453, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10455 = call ptr @f_shell(ptr %r10454)
  %r10457 = load ptr, ptr @br_error
  %r10458 = icmp ne ptr %r10457, null
  br i1 %r10458, label %error, label %ok10456
ok10456:
  %r10459 = call ptr @rt(i32 3, ptr %r10449, ptr %r10455, ptr null, ptr null, ptr null, ptr null)
  %r10460 = call ptr @rt(i32 62, ptr %r10459, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10461 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10462 = call double @br_float(ptr %r10460)
  %r10463 = call double @br_float(ptr %r10461)
  %r10464 = fcmp oeq double %r10462, %r10463
  %r10465 = call ptr @br_bool(i1 %r10464)
  %r10467 = call ptr @rt(i32 73, ptr @s10466, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10468 = call ptr @f_check(ptr %r10465, ptr %r10467)
  %r10470 = load ptr, ptr @br_error
  %r10471 = icmp ne ptr %r10470, null
  br i1 %r10471, label %error, label %ok10469
ok10469:
  br label %done10421
no10421:
  br label %done10421
done10421:
  br label %done10396
done10396:
  %r10472 = load ptr, ptr %b_dest
  %r10473 = call ptr @rt(i32 54, ptr %r10472, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done10384
done10384:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_reset_analysis() {

  %r10474 = load ptr, ptr @b_lines
  %r10475 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10475, ptr @b_lines
  %r10476 = load ptr, ptr @b_loaded
  %r10477 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10477, ptr @b_loaded
  %r10478 = load ptr, ptr @b_functions
  %r10479 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10479, ptr @b_functions
  %r10480 = load ptr, ptr @b_fields
  %r10481 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10481, ptr @b_fields
  %r10482 = load ptr, ptr @b_classes
  %r10483 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10483, ptr @b_classes
  %r10484 = load ptr, ptr @b_enums
  %r10485 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10485, ptr @b_enums
  %r10486 = load ptr, ptr @b_events
  %r10487 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10487, ptr @b_events
  %r10488 = load ptr, ptr @b_globals
  %r10489 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10489, ptr @b_globals
  %r10490 = load ptr, ptr @b_locals
  %r10491 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10491, ptr @b_locals
  %r10492 = load ptr, ptr @b_definitions
  %r10493 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10493, ptr @b_definitions
  %r10494 = load ptr, ptr @b_symbols
  %r10495 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10495, ptr @b_symbols
  %r10496 = load ptr, ptr @b_output
  %r10497 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10497, ptr @b_output
  %r10498 = load ptr, ptr @b_header
  %r10499 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10499, ptr @b_header
  %r10500 = load ptr, ptr @b_prologue
  %r10501 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10501, ptr @b_prologue
  %r10502 = load ptr, ptr @b_constants
  %r10503 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10503, ptr @b_constants
  %r10504 = load ptr, ptr @b_slots
  %r10505 = call ptr @rt(i32 47, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10505, ptr @b_slots
  %r10506 = load ptr, ptr @b_serial
  %r10507 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10507, ptr @b_serial
  %r10508 = load ptr, ptr @b_physics
  %r10509 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10509, ptr @b_physics
  %r10510 = load ptr, ptr @b_graphics
  %r10511 = call ptr @rt(i32 18, ptr @s61, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10511, ptr @b_graphics
  %r10512 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10513 = call ptr @f_go(ptr %r10512)
  %r10515 = load ptr, ptr @br_error
  %r10516 = icmp ne ptr %r10515, null
  br i1 %r10516, label %error, label %ok10514
ok10514:
  ret ptr null
error:
  ret ptr null
}
define ptr @f_analyze(ptr %p0) {
  %b_path = alloca ptr
  %b_issue = alloca ptr
  %b_message = alloca ptr
  store ptr %p0, ptr %b_path
  %r10517 = call ptr @f_reset_analysis()
  %r10519 = load ptr, ptr @br_error
  %r10520 = icmp ne ptr %r10519, null
  br i1 %r10520, label %error, label %ok10518
ok10518:
  %r10521 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10521, ptr %b_issue
  %r10523 = load ptr, ptr %b_path
  %r10524 = call ptr @f_load_file(ptr %r10523)
  %r10526 = load ptr, ptr @br_error
  %r10527 = icmp ne ptr %r10526, null
  br i1 %r10527, label %catch10522, label %ok10525
ok10525:
  %r10528 = call ptr @f_generate()
  %r10530 = load ptr, ptr @br_error
  %r10531 = icmp ne ptr %r10530, null
  br i1 %r10531, label %catch10522, label %ok10529
ok10529:
  br label %resume10522
catch10522:
  %r10532 = load ptr, ptr @br_error
  store ptr %r10532, ptr %b_message
  store ptr null, ptr @br_error
  %r10533 = load ptr, ptr %b_issue
  %r10534 = load ptr, ptr %b_message
  store ptr %r10534, ptr %b_issue
  br label %resume10522
resume10522:
  %r10535 = load ptr, ptr %b_issue
  ret ptr %r10535
after10536:
  ret ptr null
error:
  ret ptr null
}
@s10537 = private unnamed_addr constant [9 x i8] c"{\22line\22:\00"
@s10542 = private unnamed_addr constant [14 x i8] c",\22character\22:\00"
define ptr @f_location(ptr %p0, ptr %p1) {
  %b_row = alloca ptr
  %b_col = alloca ptr
  store ptr %p0, ptr %b_row
  store ptr %p1, ptr %b_col
  %r10538 = call ptr @rt(i32 73, ptr @s10537, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10539 = load ptr, ptr %b_row
  %r10540 = call ptr @rt(i32 71, ptr %r10539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10541 = call ptr @rt(i32 3, ptr %r10538, ptr %r10540, ptr null, ptr null, ptr null, ptr null)
  %r10543 = call ptr @rt(i32 73, ptr @s10542, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10544 = call ptr @rt(i32 3, ptr %r10541, ptr %r10543, ptr null, ptr null, ptr null, ptr null)
  %r10545 = load ptr, ptr %b_col
  %r10546 = call ptr @rt(i32 71, ptr %r10545, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10547 = call ptr @rt(i32 3, ptr %r10544, ptr %r10546, ptr null, ptr null, ptr null, ptr null)
  %r10548 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10549 = call ptr @rt(i32 3, ptr %r10547, ptr %r10548, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r10549
after10550:
  ret ptr null
error:
  ret ptr null
}
@s10551 = private unnamed_addr constant [10 x i8] c"{\22start\22:\00"
@s10560 = private unnamed_addr constant [8 x i8] c",\22end\22:\00"
define ptr @f_span(ptr %p0, ptr %p1) {
  %b_row = alloca ptr
  %b_len = alloca ptr
  store ptr %p0, ptr %b_row
  store ptr %p1, ptr %b_len
  %r10552 = call ptr @rt(i32 73, ptr @s10551, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10553 = load ptr, ptr %b_row
  %r10554 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10555 = call ptr @f_location(ptr %r10553, ptr %r10554)
  %r10557 = load ptr, ptr @br_error
  %r10558 = icmp ne ptr %r10557, null
  br i1 %r10558, label %error, label %ok10556
ok10556:
  %r10559 = call ptr @rt(i32 3, ptr %r10552, ptr %r10555, ptr null, ptr null, ptr null, ptr null)
  %r10561 = call ptr @rt(i32 73, ptr @s10560, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10562 = call ptr @rt(i32 3, ptr %r10559, ptr %r10561, ptr null, ptr null, ptr null, ptr null)
  %r10563 = load ptr, ptr %b_row
  %r10564 = load ptr, ptr %b_len
  %r10565 = call ptr @f_location(ptr %r10563, ptr %r10564)
  %r10567 = load ptr, ptr @br_error
  %r10568 = icmp ne ptr %r10567, null
  br i1 %r10568, label %error, label %ok10566
ok10566:
  %r10569 = call ptr @rt(i32 3, ptr %r10562, ptr %r10565, ptr null, ptr null, ptr null, ptr null)
  %r10570 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10571 = call ptr @rt(i32 3, ptr %r10569, ptr %r10570, ptr null, ptr null, ptr null, ptr null)
  ret ptr %r10571
after10572:
  ret ptr null
error:
  ret ptr null
}
@s10616 = private unnamed_addr constant [10 x i8] c"{\22range\22:\00"
@s10619 = private unnamed_addr constant [4 x i8] c"120\00"
@s10626 = private unnamed_addr constant [40 x i8] c",\22severity\22:1,\22source\22:\22brz\22,\22message\22:\00"
@s10637 = private unnamed_addr constant [77 x i8] c"{\22jsonrpc\22:\222.0\22,\22method\22:\22textDocument/publishDiagnostics\22,\22params\22:{\22uri\22:\00"
@s10645 = private unnamed_addr constant [17 x i8] c",\22diagnostics\22:[\00"
@s10650 = private unnamed_addr constant [4 x i8] c"]}}\00"
define ptr @f_diagnostics(ptr %p0, ptr %p1) {
  %b_uri = alloca ptr
  %b_path = alloca ptr
  %b_issue = alloca ptr
  %b_items = alloca ptr
  %b_row = alloca ptr
  %b_short_10593 = alloca ptr
  store ptr %p0, ptr %b_uri
  store ptr %p1, ptr %b_path
  %r10573 = load ptr, ptr %b_path
  %r10574 = call ptr @f_analyze(ptr %r10573)
  %r10576 = load ptr, ptr @br_error
  %r10577 = icmp ne ptr %r10576, null
  br i1 %r10577, label %error, label %ok10575
ok10575:
  store ptr %r10574, ptr %b_issue
  %r10578 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10578, ptr %b_items
  %r10580 = load ptr, ptr %b_issue
  %r10581 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10582 = call ptr @rt(i32 0, ptr %r10580, ptr %r10581, ptr null, ptr null, ptr null, ptr null)
  %r10583 = call i1 @truth(ptr %r10582)
  br i1 %r10583, label %yes10579, label %no10579
yes10579:
  %r10584 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10584, ptr %b_row
  %r10586 = load ptr, ptr @b_current
  %r10587 = load ptr, ptr @b_lines
  %r10588 = call ptr @rt(i32 44, ptr %r10587, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10589 = call double @br_float(ptr %r10586)
  %r10590 = call double @br_float(ptr %r10588)
  %r10591 = fcmp olt double %r10589, %r10590
  %r10592 = call ptr @br_bool(i1 %r10591)
  store ptr %r10592, ptr %b_short_10593
  %r10594 = call i1 @truth(ptr %r10592)
  br i1 %r10594, label %rhs10593, label %end10593
rhs10593:
  %r10595 = load ptr, ptr @b_lines
  %r10596 = load ptr, ptr @b_current
  %r10597 = call ptr @rt(i32 31, ptr %r10595, ptr %r10596, ptr null, ptr null, ptr null, ptr null)
  %r10598 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10599 = call ptr @rt(i32 31, ptr %r10597, ptr %r10598, ptr null, ptr null, ptr null, ptr null)
  %r10600 = load ptr, ptr %b_path
  %r10601 = call ptr @rt(i32 8, ptr %r10599, ptr %r10600, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10601, ptr %b_short_10593
  br label %end10593
end10593:
  %r10602 = load ptr, ptr %b_short_10593
  %r10603 = call i1 @truth(ptr %r10602)
  br i1 %r10603, label %yes10585, label %no10585
yes10585:
  %r10604 = load ptr, ptr %b_row
  %r10605 = load ptr, ptr @b_lines
  %r10606 = load ptr, ptr @b_current
  %r10607 = call ptr @rt(i32 31, ptr %r10605, ptr %r10606, ptr null, ptr null, ptr null, ptr null)
  %r10608 = call ptr @rt(i32 73, ptr @s175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10609 = call ptr @rt(i32 31, ptr %r10607, ptr %r10608, ptr null, ptr null, ptr null, ptr null)
  %r10610 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10611 = call double @br_float(ptr %r10609)
  %r10612 = call double @br_float(ptr %r10610)
  %r10613 = fsub double %r10611, %r10612
  %r10614 = call ptr @br_num(double %r10613)
  store ptr %r10614, ptr %b_row
  br label %done10585
no10585:
  br label %done10585
done10585:
  %r10615 = load ptr, ptr %b_items
  %r10617 = call ptr @rt(i32 73, ptr @s10616, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10618 = load ptr, ptr %b_row
  %r10620 = call ptr @rt(i32 51, ptr @s10619, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10621 = call ptr @f_span(ptr %r10618, ptr %r10620)
  %r10623 = load ptr, ptr @br_error
  %r10624 = icmp ne ptr %r10623, null
  br i1 %r10624, label %error, label %ok10622
ok10622:
  %r10625 = call ptr @rt(i32 3, ptr %r10617, ptr %r10621, ptr null, ptr null, ptr null, ptr null)
  %r10627 = call ptr @rt(i32 73, ptr @s10626, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10628 = call ptr @rt(i32 3, ptr %r10625, ptr %r10627, ptr null, ptr null, ptr null, ptr null)
  %r10629 = load ptr, ptr %b_issue
  %r10630 = call ptr @f_quoted(ptr %r10629)
  %r10632 = load ptr, ptr @br_error
  %r10633 = icmp ne ptr %r10632, null
  br i1 %r10633, label %error, label %ok10631
ok10631:
  %r10634 = call ptr @rt(i32 3, ptr %r10628, ptr %r10630, ptr null, ptr null, ptr null, ptr null)
  %r10635 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10636 = call ptr @rt(i32 3, ptr %r10634, ptr %r10635, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10636, ptr %b_items
  br label %done10579
no10579:
  br label %done10579
done10579:
  %r10638 = call ptr @rt(i32 73, ptr @s10637, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10639 = load ptr, ptr %b_uri
  %r10640 = call ptr @f_quoted(ptr %r10639)
  %r10642 = load ptr, ptr @br_error
  %r10643 = icmp ne ptr %r10642, null
  br i1 %r10643, label %error, label %ok10641
ok10641:
  %r10644 = call ptr @rt(i32 3, ptr %r10638, ptr %r10640, ptr null, ptr null, ptr null, ptr null)
  %r10646 = call ptr @rt(i32 73, ptr @s10645, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10647 = call ptr @rt(i32 3, ptr %r10644, ptr %r10646, ptr null, ptr null, ptr null, ptr null)
  %r10648 = load ptr, ptr %b_items
  %r10649 = call ptr @rt(i32 3, ptr %r10647, ptr %r10648, ptr null, ptr null, ptr null, ptr null)
  %r10651 = call ptr @rt(i32 73, ptr @s10650, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10652 = call ptr @rt(i32 3, ptr %r10649, ptr %r10651, ptr null, ptr null, ptr null, ptr null)
  %r10653 = call ptr @rt(i32 63, ptr %r10652, ptr null, ptr null, ptr null, ptr null, ptr null)
  ret ptr null
error:
  ret ptr null
}
define ptr @f_word_char(ptr %p0) {
  %b_ch = alloca ptr
  %b_short_10656 = alloca ptr
  %b_short_10661 = alloca ptr
  store ptr %p0, ptr %b_ch
  %r10654 = load ptr, ptr %b_ch
  %r10655 = call ptr @rt(i32 37, ptr %r10654, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10655, ptr %b_short_10656
  %r10657 = call i1 @truth(ptr %r10655)
  br i1 %r10657, label %end10656, label %rhs10656
rhs10656:
  %r10658 = load ptr, ptr %b_ch
  %r10659 = call ptr @rt(i32 38, ptr %r10658, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10659, ptr %b_short_10656
  br label %end10656
end10656:
  %r10660 = load ptr, ptr %b_short_10656
  store ptr %r10660, ptr %b_short_10661
  %r10662 = call i1 @truth(ptr %r10660)
  br i1 %r10662, label %end10661, label %rhs10661
rhs10661:
  %r10663 = load ptr, ptr %b_ch
  %r10664 = call ptr @rt(i32 73, ptr @s346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10665 = call ptr @rt(i32 8, ptr %r10663, ptr %r10664, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10665, ptr %b_short_10661
  br label %end10661
end10661:
  %r10666 = load ptr, ptr %b_short_10661
  ret ptr %r10666
after10667:
  ret ptr null
error:
  ret ptr null
}
@s10675 = private unnamed_addr constant [71 x i8] c"length split trim contains starts_with ends_with replace slice char_at\00"
@s10728 = private unnamed_addr constant [2 x i8] c"x\00"
@s10731 = private unnamed_addr constant [2 x i8] c"y\00"
@s10740 = private unnamed_addr constant [2 x i8] c"z\00"
define ptr @f_members(ptr %p0) {
  %b_ty = alloca ptr
  %b_options = alloca ptr
  %b_short_10713 = alloca ptr
  %index10752 = alloca i64
  %b_key = alloca ptr
  store ptr %p0, ptr %b_ty
  %r10668 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10668, ptr %b_options
  %r10670 = load ptr, ptr %b_ty
  %r10671 = call ptr @rt(i32 73, ptr @s1145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10672 = call ptr @rt(i32 8, ptr %r10670, ptr %r10671, ptr null, ptr null, ptr null, ptr null)
  %r10673 = call i1 @truth(ptr %r10672)
  br i1 %r10673, label %yes10669, label %no10669
yes10669:
  %r10674 = load ptr, ptr %b_options
  %r10676 = call ptr @rt(i32 73, ptr @s10675, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10677 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10678 = call ptr @rt(i32 69, ptr %r10676, ptr %r10677, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10678, ptr %b_options
  br label %done10669
no10669:
  br label %done10669
done10669:
  %r10680 = load ptr, ptr %b_ty
  %r10681 = call ptr @rt(i32 73, ptr @s2615, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10682 = call ptr @rt(i32 70, ptr %r10680, ptr %r10681, ptr null, ptr null, ptr null, ptr null)
  %r10683 = call i1 @truth(ptr %r10682)
  br i1 %r10683, label %yes10679, label %no10679
yes10679:
  %r10684 = load ptr, ptr %b_options
  %r10685 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10686 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10687 = call ptr @rt(i32 55, ptr %r10685, ptr %r10686, ptr %r10686, ptr null, ptr null, ptr null)
  %r10688 = call ptr @rt(i32 73, ptr @s3618, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10689 = call ptr @rt(i32 55, ptr %r10685, ptr %r10688, ptr %r10688, ptr null, ptr null, ptr null)
  %r10690 = call ptr @rt(i32 73, ptr @s2499, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10691 = call ptr @rt(i32 55, ptr %r10685, ptr %r10690, ptr %r10690, ptr null, ptr null, ptr null)
  %r10692 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10693 = call ptr @rt(i32 55, ptr %r10685, ptr %r10692, ptr %r10692, ptr null, ptr null, ptr null)
  store ptr %r10685, ptr %b_options
  br label %done10679
no10679:
  br label %done10679
done10679:
  %r10695 = load ptr, ptr %b_ty
  %r10696 = call ptr @rt(i32 73, ptr @s1206, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10697 = call ptr @rt(i32 70, ptr %r10695, ptr %r10696, ptr null, ptr null, ptr null, ptr null)
  %r10698 = call i1 @truth(ptr %r10697)
  br i1 %r10698, label %yes10694, label %no10694
yes10694:
  %r10699 = load ptr, ptr %b_options
  %r10700 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10701 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10702 = call ptr @rt(i32 55, ptr %r10700, ptr %r10701, ptr %r10701, ptr null, ptr null, ptr null)
  %r10703 = call ptr @rt(i32 73, ptr @s3945, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10704 = call ptr @rt(i32 55, ptr %r10700, ptr %r10703, ptr %r10703, ptr null, ptr null, ptr null)
  %r10705 = call ptr @rt(i32 73, ptr @s3916, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10706 = call ptr @rt(i32 55, ptr %r10700, ptr %r10705, ptr %r10705, ptr null, ptr null, ptr null)
  %r10707 = call ptr @rt(i32 73, ptr @s3884, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10708 = call ptr @rt(i32 55, ptr %r10700, ptr %r10707, ptr %r10707, ptr null, ptr null, ptr null)
  store ptr %r10700, ptr %b_options
  br label %done10694
no10694:
  br label %done10694
done10694:
  %r10710 = load ptr, ptr %b_ty
  %r10711 = call ptr @rt(i32 73, ptr @s2594, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10712 = call ptr @rt(i32 8, ptr %r10710, ptr %r10711, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10712, ptr %b_short_10713
  %r10714 = call i1 @truth(ptr %r10712)
  br i1 %r10714, label %end10713, label %rhs10713
rhs10713:
  %r10715 = load ptr, ptr %b_ty
  %r10716 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10717 = call ptr @rt(i32 8, ptr %r10715, ptr %r10716, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10717, ptr %b_short_10713
  br label %end10713
end10713:
  %r10718 = load ptr, ptr %b_short_10713
  %r10719 = call i1 @truth(ptr %r10718)
  br i1 %r10719, label %yes10709, label %no10709
yes10709:
  %r10720 = load ptr, ptr %b_options
  %r10721 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10722 = call ptr @rt(i32 73, ptr @s3972, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10723 = call ptr @rt(i32 55, ptr %r10721, ptr %r10722, ptr %r10722, ptr null, ptr null, ptr null)
  %r10724 = call ptr @rt(i32 73, ptr @s3980, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10725 = call ptr @rt(i32 55, ptr %r10721, ptr %r10724, ptr %r10724, ptr null, ptr null, ptr null)
  %r10726 = call ptr @rt(i32 73, ptr @s3988, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10727 = call ptr @rt(i32 55, ptr %r10721, ptr %r10726, ptr %r10726, ptr null, ptr null, ptr null)
  %r10729 = call ptr @rt(i32 73, ptr @s10728, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10730 = call ptr @rt(i32 55, ptr %r10721, ptr %r10729, ptr %r10729, ptr null, ptr null, ptr null)
  %r10732 = call ptr @rt(i32 73, ptr @s10731, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10733 = call ptr @rt(i32 55, ptr %r10721, ptr %r10732, ptr %r10732, ptr null, ptr null, ptr null)
  store ptr %r10721, ptr %b_options
  %r10735 = load ptr, ptr %b_ty
  %r10736 = call ptr @rt(i32 73, ptr @s2600, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10737 = call ptr @rt(i32 8, ptr %r10735, ptr %r10736, ptr null, ptr null, ptr null, ptr null)
  %r10738 = call i1 @truth(ptr %r10737)
  br i1 %r10738, label %yes10734, label %no10734
yes10734:
  %r10739 = load ptr, ptr %b_options
  %r10741 = call ptr @rt(i32 73, ptr @s10740, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10742 = call ptr @rt(i32 55, ptr %r10739, ptr %r10741, ptr null, ptr null, ptr null, ptr null)
  br label %done10734
no10734:
  br label %done10734
done10734:
  br label %done10709
no10709:
  br label %done10709
done10709:
  %r10744 = load ptr, ptr @b_enums
  %r10745 = load ptr, ptr %b_ty
  %r10746 = call ptr @rt(i32 35, ptr %r10744, ptr %r10745, ptr null, ptr null, ptr null, ptr null)
  %r10747 = call i1 @truth(ptr %r10746)
  br i1 %r10747, label %yes10743, label %no10743
yes10743:
  %r10748 = load ptr, ptr %b_options
  %r10749 = load ptr, ptr @b_enums
  %r10750 = load ptr, ptr %b_ty
  %r10751 = call ptr @rt(i32 31, ptr %r10749, ptr %r10750, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10751, ptr %b_options
  br label %done10743
no10743:
  br label %done10743
done10743:
  %r10753 = load ptr, ptr @b_definitions
  %r10754 = call ptr @rt(i32 42, ptr %r10753, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10755 = call ptr @rt(i32 68, ptr %r10754, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10756 = call i64 @br_size(ptr %r10755)
  %r10757 = call ptr @br_items(ptr %r10755)
  store i64 0, ptr %index10752
  br label %test10752
test10752:
  %r10758 = load i64, ptr %index10752
  %r10759 = icmp ult i64 %r10758, %r10756
  br i1 %r10759, label %loop10752, label %exit10752
loop10752:
  %r10760 = getelementptr inbounds ptr, ptr %r10757, i64 %r10758
  %r10761 = load ptr, ptr %r10760
  store ptr %r10761, ptr %b_key
  %r10763 = load ptr, ptr %b_key
  %r10764 = load ptr, ptr %b_ty
  %r10765 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10766 = call ptr @rt(i32 3, ptr %r10764, ptr %r10765, ptr null, ptr null, ptr null, ptr null)
  %r10767 = call ptr @rt(i32 70, ptr %r10763, ptr %r10766, ptr null, ptr null, ptr null, ptr null)
  %r10768 = call i1 @truth(ptr %r10767)
  br i1 %r10768, label %yes10762, label %no10762
yes10762:
  %r10769 = load ptr, ptr %b_options
  %r10770 = load ptr, ptr %b_key
  %r10771 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10772 = call ptr @rt(i32 69, ptr %r10770, ptr %r10771, ptr null, ptr null, ptr null, ptr null)
  %r10773 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10774 = call ptr @rt(i32 31, ptr %r10772, ptr %r10773, ptr null, ptr null, ptr null, ptr null)
  %r10775 = call ptr @rt(i32 55, ptr %r10769, ptr %r10774, ptr null, ptr null, ptr null, ptr null)
  br label %done10762
no10762:
  br label %done10762
done10762:
  %r10776 = load i64, ptr %index10752
  %r10777 = add nuw i64 %r10776, 1
  store i64 %r10777, ptr %index10752
  br label %test10752
exit10752:
  %r10778 = load ptr, ptr %b_options
  ret ptr %r10778
after10779:
  ret ptr null
error:
  ret ptr null
}
@s10797 = private unnamed_addr constant [17 x i8] c"invalid position\00"
@s10958 = private unnamed_addr constant [7 x i8] c"class \00"
@s10981 = private unnamed_addr constant [11 x i8] c"completion\00"
@s10998 = private unnamed_addr constant [230 x i8] c"on start update draw collide let fn function class init if else for in while repeat loop times return print add to set trigger enum match case try catch throw import none number string text bool void vec2 vec3 list map true false\00"
@s11064 = private unnamed_addr constant [10 x i8] c"{\22label\22:\00"
@s11098 = private unnamed_addr constant [6 x i8] c"hover\00"
@s11110 = private unnamed_addr constant [4 x i8] c" : \00"
@s11124 = private unnamed_addr constant [5 x i8] c" -> \00"
@s11147 = private unnamed_addr constant [41 x i8] c"{\22contents\22:{\22kind\22:\22plaintext\22,\22value\22:\00"
@s11155 = private unnamed_addr constant [3 x i8] c"}}\00"
@s11160 = private unnamed_addr constant [11 x i8] c"definition\00"
@s11176 = private unnamed_addr constant [8 x i8] c"{\22uri\22:\00"
@s11178 = private unnamed_addr constant [8 x i8] c"file://\00"
@s11184 = private unnamed_addr constant [4 x i8] c"%20\00"
@s11193 = private unnamed_addr constant [10 x i8] c",\22range\22:\00"
define ptr @f_query(ptr %p0, ptr %p1, ptr %p2, ptr %p3) {
  %b_path = alloca ptr
  %b_method = alloca ptr
  %b_row = alloca ptr
  %b_col = alloca ptr
  %b_ignored = alloca ptr
  %b_content = alloca ptr
  %b_line = alloca ptr
  %b_start = alloca ptr
  %b_short_10814 = alloca ptr
  %b_last = alloca ptr
  %b_key = alloca ptr
  %b_receiver = alloca ptr
  %b_short_10867 = alloca ptr
  %b_begin = alloca ptr
  %b_short_10894 = alloca ptr
  %index10947 = alloca i64
  %b_raw = alloca ptr
  %b_result = alloca ptr
  %b_options = alloca ptr
  %index11002 = alloca i64
  %b_item = alloca ptr
  %index11017 = alloca i64
  %b_builtin = alloca ptr
  %index11032 = alloca i64
  %b_name = alloca ptr
  %b_items = alloca ptr
  %index11054 = alloca i64
  %b_option = alloca ptr
  %b_detail = alloca ptr
  %b_short_11163 = alloca ptr
  %b_source = alloca ptr
  store ptr %p0, ptr %b_path
  store ptr %p1, ptr %b_method
  store ptr %p2, ptr %b_row
  store ptr %p3, ptr %b_col
  %r10780 = load ptr, ptr %b_path
  %r10781 = call ptr @f_analyze(ptr %r10780)
  %r10783 = load ptr, ptr @br_error
  %r10784 = icmp ne ptr %r10783, null
  br i1 %r10784, label %error, label %ok10782
ok10782:
  store ptr %r10781, ptr %b_ignored
  %r10785 = load ptr, ptr @b_buffers
  %r10786 = load ptr, ptr %b_path
  %r10787 = call ptr @rt(i32 31, ptr %r10785, ptr %r10786, ptr null, ptr null, ptr null, ptr null)
  %r10788 = call ptr @rt(i32 73, ptr @s426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10789 = call ptr @rt(i32 69, ptr %r10787, ptr %r10788, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10789, ptr %b_content
  %r10790 = load ptr, ptr %b_row
  %r10791 = load ptr, ptr %b_content
  %r10792 = call ptr @rt(i32 44, ptr %r10791, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10793 = call double @br_float(ptr %r10790)
  %r10794 = call double @br_float(ptr %r10792)
  %r10795 = fcmp olt double %r10793, %r10794
  %r10796 = call ptr @br_bool(i1 %r10795)
  %r10798 = call ptr @rt(i32 73, ptr @s10797, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10799 = call ptr @f_check(ptr %r10796, ptr %r10798)
  %r10801 = load ptr, ptr @br_error
  %r10802 = icmp ne ptr %r10801, null
  br i1 %r10802, label %error, label %ok10800
ok10800:
  %r10803 = load ptr, ptr %b_content
  %r10804 = load ptr, ptr %b_row
  %r10805 = call ptr @rt(i32 31, ptr %r10803, ptr %r10804, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10805, ptr %b_line
  %r10806 = load ptr, ptr %b_col
  store ptr %r10806, ptr %b_start
  br label %test10807
test10807:
  %r10808 = load ptr, ptr %b_start
  %r10809 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10810 = call double @br_float(ptr %r10808)
  %r10811 = call double @br_float(ptr %r10809)
  %r10812 = fcmp ogt double %r10810, %r10811
  %r10813 = call ptr @br_bool(i1 %r10812)
  store ptr %r10813, ptr %b_short_10814
  %r10815 = call i1 @truth(ptr %r10813)
  br i1 %r10815, label %rhs10814, label %end10814
rhs10814:
  %r10816 = load ptr, ptr %b_line
  %r10817 = load ptr, ptr %b_start
  %r10818 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10819 = call double @br_float(ptr %r10817)
  %r10820 = call double @br_float(ptr %r10818)
  %r10821 = fsub double %r10819, %r10820
  %r10822 = call ptr @br_num(double %r10821)
  %r10823 = call ptr @rt(i32 21, ptr %r10816, ptr %r10822, ptr null, ptr null, ptr null, ptr null)
  %r10824 = call ptr @f_word_char(ptr %r10823)
  %r10826 = load ptr, ptr @br_error
  %r10827 = icmp ne ptr %r10826, null
  br i1 %r10827, label %error, label %ok10825
ok10825:
  store ptr %r10824, ptr %b_short_10814
  br label %end10814
end10814:
  %r10828 = load ptr, ptr %b_short_10814
  %r10829 = call i1 @truth(ptr %r10828)
  br i1 %r10829, label %loop10807, label %exit10807
loop10807:
  %r10830 = load ptr, ptr %b_start
  %r10831 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10832 = call double @br_float(ptr %r10830)
  %r10833 = call double @br_float(ptr %r10831)
  %r10834 = fsub double %r10832, %r10833
  %r10835 = call ptr @br_num(double %r10834)
  store ptr %r10835, ptr %b_start
  br label %test10807
exit10807:
  %r10836 = load ptr, ptr %b_col
  store ptr %r10836, ptr %b_last
  br label %test10837
test10837:
  %r10838 = load ptr, ptr %b_line
  %r10839 = load ptr, ptr %b_last
  %r10840 = call ptr @rt(i32 21, ptr %r10838, ptr %r10839, ptr null, ptr null, ptr null, ptr null)
  %r10841 = call ptr @f_word_char(ptr %r10840)
  %r10843 = load ptr, ptr @br_error
  %r10844 = icmp ne ptr %r10843, null
  br i1 %r10844, label %error, label %ok10842
ok10842:
  %r10845 = call i1 @truth(ptr %r10841)
  br i1 %r10845, label %loop10837, label %exit10837
loop10837:
  %r10846 = load ptr, ptr %b_last
  %r10847 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10848 = call double @br_float(ptr %r10846)
  %r10849 = call double @br_float(ptr %r10847)
  %r10850 = fadd double %r10848, %r10849
  %r10851 = call ptr @br_num(double %r10850)
  store ptr %r10851, ptr %b_last
  br label %test10837
exit10837:
  %r10852 = load ptr, ptr %b_line
  %r10853 = load ptr, ptr %b_start
  %r10854 = load ptr, ptr %b_last
  %r10855 = call ptr @rt(i32 67, ptr %r10852, ptr %r10853, ptr %r10854, ptr null, ptr null, ptr null)
  %r10857 = load ptr, ptr @br_error
  %r10858 = icmp ne ptr %r10857, null
  br i1 %r10858, label %error, label %ok10856
ok10856:
  store ptr %r10855, ptr %b_key
  %r10859 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10859, ptr %b_receiver
  %r10861 = load ptr, ptr %b_start
  %r10862 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10863 = call double @br_float(ptr %r10861)
  %r10864 = call double @br_float(ptr %r10862)
  %r10865 = fcmp ogt double %r10863, %r10864
  %r10866 = call ptr @br_bool(i1 %r10865)
  store ptr %r10866, ptr %b_short_10867
  %r10868 = call i1 @truth(ptr %r10866)
  br i1 %r10868, label %rhs10867, label %end10867
rhs10867:
  %r10869 = load ptr, ptr %b_line
  %r10870 = load ptr, ptr %b_start
  %r10871 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10872 = call double @br_float(ptr %r10870)
  %r10873 = call double @br_float(ptr %r10871)
  %r10874 = fsub double %r10872, %r10873
  %r10875 = call ptr @br_num(double %r10874)
  %r10876 = call ptr @rt(i32 21, ptr %r10869, ptr %r10875, ptr null, ptr null, ptr null, ptr null)
  %r10877 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10878 = call ptr @rt(i32 8, ptr %r10876, ptr %r10877, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10878, ptr %b_short_10867
  br label %end10867
end10867:
  %r10879 = load ptr, ptr %b_short_10867
  %r10880 = call i1 @truth(ptr %r10879)
  br i1 %r10880, label %yes10860, label %no10860
yes10860:
  %r10881 = load ptr, ptr %b_start
  %r10882 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10883 = call double @br_float(ptr %r10881)
  %r10884 = call double @br_float(ptr %r10882)
  %r10885 = fsub double %r10883, %r10884
  %r10886 = call ptr @br_num(double %r10885)
  store ptr %r10886, ptr %b_begin
  br label %test10887
test10887:
  %r10888 = load ptr, ptr %b_begin
  %r10889 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10890 = call double @br_float(ptr %r10888)
  %r10891 = call double @br_float(ptr %r10889)
  %r10892 = fcmp ogt double %r10890, %r10891
  %r10893 = call ptr @br_bool(i1 %r10892)
  store ptr %r10893, ptr %b_short_10894
  %r10895 = call i1 @truth(ptr %r10893)
  br i1 %r10895, label %rhs10894, label %end10894
rhs10894:
  %r10896 = load ptr, ptr %b_line
  %r10897 = load ptr, ptr %b_begin
  %r10898 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10899 = call double @br_float(ptr %r10897)
  %r10900 = call double @br_float(ptr %r10898)
  %r10901 = fsub double %r10899, %r10900
  %r10902 = call ptr @br_num(double %r10901)
  %r10903 = call ptr @rt(i32 21, ptr %r10896, ptr %r10902, ptr null, ptr null, ptr null, ptr null)
  %r10904 = call ptr @f_word_char(ptr %r10903)
  %r10906 = load ptr, ptr @br_error
  %r10907 = icmp ne ptr %r10906, null
  br i1 %r10907, label %error, label %ok10905
ok10905:
  store ptr %r10904, ptr %b_short_10894
  br label %end10894
end10894:
  %r10908 = load ptr, ptr %b_short_10894
  %r10909 = call i1 @truth(ptr %r10908)
  br i1 %r10909, label %loop10887, label %exit10887
loop10887:
  %r10910 = load ptr, ptr %b_begin
  %r10911 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10912 = call double @br_float(ptr %r10910)
  %r10913 = call double @br_float(ptr %r10911)
  %r10914 = fsub double %r10912, %r10913
  %r10915 = call ptr @br_num(double %r10914)
  store ptr %r10915, ptr %b_begin
  br label %test10887
exit10887:
  %r10916 = load ptr, ptr %b_receiver
  %r10917 = load ptr, ptr %b_line
  %r10918 = load ptr, ptr %b_begin
  %r10919 = load ptr, ptr %b_start
  %r10920 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10921 = call double @br_float(ptr %r10919)
  %r10922 = call double @br_float(ptr %r10920)
  %r10923 = fsub double %r10921, %r10922
  %r10924 = call ptr @br_num(double %r10923)
  %r10925 = call ptr @rt(i32 67, ptr %r10917, ptr %r10918, ptr %r10924, ptr null, ptr null, ptr null)
  %r10927 = load ptr, ptr @br_error
  %r10928 = icmp ne ptr %r10927, null
  br i1 %r10928, label %error, label %ok10926
ok10926:
  store ptr %r10925, ptr %b_receiver
  %r10930 = load ptr, ptr @b_symbols
  %r10931 = load ptr, ptr %b_receiver
  %r10932 = call ptr @rt(i32 35, ptr %r10930, ptr %r10931, ptr null, ptr null, ptr null, ptr null)
  %r10933 = call i1 @truth(ptr %r10932)
  br i1 %r10933, label %yes10929, label %no10929
yes10929:
  %r10934 = load ptr, ptr %b_receiver
  %r10935 = load ptr, ptr @b_symbols
  %r10936 = load ptr, ptr %b_receiver
  %r10937 = call ptr @rt(i32 31, ptr %r10935, ptr %r10936, ptr null, ptr null, ptr null, ptr null)
  %r10938 = call ptr @f_optional(ptr %r10937)
  %r10940 = load ptr, ptr @br_error
  %r10941 = icmp ne ptr %r10940, null
  br i1 %r10941, label %error, label %ok10939
ok10939:
  store ptr %r10938, ptr %b_receiver
  br label %done10929
no10929:
  br label %done10929
done10929:
  %r10943 = load ptr, ptr %b_receiver
  %r10944 = call ptr @rt(i32 73, ptr @s5377, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10945 = call ptr @rt(i32 8, ptr %r10943, ptr %r10944, ptr null, ptr null, ptr null, ptr null)
  %r10946 = call i1 @truth(ptr %r10945)
  br i1 %r10946, label %yes10942, label %no10942
yes10942:
  %r10948 = load ptr, ptr %b_content
  %r10949 = call ptr @rt(i32 68, ptr %r10948, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10950 = call i64 @br_size(ptr %r10949)
  %r10951 = call ptr @br_items(ptr %r10949)
  store i64 0, ptr %index10947
  br label %test10947
test10947:
  %r10952 = load i64, ptr %index10947
  %r10953 = icmp ult i64 %r10952, %r10950
  br i1 %r10953, label %loop10947, label %exit10947
loop10947:
  %r10954 = getelementptr inbounds ptr, ptr %r10951, i64 %r10952
  %r10955 = load ptr, ptr %r10954
  store ptr %r10955, ptr %b_raw
  %r10957 = load ptr, ptr %b_raw
  %r10959 = call ptr @rt(i32 73, ptr @s10958, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10960 = call ptr @rt(i32 70, ptr %r10957, ptr %r10959, ptr null, ptr null, ptr null, ptr null)
  %r10961 = call i1 @truth(ptr %r10960)
  br i1 %r10961, label %yes10956, label %no10956
yes10956:
  %r10962 = load ptr, ptr %b_receiver
  %r10963 = load ptr, ptr %b_raw
  %r10964 = call ptr @rt(i32 51, ptr @s2086, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10965 = load ptr, ptr %b_raw
  %r10966 = call ptr @rt(i32 44, ptr %r10965, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10967 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10968 = call double @br_float(ptr %r10966)
  %r10969 = call double @br_float(ptr %r10967)
  %r10970 = fsub double %r10968, %r10969
  %r10971 = call ptr @br_num(double %r10970)
  %r10972 = call ptr @rt(i32 67, ptr %r10963, ptr %r10964, ptr %r10971, ptr null, ptr null, ptr null)
  %r10974 = load ptr, ptr @br_error
  %r10975 = icmp ne ptr %r10974, null
  br i1 %r10975, label %error, label %ok10973
ok10973:
  store ptr %r10972, ptr %b_receiver
  br label %done10956
no10956:
  br label %done10956
done10956:
  %r10976 = load i64, ptr %index10947
  %r10977 = add nuw i64 %r10976, 1
  store i64 %r10977, ptr %index10947
  br label %test10947
exit10947:
  br label %done10942
no10942:
  br label %done10942
done10942:
  br label %done10860
no10860:
  br label %done10860
done10860:
  %r10978 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10978, ptr %b_result
  %r10980 = load ptr, ptr %b_method
  %r10982 = call ptr @rt(i32 73, ptr @s10981, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10983 = call ptr @rt(i32 26, ptr %r10980, ptr %r10982, ptr null, ptr null, ptr null, ptr null)
  %r10984 = call i1 @truth(ptr %r10983)
  br i1 %r10984, label %yes10979, label %no10979
yes10979:
  %r10985 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r10985, ptr %b_options
  %r10987 = load ptr, ptr %b_receiver
  %r10988 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r10989 = call ptr @rt(i32 0, ptr %r10987, ptr %r10988, ptr null, ptr null, ptr null, ptr null)
  %r10990 = call i1 @truth(ptr %r10989)
  br i1 %r10990, label %yes10986, label %no10986
yes10986:
  %r10991 = load ptr, ptr %b_options
  %r10992 = load ptr, ptr %b_receiver
  %r10993 = call ptr @f_members(ptr %r10992)
  %r10995 = load ptr, ptr @br_error
  %r10996 = icmp ne ptr %r10995, null
  br i1 %r10996, label %error, label %ok10994
ok10994:
  store ptr %r10993, ptr %b_options
  br label %done10986
no10986:
  %r10997 = load ptr, ptr %b_options
  %r10999 = call ptr @rt(i32 73, ptr @s10998, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11000 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11001 = call ptr @rt(i32 69, ptr %r10999, ptr %r11000, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11001, ptr %b_options
  %r11003 = load ptr, ptr @b_symbols
  %r11004 = call ptr @rt(i32 42, ptr %r11003, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11005 = call ptr @rt(i32 68, ptr %r11004, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11006 = call i64 @br_size(ptr %r11005)
  %r11007 = call ptr @br_items(ptr %r11005)
  store i64 0, ptr %index11002
  br label %test11002
test11002:
  %r11008 = load i64, ptr %index11002
  %r11009 = icmp ult i64 %r11008, %r11006
  br i1 %r11009, label %loop11002, label %exit11002
loop11002:
  %r11010 = getelementptr inbounds ptr, ptr %r11007, i64 %r11008
  %r11011 = load ptr, ptr %r11010
  store ptr %r11011, ptr %b_item
  %r11012 = load ptr, ptr %b_options
  %r11013 = load ptr, ptr %b_item
  %r11014 = call ptr @rt(i32 55, ptr %r11012, ptr %r11013, ptr null, ptr null, ptr null, ptr null)
  %r11015 = load i64, ptr %index11002
  %r11016 = add nuw i64 %r11015, 1
  store i64 %r11016, ptr %index11002
  br label %test11002
exit11002:
  %r11018 = load ptr, ptr @b_builtins
  %r11019 = call ptr @rt(i32 42, ptr %r11018, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11020 = call ptr @rt(i32 68, ptr %r11019, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11021 = call i64 @br_size(ptr %r11020)
  %r11022 = call ptr @br_items(ptr %r11020)
  store i64 0, ptr %index11017
  br label %test11017
test11017:
  %r11023 = load i64, ptr %index11017
  %r11024 = icmp ult i64 %r11023, %r11021
  br i1 %r11024, label %loop11017, label %exit11017
loop11017:
  %r11025 = getelementptr inbounds ptr, ptr %r11022, i64 %r11023
  %r11026 = load ptr, ptr %r11025
  store ptr %r11026, ptr %b_builtin
  %r11027 = load ptr, ptr %b_options
  %r11028 = load ptr, ptr %b_builtin
  %r11029 = call ptr @rt(i32 55, ptr %r11027, ptr %r11028, ptr null, ptr null, ptr null, ptr null)
  %r11030 = load i64, ptr %index11017
  %r11031 = add nuw i64 %r11030, 1
  store i64 %r11031, ptr %index11017
  br label %test11017
exit11017:
  %r11033 = load ptr, ptr @b_definitions
  %r11034 = call ptr @rt(i32 42, ptr %r11033, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11035 = call ptr @rt(i32 68, ptr %r11034, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11036 = call i64 @br_size(ptr %r11035)
  %r11037 = call ptr @br_items(ptr %r11035)
  store i64 0, ptr %index11032
  br label %test11032
test11032:
  %r11038 = load i64, ptr %index11032
  %r11039 = icmp ult i64 %r11038, %r11036
  br i1 %r11039, label %loop11032, label %exit11032
loop11032:
  %r11040 = getelementptr inbounds ptr, ptr %r11037, i64 %r11038
  %r11041 = load ptr, ptr %r11040
  store ptr %r11041, ptr %b_name
  %r11043 = load ptr, ptr %b_name
  %r11044 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11045 = call ptr @rt(i32 23, ptr %r11043, ptr %r11044, ptr null, ptr null, ptr null, ptr null)
  %r11046 = call ptr @rt(i32 50, ptr %r11045, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11047 = call i1 @truth(ptr %r11046)
  br i1 %r11047, label %yes11042, label %no11042
yes11042:
  %r11048 = load ptr, ptr %b_options
  %r11049 = load ptr, ptr %b_name
  %r11050 = call ptr @rt(i32 55, ptr %r11048, ptr %r11049, ptr null, ptr null, ptr null, ptr null)
  br label %done11042
no11042:
  br label %done11042
done11042:
  %r11051 = load i64, ptr %index11032
  %r11052 = add nuw i64 %r11051, 1
  store i64 %r11052, ptr %index11032
  br label %test11032
exit11032:
  br label %done10986
done10986:
  %r11053 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11053, ptr %b_items
  %r11055 = load ptr, ptr %b_options
  %r11056 = call ptr @rt(i32 68, ptr %r11055, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11057 = call i64 @br_size(ptr %r11056)
  %r11058 = call ptr @br_items(ptr %r11056)
  store i64 0, ptr %index11054
  br label %test11054
test11054:
  %r11059 = load i64, ptr %index11054
  %r11060 = icmp ult i64 %r11059, %r11057
  br i1 %r11060, label %loop11054, label %exit11054
loop11054:
  %r11061 = getelementptr inbounds ptr, ptr %r11058, i64 %r11059
  %r11062 = load ptr, ptr %r11061
  store ptr %r11062, ptr %b_option
  %r11063 = load ptr, ptr %b_items
  %r11065 = call ptr @rt(i32 73, ptr @s11064, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11066 = load ptr, ptr %b_option
  %r11067 = call ptr @f_quoted(ptr %r11066)
  %r11069 = load ptr, ptr @br_error
  %r11070 = icmp ne ptr %r11069, null
  br i1 %r11070, label %error, label %ok11068
ok11068:
  %r11071 = call ptr @rt(i32 3, ptr %r11065, ptr %r11067, ptr null, ptr null, ptr null, ptr null)
  %r11072 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11073 = call ptr @rt(i32 3, ptr %r11071, ptr %r11072, ptr null, ptr null, ptr null, ptr null)
  %r11074 = call ptr @rt(i32 55, ptr %r11063, ptr %r11073, ptr null, ptr null, ptr null, ptr null)
  %r11075 = load i64, ptr %index11054
  %r11076 = add nuw i64 %r11075, 1
  store i64 %r11076, ptr %index11054
  br label %test11054
exit11054:
  %r11077 = load ptr, ptr %b_result
  %r11078 = call ptr @rt(i32 73, ptr @s3656, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11079 = load ptr, ptr %b_items
  %r11080 = call ptr @rt(i32 73, ptr @s1159, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11081 = call ptr @rt(i32 40, ptr %r11079, ptr %r11080, ptr null, ptr null, ptr null, ptr null)
  %r11082 = call ptr @rt(i32 3, ptr %r11078, ptr %r11081, ptr null, ptr null, ptr null, ptr null)
  %r11083 = call ptr @rt(i32 73, ptr @s3504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11084 = call ptr @rt(i32 3, ptr %r11082, ptr %r11083, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11084, ptr %b_result
  br label %done10979
no10979:
  %r11086 = load ptr, ptr %b_receiver
  %r11087 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11088 = call ptr @rt(i32 0, ptr %r11086, ptr %r11087, ptr null, ptr null, ptr null, ptr null)
  %r11089 = call i1 @truth(ptr %r11088)
  br i1 %r11089, label %yes11085, label %no11085
yes11085:
  %r11090 = load ptr, ptr %b_key
  %r11091 = load ptr, ptr %b_receiver
  %r11092 = call ptr @rt(i32 73, ptr @s706, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11093 = call ptr @rt(i32 3, ptr %r11091, ptr %r11092, ptr null, ptr null, ptr null, ptr null)
  %r11094 = load ptr, ptr %b_key
  %r11095 = call ptr @rt(i32 3, ptr %r11093, ptr %r11094, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11095, ptr %b_key
  br label %done11085
no11085:
  br label %done11085
done11085:
  %r11097 = load ptr, ptr %b_method
  %r11099 = call ptr @rt(i32 73, ptr @s11098, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11100 = call ptr @rt(i32 26, ptr %r11097, ptr %r11099, ptr null, ptr null, ptr null, ptr null)
  %r11101 = call i1 @truth(ptr %r11100)
  br i1 %r11101, label %yes11096, label %no11096
yes11096:
  %r11102 = load ptr, ptr %b_key
  store ptr %r11102, ptr %b_detail
  %r11104 = load ptr, ptr @b_symbols
  %r11105 = load ptr, ptr %b_key
  %r11106 = call ptr @rt(i32 35, ptr %r11104, ptr %r11105, ptr null, ptr null, ptr null, ptr null)
  %r11107 = call i1 @truth(ptr %r11106)
  br i1 %r11107, label %yes11103, label %no11103
yes11103:
  %r11108 = load ptr, ptr %b_detail
  %r11109 = load ptr, ptr %b_key
  %r11111 = call ptr @rt(i32 73, ptr @s11110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11112 = call ptr @rt(i32 3, ptr %r11109, ptr %r11111, ptr null, ptr null, ptr null, ptr null)
  %r11113 = load ptr, ptr @b_symbols
  %r11114 = load ptr, ptr %b_key
  %r11115 = call ptr @rt(i32 31, ptr %r11113, ptr %r11114, ptr null, ptr null, ptr null, ptr null)
  %r11116 = call ptr @rt(i32 3, ptr %r11112, ptr %r11115, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11116, ptr %b_detail
  br label %done11103
no11103:
  br label %done11103
done11103:
  %r11118 = load ptr, ptr @b_functions
  %r11119 = load ptr, ptr %b_key
  %r11120 = call ptr @rt(i32 35, ptr %r11118, ptr %r11119, ptr null, ptr null, ptr null, ptr null)
  %r11121 = call i1 @truth(ptr %r11120)
  br i1 %r11121, label %yes11117, label %no11117
yes11117:
  %r11122 = load ptr, ptr %b_detail
  %r11123 = load ptr, ptr %b_key
  %r11125 = call ptr @rt(i32 73, ptr @s11124, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11126 = call ptr @rt(i32 3, ptr %r11123, ptr %r11125, ptr null, ptr null, ptr null, ptr null)
  %r11127 = load ptr, ptr @b_functions
  %r11128 = load ptr, ptr %b_key
  %r11129 = call ptr @rt(i32 31, ptr %r11127, ptr %r11128, ptr null, ptr null, ptr null, ptr null)
  %r11130 = call ptr @rt(i32 73, ptr @s1030, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11131 = call ptr @rt(i32 31, ptr %r11129, ptr %r11130, ptr null, ptr null, ptr null, ptr null)
  %r11132 = call ptr @rt(i32 3, ptr %r11126, ptr %r11131, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11132, ptr %b_detail
  br label %done11117
no11117:
  br label %done11117
done11117:
  %r11134 = load ptr, ptr @b_fields
  %r11135 = load ptr, ptr %b_key
  %r11136 = call ptr @rt(i32 35, ptr %r11134, ptr %r11135, ptr null, ptr null, ptr null, ptr null)
  %r11137 = call i1 @truth(ptr %r11136)
  br i1 %r11137, label %yes11133, label %no11133
yes11133:
  %r11138 = load ptr, ptr %b_detail
  %r11139 = load ptr, ptr %b_key
  %r11140 = call ptr @rt(i32 73, ptr @s11110, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11141 = call ptr @rt(i32 3, ptr %r11139, ptr %r11140, ptr null, ptr null, ptr null, ptr null)
  %r11142 = load ptr, ptr @b_fields
  %r11143 = load ptr, ptr %b_key
  %r11144 = call ptr @rt(i32 31, ptr %r11142, ptr %r11143, ptr null, ptr null, ptr null, ptr null)
  %r11145 = call ptr @rt(i32 3, ptr %r11141, ptr %r11144, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11145, ptr %b_detail
  br label %done11133
no11133:
  br label %done11133
done11133:
  %r11146 = load ptr, ptr %b_result
  %r11148 = call ptr @rt(i32 73, ptr @s11147, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11149 = load ptr, ptr %b_detail
  %r11150 = call ptr @f_quoted(ptr %r11149)
  %r11152 = load ptr, ptr @br_error
  %r11153 = icmp ne ptr %r11152, null
  br i1 %r11153, label %error, label %ok11151
ok11151:
  %r11154 = call ptr @rt(i32 3, ptr %r11148, ptr %r11150, ptr null, ptr null, ptr null, ptr null)
  %r11156 = call ptr @rt(i32 73, ptr @s11155, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11157 = call ptr @rt(i32 3, ptr %r11154, ptr %r11156, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11157, ptr %b_result
  br label %done11096
no11096:
  br label %done11096
done11096:
  %r11159 = load ptr, ptr %b_method
  %r11161 = call ptr @rt(i32 73, ptr @s11160, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11162 = call ptr @rt(i32 26, ptr %r11159, ptr %r11161, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11162, ptr %b_short_11163
  %r11164 = call i1 @truth(ptr %r11162)
  br i1 %r11164, label %rhs11163, label %end11163
rhs11163:
  %r11165 = load ptr, ptr @b_definitions
  %r11166 = load ptr, ptr %b_key
  %r11167 = call ptr @rt(i32 35, ptr %r11165, ptr %r11166, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11167, ptr %b_short_11163
  br label %end11163
end11163:
  %r11168 = load ptr, ptr %b_short_11163
  %r11169 = call i1 @truth(ptr %r11168)
  br i1 %r11169, label %yes11158, label %no11158
yes11158:
  %r11170 = load ptr, ptr @b_lines
  %r11171 = load ptr, ptr @b_definitions
  %r11172 = load ptr, ptr %b_key
  %r11173 = call ptr @rt(i32 31, ptr %r11171, ptr %r11172, ptr null, ptr null, ptr null, ptr null)
  %r11174 = call ptr @rt(i32 31, ptr %r11170, ptr %r11173, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11174, ptr %b_source
  %r11175 = load ptr, ptr %b_result
  %r11177 = call ptr @rt(i32 73, ptr @s11176, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11179 = call ptr @rt(i32 73, ptr @s11178, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11180 = load ptr, ptr %b_source
  %r11181 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11182 = call ptr @rt(i32 31, ptr %r11180, ptr %r11181, ptr null, ptr null, ptr null, ptr null)
  %r11183 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11185 = call ptr @rt(i32 73, ptr @s11184, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11186 = call ptr @rt(i32 61, ptr %r11182, ptr %r11183, ptr %r11185, ptr null, ptr null, ptr null)
  %r11187 = call ptr @rt(i32 3, ptr %r11179, ptr %r11186, ptr null, ptr null, ptr null, ptr null)
  %r11188 = call ptr @f_quoted(ptr %r11187)
  %r11190 = load ptr, ptr @br_error
  %r11191 = icmp ne ptr %r11190, null
  br i1 %r11191, label %error, label %ok11189
ok11189:
  %r11192 = call ptr @rt(i32 3, ptr %r11177, ptr %r11188, ptr null, ptr null, ptr null, ptr null)
  %r11194 = call ptr @rt(i32 73, ptr @s11193, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11195 = call ptr @rt(i32 3, ptr %r11192, ptr %r11194, ptr null, ptr null, ptr null, ptr null)
  %r11196 = load ptr, ptr %b_source
  %r11197 = call ptr @rt(i32 73, ptr @s175, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11198 = call ptr @rt(i32 31, ptr %r11196, ptr %r11197, ptr null, ptr null, ptr null, ptr null)
  %r11199 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11200 = call double @br_float(ptr %r11198)
  %r11201 = call double @br_float(ptr %r11199)
  %r11202 = fsub double %r11200, %r11201
  %r11203 = call ptr @br_num(double %r11202)
  %r11204 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11205 = call ptr @f_span(ptr %r11203, ptr %r11204)
  %r11207 = load ptr, ptr @br_error
  %r11208 = icmp ne ptr %r11207, null
  br i1 %r11208, label %error, label %ok11206
ok11206:
  %r11209 = call ptr @rt(i32 3, ptr %r11195, ptr %r11205, ptr null, ptr null, ptr null, ptr null)
  %r11210 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11211 = call ptr @rt(i32 3, ptr %r11209, ptr %r11210, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11211, ptr %b_result
  br label %done11158
no11158:
  br label %done11158
done11158:
  br label %done10979
done10979:
  %r11212 = load ptr, ptr %b_result
  ret ptr %r11212
after11213:
  ret ptr null
error:
  ret ptr null
}
@s11215 = private unnamed_addr constant [7 x i8] c"method\00"
@s11219 = private unnamed_addr constant [3 x i8] c"id\00"
@s11223 = private unnamed_addr constant [24 x i8] c"params.textDocument.uri\00"
@s11237 = private unnamed_addr constant [11 x i8] c"initialize\00"
@s11242 = private unnamed_addr constant [136 x i8] c"{\22capabilities\22:{\22textDocumentSync\22:1,\22hoverProvider\22:true,\22definitionProvider\22:true,\22completionProvider\22:{\22triggerCharacters\22:[\22.\22]}}}\00"
@s11253 = private unnamed_addr constant [8 x i8] c"didOpen\00"
@s11259 = private unnamed_addr constant [10 x i8] c"didChange\00"
@s11271 = private unnamed_addr constant [25 x i8] c"params.textDocument.text\00"
@s11273 = private unnamed_addr constant [29 x i8] c"params.contentChanges.0.text\00"
@s11289 = private unnamed_addr constant [9 x i8] c"didClose\00"
@s11303 = private unnamed_addr constant [20 x i8] c",\22diagnostics\22:[]}}\00"
@s11328 = private unnamed_addr constant [21 x i8] c"params.position.line\00"
@s11333 = private unnamed_addr constant [26 x i8] c"params.position.character\00"
@s11346 = private unnamed_addr constant [23 x i8] c"{\22jsonrpc\22:\222.0\22,\22id\22:\00"
@s11350 = private unnamed_addr constant [11 x i8] c",\22result\22:\00"
define ptr @f_handle_packet(ptr %p0) {
  %b_message = alloca ptr
  %b_method = alloca ptr
  %b_id = alloca ptr
  %b_uri = alloca ptr
  %b_path = alloca ptr
  %b_result = alloca ptr
  %b_short_11256 = alloca ptr
  %b_short_11311 = alloca ptr
  %b_short_11317 = alloca ptr
  store ptr %p0, ptr %b_message
  %r11214 = load ptr, ptr %b_message
  %r11216 = call ptr @rt(i32 73, ptr @s11215, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11217 = call ptr @rt(i32 41, ptr %r11214, ptr %r11216, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11217, ptr %b_method
  %r11218 = load ptr, ptr %b_message
  %r11220 = call ptr @rt(i32 73, ptr @s11219, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11221 = call ptr @rt(i32 41, ptr %r11218, ptr %r11220, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11221, ptr %b_id
  %r11222 = load ptr, ptr %b_message
  %r11224 = call ptr @rt(i32 73, ptr @s11223, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11225 = call ptr @rt(i32 41, ptr %r11222, ptr %r11224, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11225, ptr %b_uri
  %r11226 = load ptr, ptr %b_uri
  %r11227 = call ptr @rt(i32 73, ptr @s11178, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11228 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11229 = call ptr @rt(i32 61, ptr %r11226, ptr %r11227, ptr %r11228, ptr null, ptr null, ptr null)
  %r11230 = call ptr @rt(i32 73, ptr @s11184, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11231 = call ptr @rt(i32 73, ptr @s539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11232 = call ptr @rt(i32 61, ptr %r11229, ptr %r11230, ptr %r11231, ptr null, ptr null, ptr null)
  %r11233 = call ptr @rt(i32 12, ptr %r11232, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11233, ptr %b_path
  %r11234 = call ptr @rt(i32 73, ptr @s2093, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11234, ptr %b_result
  %r11236 = load ptr, ptr %b_method
  %r11238 = call ptr @rt(i32 73, ptr @s11237, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11239 = call ptr @rt(i32 8, ptr %r11236, ptr %r11238, ptr null, ptr null, ptr null, ptr null)
  %r11240 = call i1 @truth(ptr %r11239)
  br i1 %r11240, label %yes11235, label %no11235
yes11235:
  %r11241 = load ptr, ptr %b_result
  %r11243 = call ptr @rt(i32 73, ptr @s11242, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11243, ptr %b_result
  br label %done11235
no11235:
  br label %done11235
done11235:
  %r11245 = load ptr, ptr %b_method
  %r11246 = call ptr @rt(i32 73, ptr @s7226, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11247 = call ptr @rt(i32 8, ptr %r11245, ptr %r11246, ptr null, ptr null, ptr null, ptr null)
  %r11248 = call i1 @truth(ptr %r11247)
  br i1 %r11248, label %yes11244, label %no11244
yes11244:
  %r11249 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11250 = call ptr @rt(i32 29, ptr %r11249, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done11244
no11244:
  br label %done11244
done11244:
  %r11252 = load ptr, ptr %b_method
  %r11254 = call ptr @rt(i32 73, ptr @s11253, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11255 = call ptr @rt(i32 26, ptr %r11252, ptr %r11254, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11255, ptr %b_short_11256
  %r11257 = call i1 @truth(ptr %r11255)
  br i1 %r11257, label %end11256, label %rhs11256
rhs11256:
  %r11258 = load ptr, ptr %b_method
  %r11260 = call ptr @rt(i32 73, ptr @s11259, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11261 = call ptr @rt(i32 26, ptr %r11258, ptr %r11260, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11261, ptr %b_short_11256
  br label %end11256
end11256:
  %r11262 = load ptr, ptr %b_short_11256
  %r11263 = call i1 @truth(ptr %r11262)
  br i1 %r11263, label %yes11251, label %no11251
yes11251:
  %r11264 = load ptr, ptr @b_buffers
  %r11265 = load ptr, ptr %b_path
  %r11266 = call ptr @rt(i32 31, ptr %r11264, ptr %r11265, ptr null, ptr null, ptr null, ptr null)
  %r11267 = load ptr, ptr %b_message
  %r11268 = load ptr, ptr %b_method
  %r11269 = call ptr @rt(i32 73, ptr @s11253, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11270 = call ptr @rt(i32 26, ptr %r11268, ptr %r11269, ptr null, ptr null, ptr null, ptr null)
  %r11272 = call ptr @rt(i32 73, ptr @s11271, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11274 = call ptr @rt(i32 73, ptr @s11273, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11275 = call ptr @f_choose(ptr %r11270, ptr %r11272, ptr %r11274)
  %r11277 = load ptr, ptr @br_error
  %r11278 = icmp ne ptr %r11277, null
  br i1 %r11278, label %error, label %ok11276
ok11276:
  %r11279 = call ptr @rt(i32 41, ptr %r11267, ptr %r11275, ptr null, ptr null, ptr null, ptr null)
  %r11280 = call ptr @rt(i32 56, ptr %r11264, ptr %r11265, ptr %r11279, ptr null, ptr null, ptr null)
  %r11281 = load ptr, ptr %b_uri
  %r11282 = load ptr, ptr %b_path
  %r11283 = call ptr @f_diagnostics(ptr %r11281, ptr %r11282)
  %r11285 = load ptr, ptr @br_error
  %r11286 = icmp ne ptr %r11285, null
  br i1 %r11286, label %error, label %ok11284
ok11284:
  br label %done11251
no11251:
  br label %done11251
done11251:
  %r11288 = load ptr, ptr %b_method
  %r11290 = call ptr @rt(i32 73, ptr @s11289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11291 = call ptr @rt(i32 26, ptr %r11288, ptr %r11290, ptr null, ptr null, ptr null, ptr null)
  %r11292 = call i1 @truth(ptr %r11291)
  br i1 %r11292, label %yes11287, label %no11287
yes11287:
  %r11293 = load ptr, ptr @b_buffers
  %r11294 = load ptr, ptr %b_path
  %r11295 = call ptr @rt(i32 27, ptr %r11293, ptr %r11294, ptr null, ptr null, ptr null, ptr null)
  %r11296 = call ptr @rt(i32 73, ptr @s10637, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11297 = load ptr, ptr %b_uri
  %r11298 = call ptr @f_quoted(ptr %r11297)
  %r11300 = load ptr, ptr @br_error
  %r11301 = icmp ne ptr %r11300, null
  br i1 %r11301, label %error, label %ok11299
ok11299:
  %r11302 = call ptr @rt(i32 3, ptr %r11296, ptr %r11298, ptr null, ptr null, ptr null, ptr null)
  %r11304 = call ptr @rt(i32 73, ptr @s11303, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11305 = call ptr @rt(i32 3, ptr %r11302, ptr %r11304, ptr null, ptr null, ptr null, ptr null)
  %r11306 = call ptr @rt(i32 63, ptr %r11305, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done11287
no11287:
  br label %done11287
done11287:
  %r11308 = load ptr, ptr %b_method
  %r11309 = call ptr @rt(i32 73, ptr @s10981, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11310 = call ptr @rt(i32 26, ptr %r11308, ptr %r11309, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11310, ptr %b_short_11311
  %r11312 = call i1 @truth(ptr %r11310)
  br i1 %r11312, label %end11311, label %rhs11311
rhs11311:
  %r11313 = load ptr, ptr %b_method
  %r11314 = call ptr @rt(i32 73, ptr @s11098, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11315 = call ptr @rt(i32 26, ptr %r11313, ptr %r11314, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11315, ptr %b_short_11311
  br label %end11311
end11311:
  %r11316 = load ptr, ptr %b_short_11311
  store ptr %r11316, ptr %b_short_11317
  %r11318 = call i1 @truth(ptr %r11316)
  br i1 %r11318, label %end11317, label %rhs11317
rhs11317:
  %r11319 = load ptr, ptr %b_method
  %r11320 = call ptr @rt(i32 73, ptr @s11160, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11321 = call ptr @rt(i32 26, ptr %r11319, ptr %r11320, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11321, ptr %b_short_11317
  br label %end11317
end11317:
  %r11322 = load ptr, ptr %b_short_11317
  %r11323 = call i1 @truth(ptr %r11322)
  br i1 %r11323, label %yes11307, label %no11307
yes11307:
  %r11324 = load ptr, ptr %b_result
  %r11325 = load ptr, ptr %b_path
  %r11326 = load ptr, ptr %b_method
  %r11327 = load ptr, ptr %b_message
  %r11329 = call ptr @rt(i32 73, ptr @s11328, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11330 = call ptr @rt(i32 41, ptr %r11327, ptr %r11329, ptr null, ptr null, ptr null, ptr null)
  %r11331 = call ptr @rt(i32 24, ptr %r11330, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11332 = load ptr, ptr %b_message
  %r11334 = call ptr @rt(i32 73, ptr @s11333, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11335 = call ptr @rt(i32 41, ptr %r11332, ptr %r11334, ptr null, ptr null, ptr null, ptr null)
  %r11336 = call ptr @rt(i32 24, ptr %r11335, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11337 = call ptr @f_query(ptr %r11325, ptr %r11326, ptr %r11331, ptr %r11336)
  %r11339 = load ptr, ptr @br_error
  %r11340 = icmp ne ptr %r11339, null
  br i1 %r11340, label %error, label %ok11338
ok11338:
  store ptr %r11337, ptr %b_result
  br label %done11307
no11307:
  br label %done11307
done11307:
  %r11342 = load ptr, ptr %b_id
  %r11343 = call ptr @rt(i32 73, ptr @s13, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11344 = call ptr @rt(i32 0, ptr %r11342, ptr %r11343, ptr null, ptr null, ptr null, ptr null)
  %r11345 = call i1 @truth(ptr %r11344)
  br i1 %r11345, label %yes11341, label %no11341
yes11341:
  %r11347 = call ptr @rt(i32 73, ptr @s11346, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11348 = load ptr, ptr %b_id
  %r11349 = call ptr @rt(i32 3, ptr %r11347, ptr %r11348, ptr null, ptr null, ptr null, ptr null)
  %r11351 = call ptr @rt(i32 73, ptr @s11350, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11352 = call ptr @rt(i32 3, ptr %r11349, ptr %r11351, ptr null, ptr null, ptr null, ptr null)
  %r11353 = load ptr, ptr %b_result
  %r11354 = call ptr @rt(i32 3, ptr %r11352, ptr %r11353, ptr null, ptr null, ptr null, ptr null)
  %r11355 = call ptr @rt(i32 73, ptr @s3502, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11356 = call ptr @rt(i32 3, ptr %r11354, ptr %r11355, ptr null, ptr null, ptr null, ptr null)
  %r11357 = call ptr @rt(i32 63, ptr %r11356, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done11341
no11341:
  br label %done11341
done11341:
  ret ptr null
error:
  ret ptr null
}
define ptr @event_packet(ptr %p0) {
  %b_message = alloca ptr
  %b_problem = alloca ptr
  store ptr %p0, ptr %b_message
  %r11359 = load ptr, ptr %b_message
  %r11360 = call ptr @f_handle_packet(ptr %r11359)
  %r11362 = load ptr, ptr @br_error
  %r11363 = icmp ne ptr %r11362, null
  br i1 %r11363, label %catch11358, label %ok11361
ok11361:
  br label %resume11358
catch11358:
  %r11364 = load ptr, ptr @br_error
  store ptr %r11364, ptr %b_problem
  store ptr null, ptr @br_error
  %r11365 = load ptr, ptr %b_problem
  %r11366 = call ptr @rt(i32 78, ptr %r11365, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %resume11358
resume11358:
  %r11367 = call ptr @f_reset_analysis()
  %r11369 = load ptr, ptr @br_error
  %r11370 = icmp ne ptr %r11369, null
  br i1 %r11370, label %error, label %ok11368
ok11368:
  ret ptr null
error:
  ret ptr null
}
@s11371 = private unnamed_addr constant [4 x i8] c"cd \00"
@s11381 = private unnamed_addr constant [7 x i8] c"./brz \00"
@s11387 = private unnamed_addr constant [15 x i8] c"mkdir -p build\00"
@s11396 = private unnamed_addr constant [30 x i8] c"cannot create build directory\00"
@s11403 = private unnamed_addr constant [46 x i8] c"run tests/recursive.brz > build/recursive.out\00"
@s11412 = private unnamed_addr constant [34 x i8] c"recursive enum compilation failed\00"
@s11419 = private unnamed_addr constant [21 x i8] c"/build/recursive.out\00"
@s11426 = private unnamed_addr constant [12 x i8] c"42\0Arecover\0A\00"
@s11429 = private unnamed_addr constant [31 x i8] c"recursive enum result mismatch\00"
@s11437 = private unnamed_addr constant [15 x i8] c"Slipstream.brz\00"
@s11440 = private unnamed_addr constant [10 x i8] c"Pulse.brz\00"
@s11443 = private unnamed_addr constant [15 x i8] c"Arena/Game.brz\00"
@s11454 = private unnamed_addr constant [25 x i8] c"BRZ_HEADLESS_FRAMES=240 \00"
@s11459 = private unnamed_addr constant [14 x i8] c"run examples/\00"
@s11470 = private unnamed_addr constant [8 x i8] c"failed \00"
@s11481 = private unnamed_addr constant [79 x i8] c"run examples/MiniTokenizer.brz -- examples/hello.brz --count > build/count.out\00"
@s11490 = private unnamed_addr constant [17 x i8] c"tokenizer failed\00"
@s11497 = private unnamed_addr constant [17 x i8] c"/build/count.out\00"
@s11504 = private unnamed_addr constant [4 x i8] c"47\0A\00"
@s11507 = private unnamed_addr constant [18 x i8] c"wrong token count\00"
@s11513 = private unnamed_addr constant [26 x i8] c"Native smoke tests passed\00"
define ptr @f_smoke() {
  %b_base_dir = alloca ptr
  %b_tool = alloca ptr
  %b_prefix = alloca ptr
  %index11435 = alloca i64
  %b_sample = alloca ptr
  %r11372 = call ptr @rt(i32 73, ptr @s11371, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11373 = call ptr @rt(i32 28, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11374 = call ptr @f_shell(ptr %r11373)
  %r11376 = load ptr, ptr @br_error
  %r11377 = icmp ne ptr %r11376, null
  br i1 %r11377, label %error, label %ok11375
ok11375:
  %r11378 = call ptr @rt(i32 3, ptr %r11372, ptr %r11374, ptr null, ptr null, ptr null, ptr null)
  %r11379 = call ptr @rt(i32 73, ptr @s3098, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11380 = call ptr @rt(i32 3, ptr %r11378, ptr %r11379, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11380, ptr %b_base_dir
  %r11382 = call ptr @rt(i32 73, ptr @s11381, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11382, ptr %b_tool
  %r11383 = load ptr, ptr %b_base_dir
  %r11384 = load ptr, ptr %b_tool
  %r11385 = call ptr @rt(i32 3, ptr %r11383, ptr %r11384, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11385, ptr %b_prefix
  %r11386 = load ptr, ptr %b_base_dir
  %r11388 = call ptr @rt(i32 73, ptr @s11387, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11389 = call ptr @rt(i32 3, ptr %r11386, ptr %r11388, ptr null, ptr null, ptr null, ptr null)
  %r11390 = call ptr @rt(i32 62, ptr %r11389, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11391 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11392 = call double @br_float(ptr %r11390)
  %r11393 = call double @br_float(ptr %r11391)
  %r11394 = fcmp oeq double %r11392, %r11393
  %r11395 = call ptr @br_bool(i1 %r11394)
  %r11397 = call ptr @rt(i32 73, ptr @s11396, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11398 = call ptr @f_check(ptr %r11395, ptr %r11397)
  %r11400 = load ptr, ptr @br_error
  %r11401 = icmp ne ptr %r11400, null
  br i1 %r11401, label %error, label %ok11399
ok11399:
  %r11402 = load ptr, ptr %b_prefix
  %r11404 = call ptr @rt(i32 73, ptr @s11403, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11405 = call ptr @rt(i32 3, ptr %r11402, ptr %r11404, ptr null, ptr null, ptr null, ptr null)
  %r11406 = call ptr @rt(i32 62, ptr %r11405, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11407 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11408 = call double @br_float(ptr %r11406)
  %r11409 = call double @br_float(ptr %r11407)
  %r11410 = fcmp oeq double %r11408, %r11409
  %r11411 = call ptr @br_bool(i1 %r11410)
  %r11413 = call ptr @rt(i32 73, ptr @s11412, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11414 = call ptr @f_check(ptr %r11411, ptr %r11413)
  %r11416 = load ptr, ptr @br_error
  %r11417 = icmp ne ptr %r11416, null
  br i1 %r11417, label %error, label %ok11415
ok11415:
  %r11418 = call ptr @rt(i32 28, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11420 = call ptr @rt(i32 73, ptr @s11419, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11421 = call ptr @rt(i32 3, ptr %r11418, ptr %r11420, ptr null, ptr null, ptr null, ptr null)
  %r11422 = call ptr @rt(i32 58, ptr %r11421, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11424 = load ptr, ptr @br_error
  %r11425 = icmp ne ptr %r11424, null
  br i1 %r11425, label %error, label %ok11423
ok11423:
  %r11427 = call ptr @rt(i32 73, ptr @s11426, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11428 = call ptr @rt(i32 8, ptr %r11422, ptr %r11427, ptr null, ptr null, ptr null, ptr null)
  %r11430 = call ptr @rt(i32 73, ptr @s11429, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11431 = call ptr @f_check(ptr %r11428, ptr %r11430)
  %r11433 = load ptr, ptr @br_error
  %r11434 = icmp ne ptr %r11433, null
  br i1 %r11434, label %error, label %ok11432
ok11432:
  %r11436 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11438 = call ptr @rt(i32 73, ptr @s11437, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11439 = call ptr @rt(i32 55, ptr %r11436, ptr %r11438, ptr %r11438, ptr null, ptr null, ptr null)
  %r11441 = call ptr @rt(i32 73, ptr @s11440, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11442 = call ptr @rt(i32 55, ptr %r11436, ptr %r11441, ptr %r11441, ptr null, ptr null, ptr null)
  %r11444 = call ptr @rt(i32 73, ptr @s11443, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11445 = call ptr @rt(i32 55, ptr %r11436, ptr %r11444, ptr %r11444, ptr null, ptr null, ptr null)
  %r11446 = call ptr @rt(i32 68, ptr %r11436, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11447 = call i64 @br_size(ptr %r11446)
  %r11448 = call ptr @br_items(ptr %r11446)
  store i64 0, ptr %index11435
  br label %test11435
test11435:
  %r11449 = load i64, ptr %index11435
  %r11450 = icmp ult i64 %r11449, %r11447
  br i1 %r11450, label %loop11435, label %exit11435
loop11435:
  %r11451 = getelementptr inbounds ptr, ptr %r11448, i64 %r11449
  %r11452 = load ptr, ptr %r11451
  store ptr %r11452, ptr %b_sample
  %r11453 = load ptr, ptr %b_base_dir
  %r11455 = call ptr @rt(i32 73, ptr @s11454, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11456 = call ptr @rt(i32 3, ptr %r11453, ptr %r11455, ptr null, ptr null, ptr null, ptr null)
  %r11457 = load ptr, ptr %b_tool
  %r11458 = call ptr @rt(i32 3, ptr %r11456, ptr %r11457, ptr null, ptr null, ptr null, ptr null)
  %r11460 = call ptr @rt(i32 73, ptr @s11459, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11461 = call ptr @rt(i32 3, ptr %r11458, ptr %r11460, ptr null, ptr null, ptr null, ptr null)
  %r11462 = load ptr, ptr %b_sample
  %r11463 = call ptr @rt(i32 3, ptr %r11461, ptr %r11462, ptr null, ptr null, ptr null, ptr null)
  %r11464 = call ptr @rt(i32 62, ptr %r11463, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11465 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11466 = call double @br_float(ptr %r11464)
  %r11467 = call double @br_float(ptr %r11465)
  %r11468 = fcmp oeq double %r11466, %r11467
  %r11469 = call ptr @br_bool(i1 %r11468)
  %r11471 = call ptr @rt(i32 73, ptr @s11470, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11472 = load ptr, ptr %b_sample
  %r11473 = call ptr @rt(i32 3, ptr %r11471, ptr %r11472, ptr null, ptr null, ptr null, ptr null)
  %r11474 = call ptr @f_check(ptr %r11469, ptr %r11473)
  %r11476 = load ptr, ptr @br_error
  %r11477 = icmp ne ptr %r11476, null
  br i1 %r11477, label %error, label %ok11475
ok11475:
  %r11478 = load i64, ptr %index11435
  %r11479 = add nuw i64 %r11478, 1
  store i64 %r11479, ptr %index11435
  br label %test11435
exit11435:
  %r11480 = load ptr, ptr %b_prefix
  %r11482 = call ptr @rt(i32 73, ptr @s11481, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11483 = call ptr @rt(i32 3, ptr %r11480, ptr %r11482, ptr null, ptr null, ptr null, ptr null)
  %r11484 = call ptr @rt(i32 62, ptr %r11483, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11485 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11486 = call double @br_float(ptr %r11484)
  %r11487 = call double @br_float(ptr %r11485)
  %r11488 = fcmp oeq double %r11486, %r11487
  %r11489 = call ptr @br_bool(i1 %r11488)
  %r11491 = call ptr @rt(i32 73, ptr @s11490, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11492 = call ptr @f_check(ptr %r11489, ptr %r11491)
  %r11494 = load ptr, ptr @br_error
  %r11495 = icmp ne ptr %r11494, null
  br i1 %r11495, label %error, label %ok11493
ok11493:
  %r11496 = call ptr @rt(i32 28, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11498 = call ptr @rt(i32 73, ptr @s11497, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11499 = call ptr @rt(i32 3, ptr %r11496, ptr %r11498, ptr null, ptr null, ptr null, ptr null)
  %r11500 = call ptr @rt(i32 58, ptr %r11499, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11502 = load ptr, ptr @br_error
  %r11503 = icmp ne ptr %r11502, null
  br i1 %r11503, label %error, label %ok11501
ok11501:
  %r11505 = call ptr @rt(i32 73, ptr @s11504, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11506 = call ptr @rt(i32 8, ptr %r11500, ptr %r11505, ptr null, ptr null, ptr null, ptr null)
  %r11508 = call ptr @rt(i32 73, ptr @s11507, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11509 = call ptr @f_check(ptr %r11506, ptr %r11508)
  %r11511 = load ptr, ptr @br_error
  %r11512 = icmp ne ptr %r11511, null
  br i1 %r11512, label %error, label %ok11510
ok11510:
  %r11514 = call ptr @rt(i32 73, ptr @s11513, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11515 = call ptr @rt(i32 54, ptr %r11514, ptr null, ptr null, ptr null, ptr null, ptr null)
  ret ptr null
error:
  ret ptr null
}
@s11539 = private unnamed_addr constant [10 x i8] c"--version\00"
@s11548 = private unnamed_addr constant [7 x i8] c"--help\00"
@s11553 = private unnamed_addr constant [13 x i8] c"Breeze 0.5.0\00"
@s11573 = private unnamed_addr constant [133 x i8] c"brz build|run|web|unity [file.brz] [-o output] [--native] [--target NAME] [--debug|-O0|-O3] [--emit-llvm|--emit-object] [-- args...]\00"
@s11576 = private unnamed_addr constant [34 x i8] c"brz test [file.brz]   |   brz lsp\00"
define ptr @event_start() {
  %b_argv = alloca ptr
  %b_short_11534 = alloca ptr
  %b_short_11543 = alloca ptr
  %b_short_11564 = alloca ptr
  %b_short_11595 = alloca ptr
  %b_message = alloca ptr
  %r11516 = call ptr @f_library()
  %r11518 = load ptr, ptr @br_error
  %r11519 = icmp ne ptr %r11518, null
  br i1 %r11519, label %error, label %ok11517
ok11517:
  %r11520 = call ptr @f_load_abi()
  %r11522 = load ptr, ptr @br_error
  %r11523 = icmp ne ptr %r11522, null
  br i1 %r11523, label %error, label %ok11521
ok11521:
  %r11524 = call ptr @rt(i32 14, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11524, ptr %b_argv
  %r11527 = load ptr, ptr %b_argv
  %r11528 = call ptr @rt(i32 44, ptr %r11527, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11529 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11530 = call double @br_float(ptr %r11528)
  %r11531 = call double @br_float(ptr %r11529)
  %r11532 = fcmp oeq double %r11530, %r11531
  %r11533 = call ptr @br_bool(i1 %r11532)
  store ptr %r11533, ptr %b_short_11534
  %r11535 = call i1 @truth(ptr %r11533)
  br i1 %r11535, label %end11534, label %rhs11534
rhs11534:
  %r11536 = load ptr, ptr %b_argv
  %r11537 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11538 = call ptr @rt(i32 31, ptr %r11536, ptr %r11537, ptr null, ptr null, ptr null, ptr null)
  %r11540 = call ptr @rt(i32 73, ptr @s11539, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11541 = call ptr @rt(i32 8, ptr %r11538, ptr %r11540, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11541, ptr %b_short_11534
  br label %end11534
end11534:
  %r11542 = load ptr, ptr %b_short_11534
  store ptr %r11542, ptr %b_short_11543
  %r11544 = call i1 @truth(ptr %r11542)
  br i1 %r11544, label %end11543, label %rhs11543
rhs11543:
  %r11545 = load ptr, ptr %b_argv
  %r11546 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11547 = call ptr @rt(i32 31, ptr %r11545, ptr %r11546, ptr null, ptr null, ptr null, ptr null)
  %r11549 = call ptr @rt(i32 73, ptr @s11548, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11550 = call ptr @rt(i32 8, ptr %r11547, ptr %r11549, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11550, ptr %b_short_11543
  br label %end11543
end11543:
  %r11551 = load ptr, ptr %b_short_11543
  %r11552 = call i1 @truth(ptr %r11551)
  br i1 %r11552, label %yes11526, label %no11526
yes11526:
  %r11554 = call ptr @rt(i32 73, ptr @s11553, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11555 = call ptr @rt(i32 54, ptr %r11554, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11557 = load ptr, ptr %b_argv
  %r11558 = call ptr @rt(i32 44, ptr %r11557, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11559 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11560 = call double @br_float(ptr %r11558)
  %r11561 = call double @br_float(ptr %r11559)
  %r11562 = fcmp oeq double %r11560, %r11561
  %r11563 = call ptr @br_bool(i1 %r11562)
  store ptr %r11563, ptr %b_short_11564
  %r11565 = call i1 @truth(ptr %r11563)
  br i1 %r11565, label %end11564, label %rhs11564
rhs11564:
  %r11566 = load ptr, ptr %b_argv
  %r11567 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11568 = call ptr @rt(i32 31, ptr %r11566, ptr %r11567, ptr null, ptr null, ptr null, ptr null)
  %r11569 = call ptr @rt(i32 73, ptr @s11548, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11570 = call ptr @rt(i32 8, ptr %r11568, ptr %r11569, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11570, ptr %b_short_11564
  br label %end11564
end11564:
  %r11571 = load ptr, ptr %b_short_11564
  %r11572 = call i1 @truth(ptr %r11571)
  br i1 %r11572, label %yes11556, label %no11556
yes11556:
  %r11574 = call ptr @rt(i32 73, ptr @s11573, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11575 = call ptr @rt(i32 54, ptr %r11574, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11577 = call ptr @rt(i32 73, ptr @s11576, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11578 = call ptr @rt(i32 54, ptr %r11577, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done11556
no11556:
  br label %done11556
done11556:
  br label %done11526
no11526:
  %r11580 = load ptr, ptr %b_argv
  %r11581 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11582 = call ptr @rt(i32 31, ptr %r11580, ptr %r11581, ptr null, ptr null, ptr null, ptr null)
  %r11583 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11584 = call ptr @rt(i32 8, ptr %r11582, ptr %r11583, ptr null, ptr null, ptr null, ptr null)
  %r11585 = call i1 @truth(ptr %r11584)
  br i1 %r11585, label %yes11579, label %no11579
yes11579:
  %r11586 = load ptr, ptr @b_mode
  %r11587 = call ptr @rt(i32 73, ptr @s4104, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11587, ptr @b_mode
  %r11588 = call ptr @rt(i32 46, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done11579
no11579:
  %r11590 = load ptr, ptr %b_argv
  %r11591 = call ptr @rt(i32 51, ptr @s5, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11592 = call ptr @rt(i32 31, ptr %r11590, ptr %r11591, ptr null, ptr null, ptr null, ptr null)
  %r11593 = call ptr @rt(i32 73, ptr @s7071, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11594 = call ptr @rt(i32 8, ptr %r11592, ptr %r11593, ptr null, ptr null, ptr null, ptr null)
  store ptr %r11594, ptr %b_short_11595
  %r11596 = call i1 @truth(ptr %r11594)
  br i1 %r11596, label %rhs11595, label %end11595
rhs11595:
  %r11597 = load ptr, ptr %b_argv
  %r11598 = call ptr @rt(i32 44, ptr %r11597, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11599 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11600 = call double @br_float(ptr %r11598)
  %r11601 = call double @br_float(ptr %r11599)
  %r11602 = fcmp oeq double %r11600, %r11601
  %r11603 = call ptr @br_bool(i1 %r11602)
  store ptr %r11603, ptr %b_short_11595
  br label %end11595
end11595:
  %r11604 = load ptr, ptr %b_short_11595
  %r11605 = call i1 @truth(ptr %r11604)
  br i1 %r11605, label %yes11589, label %no11589
yes11589:
  %r11606 = call ptr @f_smoke()
  %r11608 = load ptr, ptr @br_error
  %r11609 = icmp ne ptr %r11608, null
  br i1 %r11609, label %catch11525, label %ok11607
ok11607:
  br label %done11589
no11589:
  %r11610 = load ptr, ptr %b_argv
  %r11611 = call ptr @f_command(ptr %r11610)
  %r11613 = load ptr, ptr @br_error
  %r11614 = icmp ne ptr %r11613, null
  br i1 %r11614, label %catch11525, label %ok11612
ok11612:
  br label %done11589
done11589:
  br label %done11579
done11579:
  br label %done11526
done11526:
  br label %resume11525
catch11525:
  %r11615 = load ptr, ptr @br_error
  store ptr %r11615, ptr %b_message
  store ptr null, ptr @br_error
  %r11616 = load ptr, ptr %b_message
  %r11617 = call ptr @rt(i32 78, ptr %r11616, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11618 = call ptr @rt(i32 51, ptr @s289, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r11619 = call ptr @rt(i32 29, ptr %r11618, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %resume11525
resume11525:
  ret ptr null
error:
  ret ptr null
}
define ptr @event_update(ptr %arg){ ret ptr null }
define ptr @event_draw(){ ret ptr null }
define ptr @event_collide(ptr %arg){ ret ptr null }
define i32 @br_game(){ ret i32 0 }
