.MODEL SMALL
.STACK 100H

.DATA
   MSG1 DB 10,13, "The number is prime $"
   MSG2 DB 10,13, "The number is not prime $"
   M DW ?
   CHECK DW ?

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX  ; Set the data segment

    CALL INDEC  ; Call the procedure to input a number
    MOV M, AX   ; Store the input number in M

    MOV CHECK, 2D  ; Set CHECK to 2, the initial divisor
    MOV BX, CHECK
    MOV CX, 0D     ; If 0 then not prime, if 1 then prime

    CMP M, 1D      ; Check if the number is 1
    JE NOT_PRIME   ; If 1, then it's not prime

WHILE:
    MOV AX, M
    CMP BX, AX
    JE END_WHILE   ; If BX equals the input number, end the loop
    XOR DX, DX
    DIV BX         ; Divide AX (input number) by BX (divisor)

    CMP DX, 0D
    JE NOT_PRIME   ; If the remainder is 0, the number is not prime
    INC BX         ; Increment the divisor
    MOV CX, 1D     ; Set CX to 1, indicating that the number is potentially prime
    JMP WHILE      ; Jump back to WHILE to continue the loop

NOT_PRIME:
    MOV CX, 0D     ; Set CX to 0, indicating that the number is not prime
    MOV DX, OFFSET MSG2  ; Load the address of the "not prime" message
    MOV AH, 09H
    INT 21H         ; Print the "not prime" message
    JMP EXIT        ; Jump to the exit

END_WHILE:

CMP CX, 1D
JE NOTPRIME_MSG  ; If CX is 1, jump to NOTPRIME_MSG

NOTPRIME_MSG:
XOR DX, DX
MOV DX, OFFSET MSG1  ; Load the address of the "prime" message
MOV AH, 09H
INT 21H         ; Print the "prime" message

EXIT:
MOV AH, 4CH
INT 21H         ; Exit the program

MAIN ENDP

INDEC PROC
PUSH BX
PUSH CX
PUSH DX

@BEGIN:
MOV AH, 02H
MOV DL, '?'
INT 21H         ; Print the input prompt

; Total = BX
XOR BX, BX

XOR CX, CX      ; Hold sign

MOV AH, 1
INT 21H         ; Read a character from standard input
CMP AL, '-'     ; Check if the character is a minus sign
JE @MINUS
CMP AL, '+'     ; Check if the character is a plus sign
JE @PLUS
JMP @REPEAT2

@MINUS:
MOV CX, 1       ; Set the sign to negative
@PLUS:
INT 21H         ; Read another character
@REPEAT2:
CMP AL, '0'
JNGE @NOT_DIGIT ; If AL is less than '0', it's not a digit
CMP AL, '9'
JNLE @NOT_DIGIT ; If AL is greater than '9', it's not a digit
AND AX, 000FH   ; Convert ASCII to integer
PUSH AX

MOV AX, 10
MUL BX
POP BX
ADD BX, AX      ; Update the total

MOV AH, 01H
INT 21H         ; Read another character
CMP AL, 0DH     ; Check if the character is a carriage return
JNE @REPEAT2    ; If not, repeat the loop

MOV AX, BX      ; Return the total in AX

OR CX, CX
JE @EXIT
NEG AX          ; Negate the total if the sign is negative
@EXIT:
POP DX
POP CX
POP BX
RET

@NOT_DIGIT:
MOV AH, 02H
MOV DL, 0DH
INT 21H         ; Print carriage return
MOV DL, 0AH
INT 21H         ; Print linefeed
JMP @BEGIN      ; Repeat the loop

INDEC ENDP
