%include "../include/io.mac"

extern ant_permissions

extern printf
global check_permission

section .text

check_permission:
    ;; DO NOT MODIFY
    push    ebp
    mov     ebp, esp
    pusha

    mov     eax, [ebp + 8]  ; id and permission
    mov     ebx, [ebp + 12] ; address to return the result
    ;; DO NOT MODIFY
   
    ;; Your code starts here
    
    ;; extract the ant ID, meaning the first 8 bits from the top of eax
    mov ecx, eax
    shr ecx, 24

    ;; obtain the permissions
    mov edx, [ant_permissions + ecx * 4]

    ;; mask the ant ID to extract the room permissions from eax
    and eax, 0x00FFFFFF

    ;; check the permissions
    mov ecx, eax
    and eax, edx
    cmp eax, ecx
    sete al

    ;; write the result to ebx
    mov byte [ebx], al

    ;; Your code ends here
    
    ;; DO NOT MODIFY

    popa
    leave
    ret
    
    ;; DO NOT MODIFY
