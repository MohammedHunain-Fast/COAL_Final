INCLUDE Irvine32.inc

.data
str1 byte "ABRACADABRA!", 0

msg1 byte "Enter a character: ", 0
msg2 byte "Character:", 0
msg3 byte "Occurance: ", 0

.code
main PROC

mov edx, offset msg1
call writestring
call readchar

cld
mov ebx, 0
mov ecx, lengthof str1 - 1
mov edi, offset str1

SearchLoop:
	repne scasb
	jne Done
	inc ebx
	cmp ecx, 0
	ja SearchLoop


Done:
mov edx, offset msg2
call writestring
call writechar
call crlf
mov edx, offset msg3
call writestring
mov eax, ebx
call writedec

exit
main ENDP

END main
