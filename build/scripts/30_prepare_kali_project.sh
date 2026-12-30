#!/bin/bash
set -euo pipefail
SRC=/opt/kali-live
DST="${PADUAOS_DIR:-$HOME/paduaos-kali-build}"
if [ ! -d "$DST/.git" ]; then
  if [ -e "$DST" ] && { [ ! -d "$DST" ] || [ -n "$(ls -A "$DST")" ]; }; then
    echo "ERRO: $DST ja existe e nao e um projeto de build. Nada foi apagado." >&2
    exit 1
  fi
  mkdir -p "$DST"
  cp -a "$SRC/." "$DST/"
fi
cd "$DST"
# Host keyring + debian-cd symlink required by Kali auto/config
install -D -m 0644 "${KALI_KEYRING:?informe o caminho do kali-archive-keyring.gpg}" /usr/share/keyrings/kali-archive-keyring.gpg
mkdir -p /usr/share/live/build/data/debian-cd
# live-build segue um link absoluto do chroot: o host precisa do chaveiro Kali tambem como .pgp
install -m 0644 /usr/share/keyrings/kali-archive-keyring.gpg /usr/share/keyrings/kali-archive-keyring.pgp
ln -sf sid /usr/share/live/build/data/debian-cd/kali-rolling
# Branding in lb config
sed -i 's/--iso-application "Kali Linux"/--iso-application "PaduaOS IA \& Security"/' auto/config
sed -i 's/--iso-publisher "Kali"/--iso-publisher "PaduaOS"/' auto/config
sed -i 's/--iso-volume "Kali Live"/--iso-volume "PADUAOS_IA_SEC"/' auto/config
# Custom variant
mkdir -p kali-config/variant-paduaos/package-lists
cat > kali-config/variant-paduaos/package-lists/paduaos.list.chroot <<'EOF'
## PaduaOS IA & Security - Kali base prototype
## Nucleo e ambiente live
kali-linux-core
kali-desktop-live

## Desktop KDE Plasma
kali-desktop-kde

## Conjunto padrao + areas principais de seguranca
kali-linux-default
kali-tools-information-gathering
kali-tools-vulnerability
kali-tools-web
kali-tools-passwords
kali-tools-wireless
kali-tools-exploitation
kali-tools-sniffing-spoofing
kali-tools-post-exploitation
kali-tools-forensics
kali-tools-reporting
kali-tools-reverse-engineering

## Instalador e utilitarios
calamares
calamares-settings-debian
sudo
firefox-esr
EOF
# Show resulting relevant config
grep -n -E 'iso-application|iso-publisher|iso-volume' auto/config
echo "variant files:"
find kali-config/variant-paduaos -type f -printf '%p\n'
