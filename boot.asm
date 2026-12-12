[bits 16]
;org 0x7C00

section .text
    global start
    extern _main
start:
    xor ax, ax              
    mov ds, ax              ;DATA
    mov ss, ax             
    mov esp, 0x7C00         ; ADRESS
    mov ax, 0xB800

    mov es, ax
    push bp
   
    mov ds, ax          
    call dword _main
    

    .loop:
        hlt
     jmp .loop
;times 510 - ($ - $$) db 0
;dw 0xAA55