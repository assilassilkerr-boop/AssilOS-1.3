#!/bin/bash
nasm -f bin femto.s -o femto.bin
nasm -f bin root.s -o root.bin
nasm -f bin Hello.s -o Hello.bin
nasm -f bin Clear.s -o Clear.bin
nasm -f bin help.s -o help.bin
dd bs=512 if=femto.bin count=1 of=assilos.img conv=noerror,sync
dd bs=512 if=root.bin of=assilos.img seek=1 conv=noerror,sync
dd bs=512 if=femto.bin of=assilos.img seek=5 skip=1 conv=noerror,sync
dd bs=512 if=Hello.bin of=assilos.img seek=14 conv=noerror,sync
dd bs=512 if=Clear.bin of=assilos.img seek=15 conv=noerror,sync
dd bs=512 if=help.bin of=assilos.img seek=16 conv=noerror,sync
[[ $1 == "qemu" ]] && qemu-system-i386 -machine pc-i440fx-2.10 femto.img
