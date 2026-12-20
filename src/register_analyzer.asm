
section .data

    ; Initial values
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    ; Array with five 64-bit elements
    numbers     dq 10, 20, 30, 40, 50

    ; Values for bitwise operations
    bit_a       db 0x3C
    bit_b       db 0x0F


section .bss

    ; Register relationship results
    rax_initial     resq 1
    rax_after_al    resq 1
    rax_after_ax    resq 1
    rax_after_eax   resq 1

    ; Memory addressing results
    direct_result       resq 1
    indirect_result     resq 1
    based_index_result  resq 1
    displacement_result resq 1
    indexed_result      resq 1

    ; Arithmetic results
    zf_result       resq 1
    cf_result       resw 1
    sf_result       resw 1
    of_result       resb 1

    ; Saved processor flags
    flags_zf        resq 1
    flags_cf        resq 1
    flags_sf        resq 1
    flags_of        resq 1

    ; Bitwise results
    and_result      resb 1
    or_result       resb 1
    xor_result      resb 1
    not_result      resb 1


section .text

global main

main:

; =========================================
; 1. GENERAL-PURPOSE REGISTER ASSIGNMENT
; =========================================

    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]

    mov al, [rel byte_data]
    mov dx, [rel word_data]


; =========================================
; 2. REGISTER RELATIONSHIPS
; =========================================

    mov rax, 0x123456789ABCDEF0
    mov [rel rax_initial], rax

    ; Change the lowest 8 bits
    mov al, 0x55
    mov [rel rax_after_al], rax

    ; Change the lowest 16 bits
    mov ax, 0x1122
    mov [rel rax_after_ax], rax

    ; Change the lowest 32 bits
    ; Upper 32 bits of RAX become zero
    mov eax, 0xAABBCCDD
    mov [rel rax_after_eax], rax


; =========================================
; 3. REGISTER AND IMMEDIATE ADDRESSING
; =========================================

    ; Register addressing
    mov rbx, 250
    mov rax, rbx

    ; Immediate addressing
    mov rcx, 100
    mov rdx, 0x1234


; =========================================
; 4. MEMORY ADDRESSING
; =========================================

    ; Direct memory addressing
    mov rax, [rel numbers]
    mov [rel direct_result], rax

    ; Register indirect addressing
    lea rbx, [rel numbers]
    mov rax, [rbx]
    mov [rel indirect_result], rax

    ; Based-indexed addressing
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [rel based_index_result], rax

    ; Displacement addressing
    mov rax, [rbx + 8]
    mov [rel displacement_result], rax

    ; Indexed addressing
    mov rcx, 4
    mov rax, [rbx + rcx*8]
    mov [rel indexed_result], rax


; =========================================
; 5. ZERO FLAG
; =========================================

    mov rax, 25
    sub rax, 25

    mov [rel zf_result], rax

    ; Save RFLAGS
    pushfq
    pop r8
    mov [rel flags_zf], r8


; =========================================
; 6. CARRY FLAG AND SIGN FLAG
; =========================================

    mov ax, 3
    sub ax, 5

    mov [rel cf_result], ax
    mov [rel sf_result], ax

    ; Save RFLAGS
    pushfq
    pop r8
    mov [rel flags_cf], r8
    mov [rel flags_sf], r8


; =========================================
; 7. OVERFLOW FLAG
; =========================================

    mov al, 127
    add al, 1

    mov [rel of_result], al

    ; Save RFLAGS
    pushfq
    pop r8
    mov [rel flags_of], r8


; =========================================
; 8. AND OPERATION
; =========================================

    mov al, [rel bit_a]
    and al, [rel bit_b]
    mov [rel and_result], al


; =========================================
; 9. OR OPERATION
; =========================================

    mov al, [rel bit_a]
    or al, [rel bit_b]
    mov [rel or_result], al


; =========================================
; 10. XOR OPERATION
; =========================================

    mov al, [rel bit_a]
    xor al, [rel bit_b]
    mov [rel xor_result], al


; =========================================
; 11. NOT OPERATION
; =========================================

    mov al, [rel bit_a]
    not al
    mov [rel not_result], al


; =========================================
; PROGRAM END
; =========================================

    xor eax, eax
    ret
