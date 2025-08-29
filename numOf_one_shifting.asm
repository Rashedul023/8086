.MODEL SMALL
.STACK 100H
.DATA
CR EQU 0DH
LF EQU 0AH

MSG DB 'Enter a number: $'
ODD_MSG DB CR,LF,'The Number of 1 is $'
num DW 0



.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    LEA DX,MSG
    MOV AH,9
    INT 21H
    
INPUT_NUMBER:

    XOR BX,BX

    MOV AH,1
    INT 21H
    
WHILE:
    
    CMP AL,0DH
    JE OUTPUT
    
    AND AL,0FH
    SHL BX,1
    OR BL,AL
    INT 21H
    JMP WHILE
    
    
OUTPUT:
    
    XOR AX,AX
    MOV CX,16
    
    TOP:
    ROL BX,1
    JNC NEXT
    INC AX
    MOV num, AX 
    
   
    
    
    NEXT:
    LOOP TOP
    
    
     
    
     LEA DX,ODD_MSG
    MOV AH,9
    INT 21H
    
  ADD num,30H
    
    
    
    MOV AH,2
    
    MOV DX,num
    INT 21h
    
    
   

EXIT:
    MOV AH,4CH
    INT 21H
    
MAIN ENDP
END MAIN