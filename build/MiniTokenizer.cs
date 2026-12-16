using System.Collections.Generic;
using UnityEngine;
using System.Globalization;
public sealed class MiniTokenizer : MonoBehaviour {
    static string show_optional(object x) => x==null ? "none" : show(x);
    static string show(object x) => x is bool ? ((bool)x ? "true":"false") : System.Convert.ToString(x,CultureInfo.InvariantCulture);
    static void log(string s) => Debug.Log(s);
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
    public enum E_Kind { v_Idle, v_Word, v_Integer, v_Quoted, v_Comment }
    List<string> f_tokenize(string b_source) {
        List<string> b_tokens = new List<string> {  };
        E_Kind b_state = E_Kind.v_Idle;
        string b_token = "";
        bool b_escaped = false;
        foreach (var b_ch in m_split((b_source + "\n"), "").ToArray()) {
            bool b_consume = false;
            var match_16 = b_state;
            if (match_16 == E_Kind.v_Word) {
                if ((f_is_alpha(b_ch) || f_is_digit(b_ch) || (b_ch == "_"))) {
                    b_token = (b_token + b_ch);
                    b_consume = true;
                }
                else {
                    m_push(b_tokens, ("word " + b_token));
                    b_state = E_Kind.v_Idle;
                }
            }
            else if (match_16 == E_Kind.v_Integer) {
                if (f_is_digit(b_ch)) {
                    b_token = (b_token + b_ch);
                    b_consume = true;
                }
                else {
                    m_push(b_tokens, ("integer " + b_token));
                    b_state = E_Kind.v_Idle;
                }
            }
            else if (match_16 == E_Kind.v_Quoted) {
                b_consume = true;
                b_token = (b_token + b_ch);
                if (((b_ch == "\"") && (!b_escaped))) {
                    m_push(b_tokens, ("string " + b_token));
                    b_state = E_Kind.v_Idle;
                }
                b_escaped = ((b_ch == "\\") && (!b_escaped));
            }
            else if (match_16 == E_Kind.v_Comment) {
                b_consume = true;
                if ((b_ch == "\n")) {
                    b_state = E_Kind.v_Idle;
                }
            }
            else if (match_16 == E_Kind.v_Idle) {
                b_consume = false;
            }
            if ((!b_consume)) {
                b_token = b_ch;
                if ((f_is_alpha(b_ch) || (b_ch == "_"))) {
                    b_state = E_Kind.v_Word;
                }
                if (f_is_digit(b_ch)) {
                    b_state = E_Kind.v_Integer;
                }
                if ((b_ch == "#")) {
                    b_state = E_Kind.v_Comment;
                }
                if ((b_ch == "\"")) {
                    b_state = E_Kind.v_Quoted;
                }
                if (((b_state == E_Kind.v_Idle) && (m_trim(b_ch) != ""))) {
                    m_push(b_tokens, ("symbol " + b_ch));
                }
            }
        }
        return b_tokens;
    }
    void event_start() {
        List<string> b_paths = f_args();
        if ((((double)b_paths.Count) == 0.0)) {
            log(show("Usage: MiniTokenizer input.brz [--count]"));
        }
        else {
            List<string> b_tokens = f_tokenize(f_read_file(b_paths[(int)(0.0)]));
            if (((((double)b_paths.Count) > 1.0) && (b_paths[(int)(1.0)] == "--count"))) {
                log(show(((double)b_tokens.Count)));
            }
            else {
                foreach (var b_item in b_tokens.ToArray()) {
                    log(show(b_item));
                }
            }
        }
    }
void Start() { event_start(); }
}
