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
#[derive(Clone, Copy, PartialEq, Eq, Hash, Debug)]
enum E_Kind {
    v_Idle,
    v_Word,
    v_Integer,
    v_Quoted,
    v_Comment,
}
fn f_tokenize(mut b_source: String) -> Seq<String> {
    let mut b_tokens: Seq<String> = seq(vec![]);
    let mut b_state: E_Kind = E_Kind::v_Idle;
    let mut b_token: String = "".to_string();
    let mut b_escaped: bool = false;
    for b_ch in (b_source.clone() + &"\n".to_string())
        .chars()
        .map(|c| c.to_string())
    {
        let mut b_consume: bool = false;
        let match_16 = b_state.clone();
        if (match_16 == E_Kind::v_Word) {
            if (f_is_alpha(b_ch.clone())
                || f_is_digit(b_ch.clone())
                || (b_ch.clone() == "_".to_string()))
            {
                b_token = (b_token.clone() + &b_ch.clone());
                b_consume = true;
            } else {
                m_push(b_tokens.clone(), ("word ".to_string() + &b_token.clone()));
                b_state = E_Kind::v_Idle;
            }
        } else if (match_16 == E_Kind::v_Integer) {
            if (f_is_digit(b_ch.clone())) {
                b_token = (b_token.clone() + &b_ch.clone());
                b_consume = true;
            } else {
                m_push(
                    b_tokens.clone(),
                    ("integer ".to_string() + &b_token.clone()),
                );
                b_state = E_Kind::v_Idle;
            }
        } else if (match_16 == E_Kind::v_Quoted) {
            b_consume = true;
            b_token = (b_token.clone() + &b_ch.clone());
            if ((b_ch.clone() == "\"".to_string()) && (!b_escaped.clone())) {
                m_push(b_tokens.clone(), ("string ".to_string() + &b_token.clone()));
                b_state = E_Kind::v_Idle;
            }
            b_escaped = ((b_ch.clone() == "\\".to_string()) && (!b_escaped.clone()));
        } else if (match_16 == E_Kind::v_Comment) {
            b_consume = true;
            if (b_ch.clone() == "\n".to_string()) {
                b_state = E_Kind::v_Idle;
            }
        } else if (match_16 == E_Kind::v_Idle) {
            b_consume = false;
        }
        if (!b_consume.clone()) {
            b_token = b_ch.clone();
            if (f_is_alpha(b_ch.clone()) || (b_ch.clone() == "_".to_string())) {
                b_state = E_Kind::v_Word;
            }
            if (f_is_digit(b_ch.clone())) {
                b_state = E_Kind::v_Integer;
            }
            if (b_ch.clone() == "#".to_string()) {
                b_state = E_Kind::v_Comment;
            }
            if (b_ch.clone() == "\"".to_string()) {
                b_state = E_Kind::v_Quoted;
            }
            if ((b_state.clone() == E_Kind::v_Idle) && (m_trim(&b_ch.clone()) != "".to_string())) {
                m_push(b_tokens.clone(), ("symbol ".to_string() + &b_ch.clone()));
            }
        }
    }
    return b_tokens.clone();
}
fn event_start() -> () {
    let mut b_paths: Seq<String> = f_args();
    if ((count(b_paths.clone()) as f64) == 0.0) {
        log(("Usage: MiniTokenizer input.brz [--count]".to_string()).to_string());
    } else {
        let mut b_tokens: Seq<String> =
            f_tokenize(f_read_file(get_item(b_paths.clone(), (0.0) as usize)));
        if (((count(b_paths.clone()) as f64) > 1.0)
            && (get_item(b_paths.clone(), (1.0) as usize) == "--count".to_string()))
        {
            log((count(b_tokens.clone()) as f64).to_string());
        } else {
            for b_item in snapshot(b_tokens.clone()) {
                log((b_item.clone()).to_string());
            }
        }
    }
}
fn main() {
    event_start();
}
