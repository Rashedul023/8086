.MODEL SMALL
.STACK 100H
.DATA

MG1 DB ' ? $'
MG2 DB 13,10,' $' 

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    
    LEA DX,MG1
    MOV AH,9
    INT 21H
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    
    MOV AH,1
    INT 21H
    MOV CL,AL
    
    CMP CL,BL
    JS PRINT
    
    
    
    CMP BL,CL
    JS PRINT2
    
    
    
    PRINT: 
     LEA DX,MG2
    MOV AH,9
    INT 21H
  
    
    ADD CL,20H
    INT 21H
     ADD BL,20H
    INT 21H
       
    MOV AH,2
    
    MOV DL,CL
    INT 21h
     MOV AH,2 
    MOV DL,BL
    INT 21h
    
     
     CMP CL,BL
    JS EXIT
     
    
    
    PRINT2: 
    
     LEA DX,MG2
    MOV AH,9
    INT 21H
    
      ADD CL,20H
    INT 21H
     ADD BL,20H
    INT 21H
    
     MOV AH,2 
    MOV DL,BL
    INT 21h
      MOV AH,2 
    MOV DL,CL
    INT 21h  
    
    
    
   
              
              
    EXIT:
    MOV AH,4CH
    INT 21H
    MAIN ENDP
END MAIN
            
            