.model small
.stack 64
.data
    var dw 4
    isPrime db 1
.code
main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    mov bx, 2
    
    L1:
        mov dx, 0
        mov ax, var
        div bx
        test dx, 0
        jz stop_and_check
        inc bx
        jmp L1
        
    stop_and_check:
        cmp bx, [var]
        je is_a_prime
        mov [isPrime], 0
    
    is_a_prime:
    
    mov ah, 2
    mov dl, isPrime
    add dl, '0'
    int 21h 
        
endp main