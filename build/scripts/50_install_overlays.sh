#!/bin/bash
# Instala as camadas de IA e identidade visual dentro da variante paduaos do projeto Kali.
set -euo pipefail
SRC=/mnt/c/Users/regis/OpenBot/Agents/agent-cf08a680-931f-4d38-9100-e075b8cecf09/paduaos-build
V=/home/regispadua/paduaos-kali-build/kali-config/variant-paduaos
G="$SRC/brand/generated"

mkdir -p "$V"
# 1. Overlay textual (servicos, scripts, desktops, marca, bootloaders)
cp -a "$SRC/kali-overlay/." "$V/"

# 2. Dependencias da camada de IA
cat > "$V/package-lists/paduaos-ai.list.chroot" <<'EOF'
## Dependencias da camada de IA, AppImage e midia
curl
ca-certificates
zstd
ffmpeg
python3
libgtk-3-0t64
libnss3
libgbm1
libasound2t64
kdialog
EOF

# ISO enxuta: fica o kali-linux-default, saem os pacotes extras de ferramentas
L="$V/package-lists/paduaos.list.chroot"
sed -i 's/\bkali-tools-[a-z-]*//g' "$L"
! grep -q 'kali-tools-' "$L"

# 3. Assets visuais
install -Dm644 "$G/paduaos-logo-v2.png"       "$V/includes.chroot/usr/share/paduaos/paduaos-logo.png"
install -Dm644 "$G/paduaos-wallpaper-v2.jpg"  "$V/includes.chroot/usr/share/paduaos/paduaos-wallpaper.jpg"
install -Dm644 "$G/paduaos-icon-512.png"      "$V/includes.chroot/usr/share/paduaos/paduaos-icon.png"
install -Dm644 "$G/paduaos-icon-256.png"      "$V/includes.chroot/usr/share/pixmaps/paduaos-logo.png"
install -Dm644 "$G/paduaos-icon-512.png"      "$V/includes.chroot/usr/share/icons/hicolor/512x512/apps/paduaos.png"
install -Dm644 "$G/paduaos-icon-256.png"      "$V/includes.chroot/usr/share/icons/hicolor/256x256/apps/paduaos.png"
install -Dm644 "$G/paduaos-icon-64.png"       "$V/includes.chroot/usr/share/icons/hicolor/64x64/apps/paduaos.png"
install -Dm644 "$G/paduaos-wallpaper-v2.jpg"  "$V/includes.chroot/usr/share/wallpapers/PaduaOS/contents/images/1920x1080.jpg"
install -Dm644 "$G/paduaos-wallpaper-v2-2560.jpg" "$V/includes.chroot/usr/share/wallpapers/PaduaOS/contents/images/2560x1440.jpg"

# Calamares branding (o settings.conf sera ajustado depois de validar o pacote no Kali)
install -Dm644 "$G/paduaos-icon-256.png"      "$V/includes.chroot/etc/calamares/branding/paduaos/logo.png"
install -Dm644 "$G/calamares-welcome.jpg"     "$V/includes.chroot/etc/calamares/branding/paduaos/welcome.jpg"
install -Dm644 "$G/slide1.png"                "$V/includes.chroot/etc/calamares/branding/paduaos/slide1.png"

# Bootloaders
install -Dm644 "$G/paduaos-splash-grub.png"   "$V/bootloaders/grub-pc/splash.png"
install -Dm644 "$G/paduaos-splash-isolinux.png" "$V/includes.binary/isolinux/splash.png"
install -Dm644 "$G/paduaos-splash-isolinux.png" "$V/bootloaders/syslinux_common/splash.png" 2>/dev/null || true

# 4. Permissoes de execucao
find "$V/hooks" -type f \( -name '*.chroot' -o -name '*.binary' \) -exec chmod 0755 {} + 2>/dev/null || true
find "$V/includes.chroot/usr/local/bin" -type f -exec chmod 0755 {} + 2>/dev/null || true
find "$V/includes.chroot/etc/xdg/autostart" -type f -name '*.desktop' -exec chmod 0644 {} + 2>/dev/null || true
find "$V/includes.chroot/usr/share/applications" -type f -name 'paduaos-*.desktop' -exec chmod 0644 {} + 2>/dev/null || true

echo "Overlay instalado em $V"
echo "Arquivos da variante:"
find "$V" -type f -printf '%P\n' | sort
