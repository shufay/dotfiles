#!/usr/bin/env bash
# test.sh: check the dotfiles in a throwaway $HOME, without touching yours.
#
# 1. Each zsh file must parse.
# 2. `make sync` must back up real files and symlink into the repo.
# 3. A fresh zsh login shell in the throwaway home must end up with a clean
#    PATH, the aliases and functions loaded, a zsh-style prompt, and no
#    errors printed at startup.
#
# shellcheck disable=SC2016,SC2088,SC2329
# (SC2016: the probes are single-quoted on purpose, so the zsh under test
#  expands them, not this script. SC2088: "~" appears only in descriptions.
#  SC2329: helpers are called through `check`.)
set -u
cd "$(dirname "$0")" || exit 1
repo="$PWD"
failures=0

check() {  # usage: check "description" command [args...]
    local description="$1"; shift
    if "$@"; then
        echo "ok   - $description"
    else
        echo "FAIL - $description"
        failures=$((failures + 1))
    fi
}

# --- 1. Syntax -------------------------------------------------------------
check ".zprofile parses" zsh -n .zprofile
check ".zshrc parses"    zsh -n .zshrc
check ".aliases parses"  zsh -n .aliases

# --- 2. make sync ----------------------------------------------------------
sandbox="$(mktemp -d)"
trap 'rm -rf "$sandbox"' EXIT
home="$sandbox/home"
mkdir -p "$home"
echo "old contents" > "$home/.zshrc"   # a real file that must survive
make --no-print-directory sync HOME="$home" > /dev/null

check "sync backs up an existing file" \
    test "$(cat "$home/.zshrc.bak")" = "old contents"
check "sync symlinks into the repo" \
    test "$(readlink "$home/.zshrc")" = "$repo/.zshrc"

# --- 3. A fresh login shell ------------------------------------------------
# env -i starts from an empty environment, as a new Terminal window would.
login_zsh() {
    env -i HOME="$home" PATH="/usr/bin:/bin" TERM=dumb \
        zsh -l -i -c "$1" < /dev/null 2>&1
}

# One fact per line, so the checks can grep for them.
out="$(login_zsh '
echo "PATH=$PATH"
echo "SAVEHIST=$SAVEHIST"
echo "PROMPT=$PROMPT"
alias ll > /dev/null 2>&1 && echo "has alias ll"
alias pbcopy > /dev/null 2>&1 && echo "has alias pbcopy"
command -v scp_to_rc > /dev/null 2>&1 && echo "has function scp_to_rc"
')"
path="$(printf '%s\n' "$out" | sed -n 's/^PATH=//p')"

has_line()   { printf '%s\n' "$out" | grep -qxF "$1"; }
lacks_line() { ! has_line "$1"; }
no_errors()  { ! printf '%s\n' "$out" | grep -qiE 'error|not found|no such|insecure'; }
path_has()   { [[ ":$path:" == *":$1:"* ]]; }
no_empty_path_entry() { [[ ":$path:" != *::* ]]; }
no_duplicate_path_entry() {
    [ -z "$(printf '%s\n' "$path" | tr ':' '\n' | sort | uniq -d)" ]
}

check "no startup errors"              no_errors
check "no empty PATH entry (= cwd)"    no_empty_path_entry
check "no duplicate PATH entries"      no_duplicate_path_entry
check "~/.local/bin on PATH"           path_has "$home/.local/bin"
check "history is saved"               has_line "SAVEHIST=10000"
check "prompt uses zsh escapes"        has_line 'PROMPT=%~ %F{cyan}$%f '
check "aliases loaded"                 has_line "has alias ll"
check "pbcopy is not aliased"          lacks_line "has alias pbcopy"
check "scp helpers loaded"             has_line "has function scp_to_rc"
if [ -x /opt/homebrew/bin/brew ]; then
    check "Homebrew on PATH"           path_has /opt/homebrew/bin
else
    echo "skip - Homebrew on PATH (no /opt/homebrew/bin/brew here)"
fi

echo
if [ "$failures" -eq 0 ]; then
    echo "All checks passed."
else
    echo "$failures check(s) failed."
fi
exit "$failures"
