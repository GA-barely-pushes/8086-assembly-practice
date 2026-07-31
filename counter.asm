org 100h

jmp start

msg: db "001", 13, 10, "$"

; Dear Lord, let me figure out a more generalized function
; to grant the luxury of this
inc_hunids: mov [bx - 1], '0'
            inc [bx - 2]
            jmp jmpback2_inc_tens
            
         inc_tens: mov [bx], '0'
                   inc [bx - 1]
                   cmp [bx - 1], ':'
                   jge inc_hunids
jmpback2_inc_tens: jmp jmpback2_myLoop




start: mov ah, 9
       mov dx, offset msg
       
       mov bx, offset msg + 2
       
       mov cx, 52
       
         myLoop: int 33 
                 inc [bx]
                 inc [bx]
                 cmp [bx], ':'
                 jge inc_tens
jmpback2_myLoop: loop myLoop 
       
       mov ah, 0
       int 22 
ret

    
