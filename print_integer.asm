org 100h 
 
jmp start

text DB "00000", 10, 13, "$"
number DW 2831


start:
    MOV AX, number
    MOV BX, 10
    
    MOV DI, OFFSET text + 4
    
    parse_int:
        XOR DX, DX
        DIV BX
        ADD [DI], DX
        CMP AX, 0
        JZ finish
        DEC DI
        JMP parse_int
    
    finish:    
    MOV AH, 9
    MOV DX, DI
    INT 21H
    
    MOV AH, 0
    INT 16H
 
RET






















; the car is on fire, and there's no driver at the wheel
; and the sewers are all muddied with a thousand lonely suicides
; and a dark wind blows
;
; the government is corrupt
; and we're on so many drugs with the radio on and curtains drawn
;
; we're traped in the belly of this horrible machine
; and the machine is bleeding to death
;
; the sun has fallen down, and the billboards are all leering
; and the flags are all dead at the top of their poles
; 
; it went like this:
;
; the buildings toppled in on themselves,
; mothers clutching babies,
; picked through the rubble,
; and pulled out their hair
;
; the skyline was beautiful on fire
; all twisted metal stretching upwards
; everything washed in a thin orange haze
;
; i said "kiss me, you're beautiful these truly are the last days"
; you grabbed my hand 
; and we fell into it 
; like a daydream or a fever
;
; ...
;
; we woke up one morning and we fell a little further down
; for sure is the valley of death
; i open my wallet
;
; and it's full of blood.