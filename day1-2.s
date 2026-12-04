.text
.file "day1-1.s"
.global swapptrq
.global get_input
.global print_output
.global partition
.global sortq
.global _start
swapptrq:
    movq (%rdi), %rax
    movq (%rsi), %rbx
    movq %rbx, (%rdi)
    movq %rax, (%rsi)
    ret
get_input:
    movq %rsp, %rbp
    subq $536, %rsp
    leaq 24(%rsp), %rax
    movq %rax, 16(%rsp)
    movq %rdi, 8(%rsp)
    movq %rdi, (%rsp)
    xorq %rax, %rax
    movq %rax, (%rdi)
get_input_loop_1_begin:
    movl $0, %edi
    movq 16(%rsp), %rsi
    movq $512, %rdx
    movq $0, %rax
    syscall
    cmpq $0, %rax
    je get_input_loop_1_end
    subq $16, %rsp
    movq %rax, 8(%rsp)
    movq $0, (%rsp)
get_input_loop_2:
    movq (%rsp), %rax
    movq 32(%rsp), %rbx
    xorq %rcx, %rcx
    movb (%rbx, %rax), %cl
    cmpb $10, %cl
    je get_input_is_lf_begin
    subb $48, %cl
    movq 16(%rsp), %rbx
    movq $10, %rdx
    imulq (%rbx), %rdx
    addq %rcx, %rdx
    movq %rdx, (%rbx)
    jmp get_input_is_lf_end
get_input_is_lf_begin:
    movq $8, %rbx
    addq %rbx, 16(%rsp)
    movq 16(%rsp), %rbx
    movq $0, (%rbx)
get_input_is_lf_end:
    incq %rax
    movq %rax, (%rsp)
    movq 8(%rsp), %rbx
    cmpq %rbx, %rax
    jl get_input_loop_2
    addq $16, %rsp
    jmp get_input_loop_1_begin
get_input_loop_1_end:
    movq (%rsp), %rax
    subq 8(%rsp), %rax
    shrq $3, %rax
    movq %rbp, %rsp
    ret
print_output:
    movq %rsp, %rbp
    leaq -24(%rsp), %rax
    addq $-40, %rsp
    movq %rax, (%rsp)
    xorq %rax, %rax
    movq %rax, 8(%rsp)
print_output_loop_1:
    movq %rdi, %rax
    xorq %rdx, %rdx
    movq $10, %rbx
    divq %rbx
    addq $48, %rdx
    movq %rax, %rdi
    movq 8(%rsp), %rax
    movq (%rsp), %rbx
    movb %dl, (%rbx, %rax)
    incq %rax
    movq %rax, 8(%rsp)
    cmpq $0, %rdi
    jne print_output_loop_1
    movq 8(%rsp), %rcx
    shrq $1, %rcx
    movq (%rsp), %rbx
    movq 8(%rsp), %rax
    subq %rcx, %rax
    decq %rax
    cmpq $0, %rcx
    je print_output_loop_2_end
print_output_loop_2_begin:
    decq %rcx
    incq %rax
    movb (%rbx, %rcx), %dl
    xchgb %dl, (%rbx, %rax)
    movb %dl, (%rbx, %rcx)
    cmpq $0, %rcx
    jne print_output_loop_2_begin
print_output_loop_2_end:
    movq $1, %rax
    movl $1, %edi
    movq (%rsp), %rsi
    movq 8(%rsp), %rdx
    movb $10, (%rsi, %rdx)
    incq %rdx
    syscall
    movq %rbp, %rsp
    ret
partition:
    # pointer and length
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    # pointer to last element, and copy of pointer
    leaq -8(%rdi, %rsi, 8), %rbx
    movq %rbx, -24(%rsp)
    movq %rdi, -32(%rsp)
    shrq $1, %rsi
    leaq (%rdi, %rsi, 8), %rax
    movq (%rax), %rcx
    xchgq %rcx, (%rbx)
    movq %rcx, (%rax)
partition_loop_1_begin:
    movq -32(%rsp), %rax
    movq -24(%rsp), %rbx
    cmpq %rbx, %rax
    je partition_loop_1_end
    movq (%rax), %rax
    cmpq (%rbx), %rax
    jge partition_loop_1_end
    movq $8, %rax
    addq %rax, -32(%rsp)
    jmp partition_loop_1_begin
