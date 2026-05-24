[org 0x100]

section .data
    TITLE_MSG db "--- ARITHMETIC PROCESSOR PRO ---$"
    MSG1      db 0x0D, 0x0A, "ENTER FIRST DIGIT (0-9): $"
    MSG2      db 0x0D, 0x0A, "ENTER SECOND DIGIT (0-9): $"
    MSG_ADD   db 0x0D, 0x0A, "ADDITION (+): $"
    MSG_SUB   db 0x0D, 0x0A, "SUBTRACTION (-): $"
    MSG_MUL   db 0x0D, 0x0A, "MULTIPLICATION (*): $"
    MSG_DIV   db 0x0D, 0x0A, "DIVISION (/): $"
    MSG_REM   db "  REM: $"
    ERR_MSG   db 0x0D, 0x0A, "ERROR: INVALID INPUT! $"
    
    NUM1 db 0
    NUM2 db 0

section .text

start:
    ; --- SCREEN COLOR (Blue Background, White Text) ---
    mov ah, 0x06    ; Scroll up function
    mov al, 0       ; Clear entire screen
    mov bh, 0x1F    ; 1 = Blue background, F = White text
    mov ch, 0       ; Upper left row
    mov cl, 0       ; Upper left col
    mov dh, 24      ; Lower right row
    mov dl, 79      ; Lower right col
    int 0x10

    ; Set Cursor to top
    mov ah, 0x02
    mov bh, 0
    mov dx, 0x0000
    int 0x10

    ; Show Title
    mov dx, TITLE_MSG
    mov ah, 0x09
    int 0x21

INPUT1:
    mov dx, MSG1
    mov ah, 0x09
    int 0x21
    mov ah, 0x01
    int 0x21
    
    cmp al, '0'
    jl INVALID_INP1
    cmp al, '9'
    jg INVALID_INP1
    
    sub al, 48
    mov [NUM1], al
    jmp INPUT2

INVALID_INP1:
    ; RED COLOR FOR ERROR
    mov ah, 0x09
    mov dx, ERR_MSG
    int 0x21
    jmp INPUT1

INPUT2:
    mov dx, MSG2
    mov ah, 0x09
    int 0x21
    mov ah, 0x01
    int 0x21
    
    cmp al, '0'
    jl INVALID_INP2
    cmp al, '9'
    jg INVALID_INP2
    
    sub al, 48
    mov [NUM2], al
    jmp CALCULATE

INVALID_INP2:
    mov dx, ERR_MSG
    mov ah, 0x09
    int 0x21
    jmp INPUT2

CALCULATE:
    ; Addition
    mov dx, MSG_ADD
    mov ah, 0x09
    int 0x21
    mov al, [NUM1]
    add al, [NUM2]
    call PRINT_RESULT

    ; Subtraction
    mov dx, MSG_SUB
    mov ah, 0x09
    int 0x21
    mov al, [NUM1]
    sub al, [NUM2]
    jns .pos
    push ax
    mov dl, '-'
    mov ah, 0x02
    int 0x21
    pop ax
    neg al
.pos:
    call PRINT_RESULT

    ; Multiplication
    mov dx, MSG_MUL
    mov ah, 0x09
    int 0x21
    mov al, [NUM1]
    mov bl, [NUM2]
    mul bl
    call PRINT_RESULT

    ; Division
    mov dx, MSG_DIV
    mov ah, 0x09
    int 0x21
    cmp byte [NUM2], 0
    je EXIT
    
    mov ax, 0
    mov al, [NUM1]
    div byte [NUM2] ; AL = Quotient, AH = Remainder
    
    mov cl, ah      ; Save Remainder in CL
    call PRINT_RESULT ; Print Quotient
    
    mov dx, MSG_REM
    mov ah, 0x09
    int 0x21
    
    mov al, cl      ; Move Remainder to AL for printing
    mov ah, 0       ; Clear AH to avoid garbage
    call PRINT_RESULT ; Ab sahi remainder aayega

EXIT:
    mov ax, 0x4C00
    int 0x21

PRINT_RESULT:
    aam
    add ax, 0x3030
    mov bx, ax
    cmp bh, '0'
    je .u
    mov dl, bh
    mov ah, 0x02
    int 0x21
.u:
    mov dl, bl
    mov ah, 0x02
    int 0x21
    ret
