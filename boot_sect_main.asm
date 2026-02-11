[org 0x7c00] ; memory offset

mov bx, WELCOME
call print
call print_nl

mov bx, GOODBYE
call print
call print_nl

mov dx, 0x12fe
call print_hex

jmp $

%include "boot_sect_print.asm"
%include "boot_sect_print_hex.asm"

WELCOME:
  db "Welcome to 0OS.", 0
GOODBYE:
  db "Goodbye.", 0

times 510 - ($-$$) db 0
dw 0xaa55
