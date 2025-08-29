.MODEL SMALL
.STACK 100H
.DATA

MG1 DB 'Enter a number: $'
MG2 DB 13, 10, 'This is an EVEN number.$'
MG3 DB 13, 10, 'This is an ODD number.$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX, MG1
    MOV AH, 9
    INT 21H

    MOV AH, 1
    INT 21H
    MOV BL, AL

    TEST BL, 1
    JZ EVEN

    
    LEA DX, MG3
    MOV AH, 9
    INT 21H
    JMP EXIT

EVEN:
   
    LEA DX, MG2
    MOV AH, 9
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
