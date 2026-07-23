.model small
.stack 100h

.data
menu db 13,10,'========== CALCULATOR ==========',13,10
     db '1. Addition',13,10
     db '2. Subtraction',13,10
     db '3. Multiplication',13,10
     db '4. Division',13,10
     db '5. Square',13,10
     db '6. Even/Odd Check',13,10
     db '7. Exit',13,10
     db 'Enter Choice: $'

msg1 db 13,10,'Enter Number: $'
msg2 db 13,10,'Enter Second Number: $'
resultmsg db 13,10,'Result = $'
evenmsg db 13,10,'Number is EVEN$'
oddmsg db 13,10,'Number is ODD$'

num1 db ?
num2 db ?

.code

main proc
mov ax,@data
mov ds,ax

start:
mov ah,9
lea dx,menu
int 21h

mov ah,1
int 21h

cmp al,'1'
je addition
cmp al,'2'
je subtraction
cmp al,'3'
je multiplication
cmp al,'4'
je division
cmp al,'5'
je square
cmp al,'6'
je evenodd
cmp al,'7'
je exitprogram

jmp start

addition:
call input2
mov al,num1
add al,num2
mov ah,0
call display_result
jmp start

subtraction:
call input2
mov al,num1
sub al,num2
mov ah,0
call display_result
jmp start

multiplication:
call input2
mov al,num1
mov bl,num2
mul bl
call display_result
jmp start

division:
call input2
mov al,num1
mov ah,0
mov bl,num2
div bl
mov ah,0
call display_result
jmp start

square:
call input1
mov al,num1
mul al
call display_result
jmp start

evenodd:
call input1
mov al,num1
mov ah,0
mov bl,2
div bl

cmp ah,0
je evenlabel

mov ah,9
lea dx,oddmsg
int 21h
jmp start

evenlabel:
mov ah,9
lea dx,evenmsg
int 21h
jmp start

input1 proc
mov ah,9
lea dx,msg1
int 21h

mov ah,1
int 21h

sub al,30h
mov num1,al
ret
input1 endp

input2 proc
mov ah,9
lea dx,msg1
int 21h

mov ah,1
int 21h

sub al,30h
mov num1,al

mov ah,9
lea dx,msg2
int 21h

mov ah,1
int 21h

sub al,30h
mov num2,al

ret
input2 endp

display_result proc
mov bx,10
mov ah,0
div bl

mov bh,ah
mov bl,al

mov ah,9
lea dx,resultmsg
int 21h

cmp bl,0
je onesonly

add bl,30h
mov dl,bl
mov ah,2
int 21h

onesonly:
add bh,30h
mov dl,bh
mov ah,2
int 21h

ret
display_result endp

exitprogram:
mov ah,4ch
int 21h

main endp
end main
