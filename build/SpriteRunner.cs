using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class SpriteRunner : MonoBehaviour {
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
public string b_hero;
public double b_y;
public double b_velocity;
public double b_vent;
public double b_points;
public double b_best;
public bool b_running;
public bool b_ready;
public double b_time;
public double b_scroll;
void br_init() {

b_hero = f_load_texture("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAABQAAAAQCAYAAAAWGF8bAAAAlklEQVR4nGNgIAJIiJr+B2FCYkQBkKb/a73BGMZGFyPbQFyYaEPhhn04jB8TayiygdY64Sg49tMrOBskT5GBIIDCJ8dAfBirYf8Dsv/DMFZDcUQGXpf9L4n5D8dIFmDDOA3C5TIUF1ISswTDEM27pKdBNAORDSDaQLBh0LBEdgl6BJFlGKnyWA3E5xVkA4k2lBRL0Q0EAHsUfl5UMpl1AAAAAElFTkSuQmCC");
b_y = 0.0;
b_velocity = 0.0;
b_vent = 727.0;
b_points = 0.0;
b_best = 0.0;
b_running = false;
b_ready = true;
b_time = 0.0;
b_scroll = 0.0;
}
void event_update(double b_delta) {

b_time = (b_time + b_delta);
if ((!f_held("space"))) {
b_ready = true;
}
if ((f_held("space") && b_ready)) {
b_ready = false;
if ((!b_running)) {
b_running = true;
b_points = 0.0;
b_vent = 820.0;
b_y = 0.0;
}
if ((b_y == 0.0)) {
b_velocity = 730.0;
}
}
if (b_running) {
double b_step = ((350.0 + ((230.0 * b_points) / (b_points + 8.0))) * b_delta);
b_vent = (b_vent - b_step);
b_scroll = (b_scroll + b_step);
if ((b_scroll > 48.0)) {
b_scroll = (b_scroll - 48.0);
}
b_velocity = (b_velocity - (1800.0 * b_delta));
b_y = (b_y + (b_velocity * b_delta));
if ((b_y < 0.0)) {
b_y = 0.0;
b_velocity = 0.0;
}
if ((((b_vent < 234.0) && (b_vent > 138.0)) && (b_y < 51.0))) {
b_running = false;
b_ready = false;
}
if ((b_vent < (-60.0))) {
b_points = (b_points + 1.0);
if ((b_points > b_best)) {
b_best = b_points;
}
b_vent = f_random(765.0, 980.0);
}
}
}
void event_draw() {

f_clear("#272058");
double b_star = 0.0;
for(double i11=0,n11=f_floor(45.0);i11<n11;++i11){
f_box(b_star, (80.0 + (74.0 * f_sin((b_star * 5.0)))), 3.0, 3.0, "#ada4ed");
b_star = (b_star + 23.0);
}
f_box(0.0, 193.0, 960.0, 66.0, "#69418c");
f_box(0.0, 259.0, 960.0, 161.0, "#ff887a");
f_box(774.0, 110.0, 72.0, 100.0, "#ffde93");
f_box(759.0, 124.0, 102.0, 73.0, "#ffde93");
double b_x = 0.0;
for(double i12=0,n12=f_floor(24.0);i12<n12;++i12){
double b_roof = (286.0 + (62.0 * f_sin((b_x * 0.12))));
f_box(b_x, b_roof, 38.0, (430.0 - b_roof), "#403573");
f_box((b_x + 6.0), (b_roof + 10.0), 7.0, 13.0, "#ffb18f");
f_box((b_x + 19.0), (b_roof + 10.0), 7.0, 13.0, "#8377b7");
b_x = (b_x + 40.0);
}
f_box(0.0, 414.0, 960.0, 126.0, "#181535");
f_box(0.0, 414.0, 960.0, 7.0, "#60f5d6");
double b_tile = (0.0 - b_scroll);
for(double i13=0,n13=f_floor(22.0);i13<n13;++i13){
f_box(b_tile, 425.0, 42.0, 14.0, "#2d4e68");
b_tile = (b_tile + 48.0);
}
f_box(b_vent, 363.0, 44.0, 51.0, "#ff506b");
f_box((b_vent - 4.0), 359.0, 52.0, 9.0, "#ffdc9a");
f_box((b_vent + 7.0), 375.0, 30.0, 6.0, "#5c2951");
f_box((b_vent + 7.0), 387.0, 30.0, 6.0, "#5c2951");
f_draw_sprite(b_hero, 158.0, ((350.0 - b_y) + (3.0 * f_sin((b_time * 15.0)))), 80.0, 64.0, (b_velocity * (-0.026)));
f_draw_text("SPRITE RUNNER", 36.0, 28.0, 28.0, "#60f5d6");
f_draw_text(((("SCORE   " + show(b_points)) + "      BEST   ") + show(b_best)), 675.0, 32.0, 20.0, "#fff0c3");
if ((!b_running)) {
f_draw_text("ROOFTOP DASH", 276.0, 125.0, 48.0, "#fff0c3");
f_draw_text("SPACE  /  TAP TO JUMP", 353.0, 196.0, 21.0, "#ffffff");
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
