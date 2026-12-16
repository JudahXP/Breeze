declare ptr @rt(i32,ptr,ptr,ptr,ptr,ptr)
declare double @br_float(ptr)
declare ptr @br_num(double)
declare ptr @br_bool(i1)
declare i1 @truth(ptr)
declare ptr @root(ptr)
@br_error = external global ptr
define ptr @br_init() {

  ret ptr null
error:
  ret ptr null
}
@s2 = private unnamed_addr constant [5 x i8] c"Idle\00"
@s5 = private unnamed_addr constant [1 x i8] c"\00"
@s7 = private unnamed_addr constant [6 x i8] c"false\00"
@s11 = private unnamed_addr constant [2 x i8] c"\0A\00"
@s18 = private unnamed_addr constant [2 x i8] c"0\00"
@s29 = private unnamed_addr constant [5 x i8] c"Word\00"
@s44 = private unnamed_addr constant [2 x i8] c"_\00"
@s54 = private unnamed_addr constant [5 x i8] c"true\00"
@s57 = private unnamed_addr constant [6 x i8] c"word \00"
@s66 = private unnamed_addr constant [8 x i8] c"Integer\00"
@s81 = private unnamed_addr constant [9 x i8] c"integer \00"
@s90 = private unnamed_addr constant [7 x i8] c"Quoted\00"
@s102 = private unnamed_addr constant [2 x i8] c"\22\00"
@s112 = private unnamed_addr constant [8 x i8] c"string \00"
@s122 = private unnamed_addr constant [2 x i8] c"\5C\00"
@s131 = private unnamed_addr constant [8 x i8] c"Comment\00"
@s179 = private unnamed_addr constant [2 x i8] c"#\00"
@s208 = private unnamed_addr constant [8 x i8] c"symbol \00"
@s214 = private unnamed_addr constant [2 x i8] c"1\00"
define ptr @f_tokenize(ptr %p0) {
  %b_source = alloca ptr
  %b_tokens = alloca ptr
  %b_state = alloca ptr
  %b_token = alloca ptr
  %b_escaped = alloca ptr
  %b_index_9 = alloca ptr
  %b_ch = alloca ptr
  %b_consume = alloca ptr
  %b_short_36 = alloca ptr
  %b_short_41 = alloca ptr
  %b_short_105 = alloca ptr
  %b_short_125 = alloca ptr
  %b_short_160 = alloca ptr
  %b_short_199 = alloca ptr
  store ptr %p0, ptr %b_source
  %r1 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1, ptr %b_tokens
  %r3 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r4 = call ptr @rt(i32 75, ptr %r3, ptr null, ptr null, ptr null, ptr null)
  store ptr %r4, ptr %b_state
  %r6 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null)
  store ptr %r6, ptr %b_token
  %r8 = call ptr @rt(i32 18, ptr @s7, ptr null, ptr null, ptr null, ptr null)
  store ptr %r8, ptr %b_escaped
  %r10 = load ptr, ptr %b_source
  %r12 = call ptr @rt(i32 73, ptr @s11, ptr null, ptr null, ptr null, ptr null)
  %r13 = call ptr @rt(i32 3, ptr %r10, ptr %r12, ptr null, ptr null, ptr null)
  %r14 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null)
  %r15 = call ptr @rt(i32 69, ptr %r13, ptr %r14, ptr null, ptr null, ptr null)
  %r16 = call ptr @rt(i32 68, ptr %r15, ptr null, ptr null, ptr null, ptr null)
  %r17 = call ptr @rt(i32 44, ptr %r16, ptr null, ptr null, ptr null, ptr null)
  %r19 = call ptr @rt(i32 51, ptr @s18, ptr null, ptr null, ptr null, ptr null)
  store ptr %r19, ptr %b_index_9
  br label %test9
test9:
  %r20 = load ptr, ptr %b_index_9
  %r21 = call ptr @rt(i32 6, ptr %r20, ptr %r17, ptr null, ptr null, ptr null)
  %r22 = call i1 @truth(ptr %r21)
  br i1 %r22, label %loop9, label %exit9
