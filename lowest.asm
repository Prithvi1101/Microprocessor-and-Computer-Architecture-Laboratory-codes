
; You may customize this and other start-up templates; 
; The location of this template is c:\emu8086\inc\0_com_template.txt

org 100h

.MODEL SMALL
.DATA
GRADES DW 1992H, 9392H, 6992H, 5925H, 9929H
LOWEST DW ?
.CODE
MAIN:
      MOV AX, @DATA
      MOV DS, AX

      MOV BX, OFFSET GRADES    ; Point BX to start of GRADES
      MOV AX, [BX]              ; Assume first element is lowest
      MOV CX, 5                 ; Total 5 elements

NEXT:
      CMP [BX], AX              ; Compare [BX] (current element) with AX (current lowest)
      JB  UPDATE_LOWEST         ; If [BX] < AX, update AX

SKIP_UPDATE:
      ADD BX, 2                 ; Move to next element (2 bytes for word)
      LOOP NEXT
      JMP DONE                  ; After loop, store lowest value

UPDATE_LOWEST:
      MOV AX, [BX]              ; Update AX to [BX] (new lowest)
      JMP SKIP_UPDATE           ; Continue loop

DONE:
      MOV LOWEST, AX            ; Save lowest value in LOWEST
      MOV AH, 4CH
      INT 21H
END MAIN


ret




