.model small
.stack 100h
.data

maxt equ 5
len  equ 20

tickets db maxt * len dup('$')
count   db 0

welcomeborder db 13,10,'+--------------------------------------+',13,10,'$'
welcomemsg db '|    Welcome to the Ticket Management System!    |',13,10,'$'
welcomebottom db '+--------------------------------------+',13,10,'$'

menuborder db 13,10,'+----------------------+',13,10,'$'
menumsg db '| 1. Add Ticket       |',13,10
        db '| 2. View Tickets     |',13,10
        db '| 3. Delete Ticket    |',13,10
        db '| 4. Exit             |',13,10
        db '+----------------------+',13,10
        db 'Enter choice: $'

addmsg db 13,10,'Enter ticket name: $'
delmsg db 13,10,'Enter ticket number to delete (1-5): $'
savedmsg db 13,10,'Ticket Saved.$'
fullmsg db 13,10,'Ticket list full.$'
emptymsg db 13,10,'No tickets available.$'
viewheader db 13,10,'==== Tickets List ====',13,10,'$'
delokmsg db 13,10,'Ticket Deleted.$'
newline db 13,10,'$'

.code

main proc
    mov ax,@data
    mov ds,ax

    mov dx, offset welcomeborder
    mov ah,09h
    int 21h
    mov dx, offset welcomemsg
    mov ah,09h
    int 21h
    mov dx, offset welcomebottom
    mov ah,09h
    int 21h

mainloop:
    mov dx, offset menuborder
    mov ah,09h
    int 21h
    mov dx, offset menumsg
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h

    cmp al,'1'
    je doadd
    
    cmp al,'2'
    je doview
    
    cmp al,'3'
    je dodelete
    
    cmp al,'4'
    je exitprogram
    
    jmp mainloop

doadd:
    call addticket
    jmp mainloop

doview:
    call viewtickets
    jmp mainloop

dodelete:
    call deleteticket
    jmp mainloop

exitprogram:
    mov ah,4ch
    int 21h
main endp

addticket proc
    mov al,count
    cmp al,maxt
    jne addcontinue
    mov dx, offset fullmsg
    mov ah,09h
    int 21h
    ret

addcontinue:
    mov dx, offset addmsg
    mov ah,09h
    int 21h

    mov al,count
    mov ah,0
    mov si, offset tickets
    mov cl,len
    mul cl
    add si,ax

readloop:
    mov ah,01h
    int 21h
    cmp al,13
    je endread
    mov [si],al
    inc si
    jmp readloop

endread:
    mov byte ptr [si],'$'
    inc count
    mov dx, offset savedmsg
    mov ah,09h
    int 21h
    ret
addticket endp

viewtickets proc
    cmp count,0
    jne viewcontinue
    mov dx, offset emptymsg
    mov ah,09h
    int 21h
    ret

viewcontinue:
    mov dx, offset viewheader
    mov ah,09h
    int 21h

    mov cx,0
    mov cl,count
    mov bx,0

displayloop:
    mov ax,bx
    mov dl,len
    mul dl
    mov si, offset tickets
    add si,ax

    mov dl,bl
    add dl,'1'
    mov ah,02h
    int 21h
    mov dl,')'
    int 21h
    mov dl,' '
    int 21h

    mov dx,si
    mov ah,09h
    int 21h

    mov dx, offset newline
    mov ah,09h
    int 21h

    inc bx
    loop displayloop
    ret
viewtickets endp

deleteticket proc
    cmp count,0
    jne deletecontinue
    mov dx, offset emptymsg
    mov ah,09h
    int 21h
    ret

deletecontinue:
    call viewtickets

    mov dx, offset delmsg
    mov ah,09h
    int 21h

    mov ah,01h
    int 21h

    sub al,'1'
    cmp al,0
    jl deleteinvalid
    mov bl,al

    mov al,count
    cmp bl,al
    jge deleteinvalid

    mov al,count
    sub al,bl
    dec al
    mov cl,al

    cmp cl,0
    jl noshiftnneeded

    mov si,0
    mov di,0

shiftloop:
    mov al,bl
    inc al
    mov ah,0
    mov dl,len
    mul dl
    mov si, offset tickets
    add si,ax

    mov al,bl
    mov ah,0
    mov dl,len
    mul dl
    mov di, offset tickets
    add di,ax

    mov cx,len
copybytes:
    mov al,[si]
    mov [di],al
    inc si
    inc di
    loop copybytes

    inc bl
    dec cl
    jns shiftloop

noshiftnneeded:
    dec count
    mov al,count
    mov ah,0
    mov dl,len
    mul dl
    mov di, offset tickets
    add di,ax
    mov cx,len
    mov al,'$'
clearloop:
    mov [di],al
    inc di
    loop clearloop

    mov dx, offset delokmsg
    mov ah,09h
    int 21h
    ret

deleteinvalid:
    ret
deleteticket endp

end main