loop9:
  %r23 = load ptr, ptr %b_index_9
  %r24 = call ptr @rt(i32 34, ptr %r16, ptr %r23, ptr null, ptr null, ptr null)
  store ptr %r24, ptr %b_ch
  %r25 = call ptr @rt(i32 18, ptr @s7, ptr null, ptr null, ptr null, ptr null)
  store ptr %r25, ptr %b_consume
  %r26 = load ptr, ptr %b_state
  %r30 = call ptr @rt(i32 73, ptr @s29, ptr null, ptr null, ptr null, ptr null)
  %r31 = call ptr @rt(i32 72, ptr %r26, ptr %r30, ptr null, ptr null, ptr null)
  %r32 = call i1 @truth(ptr %r31)
  br i1 %r32, label %case28, label %skip28
case28:
  %r34 = load ptr, ptr %b_ch
  %r35 = call ptr @rt(i32 37, ptr %r34, ptr null, ptr null, ptr null, ptr null)
  store ptr %r35, ptr %b_short_36
  %r37 = call i1 @truth(ptr %r35)
  br i1 %r37, label %end36, label %rhs36
rhs36:
  %r38 = load ptr, ptr %b_ch
  %r39 = call ptr @rt(i32 38, ptr %r38, ptr null, ptr null, ptr null, ptr null)
  store ptr %r39, ptr %b_short_36
  br label %end36
end36:
  %r40 = load ptr, ptr %b_short_36
  store ptr %r40, ptr %b_short_41
  %r42 = call i1 @truth(ptr %r40)
  br i1 %r42, label %end41, label %rhs41
rhs41:
  %r43 = load ptr, ptr %b_ch
  %r45 = call ptr @rt(i32 73, ptr @s44, ptr null, ptr null, ptr null, ptr null)
  %r46 = call ptr @rt(i32 8, ptr %r43, ptr %r45, ptr null, ptr null, ptr null)
  store ptr %r46, ptr %b_short_41
  br label %end41
end41:
  %r47 = load ptr, ptr %b_short_41
  %r48 = call i1 @truth(ptr %r47)
  br i1 %r48, label %yes33, label %no33
yes33:
  %r49 = load ptr, ptr %b_token
  %r50 = load ptr, ptr %b_token
  %r51 = load ptr, ptr %b_ch
  %r52 = call ptr @rt(i32 3, ptr %r50, ptr %r51, ptr null, ptr null, ptr null)
  store ptr %r52, ptr %b_token
  %r53 = load ptr, ptr %b_consume
  %r55 = call ptr @rt(i32 18, ptr @s54, ptr null, ptr null, ptr null, ptr null)
  store ptr %r55, ptr %b_consume
  br label %done33
no33:
  %r56 = load ptr, ptr %b_tokens
  %r58 = call ptr @rt(i32 73, ptr @s57, ptr null, ptr null, ptr null, ptr null)
  %r59 = load ptr, ptr %b_token
  %r60 = call ptr @rt(i32 3, ptr %r58, ptr %r59, ptr null, ptr null, ptr null)
  %r61 = call ptr @rt(i32 55, ptr %r56, ptr %r60, ptr null, ptr null, ptr null)
  %r62 = load ptr, ptr %b_state
  %r63 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r64 = call ptr @rt(i32 75, ptr %r63, ptr null, ptr null, ptr null, ptr null)
  store ptr %r64, ptr %b_state
  br label %done33
done33:
  br label %matched27
skip28:
  %r67 = call ptr @rt(i32 73, ptr @s66, ptr null, ptr null, ptr null, ptr null)
  %r68 = call ptr @rt(i32 72, ptr %r26, ptr %r67, ptr null, ptr null, ptr null)
  %r69 = call i1 @truth(ptr %r68)
  br i1 %r69, label %case65, label %skip65
case65:
  %r71 = load ptr, ptr %b_ch
  %r72 = call ptr @rt(i32 38, ptr %r71, ptr null, ptr null, ptr null, ptr null)
  %r73 = call i1 @truth(ptr %r72)
  br i1 %r73, label %yes70, label %no70
yes70:
  %r74 = load ptr, ptr %b_token
  %r75 = load ptr, ptr %b_token
  %r76 = load ptr, ptr %b_ch
  %r77 = call ptr @rt(i32 3, ptr %r75, ptr %r76, ptr null, ptr null, ptr null)
  store ptr %r77, ptr %b_token
  %r78 = load ptr, ptr %b_consume
  %r79 = call ptr @rt(i32 18, ptr @s54, ptr null, ptr null, ptr null, ptr null)
  store ptr %r79, ptr %b_consume
  br label %done70
