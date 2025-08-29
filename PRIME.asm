.model small
.stack 100h

.data
   msg1 db 10,13, "The number is prime$"
   msg2 db 10,13, "The number is not prime$"
   M dw ?
   check dw ?

.code
main proc MOV AX,@DATA
    MOV DS,AX
    
    
    
    call indec
    mov M, ax

    mov check, 2
    mov bx, check
    mov cx, 0 ; if 0 then not prime if 1 then prime

while:
    mov ax, M
    cmp bx, ax
    je end_while
    div bx

    cmp dx, 0
    je not_prime
    inc bx
    mov cx, 1
    jmp while

not_prime:
    mov cx, 0
    mov dx, offset msg2
    mov ah, 09h
    int 21h
    jmp exit
end_while:

cmp cx, 1
je notprime_msg

notprime_msg:
    xor dx, dx
    mov dx, offset msg1
    mov ah, 09h
    int 21h

exit:
    mov ah, 4ch
    int 21h
main endp

indec proc 
     MOV AX,@DATA
    MOV DS,AX
    push bx
    push cx
    push dx

@begin:
    mov ah, 02h
    mov dl, '?'
    int 21h

    ; total = bx
    xor bx, bx

    xor cx, cx ; hold sign

    mov ah, 1
    int 21h
    cmp al, '-'
    je @minus
    cmp al, '+'
    je @plus
    jmp @repeat2

@minus:
    mov cx, 1
@plus:
    int 21h
@repeat2:
    cmp al, '0'
    jnge @not_digit
    cmp al, '9'
    jnle @not_digit
    and ax, 000fh
    push ax

    mov ax, 10
    mul bx
    pop bx
    add bx, ax

    mov ah, 01h
    int 21h
    cmp al, 0dh
    jne @repeat2

    mov ax, bx

    or cx, cx
    je @exit
    neg ax
@exit:
    pop dx
    pop cx
    pop bx
    ret
@not_digit:
    mov ah, 02h
    mov dl, 0dh
    int 21h
    mov dl, 0ah
    int 21h
    jmp @begin
indec endp
end main
