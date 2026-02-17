%include "../include/io.mac"

; The `expand` function returns an address to the following type of data
; structure.
struc neighbours_t
    .num_neighs resd 1  ; The number of neighbours returned.
    .neighs resd 1      ; Address of the vector containing the `num_neighs` neighbours.
                        ; A neighbour is represented by an unsigned int (dword).
endstruc

section .bss
; Vector for keeping track of visited nodes.
visited resd 10000
global visited

section .data
; Format string for printf.
fmt_str db "%u", 10, 0

section .text
global dfs
extern printf

; C function signiture:
;   void dfs(uint32_t node, neighbours_t *(*expand)(uint32_t node))
; where:
; - node -> the id of the source node for dfs.
; - expand -> pointer to a function that takes a node id and returns a structure
; populated with the neighbours of the node (see struc neighbours_t above).
; 
; note: uint32_t is an unsigned int, stored on 4 bytes (dword).
dfs:
    push ebp
    mov ebp, esp

    ; TODO: Implement the depth first search algorith, using the `expand`
    ; function to get the neighbours. When a node is visited, print it by
    ; calling `printf` with the format string in section .data.

    sub esp, 8
    push ebx
    push esi
    push edi

    mov eax, [ebp + 8]
    mov [ebp - 4], eax
    mov ecx, [ebp + 12]
    mov [ebp - 8], ecx

    mov eax, [ebp - 4]
    mov edx, visited
    cmp dword [edx + 4 * eax], 1
    je cleanup

    mov dword [edx + 4 * eax], 1

    mov eax, [ebp - 4]
    push eax
    push dword fmt_str
    call printf
    add esp, 8

    mov eax, [ebp - 4]
    push eax
    call [ebp - 8]
    add esp, 4

    mov ebx, eax
    mov esi, [ebx]
    mov edi, [ebx + 4]
    
    xor eax, eax
seacrh_neighbour:
    cmp eax, esi
    jge cleanup

    mov edx, [edi + eax * 4]

    pusha
    push dword [ebp - 8]
    push edx
    call dfs
    add esp, 8
    popa

    inc eax
    jmp seacrh_neighbour

cleanup:    
    pop edi
    pop esi
    pop ebx
    leave
    ret
