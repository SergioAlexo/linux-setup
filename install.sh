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
  for p in curl wget git ca-certificates; do run pkg "$p"; done
  have flatpak || run pkg flatpak
  sudo flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo
}

step_docker() {
  say "Docker"
  have docker || { curl -fsSL https://get.docker.com | sudo sh; }
  sudo usermod -aG docker "$USER" && warn "Log out/in so the docker group applies"
}

step_zed()        { say "Zed";        have zed || curl -fsSL https://zed.dev/install.sh | sh; }
step_7zip()       { say "7-Zip";      have 7zz || have 7z || { run pkg 7zip p7zip-plugins p7zip || run pkg p7zip-full; }; }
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
  if [ $PM = apt ]; then
    have ulauncher || { sudo add-apt-repository -y ppa:agornostal/ulauncher && sudo apt-get update && run pkg ulauncher || run pkg ulauncher; }
  else run pkg ulauncher; fi
  run fp com.github.tenderowl.frog          # Text Extractor (OCR from screen)
  run fp com.github.hluk.copyq              # clipboard history
  run fp com.mattjakeman.ExtensionManager   # enable GNOME extensions
  run pkg gpick                             # Color Picker
  run pkg input-remapper                    # Keyboard Manager
  sudo systemctl enable --now input-remapper 2>/dev/null
  need_manual "Desktop tools: open Extension Manager and enable Caffeine (Awake) and Clipboard Indicator if you want them. Tiling Assistant (FancyZones) is built in: Settings > Multitasking. Set Ulauncher's hotkey to Ctrl+Space (it defaults to Ctrl+Space; autostart is in its preferences)"
}
step_filezilla()  { say "FileZilla (WinSCP has no Linux version)"; run fp org.filezillaproject.Filezilla; }
step_minecraft()  { say "Minecraft Launcher"; run fp com.mojang.Minecraft; }
step_vlc()        { say "VLC";        run fp org.videolan.VLC; }
step_aimp() {
  say "AIMP"
  need_manual "AIMP: Windows/Android only, no Linux version. Installing Audacious (skinnable, AIMP-like) instead; remove the step if you don't want it"
  run fp org.atheme.audacious
}

step_claude() {
  say "Claude Code (CLI) - there is no official Claude Desktop build for Linux"
  have claude || curl -fsSL https://claude.ai/install.sh | bash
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
  run pkg libapr1 ; run pkg libaprutil1 ; run pkg libxcb-composite0 ; run pkg libxcb-cursor0
  sudo SKIP_PACKAGE_CHECK=1 "$tmp"/DaVinci_Resolve_*_Linux.run -i -y
  rm -rf "$tmp"
}

step_vital() {
  say "Vital synth"
  # The official free installer needs a (free) vital.audio account, so there's no direct URL.
  # Drop the download into ~/Downloads and this step installs it.
  local f; f=$(ls "$HOME"/Downloads/VitalInstaller*.deb 2>/dev/null | head -1)
  if [ -n "$f" ]; then sudo apt-get install -y "$f"; return; fi
  f=$(ls "$HOME"/Downloads/VitalInstaller*.zip 2>/dev/null | head -1)
  if [ -n "$f" ]; then
    local tmp; tmp=$(mktemp -d); unzip -q "$f" -d "$tmp"
    mkdir -p "$HOME/.vst3" "$HOME/.lv2" "$HOME/.local/bin"
    cp -r "$tmp"/**/Vital.vst3 "$HOME/.vst3/" 2>/dev/null || cp -r "$tmp"/Vital.vst3 "$HOME/.vst3/"
    cp -r "$tmp"/**/Vital.lv2  "$HOME/.lv2/"  2>/dev/null || cp -r "$tmp"/Vital.lv2  "$HOME/.lv2/" 2>/dev/null
    rm -rf "$tmp"; return
  fi
  need_manual "Vital: log in at vital.audio, download the Linux installer (.deb or .zip) into ~/Downloads, then re-run: ./install.sh vital. Your serum2vital presets/wavetables copy over as-is"
}

step_shutter() {
  say "Shutter Encoder"
  need_manual "Shutter Encoder: get the Linux build from shutterencoder.com (no stable direct URL); needs ffmpeg: installing it now"
  run pkg ffmpeg
}

step_affinity() {
  say "Affinity (Canva)"
  need_manual "Affinity: no Linux version exists. Installing Bottles (Wine manager) so you can try community Wine setups; not officially supported"
  run fp com.usebottles.bottles
}

step_mediafetch() {
  say "MediaFetch"
  local u; u=$(gh_latest_asset sergioalexo/mediafetch '\.AppImage$|amd64\.deb$')
  [ -z "$u" ] && { need_manual "MediaFetch: no Linux release published yet. Build it: git clone github.com/sergioalexo/mediafetch && npm i && npm run tauri build (needs webkit2gtk-4.1, yt-dlp, ffmpeg)"; return; }
  install_asset "$u" mediafetch
}

step_mtc() {
  say "Music Tag Cleaner"
  local u; u=$(gh_latest_asset SergioAlexo/music-tag-cleaner '\.AppImage$|amd64\.deb$')
  [ -z "$u" ] && { need_manual "Music Tag Cleaner: no Linux release published yet. Build from source: git clone github.com/SergioAlexo/music-tag-cleaner && npm i && npm run tauri build"; return; }
  install_asset "$u" music-tag-cleaner
}

install_asset() { # install_asset <url> <name>
  local f; f=$(mktemp --suffix="${1##*.}")
  run curl -fsSL -o "$f" "$1" || return
  case $1 in
    *.deb)      sudo apt-get install -y "$f" ;;
    *.AppImage) mkdir -p "$HOME/Applications"; install -m755 "$f" "$HOME/Applications/$2.AppImage" ;;
  esac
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
  run pkg pipewire-jack 2>/dev/null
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
      run pkg intel-media-driver; run pkg libva-utils; run pkg thermald; run pkg power-profiles-daemon ;;
    pacman)
      run pkg fwupd; run pkg linux-firmware; run pkg sof-firmware
      run pkg intel-media-driver; run pkg libva-utils; run pkg thermald; run pkg power-profiles-daemon ;;
  esac
  sudo systemctl enable --now thermald 2>/dev/null
  sudo fwupdmgr refresh --force; sudo fwupdmgr update -y
  # MSI embedded-controller driver (fan/battery-threshold/keyboard backlight): supported models are
  # limited and Prestige coverage is not guaranteed, so this is only a check, not an install.
  if [ -d /sys/devices/platform/msi-ec ]; then echo "msi-ec active"; else
    echo "msi-ec not active: battery charge limit may not be controllable from Linux (check BIOS for a charge-limit option)"; fi
}

