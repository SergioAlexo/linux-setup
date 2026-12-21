# linux-setup

One-command Linux setup (Ubuntu/Debian, partial Fedora/Arch).

    git clone https://github.com/sergioalexo/linux-setup && cd linux-setup
    ./install.sh              # everything
    ./install.sh obs brave    # only some steps

Manual steps (login-gated downloads: DaVinci Resolve, Vital; Shutter Encoder, AIMP; firmware updates) are listed at the end of the run.
Odoo answers on this machine only (http://localhost:8069); its database password is generated into `~/odoo/.env`.

## What it installs

✋ = needs you · 🔁 = stand-in for something with no Linux version. The text under each name is the step to run. A searchable version is in [docs/apps.html](docs/apps.html) (download and open it in a browser).

### DJ & music production

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/mixxx/Mixxx/d015ccf88220e7e77528a31f92318a32/icons/128x128/org.mixxx.Mixxx.png' width='48' height='48' alt=''><br><b>Mixxx</b><br><sub>Open-source DJ software<br><code>mixxx</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/fm/reaper/Reaper/04735d0b356cb43c9b58197379eee8bd/icons/128x128/fm.reaper.Reaper.png' width='48' height='48' alt=''><br><b>REAPER</b><br><sub>Digital audio workstation<br><code>reaper</code></sub></td>
<td align="center" valign="top" width="170">🎛️<br><b>Vital</b><br><sub>Wavetable synthesizer (VST3 / LV2)<br><code>vital</code><br>✋ needs you</sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/pioneerdj' width='48' height='48' alt=''><br><b>Pioneer DDJ-1000 support</b><br><sub>DJ controller: class-compliant, no driver needed<br><code>ddj1000</code></sub></td>
<td align="center" valign="top" width="170">🎙️<br><b>Focusrite support</b><br><sub>Mixer / routing control for Scarlett and Clarett interfaces<br><code>focusrite</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/SergioAlexo/music-tag-cleaner/HEAD/src-tauri/icons/128x128.png' width='48' height='48' alt=''><br><b>Music Tag Cleaner</b><br><sub>Your DJ library tag editor<br><code>mtc</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/SergioAlexo/lumendmx/HEAD/src-tauri/icons/icon.png' width='48' height='48' alt=''><br><b>LumenDMX</b><br><sub>Your AI DMX lighting controller<br><code>lumendmx</code><br>✋ needs you</sub></td>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/SergioAlexo/mediafetch/HEAD/src-tauri/icons/128x128.png' width='48' height='48' alt=''><br><b>MediaFetch</b><br><sub>Your media download app<br><code>mediafetch</code><br>✋ needs you</sub></td>
</tr>
</table>

### Video & streaming

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/davinciresolve' width='48' height='48' alt=''><br><b>DaVinci Resolve Studio</b><br><sub>Video editing and colour grading<br><code>resolve</code><br>✋ needs you</sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/obsproject/Studio/96d6415bfdde18eb1806407f2d4bb361/icons/128x128/com.obsproject.Studio.png' width='48' height='48' alt=''><br><b>OBS Studio</b><br><sub>Screen recording and live streaming<br><code>obs</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/paulpacifico/shutter-encoder/HEAD/src/resources/icon.png' width='48' height='48' alt=''><br><b>Shutter Encoder</b><br><sub>Video / audio / image converter<br><code>shutter</code><br>✋ needs you</sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/ffmpeg' width='48' height='48' alt=''><br><b>FFmpeg</b><br><sub>Command-line media converter<br><code>shutter</code></sub></td>
</tr>
</table>

### Media players

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/videolan/VLC/c1c97dde88a22efc4a61b9737d318570/icons/128x128/org.videolan.VLC.png' width='48' height='48' alt=''><br><b>VLC</b><br><sub>Plays almost any audio or video<br><code>vlc</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/atheme/audacious/1a2174cb0c63790f9ed5e1d191c3d753/icons/128x128/org.atheme.audacious.png' width='48' height='48' alt=''><br><b>Audacious</b><br><sub>Skinnable music player, stand-in for AIMP<br><code>aimp</code><br>🔁 substitute</sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/stremio/Stremio/1358014ef172ee92933afb8bb2d666ff/icons/128x128/com.stremio.Stremio.png' width='48' height='48' alt=''><br><b>Stremio</b><br><sub>Media centre for films and series<br><code>stremio</code></sub></td>
</tr>
</table>

### Graphics & photo

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/gimp/GIMP/800933a572869e1c8daee367dc2287cb/icons/128x128/org.gimp.GIMP.png' width='48' height='48' alt=''><br><b>GIMP</b><br><sub>Raster image editor<br><code>gimp</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/kde/krita/fd8997858cedcfabc3b4278d54d5cb47/icons/128x128/org.kde.krita.png' width='48' height='48' alt=''><br><b>Krita</b><br><sub>Digital painting<br><code>krita</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/inkscape/Inkscape/d06b79da7ad6df73032683fbcf8c4d56/icons/128x128/org.inkscape.Inkscape.png' width='48' height='48' alt=''><br><b>Inkscape</b><br><sub>Vector graphics editor<br><code>inkscape</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/kde/digikam.desktop/4f2a47b6d8d802210a575de395ac3f94/icons/128x128/org.kde.digikam.desktop.png' width='48' height='48' alt=''><br><b>digiKam</b><br><sub>Photo library manager<br><code>digikam</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/usebottles/bottles/21ac7e29354b90c9c5e51eac5d212a0e/icons/128x128/com.usebottles.bottles.png' width='48' height='48' alt=''><br><b>Bottles</b><br><sub>Wine manager, offered in place of Affinity<br><code>affinity</code><br>🔁 substitute</sub></td>
</tr>
</table>

### 3D & CAD

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/blender/Blender/01beb69fc29f78483cfd73d724fc8fc8/icons/128x128/org.blender.Blender.png' width='48' height='48' alt=''><br><b>Blender</b><br><sub>3D modelling, animation and rendering<br><code>blender</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/freecad/FreeCAD/e16359a6a848d0bc5634370d5bbfa19a/icons/128x128/org.freecad.FreeCAD.png' width='48' height='48' alt=''><br><b>FreeCAD</b><br><sub>Parametric 3D CAD<br><code>freecad</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/librecad/librecad/9830fc18a21e6728ceeabb2f6079664d/icons/128x128/org.librecad.librecad.png' width='48' height='48' alt=''><br><b>LibreCAD</b><br><sub>2D CAD drafting<br><code>librecad</code></sub></td>
</tr>
</table>

### Office, documents & business

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/libreoffice/LibreOffice/3769c6be26c9f9197365491234c3694d/icons/128x128/org.libreoffice.LibreOffice.png' width='48' height='48' alt=''><br><b>LibreOffice</b><br><sub>Office suite<br><code>libreoffice</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/kde/okular.desktop/24548807a5002398665bd8095874c17e/icons/128x128/org.kde.okular.desktop.png' width='48' height='48' alt=''><br><b>Okular</b><br><sub>PDF and document viewer<br><code>okular</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/github/jeromerobert.pdfarranger/d7312426faef2caf08022456335549f4/icons/128x128/com.github.jeromerobert.pdfarranger.png' width='48' height='48' alt=''><br><b>PDF Arranger</b><br><sub>Merge, split and reorder PDF pages<br><code>pdfarranger</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/odoo' width='48' height='48' alt=''><br><b>Odoo 18</b><br><sub>Business / ERP web app at localhost:8069<br><code>odoo</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/postgresql' width='48' height='48' alt=''><br><b>PostgreSQL 16</b><br><sub>Database behind Odoo<br><code>odoo</code></sub></td>
</tr>
</table>

### Internet & sharing

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/filezillaproject/Filezilla/52028f3ab918be9b66a3d94a0fbf552a/icons/128x128/org.filezillaproject.Filezilla.png' width='48' height='48' alt=''><br><b>FileZilla</b><br><sub>SFTP / FTP file transfer, stand-in for WinSCP<br><code>filezilla</code><br>🔁 substitute</sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/brave/Browser/db19c7e5edeb7cba2ef27155697b5fb4/icons/128x128/com.brave.Browser.png' width='48' height='48' alt=''><br><b>Brave</b><br><sub>Privacy-focused web browser<br><code>brave</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/icons/128x128/org.mozilla.firefox.png' width='48' height='48' alt=''><br><b>Firefox</b><br><sub>Web browser<br><code>firefox</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/icons/128x128/org.mozilla.Thunderbird.png' width='48' height='48' alt=''><br><b>Thunderbird</b><br><sub>Email and calendar<br><code>thunderbird</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/qbittorrent/qBittorrent/6cee0ee608af55b4fd26e6f86ae7d35e/icons/128x128/org.qbittorrent.qBittorrent.png' width='48' height='48' alt=''><br><b>qBittorrent</b><br><sub>BitTorrent client<br><code>qbittorrent</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/rustdesk/RustDesk/a7278ce08030113a1ca135044d0848e7/icons/128x128/com.rustdesk.RustDesk.png' width='48' height='48' alt=''><br><b>RustDesk</b><br><sub>Remote desktop<br><code>rustdesk</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/telegram/desktop/b664a60b167b8faad664ec5fe22480fd/icons/128x128/org.telegram.desktop.png' width='48' height='48' alt=''><br><b>Telegram</b><br><sub>Messenger<br><code>telegram</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/localsend/localsend_app/a8fed0f494ad04d48ee5e053d54e3f4a/icons/128x128/org.localsend.localsend_app.png' width='48' height='48' alt=''><br><b>LocalSend</b><br><sub>Send files between devices on your network<br><code>localsend</code></sub></td>
</tr>
</table>

### Development

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/one/flipperzero/qFlipper/07e059f2ff748e112ba1dd996b3e0576/icons/128x128/one.flipperzero.qFlipper.png' width='48' height='48' alt=''><br><b>qFlipper</b><br><sub>Flipper Zero firmware updates and file management<br><code>qflipper</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/git' width='48' height='48' alt=''><br><b>Git</b><br><sub>Version control<br><code>git / base</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/docker' width='48' height='48' alt=''><br><b>Docker</b><br><sub>Containers<br><code>docker</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/dev/zed/Zed/84d65dbadee8c5ab1d291386f8eb0186/icons/128x128/dev.zed.Zed.png' width='48' height='48' alt=''><br><b>Zed</b><br><sub>Fast code editor<br><code>zed</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/claude' width='48' height='48' alt=''><br><b>Claude Code</b><br><sub>AI coding agent in the terminal<br><code>claude</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/claude' width='48' height='48' alt=''><br><b>Claude Desktop</b><br><sub>Claude app (beta): chat, Cowork and Claude Code<br><code>claude</code></sub></td>
</tr>
</table>

### Desktop utilities (Spotlight / PowerToys style)

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/Ulauncher/Ulauncher/HEAD/data/icons/system/apps/ulauncher.svg' width='48' height='48' alt=''><br><b>Ulauncher</b><br><sub>App launcher<br><code>desktoptools</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/github/tenderowl.frog/46b8cf1acf732c4f97a29d1b197ff8f8/icons/128x128/com.github.tenderowl.frog.png' width='48' height='48' alt=''><br><b>Frog</b><br><sub>Text extractor: OCR from the screen<br><code>desktoptools</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/github/hluk.copyq.desktop/5379de9c9ea85c29c81e621ab5b6c7b5/icons/128x128/com.github.hluk.copyq.desktop.png' width='48' height='48' alt=''><br><b>CopyQ</b><br><sub>Clipboard history<br><code>desktoptools</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/mattjakeman/ExtensionManager/dd909c1fe4558ffa8d2eaaca9d6400f7/icons/128x128/com.mattjakeman.ExtensionManager.png' width='48' height='48' alt=''><br><b>Extension Manager</b><br><sub>Turns GNOME extensions on and off<br><code>desktoptools</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/thezbyg/gpick/HEAD/res/gpick.svg' width='48' height='48' alt=''><br><b>Gpick</b><br><sub>Colour picker<br><code>desktoptools</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/sezanzeb/input-remapper/HEAD/data/input-remapper.svg' width='48' height='48' alt=''><br><b>Input Remapper</b><br><sub>Remap keyboard and mouse buttons<br><code>desktoptools</code></sub></td>
</tr>
</table>

### Files, security, disks & virtual machines

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/org/cryptomator/Cryptomator/afea81fd174f7c98ef4048f6256ab5f5/icons/128x128/org.cryptomator.Cryptomator.png' width='48' height='48' alt=''><br><b>Cryptomator</b><br><sub>Encrypted vaults for cloud folders<br><code>cryptomator</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/7zip' width='48' height='48' alt=''><br><b>7-Zip</b><br><sub>Archive tool<br><code>7zip</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://raw.githubusercontent.com/GNOME/gparted/HEAD/data/icons/hicolor_apps_scalable_gparted.svg' width='48' height='48' alt=''><br><b>GParted</b><br><sub>Disk partition editor<br><code>gparted</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/virtualbox' width='48' height='48' alt=''><br><b>VirtualBox</b><br><sub>Virtual machines<br><code>virtualbox</code></sub></td>
</tr>
</table>

### Gaming

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/mojang/Minecraft/9a282af0d39b6e88f7b6e5fde00670cd/icons/128x128/com.mojang.Minecraft.png' width='48' height='48' alt=''><br><b>Minecraft</b><br><sub>Official Minecraft Launcher<br><code>minecraft</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://dl.flathub.org/media/com/valvesoftware/Steam/71bd4338705ac5f74c133bfbaacaa3d8/icons/128x128/com.valvesoftware.Steam.png' width='48' height='48' alt=''><br><b>Steam</b><br><sub>Game store and launcher<br><code>steam</code></sub></td>
</tr>
</table>

### Base tools

<table>
<tr>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/flatpak' width='48' height='48' alt=''><br><b>Flatpak + Flathub</b><br><sub>App installer used for most desktop apps<br><code>base</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/curl' width='48' height='48' alt=''><br><b>curl</b><br><sub>Command-line downloader<br><code>base</code></sub></td>
<td align="center" valign="top" width="170">⬇️<br><b>wget</b><br><sub>Command-line downloader<br><code>base</code></sub></td>
<td align="center" valign="top" width="170">📦<br><b>unzip</b><br><sub>Unpacks downloaded zip installers<br><code>base</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/letsencrypt' width='48' height='48' alt=''><br><b>ca-certificates</b><br><sub>Trusted HTTPS certificates<br><code>base</code></sub></td>
</tr>
</table>

### Laptop drivers & firmware (MSI Prestige 14 Evo)

<table>
<tr>
<td align="center" valign="top" width="170">🔄<br><b>fwupd</b><br><sub>Firmware updater<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/linux' width='48' height='48' alt=''><br><b>linux-firmware</b><br><sub>Wi-Fi, Bluetooth and device firmware<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/intel' width='48' height='48' alt=''><br><b>SOF firmware</b><br><sub>Intel audio firmware<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/intel' width='48' height='48' alt=''><br><b>Intel microcode</b><br><sub>CPU microcode updates<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/intel' width='48' height='48' alt=''><br><b>Intel media driver</b><br><sub>Hardware video decode / encode<br><code>laptop</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170">🎞️<br><b>vainfo</b><br><sub>Checks video acceleration<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/intel' width='48' height='48' alt=''><br><b>intel-gpu-tools</b><br><sub>Intel GPU diagnostics<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170">🌡️<br><b>thermald</b><br><sub>Thermal management<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170">🔋<br><b>power-profiles-daemon</b><br><sub>Power modes<br><code>laptop</code></sub></td>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/bluetooth' width='48' height='48' alt=''><br><b>BlueZ</b><br><sub>Bluetooth stack<br><code>laptop</code></sub></td>
</tr>
<tr>
<td align="center" valign="top" width="170"><img src='https://cdn.simpleicons.org/ubuntu' width='48' height='48' alt=''><br><b>Recommended drivers</b><br><sub>Whatever Ubuntu suggests for your hardware<br><code>laptop</code></sub></td>
</tr>
</table>
