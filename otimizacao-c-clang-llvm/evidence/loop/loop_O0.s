	.file	"loop.c"
	.text
	.globl	sum_values                      # -- Begin function sum_values
	.p2align	4
	.type	sum_values,@function
sum_values:                             # @sum_values
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movl	%edi, -4(%rbp)
	movq	$0, -16(%rbp)
	movl	$0, -20(%rbp)
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	-20(%rbp), %eax
	cmpl	-4(%rbp), %eax
	jae	.LBB0_4
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	movl	-20(%rbp), %eax
	movl	-20(%rbp), %ecx
	shrl	$3, %ecx
	xorl	%ecx, %eax
	andl	$255, %eax
	movl	%eax, -24(%rbp)
	movl	-20(%rbp), %eax
	movl	-20(%rbp), %ecx
	shrl	$3, %ecx
	xorl	%ecx, %eax
	andl	$255, %eax
	movl	%eax, -28(%rbp)
	movl	-24(%rbp), %eax
	addl	$10, %eax
	subl	$10, %eax
	movl	%eax, -32(%rbp)
	movl	-32(%rbp), %eax
	movl	-28(%rbp), %ecx
	subl	-24(%rbp), %ecx
	addl	%ecx, %eax
	movl	%eax, %eax
                                        # kill: def $rax killed $eax
	addq	-16(%rbp), %rax
	movq	%rax, -16(%rbp)
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	-20(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -20(%rbp)
	jmp	.LBB0_1
.LBB0_4:
	movq	-16(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	sum_values, .Lfunc_end0-sum_values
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
	movl	%eax, -24(%rbp)                 # 4-byte Spill
	jmp	.LBB1_3
.LBB1_2:
	movl	$1000000, %eax                  # imm = 0xF4240
	movl	%eax, -24(%rbp)                 # 4-byte Spill
	jmp	.LBB1_3
.LBB1_3:
	movl	-24(%rbp), %eax                 # 4-byte Reload
	movl	%eax, -20(%rbp)
	movl	-20(%rbp), %edi
	callq	sum_values
	movq	%rax, %rsi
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
	.asciz	"Sum: %lu\n"
	.size	.L.str, 10

	.ident	"Ubuntu clang version 21.1.8 (6ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym sum_values
	.addrsig_sym strtoul
	.addrsig_sym printf
