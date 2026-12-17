using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class Pulse : MonoBehaviour {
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
public Runner b_runner;
public double b_barrier;
public double b_speed;
public bool b_started;
public bool b_ready;
public double b_flash;
public double b_time;
void br_init() {

b_runner = f_Runner(0.0);
b_barrier = 820.0;
b_speed = 320.0;
b_started = false;
b_ready = true;
b_flash = 0.0;
b_time = 0.0;
}
Runner f_Runner(double b_initial) {

Runner b_self = new Runner();
b_self.b_points = 0.0;
b_self.b_best = 0.0;
b_self.b_alive = true;
b_self.b_best = b_initial;
return b_self;
}
public class Runner {
public double b_points;
public double b_best;
public bool b_alive;
}
void f_Runner_pass_gate(Runner b_self) {

b_self.b_points = (b_self.b_points + 1.0);
if ((b_self.b_points > b_self.b_best)) {
b_self.b_best = b_self.b_points;
}
event_accelerate();
}
double f_Runner_height(Runner b_self) {

return (f_body_y() - 98.0);
}
void event_start() {

f_body(190.0, 100.0, 44.0, 44.0);
f_platform("track", 480.0, 38.0, 960.0, 76.0);
f_set_gravity(1300.0);
}
void event_accelerate() {

if ((b_speed < 580.0)) {
b_speed = (b_speed + 18.0);
}
}
void event_collide(string b_other) {

if ((b_other == "track")) {
event_landed(0.18);
}
}
void event_landed(double b_duration) {

b_flash = b_duration;
}
void event_update(double b_delta) {

b_time = (b_time + b_delta);
if ((b_flash > 0.0)) {
b_flash = (b_flash - b_delta);
}
if ((!f_held("space"))) {
b_ready = true;
}
if (((b_ready && f_held("space")) && f_is_grounded())) {
b_ready = false;
if ((!b_runner.b_alive)) {
b_runner = f_Runner(b_runner.b_best);
b_speed = 320.0;
b_barrier = 820.0;
b_started = false;
}
else {
b_started = true;
f_set_velocity(0.0, 0.0, 0.0);
f_apply_force(0.0, 540.0, 0.0);
}
}
if ((b_started && b_runner.b_alive)) {
b_barrier = (b_barrier - (b_speed * b_delta));
if (((f_abs((b_barrier - f_body_x())) < 40.0) && (f_Runner_height(b_runner) < 50.0))) {
b_runner.b_alive = false;
}
if ((b_barrier < (-24.0))) {
f_Runner_pass_gate(b_runner);
b_barrier = f_random(830.0, 980.0);
}
}
}
void event_draw() {

f_clear("#101123");
double b_px = 0.0;
for(double i11=0,n11=f_floor(40.0);i11<n11;++i11){
double b_high = ((55.0 + (38.0 * f_sin((b_px * 0.06)))) + (20.0 * f_sin((b_px * 0.27))));
f_box(b_px, (464.0 - b_high), 21.0, b_high, "#202042");
b_px = (b_px + 24.0);
}
f_box(0.0, 464.0, 960.0, 76.0, "#292850");
f_box(0.0, 464.0, 960.0, 4.0, "#a28aff");
double b_stripe = 0.0;
for(double i12=0,n12=f_floor(24.0);i12<n12;++i12){
f_box(b_stripe, 490.0, 3.0, 18.0, "#4a4684");
b_stripe = (b_stripe + 40.0);
}
f_label("PULSE", 42.0, 34.0, 32.0, "#a990ff");
f_label(("SCORE   " + show(b_runner.b_points)), 605.0, 41.0, 20.0, "#ffffff");
f_label(("BEST   " + show(b_runner.b_best)), 800.0, 41.0, 20.0, "#74f1cf");
if ((!b_started)) {
f_label("Jump the pulse", 290.0, 144.0, 46.0, "#faf8ff");
f_label("SPACE  /  TAP TO JUMP", 351.0, 215.0, 21.0, "#74f1cf");
}
if ((!b_runner.b_alive)) {
f_label("Signal lost", 350.0, 144.0, 46.0, "#ff748b");
f_label("SPACE  /  TAP TO RESET", 348.0, 215.0, 21.0, "#faf8ff");
}
if ((b_flash > 0.0)) {
f_box(152.0, 464.0, 76.0, 5.0, "#74f1cf");
}
double b_top = ((540.0 - f_body_y()) - 22.0);
f_box(168.0, b_top, 44.0, 44.0, "#74f1cf");
f_box(184.0, (b_top + 9.0), 28.0, 15.0, "#151832");
f_box(200.0, (b_top + 11.0), 6.0, 8.0, "#ffffff");
f_box((b_barrier - 18.0), 414.0, 36.0, 50.0, "#ff526f");
f_box((b_barrier - 18.0), 414.0, 36.0, 6.0, "#ffb0b3");
f_box((b_barrier - 6.0), (398.0 + (5.0 * f_sin((b_time * 6.0)))), 12.0, 8.0, "#ff748b");
}
void Awake(){br_init();}

void Start(){event_start();}
void Update(){ event_update(Time.deltaTime); }
void OnGUI(){ event_draw(); }
    Rigidbody cachedBody;
    Rigidbody Body {
        get {
            if (!cachedBody) {
                cachedBody = GetComponent<Rigidbody>();
                if (!cachedBody) cachedBody = gameObject.AddComponent<Rigidbody>();
            }
            return cachedBody;
        }
    }
    bool localGravity;
    float gravity;
    readonly System.Collections.Generic.HashSet<Collider> supports =
        new System.Collections.Generic.HashSet<Collider>();
    readonly System.Collections.Generic.List<GameObject> platforms =
        new System.Collections.Generic.List<GameObject>();

    void f_body(double x,double y,double w,double h) {
        var shape = GetComponent<BoxCollider>();
        if (!shape) shape = gameObject.AddComponent<BoxCollider>();
        shape.size = new Vector3((float)w,(float)h,1);
        Body.constraints = RigidbodyConstraints.FreezeRotation | RigidbodyConstraints.FreezePositionZ;
        Body.collisionDetectionMode = CollisionDetectionMode.ContinuousDynamic;
        Body.position = new Vector3((float)x,(float)y,0);
        Body.linearVelocity = Vector3.zero;
        Body.sleepThreshold = 0;
        supports.Clear();
    }
    void f_platform(string title,double x,double y,double w,double h) {
        var solid = new GameObject(title);
        solid.transform.position = new Vector3((float)x,(float)y,0);
        solid.AddComponent<BoxCollider>().size = new Vector3((float)w,(float)h,2);
        platforms.Add(solid);
    }
    void OnDestroy() {
        foreach (var solid in platforms) if (solid) Destroy(solid);
    }
    double f_body_x() => Body.position.x;
    double f_body_y() => Body.position.y;
    void f_set_velocity(double x,double y,double z) {
        Body.linearVelocity = new Vector3((float)x,(float)y,(float)z);
        if (y>0) supports.Clear();
    }
    void f_apply_force(double x,double y,double z) {
        Body.AddForce(new Vector3((float)x,(float)y,(float)z),ForceMode.VelocityChange);
        if (y>0) supports.Clear();
    }
    void f_set_gravity(double g) {
        Body.useGravity = false;
        gravity = (float)g;
        localGravity = true;
    }
    void FixedUpdate() {
        if (localGravity) Body.AddForce(Vector3.down*gravity,ForceMode.Acceleration);
    }
    bool f_is_grounded() {
        var controller = GetComponent<CharacterController>();
        if (controller) return controller.isGrounded;
        return supports.Count>0;
    }
    void TrackSupport(Collision hit) {
        supports.Remove(hit.collider);
        for (int i=0;i<hit.contactCount;i++)
            if (hit.GetContact(i).normal.y>0.55f) { supports.Add(hit.collider); break; }
    }
    void OnCollisionEnter(Collision hit) {
        TrackSupport(hit);
        event_collide(hit.gameObject.name);
    }
    void OnCollisionStay(Collision hit) => TrackSupport(hit);
    void OnCollisionExit(Collision hit) => supports.Remove(hit.collider);

}