partition_loop_1_end:
    movq -32(%rsp), %rax
    movq %rax, -40(%rsp)
partition_loop_2_begin:
    movq -40(%rsp), %rax
    movq -24(%rsp), %rbx
    cmpq %rbx, %rax
    je partition_loop_2_end
    movq (%rax), %rax
    cmpq (%rbx), %rax
    jge partition_no_swap
    movq -32(%rsp), %rdi
    movq -40(%rsp), %rsi
    subq $40, %rsp
    call swapptrq
    addq $40, %rsp
    movq -32(%rsp), %rax
    addq $8, %rax
    movq %rax, -32(%rsp)
partition_no_swap:
    movq -40(%rsp), %rax
    addq $8, %rax
    movq %rax, -40(%rsp)
    jmp partition_loop_2_begin
partition_loop_2_end:
    movq -32(%rsp), %rdi
    movq -24(%rsp), %rsi
    subq $40, %rsp
    call swapptrq
    addq $40, %rsp
    movq -32(%rsp), %rax
    subq -8(%rsp), %rax
    shrq $3, %rax
    ret
sortq:
    cmpq $1, %rsi
    jle sortq_return
    movq %rdi, -8(%rsp)
    movq %rsi, -16(%rsp)
    subq $16, %rsp
    call partition
    movq %rax, -8(%rsp)
    subq $8, %rsp
    movq 16(%rsp), %rdi
    movq %rax, %rsi
    call sortq
    movq (%rsp), %rdi
    movq 8(%rsp), %rsi
    subq %rdi, %rsi
    decq %rsi
    movq 16(%rsp), %rax
    leaq 8(%rax, %rdi, 8), %rdi
    addq $24, %rsp
    jmp sortq
sortq_return:
    ret
_start:
    subq $16008, %rsp
    leaq 8(%rsp), %rax
    movq %rax, (%rsp)
    movq (%rsp), %rdi
    call get_input
    movq %rax, -8(%rsp)
    subq $8, %rsp
    movq 8(%rsp), %rdi
    movq (%rsp), %rsi
    call sortq
    subq $32, %rsp
    movq 40(%rsp), %rax
    # two pointers for the algorithm, and a counter
    movq %rax, 24(%rsp)
    movq %rax, 16(%rsp)
    movq $0, 8(%rsp)
loop1_begin:
    movq 40(%rsp), %rax
    movq 32(%rsp), %rbx
    leaq (%rax, %rbx, 8), %rax
    cmpq 16(%rsp), %rax
    je loop1_end
    movq 24(%rsp), %rax
    movq 16(%rsp), %rbx
    movq (%rax), %rax
    cmpq %rax, (%rbx)
    je copy_value_end
    movq 8(%rsp), %rax
    shlq $32, %rax
    movq 24(%rsp), %rbx
    orq %rax, (%rbx)
    movq $0, 8(%rsp)
    movq $8, %rax
    addq %rax, 24(%rsp)
    movq 24(%rsp), %rax
    movq 16(%rsp), %rbx
    movq (%rbx), %rbx
    movq %rbx, (%rax)
copy_value_end:
    incq 8(%rsp)
    movq $8, %rax
    addq %rax, 16(%rsp)
    jmp loop1_begin
loop1_end:
    movq 8(%rsp), %rax
    shlq $32, %rax
    movq 24(%rsp), %rbx
    orq %rax, (%rbx)
    movq 24(%rsp), %rax
    subq 40(%rsp), %rax
    shrq $3, %rax
    incq %rax
    movq %rax, (%rsp)
    movq %rax, %rsi
    movq 40(%rsp), %rdi
    call sortq
    movq $1, (%rsp)
    movq $0x00000000ffffffff, %rcx
    movq 40(%rsp), %rbx
    movq (%rbx), %rax
    andq %rcx, %rax
    mulq (%rsp)
    movq %rax, (%rsp)
    addq $8, %rbx
    movq (%rbx), %rax
    andq %rcx, %rax
    mulq (%rsp)
    movq %rax, (%rsp)
    addq $8, %rbx
    movq (%rbx), %rax
    andq %rcx, %rax
    mulq (%rsp)
    movq %rax, %rdi
    call print_output
    movq $60, %rax
    xorl %edi, %edi
    syscall
