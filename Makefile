all: clean out.bin diff

out.bin:
	cp -f sipod.asm out.asm
	as6500 -l -p -w -o out.asm
	rm -f out.asm
	aslink out -i
	srec_cat out.ihx -intel -offset -0x03ff -o out.bin -binary
	rm out.hlr out.ihx out.rel

diff: out.bin
	echo "70a8101d734d7056722ba6178eefe50bc4abfeea" > original.sha1
	openssl sha1 out.bin | cut -d ' ' -f 2 > out.sha1
	diff original.sha1 out.sha1

clean:
	rm -f out.* original.sha1
