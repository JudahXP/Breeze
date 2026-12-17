using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class NeonSynth : MonoBehaviour {
    static string show_optional(object x) => x==null ? "none" : show(x);
    static string show(object x) => x is bool ? ((bool)x ? "true":"false") : System.Convert.ToString(x,CultureInfo.InvariantCulture);
    static void log(string s) => Debug.Log(s);
    static double f_byte_at(string s,double i)=>i>=0&&i<s.Length?s[(int)i]:0;
    static double f_seconds() => Time.realtimeSinceStartupAsDouble;
    static double f_decimal(string s)=>double.Parse(s,CultureInfo.InvariantCulture);
    static string f_join_text(List<string> parts,string separator)=>string.Join(separator,parts);
    static void f_save_data(string key,string value){PlayerPrefs.SetString(key,value);PlayerPrefs.Save();}
    static string f_load_data(string key)=>PlayerPrefs.GetString(key,"");
    static string f_json_quote(string value){
        var result=new System.Text.StringBuilder("\"");
        foreach(char ch in value){
            if(ch<32)result.Append("\\u").Append(((int)ch).ToString("x4"));
            else{if(ch=='"'||ch=='\\')result.Append('\\');result.Append(ch);}
        }
        return result.Append('"').ToString();
    }
    static string f_json_unquote(string value){
        var result=new System.Text.StringBuilder();
        for(int i=0;i<value.Length;i++){
            char ch=value[i];
            if(ch<32)throw new System.Exception("Invalid JSON string");
            if(ch=='\\'){
                ch=value[++i];
                if(ch=='u'){ch=(char)System.Convert.ToInt32(value.Substring(i+1,4),16);i+=4;}
                else {int k="bfnrt".IndexOf(ch);if(k>=0)ch="\b\f\n\r\t"[k];}
            }
            result.Append(ch);
        }
        return result.ToString();
    }
    static double f_abs(double x) => System.Math.Abs(x);
    static double f_floor(double x) => System.Math.Floor(x);
    static double f_sin(double x) => System.Math.Sin(x);
    static double f_random(double a,double b) => Random.Range((float)a,(float)b);
    void f_move(double x,double y,double z) => transform.Translate((float)x,(float)y,(float)z);
    void f_rotate(double x,double y,double z) => transform.Rotate((float)x,(float)y,(float)z);
    static bool f_held(string key) {
#if ENABLE_INPUT_SYSTEM
        var pointer = UnityEngine.InputSystem.Pointer.current;
        if (pointer != null && pointer.press.isPressed &&
            steering(key,pointer.position.ReadValue().x)) return true;
        var keyboard = UnityEngine.InputSystem.Keyboard.current;
        if (keyboard == null) return false;
        if (key=="left" || key=="right" || key=="up" || key=="down") key+="Arrow";
        if (key=="return") key="enter";
        var control = keyboard[key] as UnityEngine.InputSystem.Controls.KeyControl;
        return control != null && control.isPressed;
#else
        return Input.GetKey(key) || (Input.GetMouseButton(0) && steering(key,Input.mousePosition.x));
#endif
    }
    static bool steering(string key,float x) =>
        key=="space" || key==(x<Screen.width/2f ? "left":"right");
    static Color parse(string s) {
        Color color;
        return ColorUtility.TryParseHtmlString(s,out color) ? color : Color.white;
    }
    static Rect area(double x,double y,double w,double h) {
        float scale=Mathf.Min(Screen.width/960f,Screen.height/540f);
        return new Rect((Screen.width-960*scale)/2+(float)x*scale,(Screen.height-540*scale)/2+(float)y*scale,(float)w*scale,(float)h*scale);
    }
    static void paintBox(double x,double y,double w,double h,string color) {
        var old=GUI.color;
        GUI.color=parse(color);
        GUI.DrawTexture(area(x,y,w,h),Texture2D.whiteTexture);
        GUI.color=old;
    }

    static void paintLabel(string text,double x,double y,double size,string color) {
        var style=new GUIStyle();
        style.fontSize=Mathf.Max(1,(int)area(0,0,0,size).height);
        style.fontStyle=FontStyle.Bold;
        style.normal.textColor=parse(color);
        GUI.Label(area(x,y,960,size*2),text,style);
    }
    static List<string> f_args() => new List<string>(System.Environment.GetCommandLineArgs()).GetRange(1,System.Environment.GetCommandLineArgs().Length-1);
    static string f_read_file(string p) => System.IO.File.ReadAllText(p);
    static void f_write_file(string p,string s) => System.IO.File.WriteAllText(p,s);
    static bool f_file_exists(string p) => System.IO.File.Exists(p);
    static double f_run_command(string cmd) {
        bool windows = System.IO.Path.DirectorySeparatorChar == (char)92;
        string quoted = ((char)34) + cmd.Replace("\"", "\\\"") + ((char)34);
        var info = new System.Diagnostics.ProcessStartInfo(windows ? "cmd" : "/bin/sh", (windows ? "/C " : "-c ") + quoted);
        info.UseShellExecute = false;
        using (var proc=System.Diagnostics.Process.Start(info)) { proc.WaitForExit(); return proc.ExitCode; }
    }
    static bool f_is_digit(string s) => s.Length==1 && s[0]>='0' && s[0]<='9';
    static bool f_is_alpha(string s) => s.Length==1 && ((s[0]>='a' && s[0]<='z') || (s[0]>='A' && s[0]<='Z'));
    static string m_trim(string s) => s.Trim();
    static List<string> m_split(string s,string sep) => sep=="" ? new List<char>(s).ConvertAll(c=>c.ToString()) : new List<string>(s.Split(new[]{sep},System.StringSplitOptions.None));
    static string m_slice(string s,double i,double j) => s.Substring((int)i,(int)j-(int)i);
    static string m_char_at(string s,double i) => i>=0 && i<s.Length ? s[(int)i].ToString() : "";
    static string m_replace(string s,string a,string b) => s.Replace(a,b);
    static bool m_contains(string s,string a) => s.Contains(a);
    static bool m_starts_with(string s,string a) => s.StartsWith(a,System.StringComparison.Ordinal);
    static bool m_ends_with(string s,string a) => s.EndsWith(a,System.StringComparison.Ordinal);
    static void m_push<T>(List<T> a,T x) => a.Add(x);
    static T m_pop<T>(List<T> a){T x=a[a.Count-1];a.RemoveAt(a.Count-1);return x;}
    static void m_remove<T>(List<T> a,T x) => a.Remove(x);
    static bool m_has<K,V>(Dictionary<K,V> d,K k) => d.ContainsKey(k);
    static void m_erase<K,V>(Dictionary<K,V> d,K k) => d.Remove(k);
    static List<K> m_keys<K,V>(Dictionary<K,V> d) => new List<K>(d.Keys);
    static Vector2 f_vec2(double x,double y) => new Vector2((float)x,(float)y);
    static Vector2 v_add(Vector2 a,Vector2 b) => a+b;
    static Vector2 v_sub(Vector2 a,Vector2 b) => a-b;
    static Vector2 v_mul(Vector2 a,Vector2 b) => Vector2.Scale(a,b);
    static Vector2 v_div(Vector2 a,Vector2 b) => new Vector2(a.x/b.x,a.y/b.y);
    static Vector2 v_scale(Vector2 a,double b) => a*(float)b;
    static Vector2 v_divide(Vector2 a,double b) => a/(float)b;
    static double m_length(Vector2 a) => a.magnitude;
    static double m_distance(Vector2 a,Vector2 b) => Vector2.Distance(a,b);
    static Vector2 m_normalized(Vector2 a) => a.normalized;
    static Vector3 f_vec3(double x,double y,double z) => new Vector3((float)x,(float)y,(float)z);
    static Vector3 v_add(Vector3 a,Vector3 b) => a+b;
    static Vector3 v_sub(Vector3 a,Vector3 b) => a-b;
    static Vector3 v_mul(Vector3 a,Vector3 b) => Vector3.Scale(a,b);
    static Vector3 v_div(Vector3 a,Vector3 b) => new Vector3(a.x/b.x,a.y/b.y,a.z/b.z);
    static Vector3 v_scale(Vector3 a,double b) => a*(float)b;
    static Vector3 v_divide(Vector3 a,double b) => a/(float)b;
    static double m_length(Vector3 a) => a.magnitude;
    static double m_distance(Vector3 a,Vector3 b) => Vector3.Distance(a,b);
    static Vector3 m_normalized(Vector3 a) => a.normalized;
public Sound b_hit;
public Sound b_missed;
public double b_best;
public double b_points;
public double b_lives;
public double b_phase;
public double b_clock;
public double b_glow;
public bool b_running;
public bool b_ready;
public string b_message;
void br_init() {

b_hit = f_load_sound("data:audio/wav;base64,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");
b_missed = f_load_sound("data:audio/mpeg;base64,//NAxAAOED4ofs6YJF7ZvbrtRGXwZ6VAgYmeapmIAOmmdDoZiAAyUXrNZPl38pkOc1Op5D/OYk0/yny/yn/yjvf/n9kH1QAQhZKMXkzBAE4MEE5s134ozqBZrMPATowtwkTW2E2g6OX/80LEIhDgRhgA37YEcMDZ4sAQ/LMwi/VWFemDvzkV/ZrV+6m7v+M/R6P/b/9mpTAguMso02FMDBiwyMwxA7UOHgi9jH2xCgwkMEzMEMA2jjJo3WBJugW1Q4fjGdJVf3jGb13uxWLd7Wr/80DEOhE4ShwA5/YE43b9lP/937Nu/9gyqEU0zCM44PgxS0XTM3ioVjiWVgUxjAMWMKdBPTBXAQI6bON3pTYn48cBDGeKS+xm+8IivDDmd/1fZ///9m/uxWn8h/s/+/5SMuS4NAENN//zQsRQEjBKHADv9gSWVjGsA9QxMrrqMw7GIjz8lzUoOjJsUzC8VzAgSACGICD1IK311TAaQMgwAgG7MDGGvjK7H1Y/WJiRMgQAOT/52NhCsMQ4q+YcQIVJRI0/T//u//+7////93/////zQMRjCwg+LADv+gD+pTA3AKMQQL82NdATwQeTs2/oW5MPJCRDgEBMonoUFY8JjEgDAwmQpu2Ji2n9/t/0f/t////2/7fRw96VBZBhGAsAOJggIT+YpvQEnQ+qiRgSInKYL4DgHj9J//NCxJEN4DosAP8yIL9HGvsZ94nYcEPrMaJaD19jH6UhH1+r/JVXen/V66v//f/Xc3u3fFkwiAGZMQvHyzWJpxY1NcHVMY2BnzCZwOA6AcTWYcMpAwwKAI6CQnJxupAZMKsBcqNXY8uK//NAxLUOoD4kAPf4ALkRlyloRdYLVsPVim1bkOIoTa3jki7YvmaJk3547N/raoVdZ9IzrFlMQU1FNC4xVVVVVVVVVQABtdv/tvtQXPMRmFORFZMPiMaVLYJjs4csNkge2GN7X3M1ZOL/80LE1RFwNiBS/vIgl3oXpb/07lXaWUo/6u7t09/+33JMQU1FNC4xqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqkKZWpDAJJN+SczUqDxy40IdMRBAMVdUOyqW2gEDTzvBbdJeHSr/80DE6xbwPhAA/zIgGvJZH87yv/6Pd///Evd2f7f66kxBTUU0LjGqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqv/zQsTcDiguSl7ukgSqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqv/zQMTcDdAyCFTm8ACqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqqq");
b_best = 0.0;
b_points = 0.0;
b_lives = 3.0;
b_phase = 0.0;
b_clock = 0.0;
b_glow = 0.0;
b_running = false;
b_ready = true;
b_message = "PRESS SPACE OR TAP TO START";
}
JsonValue f_JsonValue(string b_tag, string b_raw) {

JsonValue b_self = new JsonValue();
b_self.b_kind = "";
b_self.b_value = "";
b_self.b_items = new List<JsonValue>();
b_self.b_fields = new Dictionary<string,JsonValue>();
b_self.b_kind = b_tag;
b_self.b_value = b_raw;
return b_self;
}
public class JsonValue {
public string b_kind;
public string b_value;
public List<JsonValue> b_items;
public Dictionary<string,JsonValue> b_fields;
}
void f_json_expect(JsonValue b_v, string b_kind) {

if ((b_v.b_kind != b_kind)) {
throw new System.Exception(((("expected JSON " + b_kind) + ", got ") + b_v.b_kind));
}
}
string f_get_string(JsonValue b_v) {

f_json_expect(b_v, "string");
return b_v.b_value;
}
double f_get_number(JsonValue b_v) {

f_json_expect(b_v, "number");
return f_decimal(b_v.b_value);
}
bool f_get_bool(JsonValue b_v) {

f_json_expect(b_v, "bool");
return (b_v.b_value == "true");
}
List<JsonValue> f_get_list(JsonValue b_v) {

f_json_expect(b_v, "list");
return b_v.b_items;
}
Dictionary<string,JsonValue> f_get_map(JsonValue b_v) {

f_json_expect(b_v, "map");
return b_v.b_fields;
}
JsonReader f_JsonReader() {

JsonReader b_self = new JsonReader();
b_self.b_source = "";
b_self.b_pos = 0.0;
return b_self;
}
public class JsonReader {
public string b_source;
public double b_pos;
}
string f_JsonReader_ch(JsonReader b_self) {

return m_char_at(b_self.b_source, b_self.b_pos);
}
void f_JsonReader_skip(JsonReader b_self) {

while(((b_self.b_pos < ((double)b_self.b_source.Length)) && m_contains(" \r\n\t", f_JsonReader_ch(b_self)))){
b_self.b_pos = (b_self.b_pos + 1.0);
}
}
bool f_JsonReader_accept(JsonReader b_self, string b_token) {

bool b_ok = (f_JsonReader_ch(b_self) == b_token);
if (b_ok) {
b_self.b_pos = (b_self.b_pos + 1.0);
}
return b_ok;
}
void f_JsonReader_require(JsonReader b_self, string b_token) {

if ((!f_JsonReader_accept(b_self, b_token))) {
throw new System.Exception(((("expected " + b_token) + " at ") + show(b_self.b_pos)));
}
}
string f_JsonReader_quoted_text(JsonReader b_self) {

f_JsonReader_require(b_self, "\"");
double b_first = b_self.b_pos;
while(((b_self.b_pos < ((double)b_self.b_source.Length)) && (f_JsonReader_ch(b_self) != "\""))){
if (f_JsonReader_accept(b_self, "\\")) {
if ((f_JsonReader_ch(b_self) == "u")) {
b_self.b_pos = (b_self.b_pos + 1.0);
for(double i8=0,n8=f_floor(4.0);i8<n8;++i8){
if (((f_JsonReader_ch(b_self) == "") || (!m_contains("0123456789abcdefABCDEF", f_JsonReader_ch(b_self))))) {
throw new System.Exception("invalid JSON unicode escape");
}
b_self.b_pos = (b_self.b_pos + 1.0);
}
}
else {
if ((!m_contains("\"\\/bfnrt", f_JsonReader_ch(b_self)))) {
throw new System.Exception("invalid JSON escape");
}
b_self.b_pos = (b_self.b_pos + 1.0);
}
}
else {
b_self.b_pos = (b_self.b_pos + 1.0);
}
}
string b_raw = m_slice(b_self.b_source, b_first, b_self.b_pos);
f_JsonReader_require(b_self, "\"");
return f_json_unquote(b_raw);
}
void f_JsonReader_digits(JsonReader b_self) {

if ((!f_is_digit(f_JsonReader_ch(b_self)))) {
throw new System.Exception("expected JSON digit");
}
while(f_is_digit(f_JsonReader_ch(b_self))){
b_self.b_pos = (b_self.b_pos + 1.0);
}
}
JsonValue f_JsonReader_read(JsonReader b_self, double b_level) {

if ((b_level > 128.0)) {
throw new System.Exception("JSON nesting too deep");
}
f_JsonReader_skip(b_self);
JsonValue b_result = f_JsonValue("null", "null");
if (f_JsonReader_accept(b_self, "{")) {
b_result.b_kind = "map";
f_JsonReader_skip(b_self);
if ((!f_JsonReader_accept(b_self, "}"))) {
bool b_more = true;
while(b_more){
f_JsonReader_skip(b_self);
string b_key = f_JsonReader_quoted_text(b_self);
f_JsonReader_skip(b_self);
f_JsonReader_require(b_self, ":");
b_result.b_fields[b_key] = f_JsonReader_read(b_self, (b_level + 1.0));
f_JsonReader_skip(b_self);
b_more = f_JsonReader_accept(b_self, ",");
}
f_JsonReader_require(b_self, "}");
}
return b_result;
}
if (f_JsonReader_accept(b_self, "[")) {
b_result.b_kind = "list";
f_JsonReader_skip(b_self);
if ((!f_JsonReader_accept(b_self, "]"))) {
bool b_again = true;
while(b_again){
m_push(b_result.b_items, f_JsonReader_read(b_self, (b_level + 1.0)));
f_JsonReader_skip(b_self);
b_again = f_JsonReader_accept(b_self, ",");
}
f_JsonReader_require(b_self, "]");
}
return b_result;
}
if ((f_JsonReader_ch(b_self) == "\"")) {
return f_JsonValue("string", f_JsonReader_quoted_text(b_self));
}
double b_start = b_self.b_pos;
if (f_is_alpha(f_JsonReader_ch(b_self))) {
while(f_is_alpha(f_JsonReader_ch(b_self))){
b_self.b_pos = (b_self.b_pos + 1.0);
}
string b_word = m_slice(b_self.b_source, b_start, b_self.b_pos);
if ((b_word == "null")) {
return b_result;
}
if (((b_word == "true") || (b_word == "false"))) {
return f_JsonValue("bool", b_word);
}
throw new System.Exception("invalid JSON literal");
}
f_JsonReader_accept(b_self, "-");
if ((!f_JsonReader_accept(b_self, "0"))) {
f_JsonReader_digits(b_self);
}
if (f_JsonReader_accept(b_self, ".")) {
f_JsonReader_digits(b_self);
}
if ((f_JsonReader_accept(b_self, "e") || f_JsonReader_accept(b_self, "E"))) {
if ((!f_JsonReader_accept(b_self, "-"))) {
f_JsonReader_accept(b_self, "+");
}
f_JsonReader_digits(b_self);
}
return f_JsonValue("number", m_slice(b_self.b_source, b_start, b_self.b_pos));
}
JsonValue f_json_parse(string b_input) {

JsonReader b_reader = f_JsonReader();
b_reader.b_source = b_input;
JsonValue b_result = f_JsonReader_read(b_reader, 0.0);
f_JsonReader_skip(b_reader);
if ((b_reader.b_pos != ((double)b_input.Length))) {
throw new System.Exception("trailing JSON data");
}
return b_result;
}
string f_json_stringify(JsonValue b_v) {

List<string> b_parts = new List<string>{};
if ((b_v.b_kind == "map")) {
foreach(var b_key in m_keys(b_v.b_fields).ToArray()){
m_push(b_parts, ((f_json_quote(b_key) + ":") + f_json_stringify(b_v.b_fields[b_key])));
}
return (("{" + f_join_text(b_parts, ",")) + "}");
}
if ((b_v.b_kind == "list")) {
foreach(var b_item in b_v.b_items.ToArray()){
m_push(b_parts, f_json_stringify(b_item));
}
return (("[" + f_join_text(b_parts, ",")) + "]");
}
if ((b_v.b_kind == "string")) {
return f_json_quote(b_v.b_value);
}
return b_v.b_value;
}
double f_clamp(double b_value, double b_lo, double b_hi) {

double b_answer = b_value;
if ((b_answer < b_lo)) {
b_answer = b_lo;
}
if ((b_answer > b_hi)) {
b_answer = b_hi;
}
return b_answer;
}
double f_lerp(double b_a, double b_b, double b_t) {

return (b_a + ((b_b - b_a) * b_t));
}
void event_start() {

try {
string b_stored = f_load_data("neonsynth.json");
if ((b_stored != "")) {
b_best = f_get_number(f_get_map(f_json_parse(b_stored))["best"]);
}
} catch(System.Exception problem){
string b_problem = problem.Message;
log(show(b_problem));
}
}
void event_miss() {

f_play_sound(b_missed, 0.52);
b_lives = (b_lives - 1.0);
b_message = "MISS";
b_phase = 0.0;
if ((b_lives == 0.0)) {
b_running = false;
f_stop_music();
b_message = "SET OVER    /    SPACE TO REPLAY";
}
}
void event_update(double b_delta) {

b_clock = (b_clock + b_delta);
b_glow = f_clamp((b_glow - (b_delta * 3.0)), 0.0, 1.0);
if ((!f_held("space"))) {
b_ready = true;
}
if (b_running) {
b_phase = (b_phase + (b_delta * (1.0 + f_clamp((b_points * 0.01), 0.0, 0.55))));
if ((b_phase > 1.14)) {
event_miss();
}
}
if ((f_held("space") && b_ready)) {
b_ready = false;
if ((!b_running)) {
b_running = true;
b_lives = 3.0;
b_points = 0.0;
b_phase = 0.0;
b_message = "HIT THE MINT ZONE";
f_play_music("data:audio/ogg;base64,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", true, 0.45);
}
else {
if ((f_abs((b_phase - 1.0)) <= 0.14)) {
f_play_sound(b_hit, 0.7);
b_glow = 1.0;
b_message = "GOOD";
if ((f_abs((b_phase - 1.0)) < 0.055)) {
b_message = "PERFECT";
b_points = (b_points + 1.0);
}
b_points = (b_points + 1.0);
b_phase = 0.0;
if ((b_points > b_best)) {
b_best = b_points;
JsonValue b_record = f_JsonValue("map", "");
b_record.b_fields["best"] = f_JsonValue("number", show(b_best));
f_save_data("neonsynth.json", f_json_stringify(b_record));
}
}
else {
event_miss();
}
}
}
}
void event_draw() {

f_clear("#0c0b20");
f_draw_text("NEON SYNTH", 42.0, 33.0, 27.0, "#65ffde");
f_draw_text(((("SCORE   " + show(b_points)) + "        BEST   ") + show(b_best)), 643.0, 39.0, 20.0, "#ffffff");
double b_i = 0.0;
for(double i48=0,n48=f_floor(55.0);i48<n48;++i48){
double b_h = (8.0 + (f_abs((f_sin(((b_i * 0.27) + (b_clock * 4.0))) * f_sin(((b_i * 0.13) - (b_clock * 3.0))))) * (90.0 + (b_glow * 50.0))));
f_box((45.0 + (b_i * 16.0)), (220.0 - b_h), 9.0, b_h, "#6946d6");
f_box((45.0 + (b_i * 16.0)), (220.0 - b_h), 9.0, 5.0, "#eb91ff");
f_box((45.0 + (b_i * 16.0)), 230.0, 9.0, (b_h * 0.26), "#372366");
b_i = (b_i + 1.0);
}
f_box(44.0, 291.0, 872.0, 76.0, "#231f46");
f_box(44.0, 327.0, 872.0, 4.0, "#615595");
f_box(610.0, 291.0, 176.0, 76.0, "#116161");
f_box(610.0, 291.0, 176.0, 4.0, "#65ffde");
f_box(610.0, 363.0, 176.0, 4.0, "#65ffde");
f_box(697.0, 283.0, 3.0, 92.0, "#65ffde");
double b_cursor = (68.0 + (630.0 * b_phase));
f_box((b_cursor - 10.0), 301.0, 20.0, 56.0, "#ff578f");
f_box((b_cursor - 5.0), 308.0, 10.0, 42.0, "#fff7db");
if ((b_glow > 0.0)) {
f_box(610.0, 291.0, 176.0, (76.0 * b_glow), "#65ffde");
}
f_draw_text(b_message, 46.0, 409.0, 27.0, "#ffffff");
f_draw_text("SPACE   /   TAP", 46.0, 463.0, 17.0, "#a29acc");
double b_life = 0.0;
for(double i50=0,n50=f_floor(b_lives);i50<n50;++i50){
f_box((802.0 + (b_life * 40.0)), 420.0, 30.0, 14.0, "#ff578f");
b_life = (b_life + 1.0);
}
}
void Awake(){br_init();}

void Start(){event_start();}
void Update(){ event_update(Time.deltaTime); }
    // Build the scene before camera rendering and replay 2D commands in OnGUI.
    readonly List<System.Action> overlay = new List<System.Action>();
    readonly Dictionary<string,Texture2D> textures = new Dictionary<string,Texture2D>();
    readonly List<GameObject> shapes = new List<GameObject>();
    int used;
    Camera view;
    Light sun;
    string backdrop;
    void beginScene() { used=0; overlay.Clear(); backdrop=null; }
    void endScene() {
        for(int i=used;i<shapes.Count;i++) shapes[i].SetActive(false);
    }
    void OnGUI() {
        if(Event.current.type==EventType.Repaint)
            foreach(var draw in overlay) draw();
    }
    void f_box(double x,double y,double w,double h,string c) {
        overlay.Add(()=>paintBox(x,y,w,h,c));
    }
    void f_clear(string c) {
        backdrop=c;
        overlay.Add(()=>{if(!view)paintBox(0,0,960,540,c);});
    }
    void f_label(string s,double x,double y,double size,string c) {
        overlay.Add(()=>paintLabel(s,x,y,size,c));
    }
    void f_draw_text(string s,double x,double y,double size,string c) => f_label(s,x,y,size,c);
    string f_load_texture(string path) {
        if(!textures.ContainsKey(path)){
            var image=new Texture2D(2,2);
            var bytes=path.StartsWith("data:image/png;base64,") ?
                System.Convert.FromBase64String(path.Substring(22)) : System.IO.File.ReadAllBytes(path);
            if(!image.LoadImage(bytes)) throw new System.Exception("Invalid Breeze texture");
            image.filterMode=FilterMode.Point;
            textures.Add(path,image);
        }
        return path;
    }
    void f_draw_sprite(string path,double x,double y,double w,double h,double angle) {
        overlay.Add(()=>{
            var saved=GUI.matrix;
            var rect=area(x,y,w,h);
            GUIUtility.RotateAroundPivot((float)angle,rect.center);
            GUI.DrawTexture(rect,textures[path]);
            GUI.matrix=saved;
        });
    }
    static Vector3 world(Vector3 v) => new Vector3(v.x,v.y,-v.z);
    void f_set_camera_3d(Vector3 eye,Vector3 target,double fov) {
        if(!view){
            view=new GameObject("Breeze camera").AddComponent<Camera>();
            view.depth=100;
            view.nearClipPlane=.1f;
            view.farClipPlane=500;
            view.clearFlags=CameraClearFlags.SolidColor;
        }
        if(backdrop!=null)view.backgroundColor=parse(backdrop);
        view.fieldOfView=(float)fov;
        view.transform.position=world(eye);
        view.transform.LookAt(world(target));
        if(!sun)f_set_light_dir(new Vector3(-.45f,.9f,.5f));
    }
    void f_set_light_dir(Vector3 dir) {
        if(!sun){
            sun=new GameObject("Breeze sun").AddComponent<Light>();
            sun.type=LightType.Directional;
        }
        sun.transform.forward=-world(dir);
    }
    static void releaseShape(GameObject go) {
        if(go.name=="Mesh")Destroy(go.GetComponent<MeshFilter>().sharedMesh);
        Destroy(go.GetComponent<MeshRenderer>().sharedMaterial);
        Destroy(go);
    }
    GameObject shape(string kind,Vector3 p,Vector3 size,Vector3 r,string color) {
        if(used==shapes.Count)shapes.Add(null);
        var go=shapes[used];
        if(!go || go.name!=kind){
            if(go)releaseShape(go);
            if(kind=="Mesh"){
                go=new GameObject(kind);
                go.AddComponent<MeshFilter>().sharedMesh=new Mesh();
                go.AddComponent<MeshRenderer>();
            }else{
                go=GameObject.CreatePrimitive((PrimitiveType)System.Enum.Parse(typeof(PrimitiveType),kind));
                go.name=kind;
                Destroy(go.GetComponent<Collider>());
            }
            var shader=UnityEngine.Rendering.GraphicsSettings.currentRenderPipeline ?
                Shader.Find("Universal Render Pipeline/Lit") : Shader.Find("Standard");
            go.GetComponent<MeshRenderer>().sharedMaterial=new Material(shader);
            shapes[used]=go;
        }
        used++;
        go.SetActive(true);
        go.transform.position=world(p);
        go.transform.localScale=size;
        go.transform.rotation=Quaternion.AngleAxis(r.z,Vector3.forward)*
            Quaternion.AngleAxis(-r.y,Vector3.up)*Quaternion.AngleAxis(-r.x,Vector3.right);
        go.GetComponent<MeshRenderer>().sharedMaterial.color=parse(color);
        return go;
    }
    void f_draw_cube(Vector3 p,Vector3 size,Vector3 r,string c) => shape("Cube",p,size,r,c);
    void f_draw_plane(Vector3 p,Vector2 size,string c) => shape("Plane",p,new Vector3(size.x/10,1,size.y/10),Vector3.zero,c);
    void f_draw_sphere(Vector3 p,double radius,string c) => shape("Sphere",p,Vector3.one*(float)(2*radius),Vector3.zero,c);
    void f_draw_mesh(List<Vector3> points,Vector3 p,Vector3 size,Vector3 r,string c) {
        var mesh=shape("Mesh",p,size,r,c).GetComponent<MeshFilter>().sharedMesh;
        var vertices=new Vector3[points.Count/3*3];
        var indices=new int[vertices.Length];
        for(int i=0;i<indices.Length;i++){
            vertices[i]=world(points[i]);
            indices[i]=i-i%3+2-i%3;
        }
        mesh.Clear();
        mesh.vertices=vertices;
        mesh.triangles=indices;
        mesh.RecalculateNormals();
    }
    void OnDisable(){
        foreach(var go in shapes)if(go)releaseShape(go);
        shapes.Clear();
        if(view)Destroy(view.gameObject);
        if(sun)Destroy(sun.gameObject);
    }
    void releaseTextures(){foreach(var texture in textures.Values)Destroy(texture);}

void LateUpdate(){ beginScene(); event_draw(); endScene(); }
void OnDestroy(){releaseAudio();releaseTextures();}
    public sealed class Sound { public AudioClip clip; public bool ready; }
    readonly Dictionary<string,Sound> audioCache=new Dictionary<string,Sound>();
    AudioSource fx, music;
    int generation;
    Sound f_load_sound(string path){
        if(!audioCache.ContainsKey(path)){
            var handle=new Sound();
            audioCache[path]=handle;
            StartCoroutine(decodeClip(path,handle));
        }
        return audioCache[path];
    }
    System.Collections.IEnumerator decodeClip(string path, Sound handle){
        bool embedded=path.StartsWith("data:audio/");
        bool ogg=path.StartsWith("data:audio/ogg")||path.EndsWith(".ogg");
        bool mp3=path.StartsWith("data:audio/mpeg")||path.EndsWith(".mp3");
        var codec=ogg?AudioType.OGGVORBIS:mp3?AudioType.MPEG:AudioType.WAV;
        if(embedded){
            var data=System.Convert.FromBase64String(path.Substring(path.IndexOf(',')+1));
            path=System.IO.Path.Combine(Application.temporaryCachePath,System.Guid.NewGuid().ToString()+(ogg?".ogg":mp3?".mp3":".wav"));
            System.IO.File.WriteAllBytes(path,data);
        }
        try {
            var uri=new System.Uri(System.IO.Path.GetFullPath(path)).AbsoluteUri;
            using(var req=UnityEngine.Networking.UnityWebRequestMultimedia.GetAudioClip(uri,codec)){
                yield return req.SendWebRequest();
                if(req.result==UnityEngine.Networking.UnityWebRequest.Result.Success)
                    handle.clip=UnityEngine.Networking.DownloadHandlerAudioClip.GetContent(req);
                else Debug.LogError(req.error);
            }
        }finally{handle.ready=true;if(embedded)System.IO.File.Delete(path);}
    }
    System.Collections.IEnumerator playClip(Sound handle,double level,int id,bool loop){
        while(!handle.ready)yield return null;
        if(!handle.clip)yield break;
        if(id==0){
            if(!fx)fx=gameObject.AddComponent<AudioSource>();
            fx.PlayOneShot(handle.clip,Mathf.Clamp01((float)level));
        }else if(id==generation){
            music.clip=handle.clip;
            music.loop=loop;
            music.Play();
        }
    }
    void f_play_sound(Sound handle,double level){StartCoroutine(playClip(handle,level,0,false));}
    void f_stop_music(){generation++;if(music)music.Stop();}
    void f_music_volume(double level){
        if(!music)music=gameObject.AddComponent<AudioSource>();
        music.volume=Mathf.Clamp01((float)level);
    }
    void f_play_music(string path,bool loop,double level){
        f_stop_music();f_music_volume(level);
        StartCoroutine(playClip(f_load_sound(path),level,generation,loop));
    }
    void releaseAudio(){
        if(fx)Destroy(fx);
        if(music)Destroy(music);
        foreach(var handle in audioCache.Values)if(handle.clip)Destroy(handle.clip);
    }

}
