.model small
.stack 64
.data
less_than_1_err_msg db "the number you put in was invalid", 10, 13
less_than_1_err_msg2 db "please put in a number that is >1.", 10, 13, "$"

invalid_character_err_msg db "an invalid character: '$"
invalid_character_err_msg2 db "' was inside your input", 10, 13
invalid_character_err_msg3 db "please restart the program.$"

input_msg db "input your number to collatz: $"

result_msg db "it took: $"
result db "00000", " cycles to reach 1", 10, 13, "$"


.code

main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    mov ah, 9
    lea dx, input_msg
    int 21h
    
    mov bx, 10
    mov cx, 1
    mov si, 0
    
    mov ah, 1
    mov bp, sp
    
    input_loop:
        int 21h
        cmp al, 13
        je parse_stack
        push ax
        jmp input_loop
    
    parse_stack:
        pop ax
        
        sub al, '0'
        cmp al, 9
        ja invalid_character_err
        
        mov ah, 0
        mul cx
        
        add si, ax
        
        mov ax, cx
        mul bx
        mov cx, ax
        
        cmp sp, bp
        jne parse_stack
    
    mov ax, si
    
    mov bx, 3
    mov cx, 0
    
    collatz_cycle:
        cmp ax, 1
        jle print_number ; as if 0 can be reached anyway :^)
        
        test ax, 1
        jnz odd
        
        ; even
        shr ax, 1
        inc cx
        jmp collatz_cycle
                
        odd:
            mul bx
            inc ax
            inc cx
            jmp collatz_cycle
    
    print_number:
        mov ax, cx
        mov bx, 10
        mov di, offset result + 5
        
        int_to_string_loop:
            dec di
            xor dx, dx
            div bx
            add [di], dx
            test ax, ax
            jnz int_to_string_loop
        
        mov ah, 2
        mov dl, 10
        int 21h
        mov dl, 13
        int 21h
        mov dl, 10
        int 21h
        
        mov ah, 9
        mov dx, offset result_msg
        int 21h
        
        mov dx, di
        int 21h                    
        
    jmp end_program        
        
    invalid_character_err:
        push ax
            
        mov ah, 9
        lea dx, invalid_character_err_msg
        int 21h
        
        pop ax
        
        mov ah, 2
        mov dl, al
        add dl, '0'
        int 21h
        
        mov ah, 9
        lea dx, invalid_character_err_msg2
        int 21h
        
        jmp end_program
    
    less_than_1_err:
        mov ah, 9
        lea dx, less_than_1_err_msg
        int 21h
    
    end_program:    
    mov ah, 0
    int 16h
            
endp main




























; the car is on fire and there's no driver at the wheel.
; the sewers are all muddied with a thousand lonely suicides.
; and a dark wind blows.