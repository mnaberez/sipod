all: clean out.bin diff

out.bin:
	cp -f sipod.asm out.asm
	as6500 -l -p -w -o out.asm
	rm -f out.asm
	aslink -i out
	srec_cat out.hex -intel -offset -0x03ff -o out.bin -binary
	rm -f out.hlr out.hex out.rel

diff: out.bin
	echo "589653708fafdf0cb3846efe288b40dd9b7d4ad8" > original.sha1
	openssl sha1 out.bin | cut -d ' ' -f 2 > out.sha1
	diff original.sha1 out.sha1

clean:
	rm -f out.* original.sha1
