#!/usr/bin/env bash
# One-command Linux setup. Targets Ubuntu/Debian (apt); Fedora/Arch partly supported.
# Usage: ./install.sh            (installs everything)
#        ./install.sh brave obs  (installs only the named steps)
# Safe to re-run: every step skips what's already installed.
set -uo pipefail

FAILED=(); MANUAL=()
say()  { printf '\n\033[1;36m==> %s\033[0m\n' "$*"; }
warn() { printf '\033[1;33m!! %s\033[0m\n' "$*"; }
need_manual() { MANUAL+=("$1"); warn "$1"; }
run()  { "$@" || { FAILED+=("$*"); warn "failed: $*"; return 1; }; }

# ---- distro detection ------------------------------------------------------
if   command -v apt-get >/dev/null; then PM=apt
elif command -v dnf     >/dev/null; then PM=dnf
elif command -v pacman  >/dev/null; then PM=pacman
else echo "Unsupported distro"; exit 1; fi

pkg() { # pkg <apt-name> [dnf-name] [pacman-name]
  case $PM in
    apt)    sudo apt-get install -y "$1" ;;
    dnf)    sudo dnf install -y "${2:-$1}" ;;
    pacman) sudo pacman -S --needed --noconfirm "${3:-$1}" ;;
  esac
}
fp() { flatpak install -y --noninteractive flathub "$1"; }
have() { command -v "$1" >/dev/null; }

gh_latest_asset() { # gh_latest_asset owner/repo 'regex' -> download URL
  curl -fsSL "https://api.github.com/repos/$1/releases/latest" \
    | grep -oE '"browser_download_url": *"[^"]+"' | cut -d'"' -f4 | grep -E "$2" | head -1
}

# ---- steps -----------------------------------------------------------------
step_base() {
  say "Base tools + Flatpak"
  [ $PM = apt ] && run sudo apt-get update
  for p in curl wget git ca-certificates unzip; do run pkg "$p"; done
  have flatpak || run pkg flatpak
  sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
}

