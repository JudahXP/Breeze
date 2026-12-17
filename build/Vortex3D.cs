using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class Vortex3D : MonoBehaviour {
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
public Vector3 b_ship;
public List<Vector3> b_wing;
public double b_gate;
public double b_gap;
public double b_score;
public double b_best;
public bool b_playing;
public bool b_ready;
public double b_clock;
public double b_bank;
void br_init() {

b_ship = f_vec3(0.0, 0.55, 0.0);
b_wing = new List<Vector3>{f_vec3((-0.9), 0.0, 0.5),f_vec3(0.0, 0.33, 0.4),f_vec3(0.0, 0.0, (-1.0)),f_vec3(0.0, 0.33, 0.4),f_vec3(0.9, 0.0, 0.5),f_vec3(0.0, 0.0, (-1.0))};
b_gate = (-17.0);
b_gap = 3.0;
b_score = 0.0;
b_best = 0.0;
b_playing = false;
b_ready = true;
b_clock = 0.0;
b_bank = 0.0;
}
void event_update(double b_delta) {

b_clock = (b_clock + b_delta);
if ((!f_held("space"))) {
b_ready = true;
}
if (((b_ready && f_held("space")) && (!b_playing))) {
b_ready = false;
b_playing = true;
b_score = 0.0;
b_gate = (-22.0);
b_ship = f_vec3(0.0, 0.55, 0.0);
}
if (b_playing) {
double b_steer = 0.0;
if ((f_held("left") || f_held("a"))) {
b_steer = (b_steer - 1.0);
}
if ((f_held("right") || f_held("d"))) {
b_steer = (b_steer + 1.0);
}
b_bank = (b_steer * (-19.0));
Vector3 b_next = v_add(b_ship,f_vec3(((b_steer * 10.0) * b_delta), 0.0, 0.0));
if ((f_abs(b_next.x) < 3.75)) {
b_ship = b_next;
}
b_gate = (b_gate + ((12.0 + f_floor(((10.0 * b_score) / (b_score + 10.0)))) * b_delta));
if (((f_abs(b_gate) < 1.05) && (f_abs((b_ship.x - b_gap)) > 0.95))) {
b_playing = false;
b_bank = 0.0;
b_ready = false;
}
if ((b_gate > 2.0)) {
b_score = (b_score + 1.0);
if ((b_score > b_best)) {
b_best = b_score;
}
b_gap = (3.0 * (f_floor(f_random(0.0, 3.0)) - 1.0));
b_gate = (-23.0);
}
}
}
void event_draw() {

f_clear("#120e33");
f_set_camera_3d(f_vec3(0.0, 4.8, 7.0), f_vec3(0.0, 0.0, (-6.0)), 56.0);
f_set_light_dir(f_vec3((-0.4), 1.0, 0.7));
Vector3 b_flat = f_vec3(0.0, 0.0, 0.0);
f_draw_sphere(f_vec3(0.0, 5.0, (-44.0)), 6.0, "#ff9259");
f_draw_plane(f_vec3(0.0, 0.0, (-19.0)), f_vec2(9.0, 50.0), "#332368");
foreach(var b_x in new List<double>{(-4.5),(-1.5),1.5,4.5}.ToArray()){
f_draw_cube(f_vec3(b_x, 0.0, (-19.0)), f_vec3(0.055, 0.05, 50.0), b_flat, "#59f6ff");
}
double b_z = 4.0;
for(double i11=0,n11=f_floor(15.0);i11<n11;++i11){
f_draw_cube(f_vec3(0.0, 0.0, b_z), f_vec3(9.0, 0.03, 0.034), b_flat, "#7959de");
foreach(var b_side in new List<double>{(-1.0),1.0}.ToArray()){
double b_h = (3.0 + (2.0 * f_sin((b_z + b_clock))));
f_draw_cube(f_vec3((b_side * 6.5), 0.0, b_z), f_vec3(1.2, (b_h * 2.0), 1.2), f_vec3(0.0, (b_clock * 32.0), 0.0), "#723ddd");
f_draw_sphere(f_vec3((b_side * 6.5), (b_h + 0.42), b_z), 0.24, "#fd7bea");
}
b_z = (b_z - 3.0);
}
foreach(var b_lane in new List<double>{(-3.0),0.0,3.0}.ToArray()){
if ((b_lane != b_gap)) {
f_draw_cube(f_vec3(b_lane, 0.78, b_gate), f_vec3(2.83, 1.56, 1.0), b_flat, "#ff235f");
f_draw_cube(f_vec3(b_lane, 1.6, b_gate), f_vec3(2.85, 0.12, 1.0), b_flat, "#ffdf9b");
}
}
f_draw_mesh(b_wing, b_ship, f_vec3(1.0, 1.0, 1.0), f_vec3(0.0, 0.0, b_bank), "#46ffec");
f_draw_sphere(v_add(b_ship,f_vec3(0.0, 0.1, 0.4)), 0.2, "#ffffff");
f_box(24.0, 20.0, 208.0, 44.0, "#140e32");
f_box(654.0, 20.0, 284.0, 44.0, "#140e32");
f_draw_text("VORTEX   /   3D", 34.0, 26.0, 26.0, "#68ffed");
f_draw_text(((("GATES   " + show(b_score)) + "       BEST   ") + show(b_best)), 675.0, 29.0, 20.0, "#ffffff");
if ((!b_playing)) {
f_box(260.0, 436.0, 440.0, 72.0, "#140e32");
f_draw_text("SPACE    /    LAUNCH", 352.0, 445.0, 23.0, "#ffffff");
f_draw_text("STEER WITH A + D OR ARROW KEYS", 320.0, 478.0, 17.0, "#68ffed");
}
}
void Awake(){br_init();}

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
void OnDestroy(){releaseTextures();}
}
