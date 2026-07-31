.model small
.stack 64
.data
    buf db 10,?, 20 dup(' ') 
.code
main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    call strInput
    
    int 20h
endp main

strInput proc near
    mov ah, 0Ah
    lea dx, buf
ret
endp strInput