no70:
  %r80 = load ptr, ptr %b_tokens
  %r82 = call ptr @rt(i32 73, ptr @s81, ptr null, ptr null, ptr null, ptr null)
  %r83 = load ptr, ptr %b_token
  %r84 = call ptr @rt(i32 3, ptr %r82, ptr %r83, ptr null, ptr null, ptr null)
  %r85 = call ptr @rt(i32 55, ptr %r80, ptr %r84, ptr null, ptr null, ptr null)
  %r86 = load ptr, ptr %b_state
  %r87 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r88 = call ptr @rt(i32 75, ptr %r87, ptr null, ptr null, ptr null, ptr null)
  store ptr %r88, ptr %b_state
  br label %done70
done70:
  br label %matched27
skip65:
  %r91 = call ptr @rt(i32 73, ptr @s90, ptr null, ptr null, ptr null, ptr null)
  %r92 = call ptr @rt(i32 72, ptr %r26, ptr %r91, ptr null, ptr null, ptr null)
  %r93 = call i1 @truth(ptr %r92)
  br i1 %r93, label %case89, label %skip89
case89:
  %r94 = load ptr, ptr %b_consume
  %r95 = call ptr @rt(i32 18, ptr @s54, ptr null, ptr null, ptr null, ptr null)
  store ptr %r95, ptr %b_consume
  %r96 = load ptr, ptr %b_token
  %r97 = load ptr, ptr %b_token
  %r98 = load ptr, ptr %b_ch
  %r99 = call ptr @rt(i32 3, ptr %r97, ptr %r98, ptr null, ptr null, ptr null)
  store ptr %r99, ptr %b_token
  %r101 = load ptr, ptr %b_ch
  %r103 = call ptr @rt(i32 73, ptr @s102, ptr null, ptr null, ptr null, ptr null)
  %r104 = call ptr @rt(i32 8, ptr %r101, ptr %r103, ptr null, ptr null, ptr null)
  store ptr %r104, ptr %b_short_105
  %r106 = call i1 @truth(ptr %r104)
  br i1 %r106, label %rhs105, label %end105
rhs105:
  %r107 = load ptr, ptr %b_escaped
  %r108 = call ptr @rt(i32 50, ptr %r107, ptr null, ptr null, ptr null, ptr null)
  store ptr %r108, ptr %b_short_105
  br label %end105
end105:
  %r109 = load ptr, ptr %b_short_105
  %r110 = call i1 @truth(ptr %r109)
  br i1 %r110, label %yes100, label %no100
yes100:
  %r111 = load ptr, ptr %b_tokens
  %r113 = call ptr @rt(i32 73, ptr @s112, ptr null, ptr null, ptr null, ptr null)
  %r114 = load ptr, ptr %b_token
  %r115 = call ptr @rt(i32 3, ptr %r113, ptr %r114, ptr null, ptr null, ptr null)
  %r116 = call ptr @rt(i32 55, ptr %r111, ptr %r115, ptr null, ptr null, ptr null)
  %r117 = load ptr, ptr %b_state
  %r118 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r119 = call ptr @rt(i32 75, ptr %r118, ptr null, ptr null, ptr null, ptr null)
  store ptr %r119, ptr %b_state
  br label %done100
no100:
  br label %done100
done100:
  %r120 = load ptr, ptr %b_escaped
  %r121 = load ptr, ptr %b_ch
  %r123 = call ptr @rt(i32 73, ptr @s122, ptr null, ptr null, ptr null, ptr null)
  %r124 = call ptr @rt(i32 8, ptr %r121, ptr %r123, ptr null, ptr null, ptr null)
  store ptr %r124, ptr %b_short_125
  %r126 = call i1 @truth(ptr %r124)
  br i1 %r126, label %rhs125, label %end125
rhs125:
  %r127 = load ptr, ptr %b_escaped
  %r128 = call ptr @rt(i32 50, ptr %r127, ptr null, ptr null, ptr null, ptr null)
  store ptr %r128, ptr %b_short_125
  br label %end125
end125:
  %r129 = load ptr, ptr %b_short_125
  store ptr %r129, ptr %b_escaped
  br label %matched27
skip89:
  %r132 = call ptr @rt(i32 73, ptr @s131, ptr null, ptr null, ptr null, ptr null)
  %r133 = call ptr @rt(i32 72, ptr %r26, ptr %r132, ptr null, ptr null, ptr null)
  %r134 = call i1 @truth(ptr %r133)
  br i1 %r134, label %case130, label %skip130