step_docker() {
  say "Docker"
  have docker || { curl -fsSL https://get.docker.com | sudo sh; }
  sudo usermod -aG docker "$USER" && warn "Log out/in so the docker group applies"
}

step_zed()        { say "Zed";        have zed || curl -fsSL https://zed.dev/install.sh | sh; }
step_7zip()       { say "7-Zip";      have 7zz || have 7z || { run pkg 7zip || run pkg p7zip-full; }; }
step_cryptomator(){ say "Cryptomator"; run fp org.cryptomator.Cryptomator; }
step_brave()      { say "Brave";      have brave-browser || curl -fsS https://dl.brave.com/install.sh | sh; }
step_telegram()   { say "Telegram";   run fp org.telegram.desktop; }
step_freecad()    { say "FreeCAD";    run fp org.freecad.FreeCAD; }
step_mixxx()      { say "Mixxx";      run fp org.mixxx.Mixxx; }
step_localsend()  { say "LocalSend";  run fp org.localsend.localsend_app; }
step_obs()        { say "OBS Studio"; run fp com.obsproject.Studio; }
step_digikam()    { say "digiKam";    run fp org.kde.digikam; }
step_stremio()    { say "Stremio";    run fp com.stremio.Stremio; }

step_gimp()       { say "GIMP";       run fp org.gimp.GIMP; }
step_inkscape()   { say "Inkscape";   run fp org.inkscape.Inkscape; }
step_libreoffice(){ say "LibreOffice"; run fp org.libreoffice.LibreOffice; }
step_okular()     { say "Okular";     run fp org.kde.okular; }
step_pdfarranger(){ say "PDF Arranger"; run fp com.github.jeromerobert.pdfarranger; }
step_librecad()   { say "LibreCAD";   run fp org.librecad.librecad; }
step_steam()      { say "Steam";      run fp com.valvesoftware.Steam; }
step_blender()    { say "Blender";    run fp org.blender.Blender; }
step_krita()      { say "Krita";      run fp org.kde.krita; }
step_virtualbox() {
  say "VirtualBox"
  case $PM in
    apt)    run pkg virtualbox ;;
    pacman) run pkg virtualbox; run pkg virtualbox-host-dkms ;;
    dnf)    need_manual "VirtualBox on Fedora: not in default repos; add Oracle's repo or RPM Fusion, then dnf install VirtualBox"; return ;;
  esac
  sudo usermod -aG vboxusers "$USER"
  need_manual "VirtualBox: if Secure Boot is on, you'll get a MOK enrollment prompt at next reboot (set a password, choose Enroll MOK), or the kernel modules won't load. Log out/in for the vboxusers group"
}
step_gparted()    { say "GParted";    have gparted || run pkg gparted; }
step_git()        { say "Git";        have git || run pkg git; }
step_desktoptools() {
  say "Desktop tools (Spotlight/PowerToys equivalents)"
  # Ulauncher: launcher (Spotlight / PowerToys Run). Native install, since its sandboxed Flatpak can't launch host apps well.
  case $PM in
    apt)    have ulauncher || { sudo add-apt-repository -y ppa:agornostal/ulauncher && sudo apt-get update && run pkg ulauncher || run pkg ulauncher; } ;;
    dnf)    run pkg ulauncher ;;
    pacman) have ulauncher || need_manual "Ulauncher: only in the AUR on Arch (e.g. yay -S ulauncher)" ;;
  esac
  run fp com.github.tenderowl.frog          # Text Extractor (OCR from screen)
  run fp com.github.hluk.copyq              # clipboard history
  run fp com.mattjakeman.ExtensionManager   # enable GNOME extensions
  run pkg gpick                             # Color Picker
  if [ $PM = pacman ]; then                 # Keyboard Manager
    have input-remapper-gtk || need_manual "Input Remapper: only in the AUR on Arch (e.g. yay -S input-remapper-git)"
  else run pkg input-remapper; fi
  sudo systemctl enable --now input-remapper 2>/dev/null
  need_manual "Desktop tools: open Extension Manager and enable Caffeine (Awake) and Clipboard Indicator if you want them. Tiling Assistant (FancyZones) is built in: Settings > Multitasking. Set Ulauncher's hotkey to Ctrl+Space (it defaults to Ctrl+Space; autostart is in its preferences)"
}
step_filezilla()  { say "FileZilla (WinSCP has no Linux version)"; run fp org.filezillaproject.Filezilla; }
step_minecraft()  { say "Minecraft Launcher"; run fp com.mojang.Minecraft; }
# Ubuntu ships these two preinstalled; the Flatpak is only for distros that do not.
step_firefox()    { say "Firefox";     have firefox     || run fp org.mozilla.firefox; }
step_thunderbird(){ say "Thunderbird"; have thunderbird || run fp org.mozilla.Thunderbird; }
step_qflipper() {
  say "qFlipper (Flipper Zero)"
  run fp one.flipperzero.qFlipper
  # The Flatpak cannot install USB rules on the host, and without them the Flipper is not accessible.
  # Copied from flipperdevices/qFlipper, installer-assets/udev/42-flipperzero.rules
  sudo tee /etc/udev/rules.d/42-flipperzero.rules >/dev/null <<'EOF'
#Flipper Zero serial port
SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5740", ATTRS{manufacturer}=="Flipper Devices Inc.", TAG+="uaccess", GROUP="dialout"
#Flipper Zero DFU
SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", ATTRS{manufacturer}=="STMicroelectronics", TAG+="uaccess", GROUP="dialout"
#Flipper ESP32s2 BlackMagic
SUBSYSTEMS=="usb", ATTRS{idVendor}=="303a", ATTRS{idProduct}=="40??", ATTRS{manufacturer}=="Flipper Devices Inc.", TAG+="uaccess", GROUP="dialout"
#Flipper U2F
SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="5741", ATTRS{manufacturer}=="Flipper Devices Inc.", ENV{ID_SECURITY_TOKEN}="1"
EOF
  sudo udevadm control --reload-rules && sudo udevadm trigger
}

