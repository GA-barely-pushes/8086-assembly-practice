.model small
.stack 64
.data
    msg1 db "String input: $"
    msg2 db "Sorted Uppercase Vowels: $"
    
    PARA_LIST LABEL BYTE
        MAX_LEN db 255
        ACT_LEN db ?
        KB_DATA db 255 dup(0)
    
    NEWL db 13, 10, 36
    
    VOWELS db 'A', 'E', 'I', 'O', 'U'
        
    VOWELS_FOUND db 256 dup(0)
    SORTED_VOWELS db 256 dup(36)
.code
main proc near
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    ; set video
    mov ax, 03h
    int 10h
    
    ; print msg1
    mov ah, 09h
    lea dx, msg1
    int 21h
    
    ; get user input
    mov ah, 0Ah
    lea dx, PARA_LIST
    int 21h
    
    ; load vowel table
    lea bx, VOWELS
    
    ; find vowels in input data
    lea si, KB_DATA
    lea di, VOWELS_FOUND
    L1:         
        mov cx, 5 ; amount of uppercase vowels to search
        L2:
            mov ax, cx
            sub ax, 1
            xlat       ; get relevant vowel from table
            
            cmp al, [si] 
            jne NOT_A_MATCHING_VOWEL_1 ; if it is a vowel found from table
            mov [di], al               ; store it to found vowels array
            inc di
            
            NOT_A_MATCHING_VOWEL_1: 
            loop L2 ; repeat until all vowels have been exhausted
        
        inc si ; advance string pointer to check the next letter
        dec ACT_LEN ; decrease
        cmp ACT_LEN, 0 ; and checck if the entire length has been searched
        jne L1 ; loop back if not
    
    
    
    ; sort the vowels 
    mov cx, 5 ; amount of vowels to search
    lea di, SORTED_VOWELS ; store the sorted vowels here
    L3:
        mov ax, 5
        sub ax, cx       
        xlat ; obtain a vowel to search, starting from 'A' until 'U'
        
        lea si, VOWELS_FOUND ; load string of vowels found from input
        L4:
            cmp [si], al 
            jne NOT_A_MATCHING_VOWEL_2 ; if current vowel is found
            mov [di], al               ; store it to sorted vowels array
            inc di                     ; and advance destination pointer
            
            NOT_A_MATCHING_VOWEL_2:
            inc si      ; advance found vowels pointer 
            cmp [si], 0 ; and check if the entire thing is searched
            jne L4      ; if it isnt, it checks this next letter
        
        loop L3 ; loop back and check if all vowels have been exhausted            
      
    
    ; print newline    
    mov ah, 09h
    lea dx, NEWL
    int 21h
    
    ; print msg2
    lea dx, msg2
    int 21h
    
    ; print sorted vowels
    lea dx, SORTED_VOWELS
    int 21h 
        
; end program        
int 20h
endp main