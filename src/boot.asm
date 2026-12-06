[org 0x7c00]

mov bx, HELLO
call print

call newline

mov bx, test
call print

mov cx, 5
call loopfunc

mov bx, test
call print


jmp $

%include "boot_print.asm"


test:
	db 'Test', 0

HELLO:
	db 'Welcome to TurekOS!', 0


times 510-($-$$) db 0
dw 0xAA55
