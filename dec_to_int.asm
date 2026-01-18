; this program has a subroutine for converting
; the decimal representation of a number into
; the actual number

global _start

section .data
star        db      "*"
star_len    equ     $-star

new_line    db      10
nl_len      equ     $-new_line

section .bss
char        resb    1
char_len    equ     $-char

number_dec  resb    10

section .text
_start:
    xor     esi, esi    ; index of array

main:
    mov     eax, 3      ; read call
    mov     ebx, 0      ; standard input
    mov     ecx, char
    mov     edx, char_len
    int     80h

    cmp     eax, 1      ; we check the input
    jne     eof_reached ;  result for error and EOF

    mov     al, [char]

    cmp     al, "0"
    jl      qmain
    cmp     al, "9"
    jg      qmain

    mov     [number_dec+esi], al
    inc     esi

    jmp     main

eof_reached:
qmain:
    cmp     esi, 0
    je      program_end

    dec     esi
    mov     eax, 8
    push    number_dec  ; push to stack
    push    esi         ; push to stack
    call    dec_to_bin  ; call function

    mov     esi, eax    ; eax stores the
print:                  ;  function result
    cmp     esi, 0
    je      qprint

    mov     eax, 4      ; write call
    mov     ebx, 1      ; standard output
    mov     ecx, star
    mov     edx, star_len
    int     80h

    dec     esi
    jmp     print

qprint:
    mov     eax, 4      ; write call
    mov     ebx, 1      ; standard output
    mov     ecx, new_line
    mov     edx, nl_len
    int     80h

program_end:
    mov     eax, 1      ; _exit call
    mov     ebx, 0      ; success code
    int     80h

dec_to_bin:
    push    ebp
    mov     ebp, esp

    push    edi
    push    esi

    mov     edi, [ebp+8]    ; string len
    mov     esi, [ebp+12]	; string address

    xor     ecx, ecx
    mov     ebx, 1
.lp:
    mov     al, [esi+edi]
    sub     eax, 48
    mul     ebx         ; we convert the number
    add     ecx, eax    ;  to binary numeral system
    mov     eax, ebx
    mov     ebx, 10
    mul     ebx
    mov     ebx, eax
    dec     edi
    cmp     edi, 0
    jge     .lp

    mov     eax, ecx

    pop     esi
    pop     edi
    pop     ebx

    mov     esp, ebp
    pop     ebp
    ret
