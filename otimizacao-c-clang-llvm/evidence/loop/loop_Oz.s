	.file	"loop.c"
	.text
	.globl	sum_values                      # -- Begin function sum_values
	.type	sum_values,@function
sum_values:                             # @sum_values
	.cfi_startproc
# %bb.0:
	xorl	%ecx, %ecx
	xorl	%eax, %eax
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	cmpl	%ecx, %edi
	je	.LBB0_2
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	movl	%ecx, %edx
	shrl	$3, %edx
	xorl	%ecx, %edx
	movzbl	%dl, %edx
	addq	%rdx, %rax
	incl	%ecx
	jmp	.LBB0_1
.LBB0_2:
	retq
.Lfunc_end0:
	.size	sum_values, .Lfunc_end0-sum_values
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	%edi, %eax
	movl	$1000000, %edi                  # imm = 0xF4240
	cmpl	$2, %eax
	jl	.LBB1_2
# %bb.1:
	movq	8(%rsi), %rdi
	pushq	$10
	.cfi_adjust_cfa_offset 8
	popq	%rdx
	.cfi_adjust_cfa_offset -8
	xorl	%esi, %esi
	callq	strtoul@PLT
	movq	%rax, %rdi
.LBB1_2:
                                        # kill: def $edi killed $edi killed $rdi
	callq	sum_values
	leaq	.L.str(%rip), %rdi
	movq	%rax, %rsi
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
