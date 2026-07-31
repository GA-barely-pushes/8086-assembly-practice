.model small
.stack 64
.data
    MustExit db 0
    ShellPrompt db "> $"
    
    NewLineCharacters db 10, 13, "$"    
    para_list label byte
        max_len db 255
        act_len db ?
        kb_data db 255 dup(0)
    
    argv dw 16 dup(?)
    
    command_str_arr dw cmds_command_str, exit_command_str, command_str_arr_end
    command_func_arr dw cmds_command_func, exit_command_func
    command_func_arr_end:
    
    cmds_command_str db "cmds", 0    
    exit_command_str db "exit", 0
    command_str_arr_end:
    
    command_not_found_str db "command not found$"
.code

main proc
    mov ax, @data
    mov ds, ax
    mov es, ax
    
    mov ax, 3h
    int 10h
    
    shell_loop: 
        mov ah, 9
        lea dx, shellPrompt
        int 21h
        
        mov ah, 0Ah
        lea dx, para_list
        int 21h
    
        mov ah, 9
        lea dx, NewLineCharacters
        int 21h
        
        ; find command
        mov cx, 0
        lea bx, command_str_arr
       
        find_command_str_cmp_loop:
            mov di, [bx]
            add bx, 2
            
            cmp di, command_str_arr_end
            je find_command_str_cmp_loop_exit_no_match
            
            lea si, kb_data        
            mov cl, act_len
            
            repe cmpsb 
            
            jne find_command_str_cmp_loop
            
            mov cx, 1
            jmp find_command_exit            
            
        find_command_str_cmp_loop_exit_no_match:
        mov cx, 0
           
        find_command_exit:
                
        test cx, 1
        jz command_not_found
            
            sub bx, offset command_str_arr
            
        
        command_not_found:
            lea dx, command_not_found_str
            int 21h
        
        lea dx, NewLineCharacters
        int 21h
        
        test MustExit, 1
        jz shell_loop
    
int 20h
endp main

cmds_command_func proc
ret
endp cmds_command_func

exit_command_func proc
    mov MustExit, 1
ret
endp exit_command_func