	.text
	.globl mpn_mul_basecase_rt
	.type mpn_mul_basecase_rt, @function
mpn_mul_basecase_rt:
	leaq -112(%rsp), %rsp
	movq %rdi, 104(%rsp)
	movq %rsi, 96(%rsp)
	movq %rbx, 88(%rsp)
	movq %rbp, 80(%rsp)
	movq %r12, 72(%rsp)
	movq %r13, 64(%rsp)
	movq %r14, 56(%rsp)
	movq %r15, 48(%rsp)
	movq %rsi, %r14
	movq %rdx, -8(%rsp)
	movq %rcx, -16(%rsp)
	movq %r8, -24(%rsp)
	movq 104(%rsp), %rbx
	movq 96(%rsp), %r15
	movq %r15, 24(%rsp)
	movq -8(%rsp), %r15
	movq %r15, 32(%rsp)
	movq -16(%rsp), %rsi
	movq -24(%rsp), %r15
	movq %r15, 8(%rsp)
	movq %rbx, %rbx
	movq $0, %rax
	movq 8(%rsp), %rbp
	cmpq $0, %rbp
	je .Lmpn_mul_basecase_rt_1073741829
.Lmpn_mul_basecase_rt_5:
	movq $1, %r8
	movq %rsi, %r9
	addq %r8, %r9
	movq %r9, %r8
	movq $0, %r9
	movq %r8, %r10
	cmpq $0, %r10
	je .Lmpn_mul_basecase_rt_1073741830
.Lmpn_mul_basecase_rt_6:
	movq $18446744073709551615, %r8
	movq %r9, %r11
	xorq %r8, %r11
	movq %r11, %r8
	andq %rsi, %r8
	movq %r8, %r11
	movq %r9, %r8
	xorq %rsi, %r8
	movq $18446744073709551615, %r12
	movq %r8, %r13
	xorq %r12, %r13
	movq %r9, %r8
	subq %rsi, %r8
	movq %r13, %r12
	andq %r8, %r12
	movq %r12, %r8
	movq %r11, %r12
	xorq %r8, %r12
	movq %r11, %r13
	andq %r8, %r13
	movq %r12, %r8
	xorq %r13, %r8
	movq $63, %r11
	movq %r8, %r11
	shrq $63, %r11
	movq %r11, %r8
	movq $0, %r11
	movq %r11, %r12
	subq %r8, %r12
	movq %r12, %r8
	movq %r9, %r11
	andq %r8, %r11
	movq %r11, %r12
	movq 96(%rsp), %r14
	movq (%r14, %r12, 8), %r11
	movq %r11, %r12
	andq %r8, %r12
	movq %r12, %r8
	movq -8(%rsp), %r14
	movq (%r14, %rax, 8), %r11
	movq %r8, %r12
	imulq %r11, %r12
	movq %r12, %r13
	movq %rdx, %r15
	movq %r8, %rdx
	movq %rcx, -128(%rsp)
	mulx %r11, %rcx, %r12
	movq -128(%rsp), %rcx
	movq %r15, %rdx
	movq %r12, %r15
	movq %r15, 40(%rsp)
	movq %rsi, %r11
	movq 8(%rsp), %r15
	addq %r15, %r11
	movq %r11, %r15
	movq %r15, 16(%rsp)
	movq 104(%rsp), %r14
	movq 16(%rsp), %r15
	movq (%r14, %r15, 8), %r11
	movq %r13, %r8
	addq %r11, %r8
	movq %r8, %r11
	movq $18446744073709551615, %r8
	movq %r11, %rdx
	xorq %r8, %rdx
	movq %rdx, %r8
	andq %r13, %r8
	movq %r8, %rdx
	movq %r11, %r8
	xorq %r13, %r8
	movq $18446744073709551615, %rcx
	movq %r8, %r12
	xorq %rcx, %r12
	movq %r11, %rcx
	subq %r13, %rcx
	movq %r12, %r8
	andq %rcx, %r8
	movq %r8, %rcx
	movq %rdx, %r8
	xorq %rcx, %r8
	movq %rdx, %r12
	andq %rcx, %r12
	movq %r8, %rcx
	xorq %r12, %rcx
	movq $63, %rdx
	movq %rcx, %rdx
	shrq $63, %rdx
	movq %rdx, %r15
	movq %r15, 0(%rsp)
	movq %rax, %rdx
	addq %r9, %rdx
	movq %rdx, %r8
	movq 104(%rsp), %r14
	movq (%r14, %r8, 8), %rdx
	movq %r11, %r12
	addq %rdx, %r12
	movq %r12, %rdx
	movq $18446744073709551615, %r12
	movq %rdx, %r13
	xorq %r12, %r13
	movq %r13, %r12
	andq %r11, %r12
	movq %r12, %r13
	movq %rdx, %r12
	xorq %r11, %r12
	movq $18446744073709551615, %rdi
	movq %r12, %rcx
	xorq %rdi, %rcx
	movq %rdx, %rdi
	subq %r11, %rdi
	movq %rcx, %r11
	andq %rdi, %r11
	movq %r11, %rcx
	movq %r13, %rdi
	xorq %rcx, %rdi
	movq %r13, %r11
	andq %rcx, %r11
	movq %rdi, %rcx
	xorq %r11, %rcx
	movq $63, %rdi
	movq %rcx, %rdi
	shrq $63, %rdi
	movq %rdi, %rcx
	movq 40(%rsp), %rdi
	movq 0(%rsp), %r15
	addq %r15, %rdi
	movq %rdi, %r11
	addq %rcx, %r11
	movq %r11, %rcx
	movq 104(%rsp), %r14
	movq %rdx, (%r14, %r8, 8)
	movq 104(%rsp), %r14
	movq 16(%rsp), %r15
	movq %rcx, (%r14, %r15, 8)
	movq %rbx, %rbx
	addq $1, %r9
	subq $1, %r10
	cmpq $0, %r10
	jne .Lmpn_mul_basecase_rt_6
.Lmpn_mul_basecase_rt_1073741830:
	addq $1, %rax
	subq $1, %rbp
	cmpq 24(%rsp), %rbp
	cmpq 32(%rsp), %rbp
	cmpq %rsi, %rbp
	cmpq 8(%rsp), %rbp
	cmpq $0, %rbp
	jne .Lmpn_mul_basecase_rt_5
.Lmpn_mul_basecase_rt_1073741829:
	movq 88(%rsp), %rbx
	movq 80(%rsp), %rbp
	movq 72(%rsp), %r12
	movq 64(%rsp), %r13
	movq 56(%rsp), %r14
	movq 48(%rsp), %r15
	leaq 112(%rsp), %rsp
	ret
	.section .note.GNU-stack,"",@progbits