step_qbittorrent(){ say "qBittorrent"; run fp org.qbittorrent.qBittorrent; }
step_rustdesk()   { say "RustDesk"; run fp com.rustdesk.RustDesk; }
step_vlc()        { say "VLC";        run fp org.videolan.VLC; }
step_aimp() {
  say "AIMP"
  # The native Linux build is a beta with a per-release download link on aimp.ru, so (like Vital)
  # install whatever package is in ~/Downloads and fall back to Audacious until then.
  local ext f
  case $PM in apt) ext='*.deb' ;; dnf) ext='*.rpm' ;; pacman) ext='*.pkg*' ;; esac
  f=$(ls "$HOME"/Downloads/aimp$ext 2>/dev/null | tail -1)
  if [ -n "$f" ]; then install_pkg_file "$f"; return; fi
  need_manual "AIMP: download the Linux build from https://aimp.ru/?do=download&os=linux into ~/Downloads, then re-run: ./install.sh aimp. Installing Audacious (skinnable, AIMP-like) in the meantime"
  run fp org.atheme.audacious
}

step_claude() {
  say "Claude Code (CLI) + Claude Desktop (beta, Ubuntu/Debian only)"
  have claude || curl -fsSL https://claude.ai/install.sh | bash
  [ $PM = apt ] && ! have claude-desktop && install_claude_desktop
  return 0
}

# Official apt repo, per https://code.claude.com/docs/en/desktop-linux
install_claude_desktop() {
  local key=/usr/share/keyrings/claude-desktop-archive-keyring.asc
  local want=31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE got
  case $(dpkg --print-architecture) in amd64|arm64) ;; *) return ;; esac
  have gpg || run pkg gnupg
  run sudo curl -fsSLo "$key" https://downloads.claude.ai/claude-desktop/key.asc || return
  got=$(gpg --show-keys --with-colons "$key" | awk -F: '$1=="pub"{p=1} $1=="fpr"&&p{print $10;p=0}')
  if [ "$got" != "$want" ]; then
    sudo rm -f "$key"
    need_manual "Claude Desktop: signing key fingerprint did not match, so nothing was added. See code.claude.com/docs/en/desktop-linux"
    return
  fi
  echo "deb [arch=amd64,arm64 signed-by=$key] https://downloads.claude.ai/claude-desktop/apt/stable stable main" \
    | sudo tee /etc/apt/sources.list.d/claude-desktop.list >/dev/null
  run sudo apt-get update && run pkg claude-desktop
}