case130:
  %r135 = load ptr, ptr %b_consume
  %r136 = call ptr @rt(i32 18, ptr @s54, ptr null, ptr null, ptr null, ptr null)
  store ptr %r136, ptr %b_consume
  %r138 = load ptr, ptr %b_ch
  %r139 = call ptr @rt(i32 73, ptr @s11, ptr null, ptr null, ptr null, ptr null)
  %r140 = call ptr @rt(i32 8, ptr %r138, ptr %r139, ptr null, ptr null, ptr null)
  %r141 = call i1 @truth(ptr %r140)
  br i1 %r141, label %yes137, label %no137
yes137:
  %r142 = load ptr, ptr %b_state
  %r143 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r144 = call ptr @rt(i32 75, ptr %r143, ptr null, ptr null, ptr null, ptr null)
  store ptr %r144, ptr %b_state
  br label %done137
no137:
  br label %done137
done137:
  br label %matched27
skip130:
  %r146 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r147 = call ptr @rt(i32 72, ptr %r26, ptr %r146, ptr null, ptr null, ptr null)
  %r148 = call i1 @truth(ptr %r147)
  br i1 %r148, label %case145, label %skip145
case145:
  %r149 = load ptr, ptr %b_consume
  %r150 = call ptr @rt(i32 18, ptr @s7, ptr null, ptr null, ptr null, ptr null)
  store ptr %r150, ptr %b_consume
  br label %matched27
skip145:
  br label %matched27
matched27:
  %r152 = load ptr, ptr %b_consume
  %r153 = call ptr @rt(i32 50, ptr %r152, ptr null, ptr null, ptr null, ptr null)
  %r154 = call i1 @truth(ptr %r153)
  br i1 %r154, label %yes151, label %no151
yes151:
  %r155 = load ptr, ptr %b_token
  %r156 = load ptr, ptr %b_ch
  store ptr %r156, ptr %b_token
  %r158 = load ptr, ptr %b_ch
  %r159 = call ptr @rt(i32 37, ptr %r158, ptr null, ptr null, ptr null, ptr null)
  store ptr %r159, ptr %b_short_160
  %r161 = call i1 @truth(ptr %r159)
  br i1 %r161, label %end160, label %rhs160
rhs160:
  %r162 = load ptr, ptr %b_ch
  %r163 = call ptr @rt(i32 73, ptr @s44, ptr null, ptr null, ptr null, ptr null)
  %r164 = call ptr @rt(i32 8, ptr %r162, ptr %r163, ptr null, ptr null, ptr null)
  store ptr %r164, ptr %b_short_160
  br label %end160
end160:
  %r165 = load ptr, ptr %b_short_160
  %r166 = call i1 @truth(ptr %r165)
  br i1 %r166, label %yes157, label %no157
yes157:
  %r167 = load ptr, ptr %b_state
  %r168 = call ptr @rt(i32 73, ptr @s29, ptr null, ptr null, ptr null, ptr null)
  %r169 = call ptr @rt(i32 75, ptr %r168, ptr null, ptr null, ptr null, ptr null)
  store ptr %r169, ptr %b_state
  br label %done157
no157:
  br label %done157
done157:
  %r171 = load ptr, ptr %b_ch
  %r172 = call ptr @rt(i32 38, ptr %r171, ptr null, ptr null, ptr null, ptr null)
  %r173 = call i1 @truth(ptr %r172)
  br i1 %r173, label %yes170, label %no170
yes170:
  %r174 = load ptr, ptr %b_state
  %r175 = call ptr @rt(i32 73, ptr @s66, ptr null, ptr null, ptr null, ptr null)
  %r176 = call ptr @rt(i32 75, ptr %r175, ptr null, ptr null, ptr null, ptr null)
  store ptr %r176, ptr %b_state
  br label %done170
no170:
  br label %done170
done170:
  %r178 = load ptr, ptr %b_ch
  %r180 = call ptr @rt(i32 73, ptr @s179, ptr null, ptr null, ptr null, ptr null)
  %r181 = call ptr @rt(i32 8, ptr %r178, ptr %r180, ptr null, ptr null, ptr null)
  %r182 = call i1 @truth(ptr %r181)
  br i1 %r182, label %yes177, label %no177
yes177:
  %r183 = load ptr, ptr %b_state
  %r184 = call ptr @rt(i32 73, ptr @s131, ptr null, ptr null, ptr null, ptr null)
  %r185 = call ptr @rt(i32 75, ptr %r184, ptr null, ptr null, ptr null, ptr null)
  store ptr %r185, ptr %b_state
  br label %done177
no177:
  br label %done177
