; huge piece of shit code
; square an input number between 0-255
; with error handling and stuff

org 100h

start:
    mov ah, 9
    mov dx, offset message1
    int 21h
    
    mov cx, 1
    mov bx, 10
    mov bp, sp
    
    mov ah, 1 ; set to input mode
    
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
        ja invalid_character
        
        mov ah, 0
        mul cx
        
        add si, ax
        
        mov ax, cx
        mul bx
        mov cx, ax
        
        cmp bp, sp
        jne parse_stack    
    
    
    
    cmp si, 256 
    jge overflow_error
    
    mov ax, si    
    mul ax ; square that shit
    
    mov di, offset print + 5 
    
    print_int:
        dec di
        xor dx, dx
        div bx
        add [di], dx
        test ax, ax
        jnz print_int
        
    mov ah, 9
    
    mov dx, offset message2
    int 21h
    mov dx, di
    int 21h
    
    jmp finish
    
    overflow_error:
        mov ah, 9
        mov dx, offset overflow_error_1
        int 21h
        mov dx, offset overflow_error_2
        int 21h
        
        jmp finish
    
    invalid_character:
        push ax
        
        mov ah, 9
        mov dx, offset invalid_character_error_1
        int 21h
        
        pop ax
        mov ah, 2
        mov dl, al
        add dl, '0'
        int 21h
        
        mov ah, 9
        
        mov dx, offset invalid_character_error_2
        int 21h
        
        mov dx, offset invalid_character_error_3
        int 21h  
    
    finish:
    mov ah, 0
    int 16h

ret

message1 db "number you wanna square: $"
message2 db "the square of your number is: $"

overflow_error_1 db "the number you input is larger than 255, which", 10, 13, "$" 
overflow_error_2 db "will overflow, please choose another number.", 10, 13, "$"

invalid_character_error_1 db 13, "the character '$" 
invalid_character_error_2 db "' in which you entered", 10, 13, "$"
invalid_character_error_3 db "somewhere is invalid, please try again.", 10, 13, "$"

print db "00000", 10, 13, "$"



































; A#
;
; the car is on fire, and there's no driver at the wheel
; and the sewers are all muddied with a thousand lonely suicides.
; and a dark wind blows.
; 
; the government is corrupt.
;
; and we're on so many drugs 
; with the radio on and the curtains drawn.
; 
; we're trapped in the belly of this horrible machine
; and the machine is bleeding to death
;
; the sun has fallen down 
; and the billboards are all leering.
; and the flags are all dead, at the top of their poles.
;
; it went like this:
;
; the buildings toppled in on themselves,
; mothers clutching babies,
; picked through the rubble,
; and pulled out their hair.
;
; the skyline was beautiful on fire
; all twisted metal stretching upwards
; all washed up in a thin orange haze.
;
; I said "Kiss me, you're beautiful, These are truly the last days."
; You grabbed my hand and we fell into it,
; like a daydream or a fever.
;
; ...
;
; We woke up one morning and fell a little further down
; for sure is the valley of death
; i open up my wallet.
;
; and it's full of blood.