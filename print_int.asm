.model small
.stack 64
.data
    print_int_buff db 5 dup('0'), 10, 13, "$"    
.code
main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    mov ax, 3
    add ax, 6
    
    push ax
    call print_int
    
    mov ah, 0
    int 16h  
endp main

print_int proc near
    push bp
    mov bp, sp
    mov bx, 10
    
    mov ax, '0'
    lea di, print_int_buff
    mov cx, 5  
    rep stosb
        
    mov ax, [bp + 4]
    
    print_int_parse_int_to_string:
        dec di
        and dx, 0
        div bx
        add [di], dx
        test ax, ax
        jnz print_int_parse_int_to_string
        
    mov ah, 9
    lea dx, di
    int 21h
    
    mov sp, bp
    pop bp
        
    ret 2
endp print_int