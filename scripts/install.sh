#!/bin/sh
set -eu
cd "$(dirname "$0")/.."
prefix=${BREEZE_HOME:-"$HOME/.breeze"}
mkdir -p "$prefix/bin" "$HOME/.vscode/extensions/vscode-breeze"
case "$(uname -s)" in
 Darwin) builder=build_macos.sh ;;
 Linux) builder=build_linux.sh ;;
 *) echo "Use scripts/install.ps1 on Windows" >&2; exit 1 ;;
esac
# Build in isolation so the checkout and bundled Apple Silicon executable stay intact.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cp -R bootstrap compiler runtime std scripts examples "$work/"
sh "$work/scripts/$builder"
cp "$work/brz" "$prefix/bin/brz.new"
mv "$prefix/bin/brz.new" "$prefix/bin/brz"
cp -R runtime std vscode-breeze "$prefix/"
cp -R vscode-breeze/. "$HOME/.vscode/extensions/vscode-breeze/"
# brz test resolves fixtures relative to its executable.
cp -R tests examples "$prefix/bin/"
case "${SHELL:-}" in
 */zsh) profile="$HOME/.zshrc" ;;
 */bash) profile="$HOME/.bashrc" ;;
 *) profile="$HOME/.profile" ;;
esac
case "$prefix" in *"'"*) echo "Add $prefix/bin to PATH manually"; exit 1;; esac
line="export PATH='$prefix/bin':\$PATH"
if ! grep -Fqx "$line" "$profile" 2>/dev/null; then printf '\n%s\n' "$line" >> "$profile"; fi
"$prefix/bin/brz" --version
echo "Installed in $prefix. Restart your shell and reload VS Code."
