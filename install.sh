#!/bin/sh
# Installs ani-hindi-cli (and its dependencies on apt based systems, WSL included)

prefix="${PREFIX:-/usr/local}"
here="$(cd "$(dirname "$0")" && pwd)"

say() { printf "\033[1;34m%s\033[0m\n" "$*"; }
fail() {
    printf "\033[1;31m%s\033[0m\n" "$*" >&2
    exit 1
}

if [ "$(id -u)" -eq 0 ]; then
    sudo_cmd=""
else
    command -v sudo >/dev/null || fail "sudo not found, run this script as root"
    sudo_cmd="sudo"
fi

if [ "$1" = "--uninstall" ]; then
    $sudo_cmd rm -f "$prefix/bin/ani-hindi-cli" "$prefix/share/man/man1/ani-hindi-cli.1"
    say "ani-hindi-cli removed"
    exit 0
fi

if command -v apt-get >/dev/null; then
    say "Installing dependencies (curl jq fzf mpv ffmpeg)..."
    $sudo_cmd apt-get update && $sudo_cmd apt-get install -y curl jq fzf mpv ffmpeg || fail "apt install failed"
else
    say "apt not found, make sure curl, jq, fzf, mpv and ffmpeg are installed yourself"
fi

if ! command -v yt-dlp >/dev/null; then
    say "Installing yt-dlp..."
    command -v curl >/dev/null || fail "curl not found"
    $sudo_cmd curl -fsSL https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o "$prefix/bin/yt-dlp" || fail "yt-dlp download failed"
    $sudo_cmd chmod a+rx "$prefix/bin/yt-dlp"
fi

say "Installing ani-hindi-cli to $prefix/bin..."
$sudo_cmd mkdir -p "$prefix/bin" "$prefix/share/man/man1"
sed 's/\r$//' "$here/ani-hindi-cli" >"${TMPDIR:-/tmp}/ani-hindi-cli.$$" || fail "could not read ani-hindi-cli"
$sudo_cmd install -m 755 "${TMPDIR:-/tmp}/ani-hindi-cli.$$" "$prefix/bin/ani-hindi-cli"
rm -f "${TMPDIR:-/tmp}/ani-hindi-cli.$$"
[ -f "$here/ani-hindi-cli.1" ] && $sudo_cmd install -m 644 "$here/ani-hindi-cli.1" "$prefix/share/man/man1/ani-hindi-cli.1"

say "Done: $(ani-hindi-cli -V 2>/dev/null || echo 'installed, open a new terminal if the command is not found')"
