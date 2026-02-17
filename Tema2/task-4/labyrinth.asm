%include "../include/io.mac"

extern printf
extern position
global solve_labyrinth

; you can declare any helper variables in .data or .bss
section .data
	x: dd 0
	y: dd 0
	m: dd 0
	n: dd 0
	size: dd 0

section .text

; void solve_labyrinth(int *out_line, int *out_col, int m, int n, char **labyrinth);
solve_labyrinth:
	;; DO NOT MODIFY
	push    ebp
	mov     ebp, esp
	pusha

	mov     eax, [ebp + 8]  ; unsigned int *out_line, pointer to structure containing exit position
	mov     ebx, [ebp + 12] ; unsigned int *out_col, pointer to structure containing exit position
	mov     ecx, [ebp + 16] ; unsigned int m, number of lines in the labyrinth
	mov     edx, [ebp + 20] ; unsigned int n, number of colons in the labyrinth
	mov     esi, [ebp + 24] ; char **a, matrix represantation of the labyrinth
	;; DO NOT MODIFY
   
	;; Freestyle starts here

	; initialize variables and mark the starting position as visited
	xor edi, edi
	mov [x], edi
	mov [y], edi
	mov [m], ecx
	mov [n], edx
	mov [size], edi
	mov eax, [esi]
	mov byte [eax], '1'

	; explore the matrix (the labyrinth) and manage the position stack
	push dword [x]
	push dword [y]
	inc dword [size]

while_search_exit:
	cmp dword [size], 0
	je end_search

	dec dword [size]
	pop dword [y]
	pop dword [x]

	; explore neighbors
	mov eax, [x]
	mov ecx, [y]

	; direction checks start here

	; check to the right
	inc ecx
	cmp ecx, dword [n]
	je check_left
	mov edx, [esi + eax*4]
	add edx, ecx
	cmp byte [edx], '1'
	je check_left
	mov byte [edx], '1'
	push dword [x]
	push ecx
	inc dword [size]

	; check to the left
check_left:

	dec ecx
	dec ecx
	cmp ecx, -1
	je check_down
	mov edx, [esi + eax*4]
	add edx, ecx
	cmp byte [edx], '1'
	je check_down
	mov byte [edx], '1'
	push dword [x]
	push ecx
	inc dword [size]

	; check downward
check_down:

	inc ecx
	inc eax
	cmp eax, dword [m]
	je check_up
	mov edx, [esi + eax*4]
	add edx, ecx
	cmp byte [edx], '1'
	je check_up
	mov byte [edx], '1'
	push eax
	push dword [y]
	inc dword [size]

	; check upward
check_up:

	dec eax
	dec eax
	cmp eax, -1
	je while_search_exit
	mov edx, [esi + eax*4]
	add edx, ecx
	cmp byte [edx], '1'
	je while_search_exit
	mov byte [edx], '1'
	push eax
	push dword [y]
	inc dword [size]

	jmp while_search_exit

	; finish the search and store the exit position
end_search:
	mov eax, [ebp + 8]
	mov ecx, [x]
	mov [eax], ecx
	mov eax, [ebp + 12]
	mov ecx, [y]
	mov [eax], ecx

end:
	;; DO NOT MODIFY

	popa
	leave
	ret
	
	;; DO NOT MODIFY
