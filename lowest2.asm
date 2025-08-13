org 100h


; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.DATA
GRADES DW 1992H, 9392H,6992H,5925H,9929H
LOWEST DW ?  
.CODE
MAIN:
        MOV AX,@DATA
        MOV DS,AX
        MOV BX, OFFSET GRADES
        MOV CX,05
YELLOW: MOV AX,[BX]
GREEN:  CMP [BX],AX
        JB YELLOW
        INC BX  
        INC BX
        LOOP GREEN
        MOV LOWEST,AX
        MOV AH,4CH
        INT 21H
        END MAIN


ret