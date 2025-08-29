.MODEL SMALL
.STACK 100H
.DATA
CR EQU 0DH
LF EQU 0AH

MSG DB 'Enter a number: $'
ODD_MSG DB CR,LF,'The Number of 1 is $'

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
    
   
    add bl,al
    sub bl,30h
    JMP INPUT_NUMBER

FIND_ODD_EVEN: 

 
    LEA DX,ODD_MSG
    MOV AH,9
    INT 21H 
    
   
       add bl,30h
     MOV AH,2 
    MOV DL,BL
    INT 21h
   

EXIT:
    MOV AH,4CH
    INT 21H
    
MAIN ENDP
END MAIN