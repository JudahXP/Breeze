#!/bin/bash
set -eu
cd "$(dirname "$0")/.."
root="${UNITY_SCRIPTING:-/Applications/Unity/Hub/Editor/6000.7.0f1/Unity.app/Contents/Resources/Scripting}"
tmp=$(mktemp -d)
trap 'rm -f "$tmp"/*.dll "$tmp"/Harness.exe "$tmp"/Assets/"Game Files"/{Jump.cs,jump.brz}; rmdir "$tmp"/Assets/"Game Files" "$tmp"/Assets "$tmp" 2>/dev/null || true' EXIT
refs=("-r:$root/MonoBleedingEdge/lib/mono/4.5/Facades/netstandard.dll")
for module in PhysicsModule ManagedKernelModule AudioModule UnityWebRequestModule UnityWebRequestAudioModule UICommonModule ImageConversionModule CoreModule IMGUIModule InputLegacyModule TextRenderingModule; do
    refs+=("-r:$root/Managed/UnityEngine/UnityEngine.$module.dll")
done
"$root/MonoBleedingEdge/bin/mcs" -warnaserror -target:library -out:"$tmp"/BreezeTest.dll "${refs[@]}" build/*.cs
input=$(find "$root/../PackageManager/ProjectTemplates" -name Unity.InputSystem.dll | head -1)
if [[ -n "$input" ]]; then
    "$root/MonoBleedingEdge/bin/mcs" -warnaserror -target:library -define:ENABLE_INPUT_SYSTEM -out:"$tmp"/BreezeTestNew.dll "-r:$input" "${refs[@]}" build/*.cs
fi
"$root/MonoBleedingEdge/bin/mcs" -warnaserror -target:library -out:"$tmp"/BreezeEditor.dll "${refs[@]}" \
    "-r:$root/Managed/UnityEngine/UnityEditor.CoreModule.dll" unity/Editor/BreezeImporter.cs
echo "Unity compilation passed"
"$root/MonoBleedingEdge/bin/mcs" -warnaserror -out:"$tmp/Harness.exe" tests/ImporterHarness.cs unity/Editor/BreezeImporter.cs
export BRZ_PATH="${BRZ:-$PWD/brz}"

(cd "$tmp" && "$root/MonoBleedingEdge/bin/mono" Harness.exe)
