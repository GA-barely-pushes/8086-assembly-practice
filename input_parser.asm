org 100h
        
jmp start

str db 32 DUP(0), 10, 13, '$'
        
start:
    mov di, offset str + 31
            
    mov ah, 1
    mov bp, sp
    
    input_loop:
        int 21h
        cmp al , 13
        je stack_parsing_loop
        push ax
        jmp input_loop 
    
    stack_parsing_loop:
        dec di
        pop ax
        mov [di], al        
        cmp sp, bp
        jne stack_parsing_loop  
  
    
    finish:
    mov ah, 9
    
    mov dx, offset str + 32
    int 21h
    int 21h
    
    mov dx, di
    int 21h
    
    mov ah, 0
    int 16h

ret                                                                            