#!/bin/bash
P=/home/regispadua/paduaos-kali-build
cd "$P" || exit 1
# live-build segue um link absoluto do chroot: o host precisa do chaveiro Kali tambem como .pgp
install -m 0644 /usr/share/keyrings/kali-archive-keyring.gpg /usr/share/keyrings/kali-archive-keyring.pgp
rm -f build.log build.done build.pid
echo $$ > build.pid
export DEBIAN_FRONTEND=noninteractive KEEP=true
# compressao zstd: instalacao bem mais rapida
grep -q PADUAOS_ZSTD build.sh || sed -i 's/^\( *\)vrun lb config -a .*/&\n\1sed -i "s\/^LB_CHROOT_SQUASHFS_COMPRESSION_TYPE=.*\/LB_CHROOT_SQUASHFS_COMPRESSION_TYPE=\\"zstd\\"\/" config\/{binary,chroot,common} 2>\/dev\/null || true # PADUAOS_ZSTD/' build.sh
grep -q PADUAOS_ZSTD build.sh || exit 1
./build.sh --variant paduaos --version 2.3.1-beta --mirror http://kali.download/kali --output "$P/output" --hostname paduaos > build.log 2>&1
code=$?
echo "EXIT=${code}" >> build.log
date '+%F %T' > build.done
exit $code
