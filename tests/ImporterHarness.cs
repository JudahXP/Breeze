// Minimal editor doubles for exercising the real importer's compiler process and file handling.
using System;
using System.IO;
using System.Reflection;
namespace UnityEngine {
    public class TextAsset { public TextAsset(string text) {} }
    public enum RuntimePlatform { OSXEditor, WindowsEditor }
    public static class Application { public static RuntimePlatform platform = RuntimePlatform.OSXEditor; }
    public static class Debug {
        public static string Error;
        public static void LogError(string message) { Error=message; }
    }
}
namespace UnityEditor.AssetImporters {
    public class ScriptedImporterAttribute : Attribute { public ScriptedImporterAttribute(int v,string ext) {} }
    public abstract class ScriptedImporter { public abstract void OnImportAsset(AssetImportContext ctx); }
    public class AssetImportContext {
        public string assetPath;
        public void DependsOnSourceAsset(string path) {}
        public void AddObjectToAsset(string key,object obj) {}
        public void SetMainObject(object obj) {}
    }
}
namespace UnityEditor {
    public class AssetPostprocessor {}
    public class MenuItem : Attribute { public MenuItem(string title) {} }
    public enum ImportAssetOptions { ForceUpdate }
    public static class AssetDatabase {
        public static int Imports;
        public static string AssetPathToGUID(string path) => "source-guid";
        public static void ImportAsset(string path,ImportAssetOptions opt) { Imports++; }
    }
    public static class EditorUtility { public static string OpenFilePanel(string a,string b,string c) => ""; }
    public static class EditorPrefs {
        public static string GetString(string key,string fallback) => fallback;
        public static void SetString(string key,string val) {}
    }
    public static class EditorApplication { public static Action delayCall; }
}
class Harness {
    const string Source = "Assets/Game Files/jump.brz";
    const string Output = "Assets/Game Files/Jump.cs";
    static void Import(string text,int expected,string error=null) {
        File.WriteAllText(Source,text);
        UnityEngine.Debug.Error=null;
        UnityEditor.EditorApplication.delayCall=null;
        typeof(BreezeBuild).GetMethod("OnPostprocessAllAssets",BindingFlags.Static|BindingFlags.NonPublic)
            .Invoke(null,new object[]{new[]{Source},new string[0],new string[0],new string[0]});
        UnityEditor.EditorApplication.delayCall();
        var actual=UnityEngine.Debug.Error;
        if (UnityEditor.AssetDatabase.Imports!=expected ||
            (error==null ? actual!=null : actual==null || !actual.Contains(error)))
            throw new Exception("Unexpected importer result: "+actual);
    }
    public static void Main() {
        Directory.CreateDirectory("Assets/Game Files");
        const string first="on start:\n    print 1";
        Import(first,1);
        Import(first,1);
        Import("on start:\n    print 2",2);
        string good=File.ReadAllText(Output);
        if(!good.Contains("class Jump ") || !good.Contains("show(2.0)")) throw new Exception("Stale output");
        Import("on start:\n    print missing",2,"line 2");
        if(File.ReadAllText(Output)!=good) throw new Exception("Lost valid output");
        File.WriteAllText(Output,"// hand written");
        Import(first,2,"Preserving existing file");
        if(File.ReadAllText(Output)!="// hand written") throw new Exception("Overwrote unrelated script");
        Console.WriteLine("Importer harness passed");
    }
}
