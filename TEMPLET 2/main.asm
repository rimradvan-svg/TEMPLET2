; ============================================================
;   Program Template (template.asm)
;   Student Name : Reem Radwan
;   Student ID   : 220230227
;   Course       : Computer Organization and Assembly Language
;   Includes: Lab Work 1 + Lab Work 2 + Homework
; ============================================================

.386
.model flat, stdcall
.stack 4096

EXTERN ExitProcess : PROC

; ============================================================
;                       DATA SECTION
; ============================================================
.data

; ------------------------------------------------------------
;                      LAB WORK 1 VARIABLES
; ------------------------------------------------------------
byte1 BYTE 'A'
byte2 BYTE 0
byte3 BYTE 255
byte4 SBYTE -128
byte5 SBYTE 127
byte6 BYTE ?

word1 WORD 65535
word2 SWORD -32768
word3 WORD ?

dword1 DWORD 0FFFFFFFFh
dword2 SDWORD -2147483648

quad1 QWORD 0123456789ABCDEFh


; ------------------------------------------------------------
;                      LAB WORK 2 VARIABLES
; ------------------------------------------------------------
list1  BYTE 10, 32, 41h, 00100010b
list2  BYTE 0Ah, 20h, 'A', 22h
array1 BYTE 8 DUP(0)
greeting BYTE "Good afternoon",0

myList WORD 1,2,3,4
array2 DWORD 4 DUP (01234567h)


; ------------------------------------------------------------
;                           HOMEWORK
; ------------------------------------------------------------
u8   BYTE 25                  ; unsigned 8-bit → AL
s8   SBYTE -5                 ; signed 8-bit   → AH
s16  SWORD -123               ; signed 16-bit  → BX
u32  DWORD 40000              ; unsigned 32-bit → ECX
s32  SDWORD -200000           ; signed 32-bit → EAX

wArray WORD 100, 200, 300     ; three initializers

homeStr BYTE "HOMEWORKHOMEWORKHOMEWORKHOMEWORKHOMEWORK",0

qArray QWORD 8 DUP (?)        ; 8 unsigned 64-bit integers uninitialized


; ============================================================
;                       CODE SECTION
; ============================================================
.code
main PROC

    ; -------------------------
    ; HOMEWORK REGISTER MOVES
    ; -------------------------
    mov al, u8
    mov ah, s8
    mov bx, s16
    mov ecx, u32
    mov eax, s32

    ; ---- BREAKPOINT HERE ----
    nop

    push 0
    call ExitProcess
main ENDP

END main