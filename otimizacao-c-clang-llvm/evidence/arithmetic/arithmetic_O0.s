	.file	"arithmetic.c"
	.text
	.globl	calculate                       # -- Begin function calculate
	.p2align	4
	.type	calculate,@function
calculate:                              # @calculate
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movl	%edi, -4(%rbp)
	movl	%esi, -8(%rbp)
	movl	-4(%rbp), %eax
	addl	-8(%rbp), %eax
	movl	%eax, -12(%rbp)
	movl	-4(%rbp), %eax
	addl	-8(%rbp), %eax
	movl	%eax, -16(%rbp)
	movl	-12(%rbp), %eax
	subl	-8(%rbp), %eax
	addl	-8(%rbp), %eax
	movl	%eax, -20(%rbp)
	movl	-20(%rbp), %eax
	subl	-16(%rbp), %eax
	movl	%eax, -24(%rbp)
	movl	-16(%rbp), %eax
	addl	-4(%rbp), %eax
	addl	-24(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	calculate, .Lfunc_end0-calculate
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$32, %rsp
	movl	$0, -4(%rbp)
	movl	%edi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	cmpl	$1, -8(%rbp)
	jle	.LBB1_2
# %bb.1:
	movq	-16(%rbp), %rax
	movq	8(%rax), %rdi
	xorl	%eax, %eax
	movl	%eax, %esi
	movl	$10, %edx
	callq	strtoul@PLT
                                        # kill: def $eax killed $eax killed $rax
	movl	%eax, -28(%rbp)                 # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:
	movl	$10, %eax
	movl	%eax, -28(%rbp)                 # 4-byte Spill
	jmp	.LBB1_3
.LBB1_3:
	movl	-28(%rbp), %eax                 # 4-byte Reload
	movl	%eax, -20(%rbp)
	cmpl	$2, -8(%rbp)
	jle	.LBB1_5
# %bb.4:
	movq	-16(%rbp), %rax
	movq	16(%rax), %rdi
	xorl	%eax, %eax
	movl	%eax, %esi
	movl	$10, %edx
	callq	strtoul@PLT
                                        # kill: def $eax killed $eax killed $rax
	movl	%eax, -32(%rbp)                 # 4-byte Spill
	jmp	.LBB1_6
.LBB1_5:
	movl	$4, %eax
	movl	%eax, -32(%rbp)                 # 4-byte Spill
	jmp	.LBB1_6
.LBB1_6:
	movl	-32(%rbp), %eax                 # 4-byte Reload
	movl	%eax, -24(%rbp)
	movl	-20(%rbp), %edi
	movl	-24(%rbp), %esi
	callq	calculate
	movl	%eax, %esi
	leaq	.L.str(%rip), %rdi
	movb	$0, %al
	callq	printf@PLT
	xorl	%eax, %eax
	addq	$32, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"Result: %u\n"
	.size	.L.str, 12

	.ident	"Ubuntu clang version 21.1.8 (6ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym calculate
	.addrsig_sym strtoul
	.addrsig_sym printf
