.MODEL SMALL
.DATA
 RES DW ?
.CODE
 MAIN: MOV AX,@DATA
       MOV DS,AX
       MOV AX,1 
       MOV BX,1
 BACK: CMP BX,119
       JG NEXT  
       ADD BX,3
       ADD AX,BX
       JMP BACK
 NEXT: MOV RES,AX
       MOV AH,4CH
       INT 21H
       END MAIN