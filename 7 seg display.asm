; Assignment 2: Display hexadecimal digits 0–F on 7-segment display
; Port A = 19H, Control Register = 1FH

; Set all ports as output (Mode 0)
MOV AL, 10000000B
OUT 1FH, AL

START:
; Display hexadecimal digits 0-F
MOV AL, 0C0H           ; 0
OUT 19H, AL
CALL DELAY

MOV AL, 0F9H           ; 1
OUT 19H, AL
CALL DELAY

MOV AL, 0A4H           ; 2
OUT 19H, AL
CALL DELAY

MOV AL, 0B0H           ; 3
OUT 19H, AL
CALL DELAY

MOV AL, 099H           ; 4
OUT 19H, AL
CALL DELAY

MOV AL, 092H           ; 5
OUT 19H, AL
CALL DELAY

MOV AL, 082H           ; 6
OUT 19H, AL
CALL DELAY

MOV AL, 0F8H           ; 7
OUT 19H, AL
CALL DELAY

MOV AL, 080H           ; 8
OUT 19H, AL
CALL DELAY

MOV AL, 080H           ; 9
OUT 19H, AL
CALL DELAY

MOV AL, 088H           ; A
OUT 19H, AL
CALL DELAY

MOV AL, 053H           ; B
OUT 19H, AL
CALL DELAY

MOV AL, 0C6H           ; C
OUT 19H, AL
CALL DELAY

MOV AL, 0A1H           ; D
OUT 19H, AL
CALL DELAY

MOV AL, 086H           ; E
OUT 19H, AL
CALL DELAY

MOV AL, 08EH           ; F
OUT 19H, AL
CALL DELAY

JMP START

; Simple delay subroutine
DELAY:
    MOV CX, 0FFFFH      ; Correct format for hexadecimal constant
D1: LOOP D1
    RET