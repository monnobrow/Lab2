section .data
    fmt db "%d",0
    spc db " ",0
    nl db 10,0
    nf db "не найдено",10,0

section .bss
    n resd 1
    x resd 1
    c resd 1

section .text
    global main
    extern scanf, printf

main:
    push rbp
    mov rbp, rsp
    mov dword [c], 0
    xor r13d, r13d
    mov rdi, fmt
    mov rsi, n
    xor eax, eax
    call scanf
    mov r12d, [n]

read:
    test r12d, r12d
    jz done
    mov rdi, fmt
    mov rsi, x
    xor eax, eax
    call scanf
    mov eax, [x]
    test eax, eax
    jns .pos
    neg eax
.pos:
    cmp eax, 10
    jl .invalid
    mov ecx, eax
    xor edx, edx
    mov ebx, 10
    div ebx
    mov esi, edx
    mov eax, ecx

.check:
    test eax, eax
    jz .valid
    xor edx, edx
    div ebx
    cmp edx, esi
    jne .invalid
    jmp .check

.valid:
    mov eax, 1
    jmp .check_done

.invalid:
    xor eax, eax

.check_done:
    test eax, eax
    jz next
    test r13d, r13d
    jnz with_space
    mov r13d, 1
    jmp print_num

with_space:
    mov rdi, spc
    call printf

print_num:
    mov rdi, fmt
    mov esi, [x]
    xor eax, eax
    call printf
    inc dword [c]

next:
    dec r12d
    jmp read

done:
    cmp dword [c], 0
    jnz newline
    mov rdi, nf
    jmp print

newline:
    mov rdi, nl

print:
    xor eax, eax
    call printf
    pop rbp
    ret