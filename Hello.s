	bits 16
	org 0
	mov bl, 0
	mov cl, 3
	int 2Eh
	mov bx, MSG
	int 27h
	int 32h
end:	
	jmp end
MSG:	db "A standalone 16-bit real mode ecosystem based on femto." , 10, 0
