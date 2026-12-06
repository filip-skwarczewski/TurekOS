[org 0x7c00]

mov bx, HELLO
call print

mov bx,0x0A
call print

mov bx, test
call print

%include "boot_print.asm"

test:
	db 'Test', 0

HELLO:
	db 'Welcome to TurekOS!', 0


times 510-($-$$) db 0
dw 0xAA55
