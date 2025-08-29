.model small
.stack 100h
.data
mg1 db 'Enter a lower case number $'
mg2 db 0dh,0ah,' Upper case is: $'

.code  
main proc
mov ax,@data
mov ds,ax

mov cx,8
mov ah,2
mov dl,30h

jcxz skip

top:
inc dl

int 21h
loop top

skip:
mov ah,4ch
int 21h
main endp
end main



