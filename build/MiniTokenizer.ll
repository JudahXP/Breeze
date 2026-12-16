target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx14.0.0"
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
  ret ptr null
}
@s2 = private unnamed_addr constant [5 x i8] c"Idle\00"
@s4 = private unnamed_addr constant [1 x i8] c"\00"
@s6 = private unnamed_addr constant [6 x i8] c"false\00"
@s10 = private unnamed_addr constant [2 x i8] c"\0A\00"
@s26 = private unnamed_addr constant [5 x i8] c"Word\00"
@s41 = private unnamed_addr constant [2 x i8] c"_\00"
@s51 = private unnamed_addr constant [5 x i8] c"true\00"
@s54 = private unnamed_addr constant [6 x i8] c"word \00"
@s62 = private unnamed_addr constant [8 x i8] c"Integer\00"
@s77 = private unnamed_addr constant [9 x i8] c"integer \00"
@s85 = private unnamed_addr constant [7 x i8] c"Quoted\00"
@s97 = private unnamed_addr constant [2 x i8] c"\22\00"
@s107 = private unnamed_addr constant [8 x i8] c"string \00"
@s116 = private unnamed_addr constant [2 x i8] c"\5C\00"
@s125 = private unnamed_addr constant [8 x i8] c"Comment\00"
@s170 = private unnamed_addr constant [2 x i8] c"#\00"
@s196 = private unnamed_addr constant [8 x i8] c"symbol \00"
define ptr @f_tokenize(ptr %p0) {
  %b_source = alloca ptr
  %b_tokens = alloca ptr
  %b_state = alloca ptr
  %b_token = alloca ptr
  %b_escaped = alloca ptr
  %index8 = alloca i64
  %b_ch = alloca ptr
  %b_consume = alloca ptr
  %b_short_33 = alloca ptr
  %b_short_38 = alloca ptr
  %b_short_100 = alloca ptr
  %b_short_119 = alloca ptr
  %b_short_153 = alloca ptr
  %b_short_187 = alloca ptr
  store ptr %p0, ptr %b_source
  %r1 = call ptr @rt(i32 45, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r1, ptr %b_tokens
  %r3 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r3, ptr %b_state
  %r5 = call ptr @rt(i32 73, ptr @s4, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r5, ptr %b_token
  %r7 = call ptr @rt(i32 18, ptr @s6, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r7, ptr %b_escaped
  %r9 = load ptr, ptr %b_source
  %r11 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r12 = call ptr @rt(i32 3, ptr %r9, ptr %r11, ptr null, ptr null, ptr null, ptr null)
  %r13 = call ptr @rt(i32 73, ptr @s4, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r14 = call ptr @rt(i32 69, ptr %r12, ptr %r13, ptr null, ptr null, ptr null, ptr null)
  %r15 = call ptr @rt(i32 68, ptr %r14, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r16 = call i64 @br_size(ptr %r15)
  %r17 = call ptr @br_items(ptr %r15)
  store i64 0, ptr %index8
  br label %test8
test8:
  %r18 = load i64, ptr %index8
  %r19 = icmp ult i64 %r18, %r16
  br i1 %r19, label %loop8, label %exit8
loop8:
  %r20 = getelementptr inbounds ptr, ptr %r17, i64 %r18
  %r21 = load ptr, ptr %r20
  store ptr %r21, ptr %b_ch
  %r22 = call ptr @rt(i32 18, ptr @s6, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r22, ptr %b_consume
  %r23 = load ptr, ptr %b_state
  %r27 = call ptr @rt(i32 73, ptr @s26, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r28 = call ptr @rt(i32 72, ptr %r23, ptr %r27, ptr null, ptr null, ptr null, ptr null)
  %r29 = call i1 @truth(ptr %r28)
  br i1 %r29, label %case25, label %skip25
case25:
  %r31 = load ptr, ptr %b_ch
  %r32 = call ptr @rt(i32 37, ptr %r31, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r32, ptr %b_short_33
  %r34 = call i1 @truth(ptr %r32)
  br i1 %r34, label %end33, label %rhs33
rhs33:
  %r35 = load ptr, ptr %b_ch
  %r36 = call ptr @rt(i32 38, ptr %r35, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r36, ptr %b_short_33
  br label %end33
end33:
  %r37 = load ptr, ptr %b_short_33
  store ptr %r37, ptr %b_short_38
  %r39 = call i1 @truth(ptr %r37)
  br i1 %r39, label %end38, label %rhs38
rhs38:
  %r40 = load ptr, ptr %b_ch
  %r42 = call ptr @rt(i32 73, ptr @s41, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r43 = call ptr @rt(i32 8, ptr %r40, ptr %r42, ptr null, ptr null, ptr null, ptr null)
  store ptr %r43, ptr %b_short_38
  br label %end38
end38:
  %r44 = load ptr, ptr %b_short_38
  %r45 = call i1 @truth(ptr %r44)
  br i1 %r45, label %yes30, label %no30
yes30:
  %r46 = load ptr, ptr %b_token
  %r47 = load ptr, ptr %b_token
  %r48 = load ptr, ptr %b_ch
  %r49 = call ptr @rt(i32 3, ptr %r47, ptr %r48, ptr null, ptr null, ptr null, ptr null)
  store ptr %r49, ptr %b_token
  %r50 = load ptr, ptr %b_consume
  %r52 = call ptr @rt(i32 18, ptr @s51, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r52, ptr %b_consume
  br label %done30
no30:
  %r53 = load ptr, ptr %b_tokens
  %r55 = call ptr @rt(i32 73, ptr @s54, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r56 = load ptr, ptr %b_token
  %r57 = call ptr @rt(i32 3, ptr %r55, ptr %r56, ptr null, ptr null, ptr null, ptr null)
  %r58 = call ptr @rt(i32 55, ptr %r53, ptr %r57, ptr null, ptr null, ptr null, ptr null)
  %r59 = load ptr, ptr %b_state
  %r60 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r60, ptr %b_state
  br label %done30
done30:
  br label %matched24
skip25:
  %r63 = call ptr @rt(i32 73, ptr @s62, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r64 = call ptr @rt(i32 72, ptr %r23, ptr %r63, ptr null, ptr null, ptr null, ptr null)
  %r65 = call i1 @truth(ptr %r64)
  br i1 %r65, label %case61, label %skip61
case61:
  %r67 = load ptr, ptr %b_ch
  %r68 = call ptr @rt(i32 38, ptr %r67, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r69 = call i1 @truth(ptr %r68)
  br i1 %r69, label %yes66, label %no66
yes66:
  %r70 = load ptr, ptr %b_token
  %r71 = load ptr, ptr %b_token
  %r72 = load ptr, ptr %b_ch
  %r73 = call ptr @rt(i32 3, ptr %r71, ptr %r72, ptr null, ptr null, ptr null, ptr null)
  store ptr %r73, ptr %b_token
  %r74 = load ptr, ptr %b_consume
  %r75 = call ptr @rt(i32 18, ptr @s51, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r75, ptr %b_consume
  br label %done66
no66:
  %r76 = load ptr, ptr %b_tokens
  %r78 = call ptr @rt(i32 73, ptr @s77, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r79 = load ptr, ptr %b_token
  %r80 = call ptr @rt(i32 3, ptr %r78, ptr %r79, ptr null, ptr null, ptr null, ptr null)
  %r81 = call ptr @rt(i32 55, ptr %r76, ptr %r80, ptr null, ptr null, ptr null, ptr null)
  %r82 = load ptr, ptr %b_state
  %r83 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r83, ptr %b_state
  br label %done66
done66:
  br label %matched24
skip61:
  %r86 = call ptr @rt(i32 73, ptr @s85, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r87 = call ptr @rt(i32 72, ptr %r23, ptr %r86, ptr null, ptr null, ptr null, ptr null)
  %r88 = call i1 @truth(ptr %r87)
  br i1 %r88, label %case84, label %skip84
case84:
  %r89 = load ptr, ptr %b_consume
  %r90 = call ptr @rt(i32 18, ptr @s51, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r90, ptr %b_consume
  %r91 = load ptr, ptr %b_token
  %r92 = load ptr, ptr %b_token
  %r93 = load ptr, ptr %b_ch
  %r94 = call ptr @rt(i32 3, ptr %r92, ptr %r93, ptr null, ptr null, ptr null, ptr null)
  store ptr %r94, ptr %b_token
  %r96 = load ptr, ptr %b_ch
  %r98 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r99 = call ptr @rt(i32 8, ptr %r96, ptr %r98, ptr null, ptr null, ptr null, ptr null)
  store ptr %r99, ptr %b_short_100
  %r101 = call i1 @truth(ptr %r99)
  br i1 %r101, label %rhs100, label %end100
rhs100:
  %r102 = load ptr, ptr %b_escaped
  %r103 = call ptr @rt(i32 50, ptr %r102, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r103, ptr %b_short_100
  br label %end100
end100:
  %r104 = load ptr, ptr %b_short_100
  %r105 = call i1 @truth(ptr %r104)
  br i1 %r105, label %yes95, label %no95
yes95:
  %r106 = load ptr, ptr %b_tokens
  %r108 = call ptr @rt(i32 73, ptr @s107, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r109 = load ptr, ptr %b_token
  %r110 = call ptr @rt(i32 3, ptr %r108, ptr %r109, ptr null, ptr null, ptr null, ptr null)
  %r111 = call ptr @rt(i32 55, ptr %r106, ptr %r110, ptr null, ptr null, ptr null, ptr null)
  %r112 = load ptr, ptr %b_state
  %r113 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r113, ptr %b_state
  br label %done95
no95:
  br label %done95
done95:
  %r114 = load ptr, ptr %b_escaped
  %r115 = load ptr, ptr %b_ch
  %r117 = call ptr @rt(i32 73, ptr @s116, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r118 = call ptr @rt(i32 8, ptr %r115, ptr %r117, ptr null, ptr null, ptr null, ptr null)
  store ptr %r118, ptr %b_short_119
  %r120 = call i1 @truth(ptr %r118)
  br i1 %r120, label %rhs119, label %end119
rhs119:
  %r121 = load ptr, ptr %b_escaped
  %r122 = call ptr @rt(i32 50, ptr %r121, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r122, ptr %b_short_119
  br label %end119
end119:
  %r123 = load ptr, ptr %b_short_119
  store ptr %r123, ptr %b_escaped
  br label %matched24
skip84:
  %r126 = call ptr @rt(i32 73, ptr @s125, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r127 = call ptr @rt(i32 72, ptr %r23, ptr %r126, ptr null, ptr null, ptr null, ptr null)
  %r128 = call i1 @truth(ptr %r127)
  br i1 %r128, label %case124, label %skip124
case124:
  %r129 = load ptr, ptr %b_consume
  %r130 = call ptr @rt(i32 18, ptr @s51, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r130, ptr %b_consume
  %r132 = load ptr, ptr %b_ch
  %r133 = call ptr @rt(i32 73, ptr @s10, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r134 = call ptr @rt(i32 8, ptr %r132, ptr %r133, ptr null, ptr null, ptr null, ptr null)
  %r135 = call i1 @truth(ptr %r134)
  br i1 %r135, label %yes131, label %no131
yes131:
  %r136 = load ptr, ptr %b_state
  %r137 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r137, ptr %b_state
  br label %done131
no131:
  br label %done131
done131:
  br label %matched24
skip124:
  %r139 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r140 = call ptr @rt(i32 72, ptr %r23, ptr %r139, ptr null, ptr null, ptr null, ptr null)
  %r141 = call i1 @truth(ptr %r140)
  br i1 %r141, label %case138, label %skip138
case138:
  %r142 = load ptr, ptr %b_consume
  %r143 = call ptr @rt(i32 18, ptr @s6, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r143, ptr %b_consume
  br label %matched24
skip138:
  br label %matched24
matched24:
  %r145 = load ptr, ptr %b_consume
  %r146 = call ptr @rt(i32 50, ptr %r145, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r147 = call i1 @truth(ptr %r146)
  br i1 %r147, label %yes144, label %no144
yes144:
  %r148 = load ptr, ptr %b_token
  %r149 = load ptr, ptr %b_ch
  store ptr %r149, ptr %b_token
  %r151 = load ptr, ptr %b_ch
  %r152 = call ptr @rt(i32 37, ptr %r151, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r152, ptr %b_short_153
  %r154 = call i1 @truth(ptr %r152)
  br i1 %r154, label %end153, label %rhs153
rhs153:
  %r155 = load ptr, ptr %b_ch
  %r156 = call ptr @rt(i32 73, ptr @s41, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r157 = call ptr @rt(i32 8, ptr %r155, ptr %r156, ptr null, ptr null, ptr null, ptr null)
  store ptr %r157, ptr %b_short_153
  br label %end153
end153:
  %r158 = load ptr, ptr %b_short_153
  %r159 = call i1 @truth(ptr %r158)
  br i1 %r159, label %yes150, label %no150
yes150:
  %r160 = load ptr, ptr %b_state
  %r161 = call ptr @rt(i32 73, ptr @s26, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r161, ptr %b_state
  br label %done150
no150:
  br label %done150
done150:
  %r163 = load ptr, ptr %b_ch
  %r164 = call ptr @rt(i32 38, ptr %r163, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r165 = call i1 @truth(ptr %r164)
  br i1 %r165, label %yes162, label %no162
yes162:
  %r166 = load ptr, ptr %b_state
  %r167 = call ptr @rt(i32 73, ptr @s62, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r167, ptr %b_state
  br label %done162
no162:
  br label %done162
done162:
  %r169 = load ptr, ptr %b_ch
  %r171 = call ptr @rt(i32 73, ptr @s170, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r172 = call ptr @rt(i32 8, ptr %r169, ptr %r171, ptr null, ptr null, ptr null, ptr null)
  %r173 = call i1 @truth(ptr %r172)
  br i1 %r173, label %yes168, label %no168
yes168:
  %r174 = load ptr, ptr %b_state
  %r175 = call ptr @rt(i32 73, ptr @s125, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r175, ptr %b_state
  br label %done168
no168:
  br label %done168
done168:
  %r177 = load ptr, ptr %b_ch
  %r178 = call ptr @rt(i32 73, ptr @s97, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r179 = call ptr @rt(i32 8, ptr %r177, ptr %r178, ptr null, ptr null, ptr null, ptr null)
  %r180 = call i1 @truth(ptr %r179)
  br i1 %r180, label %yes176, label %no176
yes176:
  %r181 = load ptr, ptr %b_state
  %r182 = call ptr @rt(i32 73, ptr @s85, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r182, ptr %b_state
  br label %done176
no176:
  br label %done176
done176:
  %r184 = load ptr, ptr %b_state
  %r185 = call ptr @rt(i32 73, ptr @s2, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r186 = call ptr @rt(i32 8, ptr %r184, ptr %r185, ptr null, ptr null, ptr null, ptr null)
  store ptr %r186, ptr %b_short_187
  %r188 = call i1 @truth(ptr %r186)
  br i1 %r188, label %rhs187, label %end187
rhs187:
  %r189 = load ptr, ptr %b_ch
  %r190 = call ptr @rt(i32 74, ptr %r189, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r191 = call ptr @rt(i32 73, ptr @s4, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r192 = call ptr @rt(i32 0, ptr %r190, ptr %r191, ptr null, ptr null, ptr null, ptr null)
  store ptr %r192, ptr %b_short_187
  br label %end187
end187:
  %r193 = load ptr, ptr %b_short_187
  %r194 = call i1 @truth(ptr %r193)
  br i1 %r194, label %yes183, label %no183
yes183:
  %r195 = load ptr, ptr %b_tokens
  %r197 = call ptr @rt(i32 73, ptr @s196, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r198 = load ptr, ptr %b_ch
  %r199 = call ptr @rt(i32 3, ptr %r197, ptr %r198, ptr null, ptr null, ptr null, ptr null)
  %r200 = call ptr @rt(i32 55, ptr %r195, ptr %r199, ptr null, ptr null, ptr null, ptr null)
  br label %done183
no183:
  br label %done183
done183:
  br label %done144
no144:
  br label %done144
done144:
  %r201 = load i64, ptr %index8
  %r202 = add nuw i64 %r201, 1
  store i64 %r202, ptr %index8
  br label %test8
exit8:
  %r203 = load ptr, ptr %b_tokens
  ret ptr %r203
after204:
  ret ptr null
error:
  ret ptr null
}
@s209 = private unnamed_addr constant [2 x i8] c"0\00"
@s216 = private unnamed_addr constant [41 x i8] c"Usage: MiniTokenizer input.brz [--count]\00"
@s233 = private unnamed_addr constant [2 x i8] c"1\00"
@s244 = private unnamed_addr constant [8 x i8] c"--count\00"
define ptr @event_start() {
  %b_paths = alloca ptr
  %b_tokens = alloca ptr
  %b_short_239 = alloca ptr
  %index252 = alloca i64
  %b_item = alloca ptr
  %r205 = call ptr @rt(i32 14, ptr null, ptr null, ptr null, ptr null, ptr null, ptr null)
  store ptr %r205, ptr %b_paths
  %r207 = load ptr, ptr %b_paths
  %r208 = call ptr @rt(i32 44, ptr %r207, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r210 = call ptr @rt(i32 51, ptr @s209, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r211 = call double @br_float(ptr %r208)
  %r212 = call double @br_float(ptr %r210)
  %r213 = fcmp oeq double %r211, %r212
  %r214 = call ptr @br_bool(i1 %r213)
  %r215 = call i1 @truth(ptr %r214)
  br i1 %r215, label %yes206, label %no206
yes206:
  %r217 = call ptr @rt(i32 73, ptr @s216, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r218 = call ptr @rt(i32 54, ptr %r217, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done206
no206:
  %r219 = load ptr, ptr %b_paths
  %r220 = call ptr @rt(i32 51, ptr @s209, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r221 = call ptr @rt(i32 31, ptr %r219, ptr %r220, ptr null, ptr null, ptr null, ptr null)
  %r222 = call ptr @rt(i32 58, ptr %r221, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r224 = load ptr, ptr @br_error
  %r225 = icmp ne ptr %r224, null
  br i1 %r225, label %error, label %ok223
ok223:
  %r226 = call ptr @f_tokenize(ptr %r222)
  %r228 = load ptr, ptr @br_error
  %r229 = icmp ne ptr %r228, null
  br i1 %r229, label %error, label %ok227
ok227:
  store ptr %r226, ptr %b_tokens
  %r231 = load ptr, ptr %b_paths
  %r232 = call ptr @rt(i32 44, ptr %r231, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r234 = call ptr @rt(i32 51, ptr @s233, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r235 = call double @br_float(ptr %r232)
  %r236 = call double @br_float(ptr %r234)
  %r237 = fcmp ogt double %r235, %r236
  %r238 = call ptr @br_bool(i1 %r237)
  store ptr %r238, ptr %b_short_239
  %r240 = call i1 @truth(ptr %r238)
  br i1 %r240, label %rhs239, label %end239
rhs239:
  %r241 = load ptr, ptr %b_paths
  %r242 = call ptr @rt(i32 51, ptr @s233, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r243 = call ptr @rt(i32 31, ptr %r241, ptr %r242, ptr null, ptr null, ptr null, ptr null)
  %r245 = call ptr @rt(i32 73, ptr @s244, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r246 = call ptr @rt(i32 8, ptr %r243, ptr %r245, ptr null, ptr null, ptr null, ptr null)
  store ptr %r246, ptr %b_short_239
  br label %end239
end239:
  %r247 = load ptr, ptr %b_short_239
  %r248 = call i1 @truth(ptr %r247)
  br i1 %r248, label %yes230, label %no230
yes230:
  %r249 = load ptr, ptr %b_tokens
  %r250 = call ptr @rt(i32 44, ptr %r249, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r251 = call ptr @rt(i32 54, ptr %r250, ptr null, ptr null, ptr null, ptr null, ptr null)
  br label %done230
no230:
  %r253 = load ptr, ptr %b_tokens
  %r254 = call ptr @rt(i32 68, ptr %r253, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r255 = call i64 @br_size(ptr %r254)
  %r256 = call ptr @br_items(ptr %r254)
  store i64 0, ptr %index252
  br label %test252
test252:
  %r257 = load i64, ptr %index252
  %r258 = icmp ult i64 %r257, %r255
  br i1 %r258, label %loop252, label %exit252
loop252:
  %r259 = getelementptr inbounds ptr, ptr %r256, i64 %r257
  %r260 = load ptr, ptr %r259
  store ptr %r260, ptr %b_item
  %r261 = load ptr, ptr %b_item
  %r262 = call ptr @rt(i32 54, ptr %r261, ptr null, ptr null, ptr null, ptr null, ptr null)
  %r263 = load i64, ptr %index252
  %r264 = add nuw i64 %r263, 1
  store i64 %r264, ptr %index252
  br label %test252
exit252:
  br label %done230
done230:
  br label %done206
done206:
  ret ptr null
error:
  ret ptr null
}
define ptr @event_update(ptr %arg){ ret ptr null }
define ptr @event_draw(){ ret ptr null }
define ptr @event_collide(ptr %arg){ ret ptr null }
define ptr @event_packet(ptr %arg){ ret ptr null }
define i32 @br_game(){ ret i32 0 }
