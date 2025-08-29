.model small
.stack 100h
.data
mg1 db 'Enter a lower case number $'
mg2 db 0dh,0ah,' Upper case is: $'

.code  
main proc
mov ax,@data
mov ds,ax

mov dx,0
mov ah,1
int 21h

while:
cmp al,0dh
je skip
inc dx
int 21h
jmp while

skip: 

add dx,30h
mov ah,2
int 21h

mov ah,4ch
int 21h
main endp
end main