step_reaper() {
  say "REAPER"
  have reaper || [ -x "$HOME/opt/REAPER/reaper" ] && { echo "already installed"; return; }
  local rel url tmp; tmp=$(mktemp -d)
  rel=$(curl -fsSL https://www.reaper.fm/download.php | grep -oE 'files/[0-9]+\.x/reaper[0-9]+_linux_x86_64\.tar\.xz' | head -1)
  [ -z "$rel" ] && { need_manual "REAPER: couldn't find download link; get the Linux tarball from reaper.fm and run its install-reaper.sh"; return; }
  run curl -fsSL -o "$tmp/reaper.tar.xz" "https://www.reaper.fm/$rel" || return
  tar -xf "$tmp/reaper.tar.xz" -C "$tmp"
  (cd "$tmp"/reaper_linux_x86_64 && ./install-reaper.sh --install "$HOME/opt" --integrate-desktop --quiet)
  rm -rf "$tmp"
}

step_resolve() {
  say "DaVinci Resolve Studio"
  # Blackmagic gates the download behind a registration form: no direct URL exists.
  local zip; zip=$(ls "$HOME"/Downloads/DaVinci_Resolve_*_Linux.zip 2>/dev/null | head -1)
  if [ -z "$zip" ]; then
    need_manual "DaVinci Resolve Studio: download the Linux zip from blackmagicdesign.com into ~/Downloads, then re-run: ./install.sh resolve (also needs a Studio license key/dongle and a supported NVIDIA/AMD GPU driver)"
    return
  fi
  local tmp; tmp=$(mktemp -d); unzip -q "$zip" -d "$tmp"
  run pkg libapr1 apr apr ; run pkg libaprutil1 apr-util apr-util
  run pkg libxcb-composite0 libxcb libxcb ; run pkg libxcb-cursor0 xcb-util-cursor xcb-util-cursor
  sudo SKIP_PACKAGE_CHECK=1 "$tmp"/DaVinci_Resolve_*_Linux.run -i -y
  rm -rf "$tmp"
}

step_vital() {
  say "Vital synth"
  # The official free installer needs a (free) vital.audio account, so there's no direct URL.
  # Drop the download into ~/Downloads and this step installs it.
  local f=""
  [ $PM = apt ] && f=$(ls "$HOME"/Downloads/VitalInstaller*.deb 2>/dev/null | head -1)
  if [ -n "$f" ]; then install_pkg_file "$f"; return; fi
  f=$(ls "$HOME"/Downloads/VitalInstaller*.zip 2>/dev/null | head -1)
  if [ -n "$f" ]; then
    local tmp; tmp=$(mktemp -d); unzip -q "$f" -d "$tmp"
    mkdir -p "$HOME/.vst3" "$HOME/.lv2" "$HOME/.local/bin"
    cp -r "$tmp"/**/Vital.vst3 "$HOME/.vst3/" 2>/dev/null || cp -r "$tmp"/Vital.vst3 "$HOME/.vst3/"
    cp -r "$tmp"/**/Vital.lv2  "$HOME/.lv2/"  2>/dev/null || cp -r "$tmp"/Vital.lv2  "$HOME/.lv2/" 2>/dev/null
    rm -rf "$tmp"; return
  fi
  need_manual "Vital: log in at vital.audio, download the Linux installer (.zip, or .deb on Ubuntu/Debian) into ~/Downloads, then re-run: ./install.sh vital. Your serum2vital presets/wavetables copy over as-is"
}

step_shutter() {
  say "Shutter Encoder"
  need_manual "Shutter Encoder: get the Linux build from shutterencoder.com (no stable direct URL); needs ffmpeg: installing it now"
  run pkg ffmpeg ffmpeg-free
}

step_affinity() {
  say "Affinity (Canva)"
  need_manual "Affinity: no Linux version exists. Installing Bottles (Wine manager) so you can try community Wine setups; not officially supported"
  run fp com.usebottles.bottles
}

release_asset() { # release_asset owner/repo -> URL, native package first, AppImage otherwise
  local u=""
  case $PM in
    apt) u=$(gh_latest_asset "$1" 'amd64\.deb$') ;;
    dnf) u=$(gh_latest_asset "$1" 'x86_64\.rpm$') ;;
  esac
  [ -n "$u" ] || u=$(gh_latest_asset "$1" '\.AppImage$')
  echo "$u"
}

step_mediafetch() {
  say "MediaFetch"
  local u; u=$(release_asset sergioalexo/mediafetch)
  [ -z "$u" ] && { need_manual "MediaFetch: no Linux release published yet. Build it: git clone github.com/sergioalexo/mediafetch && npm i && npm run tauri build (needs webkit2gtk-4.1, yt-dlp, ffmpeg)"; return; }
  install_asset "$u" mediafetch
}

step_mtc() {
  say "Music Tag Cleaner"
  local u; u=$(release_asset SergioAlexo/music-tag-cleaner)
  [ -z "$u" ] && { need_manual "Music Tag Cleaner: no Linux release published yet. Build from source: git clone github.com/SergioAlexo/music-tag-cleaner && npm i && npm run tauri build"; return; }
  install_asset "$u" music-tag-cleaner
}

