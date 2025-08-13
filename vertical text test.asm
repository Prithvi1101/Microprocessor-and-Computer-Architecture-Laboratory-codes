
org 100h

.MODEL SMALL
.STACK 64H
.DATA
MSG DB 'Vertical Text Test','$'
.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX
    LEA SI, MSG     
    MOV BL, 0      
    MOV DL, 40      
PRINT_LOOP:
    MOV AL, [SI]
    CMP AL, '$'     
    JE EXIT
    MOV AH, 02H
    MOV BH, 0
    MOV DH, BL      
    MOV DL, 40     
    INT 10H
    MOV DL, AL
    MOV AH, 02H
    INT 21H
    INC SI
    INC BL
    JMP PRINT_LOOP
EXIT:
    MOV AH, 4CH
    INT 21H
END MAIN

ret




