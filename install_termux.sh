#!/data/data/com.termux/files/usr/bin/bash
set -e

REPO_RAW="https://raw.githubusercontent.com/SPONGEBARZ/bima-tri-dist/main"
INSTALL_DIR="$HOME/.bima_tri/app"
SESS_DIR="$HOME/.bima_tri/sessions"
TARGET="$INSTALL_DIR/bima_cli.py"
SOURCES_FILE="$PREFIX/etc/apt/sources.list"

echo "[*] Installing Bima+ Tri CLI for Termux..."

# Fix dead/reset repo (e.g. https://termux.net on Play Store builds) automatically
MIRRORS=(
    "https://packages-cf.termux.dev/apt/termux-main"
    "https://packages.termux.dev/apt/termux-main"
    "https://grimler.se/termux/termux-main"
)

fix_repo() {
    for m in "${MIRRORS[@]}"; do
        echo "[!] Mencoba mirror: $m ..."
        echo "deb $m stable main" > "$SOURCES_FILE"
        if apt-get update -y >/dev/null 2>&1 && apt-cache show python >/dev/null 2>&1; then
            echo "[+] Mirror OK: $m"
            return 0
        fi
    done
    return 1
}

if ! command -v python >/dev/null 2>&1; then
    if [ -f "$SOURCES_FILE" ] && grep -q "termux\.net" "$SOURCES_FILE"; then
        echo "[!] Repo lama termux.net terdeteksi, mengganti ke mirror resmi..."
        fix_repo || true
    elif ! apt-get update -y >/dev/null 2>&1 || ! apt-cache show python >/dev/null 2>&1; then
        fix_repo || true
    fi
    pkg install -y python || apt-get install -y python
fi

pkg install -y python-cryptography 2>/dev/null || echo "[!] python-cryptography skipped (pure-Python AES-GCM fallback active)"
pip install --quiet requests 2>/dev/null || echo "[!] requests skipped (stdlib urllib fallback active)"

mkdir -p "$INSTALL_DIR" "$SESS_DIR"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/bima_cli.py" ]; then
    cp "$SCRIPT_DIR/bima_cli.py" "$TARGET"
else
    echo "[*] Downloading bima_cli.py ..."
    curl -fsSL "$REPO_RAW/bima_cli.py" -o "$TARGET"
fi

chmod +x "$TARGET"

BIN_PATH="$PREFIX/bin/bima"
cat > "$BIN_PATH" <<EOF
#!/data/data/com.termux/files/usr/bin/bash
export BIMA_SESSIONS_DIR="\$HOME/.bima_tri/sessions"
exec python "$TARGET" "\$@"
EOF
chmod +x "$BIN_PATH"

echo ""
echo "[+] Install selesai!"
echo "    1. Cek Device HWID  : bima hwid"
echo "    2. Aktivasi Lisensi : bima activate <LICENSE_KEY>"
echo "    3. Jalankan Menu    : bima"
