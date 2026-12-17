using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class Arena : MonoBehaviour {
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
    static void f_box(double x,double y,double w,double h,string color) {
        var old=GUI.color;
        GUI.color=parse(color);
        GUI.DrawTexture(area(x,y,w,h),Texture2D.whiteTexture);
        GUI.color=old;
    }
    static void f_clear(string color) => f_box(0,0,960,540,color);
    static void f_label(string text,double x,double y,double size,string color) {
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
public Round b_mode;
public List<Gem> b_gems;
public Dictionary<string,double> b_stats;
public Vector3 b_paddle;
public bool b_released;
void br_init() {

b_mode = new Round("Ready");
b_gems = new List<Gem>{};
b_stats = new Dictionary<string,double>{{"score",0.0},{"lives",3.0},{"best",0.0}};
b_paddle = f_vec3(480.0, 456.0, 0.0);
b_released = true;
}
public sealed class Round { public string tag; public object[] data; public Round(string t, params object[] d){tag=t;data=d;} public override string ToString()=>tag; }
Gem f_Gem(double b_x, double b_y) {

Gem b_self = new Gem();
b_self.b_pos = f_vec3(0.0, 0.0, 0.0);
b_self.b_speed = 0.0;
b_self.b_pos = f_vec3(b_x, b_y, 0.0);
b_self.b_speed = f_random(135.0, 220.0);
return b_self;
}
public class Gem {
public Vector3 b_pos;
public double b_speed;
}
void f_Gem_reset(Gem b_self) {

b_self.b_pos = f_vec3(f_random(65.0, 895.0), (-32.0), 0.0);
b_self.b_speed = f_random(165.0, 275.0);
}
void f_Gem_fall(Gem b_self, double b_seconds) {

b_self.b_pos = v_add(b_self.b_pos,f_vec3(0.0, (b_self.b_speed * b_seconds), 0.0));
}
void event_start() {

m_push(b_gems, f_Gem(240.0, 40.0));
m_push(b_gems, f_Gem(650.0, (-320.0)));
}
void event_caught() {

b_stats["score"] = (b_stats["score"] + 1.0);
if ((b_stats["score"] > b_stats["best"])) {
b_stats["best"] = b_stats["score"];
}
}
void event_update(double b_delta) {

if ((!f_held("space"))) {
b_released = true;
}
var matched3 = b_mode;
if (matched3.tag == "Ready"){
if ((b_released && f_held("space"))) {
b_mode = new Round("Live");
b_released = false;
}
}
else if (matched3.tag == "Live"){
double b_dx = 0.0;
if ((f_held("left") || f_held("a"))) {
b_dx = (-1.0);
}
if ((f_held("right") || f_held("d"))) {
b_dx = 1.0;
}
Vector3 b_next_pos = v_add(b_paddle,v_scale(f_vec3(b_dx, 0.0, 0.0),(b_delta * 620.0)));
if (((b_next_pos.x > 77.0) && (b_next_pos.x < 883.0))) {
b_paddle = b_next_pos;
}
foreach(var b_gem in b_gems.ToArray()){
f_Gem_fall(b_gem, b_delta);
if ((((b_gem.b_pos.y >= 442.0) && (b_gem.b_pos.y < 470.0)) && (f_abs((b_gem.b_pos.x - b_paddle.x)) < 78.0))) {
event_caught();
f_Gem_reset(b_gem);
}
if ((b_gem.b_pos.y > 535.0)) {
f_Gem_reset(b_gem);
b_stats["lives"] = (b_stats["lives"] - 1.0);
if ((b_stats["lives"] <= 0.0)) {
b_mode = new Round("Over");
}
}
}
}
else if (matched3.tag == "Over"){
if ((b_released && f_held("space"))) {
b_stats["score"] = 0.0;
b_stats["lives"] = 3.0;
b_paddle = f_vec3(480.0, 456.0, 0.0);
b_gems = new List<Gem>{f_Gem(240.0, 40.0),f_Gem(650.0, (-320.0))};
b_released = false;
b_mode = new Round("Live");
}
}
}
void event_draw() {

f_clear("#10142c");
double b_column = 0.0;
for(double i16=0,n16=f_floor(20.0);i16<n16;++i16){
f_box(b_column, 72.0, 1.0, 468.0, "#1c2345");
b_column = (b_column + 48.0);
}
f_box(0.0, 494.0, 960.0, 46.0, "#171e3b");
f_box((b_paddle.x - 76.0), 456.0, 152.0, 17.0, "#42dec5");
f_box((b_paddle.x - 69.0), 456.0, 138.0, 5.0, "#d7fff6");
if ((b_mode.tag == new Round("Live").tag)) {
foreach(var b_gem in b_gems.ToArray()){
f_box((b_gem.b_pos.x - 13.0), (b_gem.b_pos.y - 13.0), 26.0, 26.0, "#ffb549");
f_box((b_gem.b_pos.x - 7.0), (b_gem.b_pos.y - 7.0), 14.0, 14.0, "#fff8b0");
}
}
else {
if ((b_mode.tag == new Round("Ready").tag)) {
f_label("Catch the gold", 311.0, 170.0, 46.0, "#ffffff");
}
else {
f_label("Try again", 365.0, 170.0, 46.0, "#ffb549");
}
f_label("SPACE OR TAP TO PLAY", 359.0, 245.0, 20.0, "#42dec5");
f_label("Steer with A / D, arrows or hold either side", 268.0, 294.0, 19.0, "#b4c6e4");
}
f_box(0.0, 0.0, 960.0, 72.0, "#1b2346");
f_label("ARENA", 34.0, 19.0, 27.0, "#42dec5");
f_label(("SCORE   " + show(b_stats["score"])), 438.0, 25.0, 18.0, "#ffffff");
f_label(("LIVES   " + show(b_stats["lives"])), 627.0, 25.0, 18.0, "#ffb549");
f_label(("BEST   " + show(b_stats["best"])), 807.0, 25.0, 18.0, "#42dec5");
}
void Awake(){br_init();}

void Start(){event_start();}
void Update(){ event_update(Time.deltaTime); }
void OnGUI(){ event_draw(); }
}
