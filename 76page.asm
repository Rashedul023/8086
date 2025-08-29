.model small
.stack 100h
.data
mg1 db 'Enter a lower case number $'
mg2 db 0dh,0ah,' Upper case is: $'

.code  
main proc
mov ax,@data
mov ds,ax

lea dx,mg1
mov ah,9
int 21h

mov ah,1
int 21h 


mov bl,al

sub bl,20h




lea dx,mg2
mov ah,9
int 21h 


mov ah,2
mov dl,bl
int 21h 

mov ah,2
mov dl,al
int 21h

mov ah,4ch
int 21h
main endp
end main



