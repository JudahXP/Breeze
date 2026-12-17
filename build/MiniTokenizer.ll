target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx14.0.0"
declare ptr @br_lambda(ptr,ptr)
declare ptr @br_apply(ptr,ptr)
declare ptr @br_transform(ptr,ptr,i1)
declare ptr @br_copy(ptr)
declare ptr @br_stack(ptr,ptr)
declare ptr @br_cstr(ptr)
declare ptr @br_string(ptr)
declare i64 @br_int(ptr)
declare ptr @br_integer(i64)
declare i64 @br_divisor(i64,i64)
declare i8 @br_byte(ptr,i64)
declare void @br_trace(ptr)
declare ptr @rt(i32,ptr,ptr,ptr,ptr,ptr,ptr)
declare i64 @br_size(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @br_items(ptr nocapture readonly) nounwind memory(argmem: read)
declare double @br_float(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @br_num(double)
declare ptr @br_bool(i1) nounwind memory(none)
declare i1 @truth(ptr nocapture readonly) nounwind memory(argmem: read)
declare ptr @root(ptr)
@br_error = external global ptr
define ptr @br_init() {

  ret ptr null
error:
  ret ptr zeroinitializer
}
define i1 @f_letter(i8 %p0) {
  %b_ch = alloca i8
  %b_short_4 = alloca ptr
  %b_short_11 = alloca ptr
  %b_short_16 = alloca ptr
  %b_short_24 = alloca ptr
  store i8 %p0, ptr %b_ch
  %r1 = load i8, ptr %b_ch
  %r2 = zext i8 %r1 to i64
  %r3 = icmp sge i64 %r2, 65
  %r5 = call ptr @br_bool(i1 %r3)
  store ptr %r5, ptr %b_short_4
  br i1 %r3, label %rhs4, label %end4
rhs4:
  %r6 = load i8, ptr %b_ch
  %r7 = zext i8 %r6 to i64
  %r8 = icmp sle i64 %r7, 90
  %r9 = call ptr @br_bool(i1 %r8)
  store ptr %r9, ptr %b_short_4
  br label %end4
end4:
  %r10 = load ptr, ptr %b_short_4
  store ptr %r10, ptr %b_short_11
  %r12 = call i1 @truth(ptr %r10)
  br i1 %r12, label %end11, label %rhs11
rhs11:
  %r13 = load i8, ptr %b_ch
  %r14 = zext i8 %r13 to i64
  %r15 = icmp sge i64 %r14, 97
  %r17 = call ptr @br_bool(i1 %r15)
  store ptr %r17, ptr %b_short_16
  br i1 %r15, label %rhs16, label %end16
rhs16:
  %r18 = load i8, ptr %b_ch
  %r19 = zext i8 %r18 to i64
  %r20 = icmp sle i64 %r19, 122
  %r21 = call ptr @br_bool(i1 %r20)
  store ptr %r21, ptr %b_short_16
  br label %end16
end16:
  %r22 = load ptr, ptr %b_short_16
  store ptr %r22, ptr %b_short_11
  br label %end11
end11:
  %r23 = load ptr, ptr %b_short_11
  store ptr %r23, ptr %b_short_24
  %r25 = call i1 @truth(ptr %r23)
  br i1 %r25, label %end24, label %rhs24
rhs24:
  %r26 = load i8, ptr %b_ch
  %r27 = zext i8 %r26 to i64
  %r28 = icmp eq i64 %r27, 95
  %r29 = call ptr @br_bool(i1 %r28)
  store ptr %r29, ptr %b_short_24
  br label %end24
end24:
  %r30 = load ptr, ptr %b_short_24
  %r31 = call i1 @truth(ptr %r30)
  ret i1 %r31
after32:
  ret i1 zeroinitializer
error:
  ret i1 zeroinitializer
}
define i1 @f_digit(i8 %p0) {
  %b_ch = alloca i8
  %b_short_36 = alloca ptr
  store i8 %p0, ptr %b_ch
  %r33 = load i8, ptr %b_ch
  %r34 = zext i8 %r33 to i64
  %r35 = icmp sge i64 %r34, 48
  %r37 = call ptr @br_bool(i1 %r35)
  store ptr %r37, ptr %b_short_36
  br i1 %r35, label %rhs36, label %end36
rhs36:
  %r38 = load i8, ptr %b_ch
  %r39 = zext i8 %r38 to i64
  %r40 = icmp sle i64 %r39, 57
  %r41 = call ptr @br_bool(i1 %r40)
  store ptr %r41, ptr %b_short_36
  br label %end36
end36:
  %r42 = load ptr, ptr %b_short_36
  %r43 = call i1 @truth(ptr %r42)
  ret i1 %r43
after44:
  ret i1 zeroinitializer
error:
  ret i1 zeroinitializer
}
@s51 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:11 in f_tokenize\00"
@s69 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:16 in f_tokenize\00"
@s78 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:17 in f_tokenize\00"
@s94 = private unnamed_addr constant [6 x i8] c"word \00"
@s105 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:19 in f_tokenize\00"
@s114 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:21 in f_tokenize\00"
@s123 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:22 in f_tokenize\00"
@s127 = private unnamed_addr constant [9 x i8] c"integer \00"
@s138 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:24 in f_tokenize\00"
@s165 = private unnamed_addr constant [6 x i8] c"false\00"
@s203 = private unnamed_addr constant [5 x i8] c"true\00"
@s209 = private unnamed_addr constant [8 x i8] c"string \00"
@s220 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:40 in f_tokenize\00"
@s242 = private unnamed_addr constant [8 x i8] c"symbol \00"
@s253 = private unnamed_addr constant [35 x i8] c"MiniTokenizer.brz:43 in f_tokenize\00"
define ptr @f_tokenize(ptr %p0) {
  %b_source = alloca ptr
  %b_tokens = alloca ptr
  %b_i = alloca i64
  %b_limit = alloca i64
  %b_start = alloca i64
  %b_ch = alloca i8
  %b_short_79 = alloca ptr
  %b_short_149 = alloca ptr
  %b_closed = alloca i1
  %b_short_172 = alloca ptr
  %b_current = alloca i8
  %b_short_188 = alloca ptr
  %b_short_227 = alloca ptr
  %b_short_232 = alloca ptr
  store ptr %p0, ptr %b_source
  %r45 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r45, ptr %b_tokens
  store i64 0, ptr %b_i
  %r46 = load ptr, ptr %b_source
  %r47 = call ptr @rt(i32 44, ptr %r46, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r49 = load ptr, ptr @br_error
  %r50 = icmp ne ptr %r49, null
  br i1 %r50, label %traceok48, label %ok48
traceok48:
  call void @br_trace(ptr @s51)
  br label %error
ok48:
  %r52 = call i64 @br_int(ptr %r47)
  store i64 %r52, ptr %b_limit
  br label %test53
test53:
  %r54 = load i64, ptr %b_i
  %r55 = load i64, ptr %b_limit
  %r56 = icmp slt i64 %r54, %r55
  br i1 %r56, label %loop53, label %exit53
loop53:
  %r57 = load i64, ptr %b_i
  store i64 %r57, ptr %b_start
  %r58 = load ptr, ptr %b_source
  %r59 = load i64, ptr %b_i
  %r60 = call i8 @br_byte(ptr %r58,i64 %r59)
  store i8 %r60, ptr %b_ch
  %r61 = load i64, ptr %b_i
  %r62 = add i64 %r61, 1
  store i64 %r62, ptr %b_i
  %r64 = load i8, ptr %b_ch
  %r65 = call i1 @f_letter(i8 %r64)
  %r67 = load ptr, ptr @br_error
  %r68 = icmp ne ptr %r67, null
  br i1 %r68, label %traceok66, label %ok66
traceok66:
  call void @br_trace(ptr @s69)
  br label %error
ok66:
  br i1 %r65, label %yes63, label %no63
yes63:
  br label %test70
test70:
  %r71 = load ptr, ptr %b_source
  %r72 = load i64, ptr %b_i
  %r73 = call i8 @br_byte(ptr %r71,i64 %r72)
  %r74 = call i1 @f_letter(i8 %r73)
  %r76 = load ptr, ptr @br_error
  %r77 = icmp ne ptr %r76, null
  br i1 %r77, label %traceok75, label %ok75
traceok75:
  call void @br_trace(ptr @s78)
  br label %error
ok75:
  %r80 = call ptr @br_bool(i1 %r74)
  store ptr %r80, ptr %b_short_79
  br i1 %r74, label %end79, label %rhs79
rhs79:
  %r81 = load ptr, ptr %b_source
  %r82 = load i64, ptr %b_i
  %r83 = call i8 @br_byte(ptr %r81,i64 %r82)
  %r84 = call i1 @f_digit(i8 %r83)
  %r86 = load ptr, ptr @br_error
  %r87 = icmp ne ptr %r86, null
  br i1 %r87, label %traceok85, label %ok85
traceok85:
  call void @br_trace(ptr @s78)
  br label %error
ok85:
  %r88 = call ptr @br_bool(i1 %r84)
  store ptr %r88, ptr %b_short_79
  br label %end79
end79:
  %r89 = load ptr, ptr %b_short_79
  %r90 = call i1 @truth(ptr %r89)
  br i1 %r90, label %loop70, label %exit70
loop70:
  %r91 = load i64, ptr %b_i
  %r92 = add i64 %r91, 1
  store i64 %r92, ptr %b_i
  br label %test70
exit70:
  %r93 = load ptr, ptr %b_tokens
  %r95 = call ptr @rt(i32 73, ptr @s94, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r96 = load ptr, ptr %b_source
  %r97 = load i64, ptr %b_start
  %r98 = load i64, ptr %b_i
  %r99 = call ptr @br_integer(i64 %r97)
  %r100 = call ptr @br_integer(i64 %r98)
  %r101 = call ptr @rt(i32 67, ptr %r96, ptr %r99, ptr %r100, ptr null, ptr null, ptr null)
  %r103 = load ptr, ptr @br_error
  %r104 = icmp ne ptr %r103, null
  br i1 %r104, label %traceok102, label %ok102
traceok102:
  call void @br_trace(ptr @s105)
  br label %error
ok102:
  %r106 = call ptr @rt(i32 3, ptr %r95, ptr %r101, ptr null, ptr null, ptr null, ptr null)
  %r107 = call ptr @rt(i32 55, ptr %r93, ptr %r106, ptr null, ptr null, ptr null, ptr null)
  br label %done63
no63:
  %r109 = load i8, ptr %b_ch
  %r110 = call i1 @f_digit(i8 %r109)
  %r112 = load ptr, ptr @br_error
  %r113 = icmp ne ptr %r112, null
  br i1 %r113, label %traceok111, label %ok111
traceok111:
  call void @br_trace(ptr @s114)
  br label %error
ok111:
  br i1 %r110, label %yes108, label %no108
yes108:
  br label %test115
test115:
  %r116 = load ptr, ptr %b_source
  %r117 = load i64, ptr %b_i
  %r118 = call i8 @br_byte(ptr %r116,i64 %r117)
  %r119 = call i1 @f_digit(i8 %r118)
  %r121 = load ptr, ptr @br_error
  %r122 = icmp ne ptr %r121, null
  br i1 %r122, label %traceok120, label %ok120
traceok120:
  call void @br_trace(ptr @s123)
  br label %error
ok120:
  br i1 %r119, label %loop115, label %exit115
loop115:
  %r124 = load i64, ptr %b_i
  %r125 = add i64 %r124, 1
  store i64 %r125, ptr %b_i
  br label %test115
exit115:
  %r126 = load ptr, ptr %b_tokens
  %r128 = call ptr @rt(i32 73, ptr @s127, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r129 = load ptr, ptr %b_source
  %r130 = load i64, ptr %b_start
  %r131 = load i64, ptr %b_i
  %r132 = call ptr @br_integer(i64 %r130)
  %r133 = call ptr @br_integer(i64 %r131)
  %r134 = call ptr @rt(i32 67, ptr %r129, ptr %r132, ptr %r133, ptr null, ptr null, ptr null)
  %r136 = load ptr, ptr @br_error
  %r137 = icmp ne ptr %r136, null
  br i1 %r137, label %traceok135, label %ok135
traceok135:
  call void @br_trace(ptr @s138)
  br label %error
ok135:
  %r139 = call ptr @rt(i32 3, ptr %r128, ptr %r134, ptr null, ptr null, ptr null, ptr null)
  %r140 = call ptr @rt(i32 55, ptr %r126, ptr %r139, ptr null, ptr null, ptr null, ptr null)
  br label %done108
no108:
  %r142 = load i8, ptr %b_ch
  %r143 = zext i8 %r142 to i64
  %r144 = icmp eq i64 %r143, 35
  br i1 %r144, label %yes141, label %no141
yes141:
  br label %test145
test145:
  %r146 = load i64, ptr %b_i
  %r147 = load i64, ptr %b_limit
  %r148 = icmp slt i64 %r146, %r147
  %r150 = call ptr @br_bool(i1 %r148)
  store ptr %r150, ptr %b_short_149
  br i1 %r148, label %rhs149, label %end149
rhs149:
  %r151 = load ptr, ptr %b_source
  %r152 = load i64, ptr %b_i
  %r153 = call i8 @br_byte(ptr %r151,i64 %r152)
  %r154 = zext i8 %r153 to i64
  %r155 = icmp ne i64 %r154, 10
  %r156 = call ptr @br_bool(i1 %r155)
  store ptr %r156, ptr %b_short_149
  br label %end149
end149:
  %r157 = load ptr, ptr %b_short_149
  %r158 = call i1 @truth(ptr %r157)
  br i1 %r158, label %loop145, label %exit145
loop145:
  %r159 = load i64, ptr %b_i
  %r160 = add i64 %r159, 1
  store i64 %r160, ptr %b_i
  br label %test145
exit145:
  br label %done141
no141:
  %r162 = load i8, ptr %b_ch
  %r163 = zext i8 %r162 to i64
  %r164 = icmp eq i64 %r163, 34
  br i1 %r164, label %yes161, label %no161
yes161:
  %r166 = call ptr @rt(i32 18, ptr @s165, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r167 = call i1 @truth(ptr %r166)
  store i1 %r167, ptr %b_closed
  br label %test168
test168:
  %r169 = load i64, ptr %b_i
  %r170 = load i64, ptr %b_limit
  %r171 = icmp slt i64 %r169, %r170
  %r173 = call ptr @br_bool(i1 %r171)
  store ptr %r173, ptr %b_short_172
  br i1 %r171, label %rhs172, label %end172
rhs172:
  %r174 = load i1, ptr %b_closed
  %r175 = call ptr @br_bool(i1 %r174)
  %r176 = call ptr @rt(i32 50, ptr %r175, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r176, ptr %b_short_172
  br label %end172
end172:
  %r177 = load ptr, ptr %b_short_172
  %r178 = call i1 @truth(ptr %r177)
  br i1 %r178, label %loop168, label %exit168
loop168:
  %r179 = load ptr, ptr %b_source
  %r180 = load i64, ptr %b_i
  %r181 = call i8 @br_byte(ptr %r179,i64 %r180)
  store i8 %r181, ptr %b_current
  %r182 = load i64, ptr %b_i
  %r183 = add i64 %r182, 1
  store i64 %r183, ptr %b_i
  %r185 = load i8, ptr %b_current
  %r186 = zext i8 %r185 to i64
  %r187 = icmp eq i64 %r186, 92
  %r189 = call ptr @br_bool(i1 %r187)
  store ptr %r189, ptr %b_short_188
  br i1 %r187, label %rhs188, label %end188
rhs188:
  %r190 = load i64, ptr %b_i
  %r191 = load i64, ptr %b_limit
  %r192 = icmp slt i64 %r190, %r191
  %r193 = call ptr @br_bool(i1 %r192)
  store ptr %r193, ptr %b_short_188
  br label %end188
end188:
  %r194 = load ptr, ptr %b_short_188
  %r195 = call i1 @truth(ptr %r194)
  br i1 %r195, label %yes184, label %no184
yes184:
  %r196 = load i64, ptr %b_i
  %r197 = add i64 %r196, 1
  store i64 %r197, ptr %b_i
  br label %done184
no184:
  br label %done184
done184:
  %r199 = load i8, ptr %b_current
  %r200 = zext i8 %r199 to i64
  %r201 = icmp eq i64 %r200, 34
  br i1 %r201, label %yes198, label %no198
yes198:
  %r202 = load i1, ptr %b_closed
  %r204 = call ptr @rt(i32 18, ptr @s203, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r205 = call i1 @truth(ptr %r204)
  store i1 %r205, ptr %b_closed
  br label %done198
no198:
  br label %done198
done198:
  br label %test168
exit168:
  %r207 = load i1, ptr %b_closed
  br i1 %r207, label %yes206, label %no206
yes206:
  %r208 = load ptr, ptr %b_tokens
  %r210 = call ptr @rt(i32 73, ptr @s209, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r211 = load ptr, ptr %b_source
  %r212 = load i64, ptr %b_start
  %r213 = load i64, ptr %b_i
  %r214 = call ptr @br_integer(i64 %r212)
  %r215 = call ptr @br_integer(i64 %r213)
  %r216 = call ptr @rt(i32 67, ptr %r211, ptr %r214, ptr %r215, ptr null, ptr null, ptr null)
  %r218 = load ptr, ptr @br_error
  %r219 = icmp ne ptr %r218, null
  br i1 %r219, label %traceok217, label %ok217
traceok217:
  call void @br_trace(ptr @s220)
  br label %error
ok217:
  %r221 = call ptr @rt(i32 3, ptr %r210, ptr %r216, ptr null, ptr null, ptr null, ptr null)
  %r222 = call ptr @rt(i32 55, ptr %r208, ptr %r221, ptr null, ptr null, ptr null, ptr null)
  br label %done206
no206:
  br label %done206
done206:
  br label %done161
no161:
  %r224 = load i8, ptr %b_ch
  %r225 = zext i8 %r224 to i64
  %r226 = icmp ne i64 %r225, 32
  %r228 = call ptr @br_bool(i1 %r226)
  store ptr %r228, ptr %b_short_227
  br i1 %r226, label %rhs227, label %end227
rhs227:
  %r229 = load i8, ptr %b_ch
  %r230 = zext i8 %r229 to i64
  %r231 = icmp slt i64 %r230, 9
  %r233 = call ptr @br_bool(i1 %r231)
  store ptr %r233, ptr %b_short_232
  br i1 %r231, label %end232, label %rhs232
rhs232:
  %r234 = load i8, ptr %b_ch
  %r235 = zext i8 %r234 to i64
  %r236 = icmp sgt i64 %r235, 13
  %r237 = call ptr @br_bool(i1 %r236)
  store ptr %r237, ptr %b_short_232
  br label %end232
end232:
  %r238 = load ptr, ptr %b_short_232
  store ptr %r238, ptr %b_short_227
  br label %end227
end227:
  %r239 = load ptr, ptr %b_short_227
  %r240 = call i1 @truth(ptr %r239)
  br i1 %r240, label %yes223, label %no223
yes223:
  %r241 = load ptr, ptr %b_tokens
  %r243 = call ptr @rt(i32 73, ptr @s242, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r244 = load ptr, ptr %b_source
  %r245 = load i64, ptr %b_start
  %r246 = load i64, ptr %b_i
  %r247 = call ptr @br_integer(i64 %r245)
  %r248 = call ptr @br_integer(i64 %r246)
  %r249 = call ptr @rt(i32 67, ptr %r244, ptr %r247, ptr %r248, ptr null, ptr null, ptr null)
  %r251 = load ptr, ptr @br_error
  %r252 = icmp ne ptr %r251, null
  br i1 %r252, label %traceok250, label %ok250
traceok250:
  call void @br_trace(ptr @s253)
  br label %error
ok250:
  %r254 = call ptr @rt(i32 3, ptr %r243, ptr %r249, ptr null, ptr null, ptr null, ptr null)
  %r255 = call ptr @rt(i32 55, ptr %r241, ptr %r254, ptr null, ptr null, ptr null, ptr null)
  br label %done223
no223:
  br label %done223
done223:
  br label %done161
done161:
  br label %done141
done141:
  br label %done108
done108:
  br label %done63
done63:
  br label %test53
exit53:
  %r256 = load ptr, ptr %b_tokens
  ret ptr %r256
after257:
  ret ptr null
error:
  ret ptr zeroinitializer
}
@s265 = private unnamed_addr constant [36 x i8] c"MiniTokenizer.brz:48 in event_start\00"
@s266 = private unnamed_addr constant [2 x i8] c"0\00"
@s273 = private unnamed_addr constant [41 x i8] c"Usage: MiniTokenizer input.brz [--count]\00"
@s282 = private unnamed_addr constant [36 x i8] c"MiniTokenizer.brz:51 in event_start\00"
@s297 = private unnamed_addr constant [36 x i8] c"MiniTokenizer.brz:52 in event_start\00"
@s298 = private unnamed_addr constant [2 x i8] c"1\00"
@s312 = private unnamed_addr constant [8 x i8] c"--count\00"
@s322 = private unnamed_addr constant [36 x i8] c"MiniTokenizer.brz:53 in event_start\00"
define ptr @event_start() {
  %b_paths = alloca ptr
  %b_tokens = alloca ptr
  %b_short_304 = alloca ptr
  %index324 = alloca i64
  %b_item = alloca ptr
  %r258 = call ptr @rt(i32 14, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r258, ptr %b_paths
  %r260 = load ptr, ptr %b_paths
  %r261 = call ptr @rt(i32 44, ptr %r260, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r263 = load ptr, ptr @br_error
  %r264 = icmp ne ptr %r263, null
  br i1 %r264, label %traceok262, label %ok262
traceok262:
  call void @br_trace(ptr @s265)
  br label %error
ok262:
  %r267 = call ptr @rt(i32 51, ptr @s266, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r268 = call double @br_float(ptr %r261)
  %r269 = call double @br_float(ptr %r267)
  %r270 = fcmp oeq double %r268, %r269
  %r271 = call ptr @br_bool(i1 %r270)
  %r272 = call i1 @truth(ptr %r271)
  br i1 %r272, label %yes259, label %no259
yes259:
  %r274 = call ptr @rt(i32 73, ptr @s273, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r275 = call ptr @rt(i32 54, ptr %r274, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done259
no259:
  %r276 = load ptr, ptr %b_paths
  %r277 = call ptr @rt(i32 51, ptr @s266, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r278 = call ptr @rt(i32 34, ptr %r276, ptr %r277, ptr null, ptr null, ptr null, ptr null)
  %r280 = load ptr, ptr @br_error
  %r281 = icmp ne ptr %r280, null
  br i1 %r281, label %traceok279, label %ok279
traceok279:
  call void @br_trace(ptr @s282)
  br label %error
ok279:
  %r283 = call ptr @rt(i32 58, ptr %r278, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r285 = load ptr, ptr @br_error
  %r286 = icmp ne ptr %r285, null
  br i1 %r286, label %traceok284, label %ok284
traceok284:
  call void @br_trace(ptr @s282)
  br label %error
ok284:
  %r287 = call ptr @f_tokenize(ptr %r283)
  %r289 = load ptr, ptr @br_error
  %r290 = icmp ne ptr %r289, null
  br i1 %r290, label %traceok288, label %ok288
traceok288:
  call void @br_trace(ptr @s282)
  br label %error
ok288:
  store ptr %r287, ptr %b_tokens
  %r292 = load ptr, ptr %b_paths
  %r293 = call ptr @rt(i32 44, ptr %r292, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r295 = load ptr, ptr @br_error
  %r296 = icmp ne ptr %r295, null
  br i1 %r296, label %traceok294, label %ok294
traceok294:
  call void @br_trace(ptr @s297)
  br label %error
ok294:
  %r299 = call ptr @rt(i32 51, ptr @s298, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r300 = call double @br_float(ptr %r293)
  %r301 = call double @br_float(ptr %r299)
  %r302 = fcmp ogt double %r300, %r301
  %r303 = call ptr @br_bool(i1 %r302)
  store ptr %r303, ptr %b_short_304
  %r305 = call i1 @truth(ptr %r303)
  br i1 %r305, label %rhs304, label %end304
rhs304:
  %r306 = load ptr, ptr %b_paths
  %r307 = call ptr @rt(i32 51, ptr @s298, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r308 = call ptr @rt(i32 34, ptr %r306, ptr %r307, ptr null, ptr null, ptr null, ptr null)
  %r310 = load ptr, ptr @br_error
  %r311 = icmp ne ptr %r310, null
  br i1 %r311, label %traceok309, label %ok309
traceok309:
  call void @br_trace(ptr @s297)
  br label %error
ok309:
  %r313 = call ptr @rt(i32 73, ptr @s312, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r314 = call ptr @rt(i32 8, ptr %r308, ptr %r313, ptr null, ptr null, ptr null, ptr null)
  store ptr %r314, ptr %b_short_304
  br label %end304
end304:
  %r315 = load ptr, ptr %b_short_304
  %r316 = call i1 @truth(ptr %r315)
  br i1 %r316, label %yes291, label %no291
yes291:
  %r317 = load ptr, ptr %b_tokens
  %r318 = call ptr @rt(i32 44, ptr %r317, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r320 = load ptr, ptr @br_error
  %r321 = icmp ne ptr %r320, null
  br i1 %r321, label %traceok319, label %ok319
traceok319:
  call void @br_trace(ptr @s322)
  br label %error
ok319:
  %r323 = call ptr @rt(i32 54, ptr %r318, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done291
no291:
  %r325 = load ptr, ptr %b_tokens
  %r326 = call ptr @rt(i32 68, ptr %r325, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r327 = call i64 @br_size(ptr %r326)
  %r328 = call ptr @br_items(ptr %r326)
  store i64 0, ptr %index324
  br label %test324
test324:
  %r329 = load i64, ptr %index324
  %r330 = icmp ult i64 %r329, %r327
  br i1 %r330, label %loop324, label %exit324
loop324:
  %r331 = getelementptr inbounds ptr, ptr %r328, i64 %r329
  %r332 = load ptr, ptr %r331
  store ptr %r332, ptr %b_item
  %r333 = load ptr, ptr %b_item
  %r334 = call ptr @rt(i32 54, ptr %r333, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r335 = load i64, ptr %index324
  %r336 = add nuw i64 %r335, 1
  store i64 %r336, ptr %index324
  br label %test324
exit324:
  br label %done291
done291:
  br label %done259
done259:
  ret ptr null
error:
  ret ptr zeroinitializer
}
define ptr @event_update(ptr %arg){ ret ptr null }
define ptr @event_draw(){ ret ptr null }
define ptr @event_collide(ptr %arg){ ret ptr null }
define ptr @event_packet(ptr %arg){ ret ptr null }
define i32 @br_game(){ ret i32 0 }
