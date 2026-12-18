using System;
using System.Collections.Generic;
using System.IO;

class Tokenizer {
    static bool Letter(char c) {
        return c == '_' || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
    }

    static void Main(string[] args) {
        string s = File.ReadAllText(args[0]);
        var tokens = new List<string>();
        int i = 0;
        while (i < s.Length) {
            int start = i;
            char c = s[i++];
            string kind = null;
            if (Letter(c)) {
                while (i < s.Length && (Letter(s[i]) || char.IsDigit(s[i]))) i++;
                kind = "word";
            } else if (char.IsDigit(c)) {
                while (i < s.Length && char.IsDigit(s[i])) i++;
                kind = "integer";
            } else if (c == '#') {
                while (i < s.Length && s[i] != '\n') i++;
            } else if (c == '"') {
                while (i < s.Length) {
                    char next = s[i++];
                    if (next == '\\' && i < s.Length) i++;
                    else if (next == '"') { kind = "string"; break; }
                }
            } else if (!char.IsWhiteSpace(c)) {
                kind = "symbol";
            }
            if (kind != null) tokens.Add(kind + " " + s.Substring(start, i-start));
        }
        if (args.Length > 1 && args[1] == "--count") Console.WriteLine(tokens.Count);
        else foreach (var token in tokens) Console.WriteLine(token);
    }
}
