#!/bin/sh
# pcp-pmv installer — Arch, Debian, Fedora and their derivatives.
#
#   sh install.sh               install to /usr/local/bin
#   sh install.sh --user        install to ~/.local/bin (no root for the files)
#   sh install.sh --uninstall   remove (add --user if installed that way)
#
# Environment: PREFIX=/some/dir overrides the install prefix.
set -eu

REPO_RAW="https://raw.githubusercontent.com/beddiaftrav-sys/pcp-pmv/main"
MODE=install
USER_INSTALL=0
for arg in "$@"; do
    case "$arg" in
        --user) USER_INSTALL=1 ;;
        --uninstall) MODE=uninstall ;;
        -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        *) echo "unknown option: $arg" >&2; exit 2 ;;
    esac
done

if [ "$USER_INSTALL" = 1 ]; then
    BINDIR="${PREFIX:-$HOME/.local}/bin"
else
    BINDIR="${PREFIX:-/usr/local}/bin"
fi

say() { printf '\033[1;36m::\033[0m %s\n' "$*"; }
fail() { printf '\033[1;31merror:\033[0m %s\n' "$*" >&2; exit 1; }

# Run a command as root only when needed.
as_root() {
    if [ "$(id -u)" = 0 ]; then
        "$@"
    elif command -v sudo >/dev/null 2>&1; then
        sudo "$@"
    elif command -v doas >/dev/null 2>&1; then
        doas "$@"
    else
        fail "root is needed for: $* (install sudo, or use --user)"
    fi
}

# Use root for the files only if the target directory is not writable.
in_bindir() {
    probe="$BINDIR"
    while [ ! -e "$probe" ]; do probe=$(dirname "$probe"); done
    if [ -w "$probe" ]; then "$@"; else as_root "$@"; fi
}

if [ "$MODE" = uninstall ]; then
    in_bindir rm -f "$BINDIR/pcp" "$BINDIR/pmv"
    say "removed $BINDIR/pcp and $BINDIR/pmv"
    exit 0
fi

# ── dependencies: python3 + rich ──
if python3 -c 'import rich' >/dev/null 2>&1; then
    say "python3 and rich are already installed"
elif command -v pacman >/dev/null 2>&1; then
    say "installing python + python-rich (pacman)"
    as_root pacman -Sy --needed --noconfirm python python-rich
elif command -v dnf >/dev/null 2>&1; then
    say "installing python3 + python3-rich (dnf)"
    as_root dnf install -y python3 python3-rich
elif command -v apt-get >/dev/null 2>&1; then
    say "installing python3 + python3-rich (apt)"
    as_root apt-get update
    as_root env DEBIAN_FRONTEND=noninteractive apt-get install -y python3 python3-rich
else
    fail "unsupported distribution: install python3 and the 'rich' Python module, then run again"
fi
python3 -c 'import rich' >/dev/null 2>&1 || fail "the 'rich' Python module is still missing"

# ── the program ──
SRC_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" 2>/dev/null && pwd || echo "")
TMP=""
if [ "$(basename -- "$0")" = install.sh ] && [ -n "$SRC_DIR" ] && [ -f "$SRC_DIR/pcp" ]; then
    SRC="$SRC_DIR/pcp"
else
    # Run through a pipe (curl | sh): fetch the program.
    TMP=$(mktemp)
    trap 'rm -f "$TMP"' EXIT
    say "downloading pcp"
    if command -v curl >/dev/null 2>&1; then
        curl -fsSL "$REPO_RAW/pcp" -o "$TMP"
    elif command -v wget >/dev/null 2>&1; then
        wget -qO "$TMP" "$REPO_RAW/pcp"
    else
        fail "curl or wget is needed to download pcp"
    fi
    SRC="$TMP"
fi

in_bindir mkdir -p "$BINDIR"
in_bindir install -m 755 "$SRC" "$BINDIR/pcp"
in_bindir ln -sfn pcp "$BINDIR/pmv"
say "installed $BINDIR/pcp and $BINDIR/pmv"

case ":$PATH:" in
    *":$BINDIR:"*) ;;
    *) say "note: $BINDIR is not in your PATH" ;;
esac
say "try:  pcp --help"
