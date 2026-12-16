#![allow(unused_assignments)]
// Generated scripts only use a subset of the library. Source identifiers preserve Breeze casing.
#![allow(
    dead_code,
    unused_mut,
    unused_variables,
    unused_parens,
    non_snake_case,
    non_camel_case_types,
    non_upper_case_globals
)]
use std::{
    cell::RefCell,
    collections::HashMap,
    hash::{Hash, Hasher},
    rc::Rc,
};
type Seq<T> = Rc<RefCell<Vec<T>>>;
type Dict<K, V> = Rc<RefCell<HashMap<K, V>>>;
#[derive(Clone, Copy, PartialEq)]
struct NumKey(f64);
impl Eq for NumKey {}
impl Hash for NumKey {
    fn hash<H: Hasher>(&self, h: &mut H) {
        h.write_u64(if self.0 == 0.0 { 0 } else { self.0.to_bits() });
    }
}
fn seq<T>(v: Vec<T>) -> Seq<T> {
    Rc::new(RefCell::new(v))
}
fn dict<K: Hash + Eq, V>(v: Vec<(K, V)>) -> Dict<K, V> {
    Rc::new(RefCell::new(v.into_iter().collect()))
}
fn snapshot<T: Clone>(v: Seq<T>) -> Vec<T> {
    v.borrow().clone()
}
trait Items<K, V> {
    fn read(&self, k: K) -> V;
    fn write(&mut self, k: K, v: V);
    fn size(&self) -> usize;
}
impl<T: Clone> Items<usize, T> for Vec<T> {
    fn read(&self, i: usize) -> T {
        self[i].clone()
    }
    fn write(&mut self, i: usize, v: T) {
        self[i] = v;
    }
    fn size(&self) -> usize {
        self.len()
    }
}
impl<K: Hash + Eq, V: Clone> Items<K, V> for HashMap<K, V> {
    fn read(&self, k: K) -> V {
        self[&k].clone()
    }
    fn write(&mut self, k: K, v: V) {
        self.insert(k, v);
    }
    fn size(&self) -> usize {
        self.len()
    }
}
fn get_item<K, V, C: Items<K, V>>(v: Rc<RefCell<C>>, k: K) -> V {
    v.borrow().read(k)
}
fn put_item<K, V, C: Items<K, V>>(v: Rc<RefCell<C>>, k: K, x: V) {
    v.borrow_mut().write(k, x)
}
fn count<K, V, C: Items<K, V>>(v: Rc<RefCell<C>>) -> usize {
    v.borrow().size()
}
fn m_push<T>(v: Seq<T>, x: T) {
    v.borrow_mut().push(x)
}
fn m_pop<T>(v: Seq<T>) -> T {
    v.borrow_mut().pop().expect("empty list")
}
fn m_remove<T: PartialEq>(v: Seq<T>, x: T) {
    let mut a = v.borrow_mut();
    if let Some(i) = a.iter().position(|e| *e == x) {
        a.remove(i);
    }
}
fn m_keys<K: Clone, V>(d: Dict<K, V>) -> Seq<K> {
    seq(d.borrow().keys().cloned().collect())
}
fn m_num_keys<V>(d: Dict<NumKey, V>) -> Seq<f64> {
    seq(d.borrow().keys().map(|k| k.0).collect())
}
fn m_erase<K: Hash + Eq, V>(d: Dict<K, V>, k: K) {
    d.borrow_mut().remove(&k);
}
fn m_has<K: Hash + Eq, V>(d: Dict<K, V>, k: K) -> bool {
    d.borrow().contains_key(&k)
}
fn log(s: String) {
    println!("{}", s)
}
fn f_abs(x: f64) -> f64 {
    x.abs()
}
fn f_floor(x: f64) -> f64 {
    x.floor()
}
fn f_sin(x: f64) -> f64 {
    x.sin()
}
fn f_random(a: f64, b: f64) -> f64 {
    thread_local! {static STATE:std::cell::Cell<u64>=std::cell::Cell::new(std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos() as u64);}
    STATE.with(|s| {
        let n = s.get().wrapping_mul(6364136223846793005).wrapping_add(1);
        s.set(n);
        a + (b - a) * ((n >> 11) as f64 / 9007199254740992.0)
    })
}
fn f_args() -> Seq<String> {
    seq(std::env::args().skip(1).collect())
}
fn f_read_file(p: String) -> String {
    std::fs::read_to_string(p).expect("read_file failed")
}
fn f_write_file(p: String, s: String) {
    std::fs::write(p, s).expect("write_file failed")
}
fn f_file_exists(p: String) -> bool {
    std::path::Path::new(&p).is_file()
}
fn f_run_command(cmd: String) -> f64 {
    let (shell, arg) = if cfg!(windows) {
        ("cmd", "/C")
    } else {
        ("sh", "-c")
    };
    std::process::Command::new(shell)
        .arg(arg)
        .arg(cmd)
        .status()
        .expect("command failed")
        .code()
        .unwrap_or(-1) as f64
}
fn f_is_alpha(c: String) -> bool {
    c.len() == 1 && c.as_bytes()[0].is_ascii_alphabetic()
}
fn f_is_digit(c: String) -> bool {
    c.len() == 1 && c.as_bytes()[0].is_ascii_digit()
}
fn text_len(s: &str) -> usize {
    if s.is_ascii() {
        s.len()
    } else {
        s.chars().count()
    }
}
fn m_trim(s: &str) -> String {
    s.trim().to_string()
}
fn m_split(s: &str, sep: String) -> Seq<String> {
    seq(if sep.is_empty() {
        s.chars().map(|v| v.to_string()).collect()
    } else {
        s.split(&sep).map(str::to_string).collect()
    })
}
fn m_contains(s: &str, x: String) -> bool {
    s.contains(&x)
}
fn m_starts_with(s: &str, x: String) -> bool {
    s.starts_with(&x)
}
fn m_ends_with(s: &str, x: String) -> bool {
    s.ends_with(&x)
}
fn m_replace(s: &str, x: String, y: String) -> String {
    s.replace(&x, &y)
}
fn m_slice(s: &str, i: f64, j: f64) -> String {
    s.chars().skip(i as usize).take((j - i) as usize).collect()
}
fn m_char_at(s: &str, i: f64) -> String {
    s.chars()
        .nth(i as usize)
        .map_or(String::new(), |c| c.to_string())
}
trait Vector: Copy {
    fn zip(self, b: Self, op: fn(f64, f64) -> f64) -> Self;
    fn fill(x: f64) -> Self;
    fn length(self) -> f64;
}
macro_rules! vector{
 ($t:ident,$($c:ident),+) => {
  #[derive(Clone,Copy,Debug,PartialEq)]struct $t{$($c:f64),+}
  impl Vector for $t{
   fn zip(self,b:Self,op:fn(f64,f64)->f64)->Self{Self{$($c:op(self.$c,b.$c)),+}}
   fn fill(x:f64)->Self{Self{$($c:x),+}}
   fn length(self)->f64{(0.0 $(+self.$c*self.$c)+).sqrt()}
  }
 }
}
vector!(V2, x, y);
vector!(V3, x, y, z);
fn f_vec2(x: f64, y: f64) -> V2 {
    V2 { x, y }
}
fn f_vec3(x: f64, y: f64, z: f64) -> V3 {
    V3 { x, y, z }
}
fn v_add<T: Vector>(a: T, b: T) -> T {
    a.zip(b, |x, y| x + y)
}
fn v_sub<T: Vector>(a: T, b: T) -> T {
    a.zip(b, |x, y| x - y)
}
fn v_mul<T: Vector>(a: T, b: T) -> T {
    a.zip(b, |x, y| x * y)
}
fn v_div<T: Vector>(a: T, b: T) -> T {
    a.zip(b, |x, y| x / y)
}
fn v_scale<T: Vector>(a: T, b: f64) -> T {
    v_mul(a, T::fill(b))
}
fn v_divide<T: Vector>(a: T, b: f64) -> T {
    v_div(a, T::fill(b))
}
fn m_length<T: Vector>(a: T) -> f64 {
    a.length()
}
fn m_distance<T: Vector>(a: T, b: T) -> f64 {
    v_sub(a, b).length()
}
fn m_normalized<T: Vector>(a: T) -> T {
    if a.length() == 0.0 {
        a
    } else {
        v_divide(a, a.length())
    }
}
fn m_remove_ref<T>(v: Seq<Rc<RefCell<T>>>, x: Rc<RefCell<T>>) {
    let mut a = v.borrow_mut();
    if let Some(i) = a.iter().position(|e| Rc::ptr_eq(e, &x)) {
        a.remove(i);
    }
}
fn f_join_text(items:Seq<String>,sep:String)->String{items.borrow().join(&sep)}
fn f_exe_dir()->String{std::env::current_exe().unwrap().parent().unwrap().to_string_lossy().into_owned()}
fn f_exit(status:f64){std::process::exit(status as i32)}
fn f_warn(message:String){eprintln!("{}",message)}
fn f_byte_count(message:String)->f64{message.len() as f64}
fn f_absolute(path:String)->String{std::fs::canonicalize(&path).map(|p|p.to_string_lossy().into_owned()).unwrap_or(path)}
fn f_decimal(s:String)->f64{s.parse().unwrap_or(0.)}
fn f_read_packet()->String{
 use std::io::{BufRead,Read};
 let mut input=std::io::stdin().lock();
 let mut n=0;
 loop{
 let mut line=String::new();
 if input.read_line(&mut line).unwrap_or(0)==0{return String::new()}
 if line.trim().is_empty(){break}
 if line.to_lowercase().starts_with("content-length:"){n=line[15..].trim().parse().unwrap_or(0);}
 }
 let mut data=vec![0;n];
 if input.read_exact(&mut data).is_err(){return String::new()}
 String::from_utf8_lossy(&data).into_owned()
}
fn f_send_packet(s:String){use std::io::Write;print!("Content-Length: {}\r\n\r\n{}",s.len(),s);std::io::stdout().flush().unwrap();}
fn f_fail(s:String){std::panic::set_hook(Box::new(|_|{}));std::panic::panic_any(s)}

// The stage-zero seed builds the compiler only. RPC transport needs the Cocoa runtime.
fn f_listen(){panic!("use the native stage 2 or later for LSP")}
fn f_json_field(_:String,_:String)->String{unreachable!()}

fn f_temp_dir()->String{
 let p=std::env::temp_dir().join(format!("brz-{}-{}",std::process::id(),std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap().as_nanos()));
 std::fs::create_dir(&p).unwrap();
 p.to_string_lossy().into_owned()
}

fn f_host_target()->String {
    let os = if cfg!(windows) {"windows"} else if cfg!(target_os="macos") {"macos"} else {"linux"};
    format!("{}-{}",os,if cfg!(target_arch="aarch64") {"arm64"} else {"x64"})
}
fn f_asset_data(path:String)->String {
    let bytes = std::fs::read(path).expect("missing texture");
    let table = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
    let mut out=String::from("data:image/png;base64,");
    for part in bytes.chunks(3) {
        let x=((part[0] as usize)<<16)|((*part.get(1).unwrap_or(&0) as usize)<<8)|(*part.get(2).unwrap_or(&0) as usize);
        for i in 0..4 {out.push(if i>part.len(){'='}else{table[(x>>(18-i*6))&63] as char});}
    }
    out
}
