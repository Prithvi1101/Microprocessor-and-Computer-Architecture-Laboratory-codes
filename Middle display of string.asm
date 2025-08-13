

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
.DATA
 MES1 DB 'I NEED SOME SLEEP','$'
 
 
 
 .CODE
 MAIN: MOV AX,@DATA
       MOV DS,AX 
       MOV BL,0  
       MOV SI,OFFSET MES1
       
 PRINT:MOV AL,[SI]
       CMP AL,'$'
       JE EXIT 
       CURSOR BL,40
       DISP AL
       INC SI
       INC BL
       JMP PRINT
             
 EXIT: MOV AH,4CH
       INT 21H
       END MAIN