install_pkg_file() { # install_pkg_file <path to a downloaded .deb / .rpm / Arch package>
  case $PM in
    apt)    run sudo apt-get install -y "$(realpath "$1")" ;;
    dnf)    run sudo dnf install -y "$1" ;;
    pacman) run sudo pacman -U --needed --noconfirm "$1" ;;
  esac
}

install_asset() { # install_asset <url> <name>
  # apt and dnf only accept a local file whose name ends in ".deb" / ".rpm": keep the dot.
  local f; f=$(mktemp --suffix=".${1##*.}")
  run curl -fsSL -o "$f" "$1" || return
  chmod 644 "$f" # mktemp makes it private; apt's sandbox user needs to read it
  case $1 in
    *.AppImage) install_appimage "$f" "$2" ;;
    *)          install_pkg_file "$f" ;;
  esac
  rm -f "$f"
}

install_appimage() { # install_appimage <file> <name>
  case $PM in # AppImages need FUSE 2, which recent distros no longer ship by default
    apt)    run pkg libfuse2t64 || run pkg libfuse2 ;;
    dnf)    run pkg fuse-libs ;;
    pacman) run pkg fuse2 ;;
  esac
  local bin="$HOME/Applications/$2.AppImage" apps="$HOME/.local/share/applications"
  mkdir -p "$HOME/Applications" "$apps"
  run install -m755 "$1" "$bin" || return
  printf '[Desktop Entry]\nType=Application\nName=%s\nExec="%s"\nTerminal=false\nCategories=AudioVideo;\n' "$2" "$bin" > "$apps/$2.desktop"
}

step_lumendmx() {
  say "LumenDMX"
  sudo usermod -aG dialout "$USER" # the USB-to-DMX adapter is a serial port
  local u; u=$(release_asset SergioAlexo/lumendmx)
  [ -z "$u" ] && { need_manual "LumenDMX: no Linux release published yet. Build it: git clone https://github.com/SergioAlexo/lumendmx && cd lumendmx && npm install && npm run tauri build (needs Rust, Node, webkit2gtk-4.1 and libudev headers). Log out/in for the dialout group"; return; }
  install_asset "$u" lumendmx
}

step_ddj1000() {
  say "Pioneer DDJ-1000"
  echo "No driver needed on Linux: it's USB class-compliant audio/MIDI. Mixxx has a built-in mapping."
  echo "Your fork with the mono-split mapping: github.com/sergioalexo/mixxx (branch pioneer-ddj-1000)."
  run pkg alsa-utils
}

step_focusrite() {
  say "Focusrite"
  echo "No proprietary driver: the kernel (snd-usb-audio / scarlett2, kernel 6.x+) handles Scarlett/Clarett."
  run pkg alsa-scarlett-gui || need_manual "Focusrite: alsa-scarlett-gui isn't in your repos; install from github.com/geoffreybennett/alsa-scarlett-gui for mixer/routing control"
  run pkg pipewire-jack pipewire-jack-audio-connection-kit 2>/dev/null
}

