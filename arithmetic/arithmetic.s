.intel_syntax noprefix
.global add
.global multiply
.global square

add:
    push ebp # prologue
    mov ebp, esp
    mov eax, [ebp+8] # move parameters into registers
    add eax, [ebp+12]
    mov esp, ebp # epilogue
    pop ebp
    ret

multiply:
    push ebp
    mov ebp, esp
    push ebx
    mov eax, [ebp+8]
    mov ebx, [ebp+12]
    mul ebx
    pop ebx
    mov esp, ebp
    pop ebp
    ret

square:
    push ebp
    mov ebp, esp
    push ebx
    push ecx

    mov eax, [ebp+8] # result in eax
    mov ebx, eax # constant in ebx
    mov ecx, eax # counter in ecx
    dec ecx

loop:
    add eax, ebx
    dec ecx
    test ecx, ecx
    jnz loop

    pop ecx
    pop ebx
    mov esp, ebp
    pop ebp
    ret
    