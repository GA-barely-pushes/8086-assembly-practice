.model small
.stack 64
.data    
    para_list label byte
        max_len db 255
        act_len db ?
        input_data db 255 dup(0)
    
    MustExit db 0
    
    argv_char_counts db 16 dup(?)
    argv_ptrs dw 16 dup(?)
    argc db ?
    
    command_str_arr dw cmds_command_str, exit_command_str, sp_command_str, 0
    command_func_arr dw cmds_command_func, exit_command_func, sp_command_func
    
    cmds_command_str db "cmds$"    
    exit_command_str db "exit$"
    sp_command_str db "sp$"
    
    ShellPrompt db "> $"
    command_not_found_str db "command not found$"    
    NewLineCharacters db 10, 13, "$"
    
    sp_command_data_string1 db "argument count: $"
.code

main proc
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    mov ax, 3h
    int 10h
    
    xor ch, ch
    shell_loop:    
        mov ah, 9
        lea dx, shellPrompt
        int 21h
        
        inc ah
        lea dx, para_list
        int 21h
        
        dec ah
        lea dx, NewLineCharacters
        int 21h
        
        lea di, input_data
        mov al, ' '
        mov cl, act_len
        repe scasb
        
        test cl, cl
        jz new_command
        
        add cl, 2
        dec di
        
        mov argc, 1
        mov [argv_ptrs], di
        
        lea bx, argv_ptrs
        lea si, argv_char_counts
        
        command_parser_loop:
            repne scasb
                         
            mov dx, di
            sub dx, [bx]
            dec dx
            mov [si], dl
            
            repe scasb
            
            test cx, cx
            jz find_command
            
            add bx, 2            
            dec di                        
            mov [bx], di
            
            inc si
            inc cx
            inc argc
            
            jmp command_parser_loop
            
        find_command:           
        lea bx, command_str_arr
        
        search_through_commands:
            mov di, [bx]
            add bx, 2
            
            test di, di
            je command_not_found
            
            mov si, argv_ptrs        
            mov cl, argv_char_counts
            
            repe cmpsb 
            
            jne search_through_commands           
           
        sub bx, offset command_str_arr + 2        
        call [command_func_arr + bx]
        jmp new_command
        
        command_not_found:
            lea dx, command_not_found_str
            int 21h
            lea dx, NewLineCharacters
            int 21h
        
        new_command:                
        cmp MustExit, 0
        jz shell_loop
    
int 20h
endp main

cmds_command_func proc
    lea bx, command_str_arr
    
    cmds_command_func_loop:
        mov dx, [bx]
        add bx, 2
        
        test dx, dx
        jz cmds_command_func_exit
        
        int 21h
        lea dx, NewLineCharacters
        int 21h
        
    jmp cmds_command_func_loop
    
    cmds_command_func_exit:            
ret
endp cmds_command_func

exit_command_func proc
    mov MustExit, 1
ret
endp exit_command_func

sp_command_func proc
    lea dx, sp_command_data_string1
    int 21h
    lea dx, NewLineCharacters
    int 21h    
    
    lea si, argv_ptrs    
    lea di, argv_char_counts
    mov cl, argc
    sp_command_func_stamp_loop:
        mov bx, [si]
        mov dx, [si]
        add si, 2
                        
        add bl, [di]
        inc di
        mov [bx], '$' 
              
        int 21h
        lea dx, NewLineCharacters
        int 21h           
    loop sp_command_func_stamp_loop                                       
ret
endp sp_command_func