step_odoo() {
  say "Odoo (via Docker Compose, http://localhost:8069)"
  mkdir -p "$HOME/odoo" && cat > "$HOME/odoo/docker-compose.yml" <<'EOF'
services:
  db:
    image: postgres:16
    environment: { POSTGRES_USER: odoo, POSTGRES_PASSWORD: odoo, POSTGRES_DB: postgres }
    volumes: [ "odoo-db:/var/lib/postgresql/data" ]
    restart: unless-stopped
  odoo:
    image: odoo:18
    depends_on: [ db ]
    ports: [ "8069:8069" ]
    environment: { HOST: db, USER: odoo, PASSWORD: odoo }
    volumes: [ "odoo-data:/var/lib/odoo" ]
    restart: unless-stopped
volumes: { odoo-db: {}, odoo-data: {} }
EOF
  (cd "$HOME/odoo" && sudo docker compose up -d)
}

# ---- run ---------------------------------------------------------------------
ALL=(base docker zed 7zip cryptomator brave telegram claude reaper vital resolve freecad shutter
     mediafetch mtc affinity mixxx vlc aimp gimp inkscape libreoffice okular pdfarranger librecad steam blender krita virtualbox gparted git desktoptools localsend filezilla minecraft obs digikam ddj1000 focusrite laptop stremio odoo)
TARGETS=("${@:-${ALL[@]}}")
[ $# -gt 0 ] && [[ " ${TARGETS[*]} " != *" base "* ]] && step_base
for t in "${TARGETS[@]}"; do "step_$t" || warn "step $t had errors"; done

say "Done"
[ ${#FAILED[@]}  -gt 0 ] && { echo "Failed commands:"; printf '  %s\n' "${FAILED[@]}"; }
[ ${#MANUAL[@]}  -gt 0 ] && { echo "Needs you:";        printf '  - %s\n' "${MANUAL[@]}"; }
