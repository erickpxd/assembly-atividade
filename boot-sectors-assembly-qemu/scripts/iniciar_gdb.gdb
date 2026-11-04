set pagination off
set confirm off
set architecture i8086
set disassembly-flavor intel
target remote 127.0.0.1:1234
hbreak *0x7c00
continue
