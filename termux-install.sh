#!/data/data/com.termux/files/usr/bin/bash
# Build and install music-cli inside Termux on an Android phone or tablet.
# Run it once:  bash termux-install.sh     (takes a long time the first time)
set -e

echo "1/3 Ставлю нужные программы (Rust, компилятор clang, pkg-config)…"
pkg update -y
pkg install -y rust clang pkg-config git

echo "2/3 Собираю music-cli (первый раз может занять 30–60 минут, телефон не выключай)…"
# on a phone, skip the slow whole-program optimisation: much faster build, a tiny bit slower binary
CARGO_PROFILE_RELEASE_LTO=false CARGO_PROFILE_RELEASE_CODEGEN_UNITS=16 cargo build --release --locked

echo "3/3 Ставлю команду music…"
mkdir -p "$HOME/bin"
cp target/release/term-player "$HOME/bin/music"
grep -q 'HOME/bin' "$HOME/.bashrc" 2>/dev/null || echo 'export PATH="$HOME/bin:$PATH"' >> "$HOME/.bashrc"

echo
echo "Готово! Закрой Termux и открой заново, затем напиши:  music"
echo "Музыку ищи в папке:  music ~/storage/music   (сначала termux-setup-storage)"
