INCLUDE Irvine32.inc

.data
X sdword 10
Y sdword 20
Z sdword 12
N sdword 25

.code
main PROC

WhileLoop:
    cmp N, 0
    jl Break
    
    mov eax, X
    cmp eax, Y
    jge Next
    mov eax, N
    cmp eax, Z
    je Next
    jmp Done

Next:
    mov eax, X
    add eax, N
    cmp eax, Z
    jle ElsePart        ; If false, jump to ELSE block

Done:
    inc N               ; IF block: N = N + 1
    jmp Again           ; Skip ELSE block

ElsePart:
    dec Z               ; ELSE block: Z = Z - 1

Again:
    jmp WhileLoop

Break:
    EXIT
main ENDP

END main
