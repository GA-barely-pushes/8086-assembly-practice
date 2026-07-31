.model small
.stack 64
.data
    string1 db "racecar", 0
    string2 db "taco cat", 0
    string3 db "A man a plan a canal Panama", 0 
    
    string4 db "fuck you", 0 
    
    is_a_palindrome_printmsg db "this is a palindrome!$"
    is_not_a_palindrome_printmsg db "this is not a palindrome!$"
.code

main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    lea si, string3
    call isPalindrome
    ; returns 1 or 0 in AX if or not a palindrome
    
    mov ah, 9
    test al, al
    jz not_a_palindrome
    
    lea dx, is_a_palindrome_printmsg
    jmp finish
    
    not_a_palindrome:
        lea dx, is_not_a_palindrome_printmsg
    
    finish:
    int 21h
    int 20h
endp main                                                                                  

isPalindrome proc near  
    lea di, si
    
    set_di_string_end:
        inc di
        test [di + 1], -1
        jnz set_di_string_end
    
    check_if_palindrome_loop:
        cmp_di_w_sp:
        cmp [di], ' '
        jne cmp_si_w_sp
        dec di
        jmp cmp_di_w_sp
         
        cmp_si_w_sp:
        cmp [si], ' '
        jne is_ax_capital
        inc si
        jmp cmp_si_w_sp
        
        
        is_ax_capital:        
        mov al, [si]
        mov bl, [di]
        
        sub al, 'A'
        cmp al, 'Z' - 'A'
        ja is_bx_capital
        add al, 20h
        
        is_bx_capital:
        sub bl, 'A'
        cmp bl, 'Z' - 'A'
        ja cmp_chars
        add bl, 20h 
        
        cmp_chars:
        cmp al, bl
        jne is_not_a_palindrome
        
        dec di
        inc si
        
     cmp si, di
     jna check_if_palindrome_loop
        
        
    is_a_palindrome:
        mov ax, 1
        ret
    is_not_a_palindrome:
        mov ax, 0
        ret 
endp main