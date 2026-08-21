	.text
	.globl mpn_cmp_loop_owned
	.type mpn_cmp_loop_owned, @function
mpn_cmp_loop_owned:
	leaq -64(%rsp), %rsp
	movq $0, %rax
	cmpq $0, %rdx
	je .L1
	movq %rdx, %rcx
	movq %rdx, %r8
	shlq $3, %r8
	addq %r8, %rdi
	addq %r8, %rsi
.L0:
	cmpq $0, %rcx
	je .L1
	subq $8, %rdi
	subq $8, %rsi
	movq (%rdi), %r9
	movq (%rsi), %r10
	subq %r10, %r9
	jne .L2
	subq $1, %rcx
	jmp .L0
.L2:
	movq $1, %rax
	jae .L1
	movq $0, %rax
	subq $1, %rax
.L1:
	leaq 64(%rsp), %rsp
	ret
	.section .note.GNU-stack,"",@progbits
