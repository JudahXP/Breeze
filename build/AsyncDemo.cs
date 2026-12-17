using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class AsyncDemo : MonoBehaviour {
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
public double b_MULTIPLIER;
public double b_ticks;
public double b_Player__static_bonus;
void br_init() {

b_MULTIPLIER = 2.0;
b_ticks = 0.0;
b_Player__static_bonus = 1.0;
}
void f_expect(bool b_condition, string b_message) {

if ((!b_condition)) {
throw new System.Exception(("test failed: " + b_message));
}
}
async System.Threading.Tasks.Task f_delay(double b_ms) {

await System.Threading.Tasks.Task.CompletedTask;
await System.Threading.Tasks.Task.Delay((int)((b_ms)*1));
}
public interface Scored {}
Entity f_Entity() {

Entity b_self = new Entity();
b_self.b_points = 20.0;
return b_self;
}
public class Entity {
public double b_points;
}
double f_Entity_score(Entity b_self) {

return b_self.b_points;
}
Player f_Player() {

Player b_self = new Player();
b_self.b_points = 20.0;
return b_self;
}
public class Player : Entity, Scored {
}
double f_Player___super_score(Player b_self) {

return b_self.b_points;
}
double f_Player_score(Player b_self) {

return (f_Player___super_score(b_self) + b_Player__static_bonus);
}
double f_points_for(Scored b_source) {

return (b_source is Player ? f_Player_score((Player)b_source) : throw new System.Exception("invalid interface receiver"));
}
async System.Threading.Tasks.Task<double> f_award(double b_value) {

await System.Threading.Tasks.Task.CompletedTask;
await f_delay(60.0);
return (b_value * b_MULTIPLIER);
}
async System.Threading.Tasks.Task f_notice() {

await System.Threading.Tasks.Task.CompletedTask;
await System.Threading.Tasks.Task.Delay((int)((5.0)*1));
log(show("Loading scores"));
}
async System.Threading.Tasks.Task f___timer31() {

await System.Threading.Tasks.Task.CompletedTask;
b_ticks = (b_ticks + 1.0);
if ((b_ticks == 2.0)) {
log(show("Two ticks"));
f_stop_timers();
}
}
void event_start() {

_ = f___handler36();
}
async System.Threading.Tasks.Task f___handler36() {

await System.Threading.Tasks.Task.CompletedTask;
_ = f_notice();
Stack__int b_scores = f_Stack__int();
f_Stack__int_push(b_scores, f_points_for(f_Player()));
double b_total = (await f_award(f_Stack__int_pop(b_scores)));
List<double> b_results = new List<double>{1.0,2.0,3.0};
List<double> b_bonus = b_results.FindAll(new System.Func<double,bool>((b_x) => (b_x > 1.0)).Invoke).ConvertAll<double>(new System.Func<double,double>((b_x) => (b_x * 2.0)).Invoke);
f_expect(((b_total == 42.0) && (b_bonus[(int)(1.0)] == 6.0)), "score");
log(show(b_total));
}
Stack__int f_Stack__int() {

Stack__int b_self = new Stack__int();
b_self.b_items = new List<double>();
return b_self;
}
public struct Stack__int {
public List<double> b_items;
}
void f_Stack__int_push(Stack__int b_self, double b_value) {

m_push(b_self.b_items, b_value);
}
double f_Stack__int_pop(Stack__int b_self) {

return m_pop(b_self.b_items);
}
void Awake(){br_init();}

    bool ticking=true;
    void f_stop_timers(){ticking=false;}
    async System.Threading.Tasks.Task schedule(System.Func<System.Threading.Tasks.Task> callback,int ms){
        while(this&&ticking){
            await System.Threading.Tasks.Task.Delay(ms);
            if(this&&ticking)await callback();
        }
    }
    static System.Threading.Tasks.Task<string> f_read_file_async(string path){
        return System.IO.File.ReadAllTextAsync(path);
    }

void Start(){event_start();_ = schedule(f___timer31,20);}
}
