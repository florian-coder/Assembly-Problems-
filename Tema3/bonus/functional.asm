; Interpret as 64 bits code
[bits 64]

; don't forget to mention in the feedback that you wanted 64-bit assembly

section .text
global map
global reduce
map:
    ; look at these fancy registers
    push rbp
    mov rbp, rsp

    ; let the tournament begin

    sub rsp, 32
    push rbx
    push r12
    push r13
    push r14

    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov rbx, rcx

    xor rdi, rdi

.loop_start:
    cmp rdi, r14
    jge .loop_end

    push rdi
    mov rsi, [r13 + rdi * 8]
    mov rdi, rsi
    call rbx
    pop rdi
    mov [r12 + rdi * 8], rax

    inc rdi
    jmp .loop_start

.loop_end:
    pop r14
    pop r13
    pop r12
    pop rbx

    leave
    ret

; int reduce(int *dst, int *src, int n, int acc_init, int(*f)(int, int));
; int f(int acc, int curr_elem);
reduce:
    ; look at these fancy registers
    push rbp
    mov rbp, rsp

    ; let the festival begin

    leave
    ret
