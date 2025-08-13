
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

; Program
.MODEL SMALL
.STACK 64
.DATA
X DB 15,24,17,12,14,23,11,22,16,12
Y DB 12,23,28,19,15,19,25,18,26,21
Z DW 0
N DB 10

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    MOV CH, 10
    MOV SI, OFFSET X
    MOV DI, OFFSET Y 
    XOR BX,BX

BACK:
    MOV AL, [SI]
    MOV DL, [DI]
    CMP AL, DL
    JAE SKIP_NEG
    SUB DL,AL
    ADD BL,DL
    JMP CONT

SKIP_NEG:
    SUB AL,DL
    ADD BL,AL

CONT:
    INC SI
    INC DI
    DEC CH
    JNZ BACK
    MOV [Z], BX
    MOV AX,4C00H
    INT 21H
    
END MAIN


ret




