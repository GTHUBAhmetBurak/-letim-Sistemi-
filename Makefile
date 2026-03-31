CXX = g++
CXXFLAGS = -m32 -Iinclude -ffreestanding -O2 -Wall -Wextra -fno-exceptions -fno-rtti
LDFLAGS = -m elf_i386 -T src/linker.ld

OBJS = boot.o kernel.o io.o gui.o mouse.o

all: kralos.iso

kralos.iso: $(OBJS)
	ld $(LDFLAGS) -o isodir/boot/kralos.bin $(OBJS)
	grub-mkrescue -o kralos.iso isodir

boot.o: src/boot.s
	nasm -felf32 src/boot.s -o boot.o

%.o: src/%.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f *.o isodir/boot/kralos.bin kralos.iso
