

org 100h

.MODEL SMALL
.DATA
GRADES DW 1992H, 9392H, 6992H, 5925H, 9929H
HIGHEST DW ?
.CODE
MAIN: 
      MOV AX, @DATA
      MOV DS, AX

      MOV BX, OFFSET GRADES 
      MOV AX, [BX]           
      MOV CX, 5              

NEXT: 
      CMP AX, [BX]           
      JA  SKIP_UPDATE        

      MOV AX, [BX]          

SKIP_UPDATE:
      ADD BX, 2              
      LOOP NEXT

      MOV HIGHEST, AX      

      MOV AH, 4CH
      INT 21H
END MAIN


ret




