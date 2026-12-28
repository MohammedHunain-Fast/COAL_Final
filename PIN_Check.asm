INCLUDE Irvine32.inc

Validate_PIN PROTO, ptrPIN:PTR BYTE

.data
MAXIMUM BYTE 9, 5, 8, 4, 6
MINIMUM BYTE 5, 2, 4, 1, 3

PIN1 BYTE 5, 2, 4, 1, 3      ; Valid -> returns 0
PIN2 BYTE 4, 3, 5, 3, 4      ; Invalid at digit 1 -> returns 1
PIN3 BYTE 6, 4, 9, 2, 5      ; Invalid at digit 3 -> returns 3
PIN4 BYTE 9, 5, 8, 4, 7      ; Invalid at digit 5 -> returns 5

msgValid   BYTE "Valid PIN (Return: ", 0
msgInvalid BYTE "Invalid PIN at position: ", 0
msgClose   BYTE ")", 0

.code
main PROC
    INVOKE Validate_PIN, ADDR PIN1
    call DisplayResult

    INVOKE Validate_PIN, ADDR PIN2
    call DisplayResult

    INVOKE Validate_PIN, ADDR PIN3
    call DisplayResult

    INVOKE Validate_PIN, ADDR PIN4
    call DisplayResult

    EXIT
main ENDP

;---------------------------------------------------------
; Validate_PIN
; Receives: ptrPIN = pointer to a 5-byte PIN array
; Returns:  EAX = 0 if valid, or position (1-5) of first invalid digit
;---------------------------------------------------------
Validate_PIN PROC USES ebx ecx edx esi edi, ptrPIN:PTR BYTE
    mov esi, ptrPIN
    mov edi, OFFSET MINIMUM
    mov ebx, OFFSET MAXIMUM
    mov ecx, 5               ; 5 digits to check
    mov edx, 1               ; Current digit position (1 to 5)

CheckLoop:
    mov al, [esi]            ; Load current PIN digit
    cmp al, [edi]            ; Compare against MINIMUM
    jb InvalidDigit
    cmp al, [ebx]            ; Compare against MAXIMUM
    ja InvalidDigit

    inc esi
    inc edi
    inc ebx
    inc edx                  ; Next position (2, 3, 4, 5)
    loop CheckLoop

    mov eax, 0               ; All 5 digits valid -> return 0
    jmp Done

InvalidDigit:
    mov eax, edx             ; Return invalid digit's position (1 to 5)

Done:
    ret
Validate_PIN ENDP

; Helper procedure to print test results
DisplayResult PROC
    cmp eax, 0
    jne PrintInvalid

    mov edx, OFFSET msgValid
    call WriteString
    call WriteDec
    mov edx, OFFSET msgClose
    call WriteString
    call Crlf
    ret

PrintInvalid:
    mov edx, OFFSET msgInvalid
    call WriteString
    call WriteDec
    call Crlf
    ret
DisplayResult ENDP

END main