step_laptop() {
  say "MSI Prestige 14 Evo (13th-gen Intel, Iris Xe) drivers/firmware"
  # Intel Evo laptops mostly need: recent kernel, linux-firmware (Wi-Fi/BT), SOF firmware (audio),
  # Intel media driver (video decode/encode, helps Resolve/OBS), microcode, and power management.
  local kmaj kmin; IFS=. read -r kmaj kmin _ < <(uname -r)
  if [ "$kmaj" -lt 6 ] || { [ "$kmaj" -eq 6 ] && [ "$kmin" -lt 2 ]; }; then
    need_manual "Kernel $(uname -r) is old: 13th-gen Intel (Raptor Lake, Iris Xe) wants 6.2+ for graphics, Wi-Fi/Bluetooth and audio. Use Ubuntu 22.04 HWE or 24.04+"
  fi
  case $PM in
    apt)
      run pkg fwupd; run pkg linux-firmware
      run pkg firmware-sof-signed || run pkg sof-firmware
      run pkg intel-microcode
      run pkg intel-media-va-driver-non-free || run pkg intel-media-va-driver
      run pkg vainfo; run pkg intel-gpu-tools
      run pkg thermald; run pkg power-profiles-daemon
      run pkg bluez; have ubuntu-drivers && sudo ubuntu-drivers autoinstall ;;
    dnf)
      run pkg fwupd; run pkg linux-firmware; run pkg alsa-sof-firmware
      run pkg libva-intel-media-driver; run pkg libva-utils; run pkg thermald; run pkg power-profiles-daemon ;;
    pacman)
      run pkg fwupd; run pkg linux-firmware; run pkg sof-firmware
      run pkg intel-media-driver; run pkg libva-utils; run pkg thermald; run pkg power-profiles-daemon ;;
  esac
  sudo systemctl enable --now thermald 2>/dev/null
  # Only list firmware updates: flashing a BIOS unattended, possibly on battery, is not for a setup script.
  sudo fwupdmgr refresh --force
  sudo fwupdmgr get-updates && need_manual "Firmware updates are available (listed above). Plug in the charger, then run: sudo fwupdmgr update"
  # MSI embedded-controller driver (fan/battery-threshold/keyboard backlight): supported models are
  # limited and Prestige coverage is not guaranteed, so this is only a check, not an install.
  if [ -d /sys/devices/platform/msi-ec ]; then echo "msi-ec active"; else
    echo "msi-ec not active: battery charge limit may not be controllable from Linux (check BIOS for a charge-limit option)"; fi
}

step_odoo() {
  say "Odoo (via Docker Compose, http://localhost:8069)"
  mkdir -p "$HOME/odoo"
  if [ ! -f "$HOME/odoo/.env" ]; then
    # A database created by an older run of this script keeps its old password "odoo".
    local pass=odoo
    [ -f "$HOME/odoo/docker-compose.yml" ] || pass=$(head -c 512 /dev/urandom | tr -dc 'A-Za-z0-9' | cut -c1-24)
    (umask 077; echo "DB_PASSWORD=$pass" > "$HOME/odoo/.env")
  fi
  cat > "$HOME/odoo/docker-compose.yml" <<'EOF'
services:
  db:
    image: postgres:16
    environment: { POSTGRES_USER: odoo, POSTGRES_PASSWORD: "${DB_PASSWORD}", POSTGRES_DB: postgres }
    volumes: [ "odoo-db:/var/lib/postgresql/data" ]
    restart: unless-stopped
  odoo:
    image: odoo:18
    depends_on: [ db ]
    ports: [ "127.0.0.1:8069:8069" ] # this machine only
    environment: { HOST: db, USER: odoo, PASSWORD: "${DB_PASSWORD}" }
    volumes: [ "odoo-data:/var/lib/odoo" ]
    restart: unless-stopped
volumes: { odoo-db: {}, odoo-data: {} }
EOF
  (cd "$HOME/odoo" && sudo docker compose up -d)
}

# ---- run ---------------------------------------------------------------------
ALL=(base docker zed 7zip cryptomator brave firefox thunderbird telegram qbittorrent rustdesk claude reaper vital resolve freecad shutter
     mediafetch mtc lumendmx affinity mixxx vlc aimp gimp inkscape libreoffice okular pdfarranger librecad steam blender krita virtualbox gparted git qflipper desktoptools localsend filezilla minecraft obs digikam ddj1000 focusrite laptop stremio odoo)
TARGETS=("${@:-${ALL[@]}}")
[ $# -gt 0 ] && [[ " ${TARGETS[*]} " != *" base "* ]] && step_base
for t in "${TARGETS[@]}"; do "step_$t" || warn "step $t had errors"; done

say "Done"
[ ${#FAILED[@]}  -gt 0 ] && { echo "Failed commands:"; printf '  %s\n' "${FAILED[@]}"; }
[ ${#MANUAL[@]}  -gt 0 ] && { echo "Needs you:";        printf '  - %s\n' "${MANUAL[@]}"; }
