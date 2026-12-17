using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class NetChat : MonoBehaviour {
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
public double b_local;
public double b_remote;
public double b_sock;
public string b_draft;
public List<string> b_logbook;
public Dictionary<string,bool> b_down;
public List<string> b_keys;
public double b_age;
public bool b_alive;
void br_init() {

b_local = 4100.0;
b_remote = 4100.0;
b_sock = 0.0;
b_draft = "";
b_logbook = new List<string>{};
b_down = new Dictionary<string,bool>{};
b_keys = m_split("abcdefghijklmnopqrstuvwxyz0123456789", "");
b_age = 0.0;
b_alive = false;
}
HttpResponse f_HttpResponse() {

HttpResponse b_self = new HttpResponse();
b_self.b_status = 0.0;
b_self.b_body = "";
b_self.b_done = false;
b_self.b_error = "";
return b_self;
}
public class HttpResponse {
public double b_status;
public string b_body;
public bool b_done;
public string b_error;
}
HttpResponse f_http_get(string b_url) {

return f_net_request("GET", b_url, "", "");
}
HttpResponse f_http_post(string b_url, string b_body, string b_content_type) {

return f_net_request("POST", b_url, b_body, b_content_type);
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
void f_send_chat(string b_kind, string b_content) {

JsonValue b_packet = f_JsonValue("map", "");
b_packet.b_fields["kind"] = f_JsonValue("string", b_kind);
b_packet.b_fields["message"] = f_JsonValue("string", b_content);
f_udp_send(b_sock, "127.0.0.1", b_remote, f_json_stringify(b_packet));
}
void event_start() {

List<string> b_options = f_args();
if (((((double)b_options.Count) >= 2.0) && f_is_digit(m_char_at(b_options[(int)(0.0)], 0.0)))) {
b_local = f_decimal(b_options[(int)(0.0)]);
b_remote = f_decimal(b_options[(int)(1.0)]);
}
b_sock = f_udp_bind(b_local);
m_push(b_keys, "space");
m_push(b_keys, "backspace");
m_push(b_keys, "return");
foreach(var b_key in b_keys.ToArray()){
b_down[b_key] = false;
}
f_send_chat("ping", "");
}
void event_update(double b_delta) {

b_age = (b_age + b_delta);
if ((b_age > 2.0)) {
b_alive = false;
b_age = 0.0;
f_send_chat("ping", "");
}
foreach(var b_key in b_keys.ToArray()){
if ((f_held(b_key) && (!b_down[b_key]))) {
if (((b_key == "return") && (((double)b_draft.Length) > 0.0))) {
f_send_chat("chat", b_draft);
b_draft = "";
}
if (((b_key == "backspace") && (((double)b_draft.Length) > 0.0))) {
b_draft = m_slice(b_draft, 0.0, (((double)b_draft.Length) - 1.0));
}
if ((((double)b_draft.Length) < 48.0)) {
if ((b_key == "space")) {
b_draft = (b_draft + " ");
}
if ((((double)b_key.Length) == 1.0)) {
b_draft = (b_draft + b_key);
}
}
}
b_down[b_key] = f_held(b_key);
}
string b_raw = f_udp_recv(b_sock);
if (((b_raw != "") && (((double)b_raw.Length) <= 1024.0))) {
try {
Dictionary<string,JsonValue> b_fields = f_get_map(f_json_parse(b_raw));
string b_kind = f_get_string(b_fields["kind"]);
if ((b_kind == "ping")) {
f_send_chat("pong", "");
}
if ((b_kind == "pong")) {
b_alive = true;
}
if ((b_kind == "chat")) {
string b_msg = f_get_string(b_fields["message"]);
log(show(b_msg));
m_push(b_logbook, b_msg);
if ((((double)b_logbook.Count) > 7.0)) {
m_remove(b_logbook, b_logbook[(int)(0.0)]);
}
}
} catch(System.Exception problem){
string b_problem = problem.Message;
log(show(b_problem));
}
}
}
void event_draw() {

f_clear("#111428");
f_draw_text("NET CHAT    /    UDP", 44.0, 38.0, 27.0, "#6cf5d5");
f_draw_text(((show(b_local) + "   >   ") + show(b_remote)), 610.0, 45.0, 18.0, "#adaada");
if (b_alive) {
f_draw_text("ONLINE", 816.0, 45.0, 18.0, "#6cf5d5");
}
double b_y = 105.0;
foreach(var b_msg in b_logbook.ToArray()){
f_draw_text(b_msg, 48.0, b_y, 23.0, "#fffaff");
b_y = (b_y + 42.0);
}
f_box(42.0, 428.0, 876.0, 58.0, "#2b3057");
f_draw_text((b_draft + "_"), 58.0, 443.0, 23.0, "#6cf5d5");
f_draw_text("TYPE A MESSAGE   /   ENTER TO SEND", 44.0, 497.0, 15.0, "#adaada");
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
void OnDestroy(){releaseNetwork();releaseTextures();}
    HttpResponse f_net_request(string method,string url,string body,string type){
        var response=f_HttpResponse();
        StartCoroutine(request(method,url,body,type,response));
        return response;
    }
    System.Collections.IEnumerator request(string method,string url,string body,string type,HttpResponse result){
        using(var req=new UnityEngine.Networking.UnityWebRequest(url,method)){
            req.downloadHandler=new UnityEngine.Networking.DownloadHandlerBuffer();
            if(method=="POST"){
                req.uploadHandler=new UnityEngine.Networking.UploadHandlerRaw(System.Text.Encoding.UTF8.GetBytes(body));
                req.SetRequestHeader("Content-Type",type);
            }
            req.timeout=15;
            yield return req.SendWebRequest();
            result.b_body=req.downloadHandler.text;
            result.b_status=req.responseCode;
            result.b_error=req.error??"";
            result.b_done=true;
        }
    }
    int nextId;
    readonly Dictionary<double,System.Net.Sockets.UdpClient> packets=new Dictionary<double,System.Net.Sockets.UdpClient>();
    readonly Dictionary<double,System.Net.Sockets.Socket> streams=new Dictionary<double,System.Net.Sockets.Socket>();
    static System.Net.IPAddress host(string name)=>System.Net.IPAddress.Parse(name=="localhost"?"127.0.0.1":name);
    double f_udp_bind(double port){
        var socket=new System.Net.Sockets.UdpClient((int)port);
        socket.Client.Blocking=false;
        packets[++nextId]=socket;
        return nextId;
    }
    double f_socket_port(double id){
        var socket=packets.ContainsKey(id)?packets[id].Client:streams[id];
        return ((System.Net.IPEndPoint)socket.LocalEndPoint).Port;
    }
    double f_udp_send(double id,string address,double port,string message){
        var data=System.Text.Encoding.UTF8.GetBytes(message);
        return packets[id].Send(data,data.Length,new System.Net.IPEndPoint(host(address),(int)port));
    }
    string f_udp_recv(double id){
        if(packets[id].Available==0)return "";
        System.Net.IPEndPoint sender=null;
        return System.Text.Encoding.UTF8.GetString(packets[id].Receive(ref sender));
    }
    double addStream(System.Net.Sockets.Socket socket){
        socket.Blocking=false;
        streams[++nextId]=socket;
        return nextId;
    }
    static System.Net.Sockets.Socket stream()=>new System.Net.Sockets.Socket(System.Net.Sockets.AddressFamily.InterNetwork,System.Net.Sockets.SocketType.Stream,System.Net.Sockets.ProtocolType.Tcp);
    double f_tcp_listen(double port){
        var socket=stream();
        socket.Bind(new System.Net.IPEndPoint(System.Net.IPAddress.Any,(int)port));
        socket.Listen(16);
        return addStream(socket);
    }
    double f_tcp_accept(double id)=>streams[id].Poll(0,System.Net.Sockets.SelectMode.SelectRead)?addStream(streams[id].Accept()):0;
    double f_tcp_connect(string address,double port){
        var socket=stream();
        socket.Blocking=false;
        try{socket.Connect(host(address),(int)port);}
        catch(System.Net.Sockets.SocketException e){
            if(e.SocketErrorCode!=System.Net.Sockets.SocketError.WouldBlock && e.SocketErrorCode!=System.Net.Sockets.SocketError.InProgress)throw;
        }
        return addStream(socket);
    }
    double f_tcp_send(double id,string message){
        if(!f_socket_ready(id))return 0;
        return streams[id].Send(System.Text.Encoding.UTF8.GetBytes(message));
    }
    string f_tcp_recv(double id){
        var socket=streams[id];
        if(!socket.Poll(0,System.Net.Sockets.SelectMode.SelectRead))return "";
        var data=new byte[65535];
        int count=socket.Receive(data);
        if(count==0)throw new System.Exception("Peer disconnected");
        return System.Text.Encoding.UTF8.GetString(data,0,count);
    }
    sealed class WebPeer:System.IDisposable {
        public readonly System.Net.WebSockets.ClientWebSocket socket=new System.Net.WebSockets.ClientWebSocket();
        public readonly Queue<string> messages=new Queue<string>();
        public readonly System.Threading.CancellationTokenSource cancel=new System.Threading.CancellationTokenSource();
        public volatile bool sending;
        public volatile string failure;
        public async void Run(string url){
            try{
                await socket.ConnectAsync(new System.Uri(url),cancel.Token);
                var data=new byte[8192];
                using(var frame=new System.IO.MemoryStream()){
                    while(socket.State==System.Net.WebSockets.WebSocketState.Open){
                        var result=await socket.ReceiveAsync(new System.ArraySegment<byte>(data),cancel.Token);
                        if(result.MessageType==System.Net.WebSockets.WebSocketMessageType.Close)break;
                        frame.Write(data,0,result.Count);
                        if(frame.Length>16777216)throw new System.Exception("message too large");
                        if(result.EndOfMessage){
                            lock(messages)messages.Enqueue(System.Text.Encoding.UTF8.GetString(frame.ToArray()));
                            frame.SetLength(0);
                        }
                    }
                    failure="WebSocket closed";
                }
            }catch(System.Exception e){failure=e.Message;}
        }
        public async void Send(byte[] bytes){
            sending=true;
            try{await socket.SendAsync(new System.ArraySegment<byte>(bytes),System.Net.WebSockets.WebSocketMessageType.Text,true,cancel.Token);}
            catch(System.Exception e){failure=e.Message;}
            finally{sending=false;}
        }
        public void Dispose(){cancel.Cancel();socket.Dispose();cancel.Dispose();}
    }
    readonly Dictionary<double,WebPeer> webPeers=new Dictionary<double,WebPeer>();
    double f_ws_connect(string url){
        var peer=new WebPeer();
        webPeers[++nextId]=peer;
        peer.Run(url);
        return nextId;
    }
    bool f_socket_ready(double id){
        if(webPeers.ContainsKey(id))return webPeers[id].socket.State==System.Net.WebSockets.WebSocketState.Open;
        return packets.ContainsKey(id)||streams[id].Poll(0,System.Net.Sockets.SelectMode.SelectWrite);
    }
    double f_ws_send(double id,string message){
        if(!f_socket_ready(id)||webPeers[id].sending)return 0;
        var data=System.Text.Encoding.UTF8.GetBytes(message);
        webPeers[id].Send(data);
        return data.Length;
    }
    string f_ws_recv(double id){
        var peer=webPeers[id];
        lock(peer.messages)if(peer.messages.Count>0)return peer.messages.Dequeue();
        if(peer.failure!=null)throw new System.Exception(peer.failure);
        return "";
    }
    void f_socket_close(double id){
        if(webPeers.ContainsKey(id)){webPeers[id].Dispose();webPeers.Remove(id);}
        else if(packets.ContainsKey(id)){packets[id].Close();packets.Remove(id);}
        else{streams[id].Close();streams.Remove(id);}
    }
    void releaseNetwork(){
        foreach(var peer in webPeers.Values)peer.Dispose();
        foreach(var socket in packets.Values)socket.Close();
        foreach(var socket in streams.Values)socket.Close();
    }
    async System.Threading.Tasks.Task<HttpResponse> waitHttp(HttpResponse response){
        while(this&&!response.b_done)await System.Threading.Tasks.Task.Yield();
        return response;
    }

}