done177:
  %r187 = load ptr, ptr %b_ch
  %r188 = call ptr @rt(i32 73, ptr @s102, ptr null, ptr null, ptr null, ptr null)
  %r189 = call ptr @rt(i32 8, ptr %r187, ptr %r188, ptr null, ptr null, ptr null)
  %r190 = call i1 @truth(ptr %r189)
  br i1 %r190, label %yes186, label %no186
yes186:
  %r191 = load ptr, ptr %b_state
  %r192 = call ptr @rt(i32 73, ptr @s90, ptr null, ptr null, ptr null, ptr null)
  %r193 = call ptr @rt(i32 75, ptr %r192, ptr null, ptr null, ptr null, ptr null)
  store ptr %r193, ptr %b_state
  br label %done186
no186:
  br label %done186
done186:
  %r195 = load ptr, ptr %b_state
  %r196 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null)
  %r197 = call ptr @rt(i32 75, ptr %r196, ptr null, ptr null, ptr null, ptr null)
  %r198 = call ptr @rt(i32 8, ptr %r195, ptr %r197, ptr null, ptr null, ptr null)
  store ptr %r198, ptr %b_short_199
  %r200 = call i1 @truth(ptr %r198)
  br i1 %r200, label %rhs199, label %end199
rhs199:
  %r201 = load ptr, ptr %b_ch
  %r202 = call ptr @rt(i32 74, ptr %r201, ptr null, ptr null, ptr null, ptr null)
  %r203 = call ptr @rt(i32 73, ptr @s5, ptr null, ptr null, ptr null, ptr null)
  %r204 = call ptr @rt(i32 0, ptr %r202, ptr %r203, ptr null, ptr null, ptr null)
  store ptr %r204, ptr %b_short_199
  br label %end199
end199:
  %r205 = load ptr, ptr %b_short_199
  %r206 = call i1 @truth(ptr %r205)
  br i1 %r206, label %yes194, label %no194
yes194:
  %r207 = load ptr, ptr %b_tokens
  %r209 = call ptr @rt(i32 73, ptr @s208, ptr null, ptr null, ptr null, ptr null)
  %r210 = load ptr, ptr %b_ch
  %r211 = call ptr @rt(i32 3, ptr %r209, ptr %r210, ptr null, ptr null, ptr null)
  %r212 = call ptr @rt(i32 55, ptr %r207, ptr %r211, ptr null, ptr null, ptr null)
  br label %done194
no194:
  br label %done194
done194:
  br label %done151
no151:
  br label %done151
done151:
  %r213 = load ptr, ptr %b_index_9
  %r215 = call ptr @rt(i32 51, ptr @s214, ptr null, ptr null, ptr null, ptr null)
  %r216 = call ptr @rt(i32 3, ptr %r213, ptr %r215, ptr null, ptr null, ptr null)
  store ptr %r216, ptr %b_index_9
  br label %test9
exit9:
  %r217 = load ptr, ptr %b_tokens
  ret ptr %r217
after218:
  ret ptr null
