	.file	"loop.c"
	.text
	.globl	sum_values                      # -- Begin function sum_values
	.p2align	4
	.type	sum_values,@function
sum_values:                             # @sum_values
	.cfi_startproc
# %bb.0:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
	testl	%edi, %edi
	je	.LBB0_2
	.p2align	4
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %edx
	shrl	$3, %edx
	xorl	%ecx, %edx
	movzbl	%dl, %edx
	addq	%rdx, %rax
	incl	%ecx
	cmpl	%ecx, %edi
	jne	.LBB0_1
.LBB0_2:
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
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$1000000, %eax                  # imm = 0xF4240
	cmpl	$2, %edi
	jl	.LBB1_2
# %bb.1:
	movq	8(%rsi), %rdi
	xorl	%esi, %esi
	movl	$10, %edx
	callq	strtoul@PLT
.LBB1_2:
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	testl	%eax, %eax
	je	.LBB1_4
	.p2align	4
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	movl	%ecx, %edx
	shrl	$3, %edx
	xorl	%ecx, %edx
	movzbl	%dl, %edx
	addq	%rdx, %rsi
	incl	%ecx
	cmpl	%ecx, %eax
	jne	.LBB1_3
.LBB1_4:
	leaq	.L.str(%rip), %rdi
	xorl	%eax, %eax
	callq	printf@PLT
	xorl	%eax, %eax
	popq	%rcx
	.cfi_def_cfa_offset 8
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
