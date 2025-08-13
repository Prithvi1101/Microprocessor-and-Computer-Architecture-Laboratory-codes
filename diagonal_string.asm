

CLEAR MACRO
      MOV AX,0600H
      MOV BH,07
      MOV DX,184FH
      MOV CX,0000H
      INT 10H
      ENDM

CURSOR MACRO row,column
       MOV AH,02H    
       MOV DH,row
       MOV DL,column
       MOV BH,00
       INT 10H
       ENDM

DISP   MACRO reg
       MOV AH,02H
       MOV DL,reg
       INT 21H
       ENDM
           
.MODEL SMALL
.STACK 100H

.DATA 
 INPUT_CHAR DB 20
 LENGTH DB ?
 CHAR DB 20 DUP <?>    

.CODE
 MAIN: MOV AX,@DATA
       MOV DS,AX
       MOV BL,0
       MOV CH,0
                       
       CURSOR 12,40   
       MOV DX,OFFSET INPUT_CHAR
       MOV AH,0AH
       INT 21H 
       
       CLEAR 
       MOV SI,OFFSET CHAR
       MOV CL,LENGTH
       
       
 PRINT:CURSOR BL,CH
       MOV AL,[SI]
       DISP AL
       INC BL
       INC CH
       INC SI
       LOOP PRINT
             
EXIT:  
       MOV AH,4CH
       INT 21H
       END MAIN
