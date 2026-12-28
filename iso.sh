#!/bin/sh
set -e
. ./build.sh

mkdir -p isodir
mkdir -p isodir/boot
mkdir -p isodir/boot/grub

cp $SYSROOT/boot/unstableos.kernel isodir/boot/unstableos.kernel
cat > isodir/boot/grub/grub.cfg << EOF
menuentry "unstableos" {
	multiboot /boot/unstableos.kernel
}
EOF
grub-mkrescue -o unstableos.iso isodir
