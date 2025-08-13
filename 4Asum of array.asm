org 100h 
.MODEL SMALL  
.STACK 64H  

.DATA   
DATA1 DW 2FDH, 6D6AH, 17CAH, 5134H   
 
SUM DW ?   

.CODE  
MAIN:   
    MOV AX, @DATA    
    MOV DS, AX       

    MOV CX, 04       
    MOV DI, OFFSET DATA1   
    MOV BX, 00       

ALOOP:  
    ADD BX, [DI]    
    INC DI           
    INC DI           
    DEC CX           
    JNZ ALOOP       

    MOV SI, OFFSET SUM   
    MOV [SI], BX     

    MOV AH, 4CH     
    INT 21H          

END MAIN
