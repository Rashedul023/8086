.model small
.stack 100h
.data
mg1 db 'Enter a lower case number $'
mg2 db 0dh,0ah 

char db 10

.code  
main proc
mov ax,@data
mov ds,ax



mov bx,10

mov cx,bx


top:
mov ah,2
mov dx,'*'
int 21h
loop top

mov ah,2
mov dl,10
int 21h 
mov ah,2
mov dl,13
int 21h

dec char
mov cx,bx
cmp char,0
je exit
loop top

exit:

mov ah,4ch
int 21h
main endp
end main



