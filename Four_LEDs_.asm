; Assignment 1: Glow the four LEDs one by one (assuming active LOW)
; Port B = 1BH, Control Register = 1FH

; Set all ports as output (Mode 0)
MOV AL, 10000000B
OUT 1FH, AL

START:
    ; Glow LED 1 (bit 0 = 0)
    MOV AL, 11111110B
    OUT 1BH, AL
    CALL DELAY

    ; Glow LED 2 (bit 1 = 0)
    MOV AL, 11111101B
    OUT 1BH, AL
    CALL DELAY

    ; Glow LED 3 (bit 2 = 0)
    MOV AL, 11111011B
    OUT 1BH, AL
    CALL DELAY

    ; Glow LED 4 (bit 3 = 0)
    MOV AL, 11110111B
    OUT 1BH, AL
    CALL DELAY

    JMP START

DELAY:
    MOV CX, 0FFFFH     ; Correct format for hexadecimal constant
D1: LOOP D1
    RET