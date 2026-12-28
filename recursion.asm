INCLUDE Irvine32.inc

.data
    Array1 DWORD 2, 4, 6, 8, 9, 1, 2, 3, 4, 5

.code
main PROC
    PUSH LENGTHOF Array1
    PUSH OFFSET Array1
    
    CALL RecursiveADD
    CALL WriteDec
    CALL Crlf

    EXIT
main ENDP

RecursiveADD PROC
    PUSH EBP
    MOV EBP, ESP
    SUB ESP, 4

    MOV ECX, [EBP + 12]
    CMP ECX, 0
    JE BaseCaseZero

    MOV ESI, [EBP + 8]
    MOV EAX, [ESI]
    TEST EAX, 1
    JNZ BaseCaseZero

    MOV [EBP - 4], EAX

    DEC ECX
    PUSH ECX
    ADD ESI, 4
    PUSH ESI

    CALL RecursiveADD

    ADD EAX, [EBP - 4]
    JMP CleanUp

BaseCaseZero:
    MOV EAX, 0

CleanUp:
    MOV ESP, EBP
    POP EBP
    RET 8
RecursiveADD ENDP

END main
