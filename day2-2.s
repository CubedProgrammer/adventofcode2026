.text
.file "day2-2.s"
.global print_output
.global to_index
.global _start
to_index:
    leaq .seq(%rip), %rax
    leaq 6(%rax), %rbx
    movq %rdi, %rdx
to_index_loop_begin:
    cmpb %dl, (%rax)
    je to_index_loop_end
    incq %rax
    cmpq %rax, %rbx
    jne to_index_loop_begin
to_index_loop_end:
    leaq .seq(%rip), %rbx
    subq %rbx, %rax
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
get_input:
    movq %rsi, %rdx
    movq %rdi, %rsi
    movq $0, %rdi
    movq $0, %rax
    syscall
    ret
_start:
    subq $1216, %rsp
    leaq 16(%rsp), %rax
    movq %rax, 8(%rsp)
    movq %rax, %rdi
    movq $1200, %rsi
    call get_input
    decq %rax
    movq %rax, (%rsp)
    subq $32, %rsp
    movq $6, %rbx
    decq %rax
    mulq %rbx
    movq %rax, 24(%rsp)
    movq 40(%rsp), %rax
    movq 32(%rsp), %rbx
    leaq (%rax, %rbx), %rcx
    movq %rcx, 16(%rsp)
    movq %rax, 8(%rsp)
    movq $6, (%rsp)
loop_begin:
    movq 8(%rsp), %rax
    cmpq %rax, 16(%rsp)
    je loop_end
    movb (%rax), %bl
    movzbq %bl, %rdi
    callq to_index
    cmpq $0, %rax
    jne not_zero
    addq $6, %rax
not_zero:
    cmpq (%rsp), %rax
    jge not_less
    movq %rax, (%rsp)
not_less:
    incq 8(%rsp)
    jmp loop_begin
loop_end:
    movq (%rsp), %rax
    addq %rax, 24(%rsp)
    movq 24(%rsp), %rdi
    call print_output
    movq $60, %rax
    xorl %edi, %edi
    syscall
.type .seq,@object
.section .rodata
.seq:
.asciz "roygbv"
.size .seq,6
