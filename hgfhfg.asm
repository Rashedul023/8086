.model small
.stack 100h
.data
input db 10 dup ('$')
output db 10 dup('$') 
A DW '0'

.code
main proc

mov ax , @data
mov ds , ax 
mov bx , offset input
mov cx , 0

l1:
    mov ah , 1
    int 21h
    mov [bx] , al
    push ax ; push the character to the stack
    inc bx 
    inc cx
    cmp al , 13
    jne l1

    mov dx , offset input
    mov ah , 9 
    int 21h

    mov bx, offset output ; point to the output buffer
    mov si, cx ; copy the count of characters

    ou:
    pop ax ; pop the character from the stack
    CMP AL,'A'
    JE NEXT
     CMP AL,'E'
    JE NEXT
     CMP AL,'I'
    JE NEXT
     CMP AL,'O'
    JE NEXT
     CMP AL,'U'
    JE NEXT
    
     CMP AL,'a'
    JE NEXT
    
     CMP AL,'e'
    JE NEXT
    
     CMP AL,'i'
    JE NEXT
    
     CMP AL,'o'
    JE NEXT
     CMP AL,'u'
    JE NEXT 
    
    jmp outp 
    
    NEXT:
    
    ADD A,1
    jmp ou
    
      
      outp:
     mov [bx], al ; store it in the output buffer
    inc bx ; move to the next position
    dec si ; decrease the count
    jnz ou ; repeat until zero

    mov dx, offset output ; point to the output buffer
    mov ah, 9 ; print the string service
    int 21h ; call DOS interrupt 
    
    sub A,1
    
    MOV AH,2
    MOV DX,A
    INT 21H  
    
    
    
    
    
    
    
    
    
    
   

mov ax, 4c00h
int 21h

main endp
end main