error:
  ret ptr null
}
@s229 = private unnamed_addr constant [41 x i8] c"Usage: MiniTokenizer input.brz [--count]\00"
@s256 = private unnamed_addr constant [8 x i8] c"--count\00"
define ptr @event_start() {
  %b_paths = alloca ptr
  %b_tokens = alloca ptr
  %b_short_251 = alloca ptr
  %b_index_264 = alloca ptr
  %b_item = alloca ptr
  %r219 = call ptr @rt(i32 14, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r219, ptr %b_paths
  %r221 = load ptr, ptr %b_paths
  %r222 = call ptr @rt(i32 44, ptr %r221, ptr null, ptr null, ptr null, ptr null)
  %r223 = call ptr @rt(i32 51, ptr @s18, ptr null, ptr null, ptr null, ptr null)
  %r224 = call double @br_float(ptr %r222)
  %r225 = call double @br_float(ptr %r223)
  %r226 = fcmp oeq double %r224, %r225
  %r227 = call ptr @br_bool(i1 %r226)
  %r228 = call i1 @truth(ptr %r227)
  br i1 %r228, label %yes220, label %no220
yes220:
  %r230 = call ptr @rt(i32 73, ptr @s229, ptr null, ptr null, ptr null, ptr null)
  %r231 = call ptr @rt(i32 54, ptr %r230, ptr null, ptr null, ptr null, ptr null)
  br label %done220
no220:
  %r232 = load ptr, ptr %b_paths
  %r233 = call ptr @rt(i32 51, ptr @s18, ptr null, ptr null, ptr null, ptr null)
  %r234 = call ptr @rt(i32 31, ptr %r232, ptr %r233, ptr null, ptr null, ptr null)
  %r235 = call ptr @rt(i32 58, ptr %r234, ptr null, ptr null, ptr null, ptr null)
  %r237 = load ptr, ptr @br_error
  %r238 = icmp ne ptr %r237, null
  br i1 %r238, label %error, label %ok236
ok236:
  %r239 = call ptr @f_tokenize(ptr %r235)
  %r241 = load ptr, ptr @br_error
  %r242 = icmp ne ptr %r241, null
  br i1 %r242, label %error, label %ok240
ok240:
  store ptr %r239, ptr %b_tokens
  %r244 = load ptr, ptr %b_paths
  %r245 = call ptr @rt(i32 44, ptr %r244, ptr null, ptr null, ptr null, ptr null)
  %r246 = call ptr @rt(i32 51, ptr @s214, ptr null, ptr null, ptr null, ptr null)
  %r247 = call double @br_float(ptr %r245)
  %r248 = call double @br_float(ptr %r246)
  %r249 = fcmp ogt double %r247, %r248
  %r250 = call ptr @br_bool(i1 %r249)
  store ptr %r250, ptr %b_short_251
  %r252 = call i1 @truth(ptr %r250)
  br i1 %r252, label %rhs251, label %end251
rhs251:
  %r253 = load ptr, ptr %b_paths
  %r254 = call ptr @rt(i32 51, ptr @s214, ptr null, ptr null, ptr null, ptr null)
  %r255 = call ptr @rt(i32 31, ptr %r253, ptr %r254, ptr null, ptr null, ptr null)
  %r257 = call ptr @rt(i32 73, ptr @s256, ptr null, ptr null, ptr null, ptr null)
  %r258 = call ptr @rt(i32 8, ptr %r255, ptr %r257, ptr null, ptr null, ptr null)
  store ptr %r258, ptr %b_short_251
  br label %end251
end251:
  %r259 = load ptr, ptr %b_short_251
  %r260 = call i1 @truth(ptr %r259)
  br i1 %r260, label %yes243, label %no243
yes243:
  %r261 = load ptr, ptr %b_tokens
  %r262 = call ptr @rt(i32 44, ptr %r261, ptr null, ptr null, ptr null, ptr null)
  %r263 = call ptr @rt(i32 54, ptr %r262, ptr null, ptr null, ptr null, ptr null)
  br label %done243
no243:
  %r265 = load ptr, ptr %b_tokens
  %r266 = call ptr @rt(i32 68, ptr %r265, ptr null, ptr null, ptr null, ptr null)
  %r267 = call ptr @rt(i32 44, ptr %r266, ptr null, ptr null, ptr null, ptr null)
  %r268 = call ptr @rt(i32 51, ptr @s18, ptr null, ptr null, ptr null, ptr null)
  store ptr %r268, ptr %b_index_264
  br label %test264
test264:
  %r269 = load ptr, ptr %b_index_264
  %r270 = call ptr @rt(i32 6, ptr %r269, ptr %r267, ptr null, ptr null, ptr null)
  %r271 = call i1 @truth(ptr %r270)
  br i1 %r271, label %loop264, label %exit264
loop264:
  %r272 = load ptr, ptr %b_index_264
  %r273 = call ptr @rt(i32 34, ptr %r266, ptr %r272, ptr null, ptr null, ptr null)
  store ptr %r273, ptr %b_item
  %r274 = load ptr, ptr %b_item
  %r275 = call ptr @rt(i32 54, ptr %r274, ptr null, ptr null, ptr null, ptr null)
  %r276 = load ptr, ptr %b_index_264
  %r277 = call ptr @rt(i32 51, ptr @s214, ptr null, ptr null, ptr null, ptr null)
  %r278 = call ptr @rt(i32 3, ptr %r276, ptr %r277, ptr null, ptr null, ptr null)
  store ptr %r278, ptr %b_index_264
  br label %test264
exit264:
  br label %done243
done243:
  br label %done220
done220:
  ret ptr null
error:
  ret ptr null
}
define ptr @event_update(ptr %arg){ ret ptr null }
define ptr @event_draw(){ ret ptr null }
define ptr @event_collide(ptr %arg){ ret ptr null }
define ptr @event_packet(ptr %arg){ ret ptr null }
define i32 @br_game(){ ret i32 0 }
