.MODEL SMALL
.STACK 100H
.DATA
CR EQU 0DH
LF EQU 0AH

MSG DB 'Enter a number: $'
ODD_MSG DB CR,LF,'The Number is odd$'
EVEN_MSG DB CR,LF,'The Number is even $'

CHAR DB ?

num DB 0

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    LEA DX,MSG
    MOV AH,9
    INT 21H
    
INPUT_NUMBER:
    MOV AH,1
    INT 21H
    CMP AL,13
    JE FIND_ODD_EVEN
    
   
    MOV num, AL
    JMP INPUT_NUMBER

FIND_ODD_EVEN:
    MOV AL, num
    TEST AL, 1
    JE EVEN 
    JMP ODD

EVEN:
    LEA DX, EVEN_MSG
    MOV AH, 9
    INT 21H
    JMP EXIT

ODD:
    LEA DX, ODD_MSG
    MOV AH, 9
    INT 21H
    JMP EXIT

EXIT:
    MOV AH,4CH
    INT 21H
    
MAIN ENDP
END MAIN