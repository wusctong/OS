default:
	nasm -fbin os.asm -o os.bin
	qemu-system-x86_64 os.bin
	rm os.bin
