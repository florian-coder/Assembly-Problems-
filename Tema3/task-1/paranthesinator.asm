; Interpret as 32 bits code
[bits 32]

%include "../include/io.mac"

section .text
; int check_parantheses(char *str)
global check_parantheses    
check_parantheses:
    push ebp
    mov ebp, esp

    ; let the contest begin

    xor ecx, ecx
    mov edi, [ebp+8]

check_next_char:
    movzx eax, byte [edi]
    test eax, eax
    jz check_end
    inc edi

    cmp al, '('
    je increment_counter
    cmp al, '['
    je increment_counter
    cmp al, '{'
    je increment_counter

    cmp al, ')'
    je decrement_counter
    cmp al, ']'
    je decrement_counter
    cmp al, '}'
    je decrement_counter
    jmp check_next_char

increment_counter:
    push eax
    inc ecx
    jmp check_next_char

decrement_counter:
    test ecx, ecx
    jz mismatch_error
    pop edx
    dec ecx
    cmp al, ')'
    je check_close_paren
    cmp al, ']'
    je check_square_paren
    cmp al, '}'
    je check_curly_paren

check_close_paren:
    cmp dl, '('
    jne mismatch_error
    jmp check_next_char

check_square_paren:
    cmp dl, '['
    jne mismatch_error
    jmp check_next_char

check_curly_paren:
    cmp dl, '{'
    jne mismatch_error
    jmp check_next_char

check_end:
    test ecx, ecx
    jnz mismatch_error
    xor eax, eax
    jmp cleanup

mismatch_error:
    mov eax, 1

cleanup:
    mov esp, ebp
    pop ebp
    ret

    leave
    ret
