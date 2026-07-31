.model small
.stack 64
.data
    string1 db "HELLO WORLD!"
    str1_len equ $ - string1
    string2 db [str1_len] dup(0)
.code

mov ax, @data
mov ds, ax
mov es, ax

call reverseString

reverseString proc near    
    lea si, string1
    lea di, string2
    
    mov cl, [str1_len]
    
    L1:
        lodsb
        push ax
        loop L1
    
    mov cl, [str1_len]
    
    L2:
        pop ax
        stosb
        loop L2        
endp reverseString