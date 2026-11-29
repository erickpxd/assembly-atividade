	.file	"loop.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function sum_values
.LCPI0_0:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.zero	4
	.zero	4
.LCPI0_1:
	.long	2                               # 0x2
	.long	2                               # 0x2
	.zero	4
	.zero	4
.LCPI0_2:
	.byte	255                             # 0xff
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	255                             # 0xff
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
.LCPI0_3:
	.long	4                               # 0x4
	.long	4                               # 0x4
	.zero	4
	.zero	4
.LCPI0_4:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.text
	.globl	sum_values
	.p2align	4
	.type	sum_values,@function
sum_values:                             # @sum_values
	.cfi_startproc
# %bb.0:
	xorl	%ecx, %ecx
	testl	%edi, %edi
	je	.LBB0_1
# %bb.3:
	cmpl	$4, %edi
	jae	.LBB0_5
# %bb.4:
	xorl	%eax, %eax
	jmp	.LBB0_9
.LBB0_1:
	xorl	%eax, %eax
	jmp	.LBB0_2
.LBB0_5:
	movl	%edi, %ecx
	andl	$-4, %ecx
	movq	.LCPI0_4(%rip), %xmm0           # xmm0 = [0,1,0,0]
	pxor	%xmm1, %xmm1
	movdqa	.LCPI0_1(%rip), %xmm3           # xmm3 = [2,2,u,u]
	movq	.LCPI0_2(%rip), %xmm4           # xmm4 = [255,0,0,0,255,0,0,0,0,0,0,0,0,0,0,0]
	movdqa	.LCPI0_3(%rip), %xmm6           # xmm6 = [4,4,u,u]
	movl	%ecx, %eax
	pxor	%xmm5, %xmm5
	pxor	%xmm2, %xmm2
	.p2align	4
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm0, %xmm7
	paddd	%xmm3, %xmm7
	movdqa	%xmm0, %xmm8
	psrld	$3, %xmm8
	movdqa	%xmm7, %xmm9
	psrld	$3, %xmm9
	pxor	%xmm0, %xmm8
	pxor	%xmm7, %xmm9
	pand	%xmm4, %xmm8
	pand	%xmm4, %xmm9
	punpckldq	%xmm1, %xmm8            # xmm8 = xmm8[0],xmm1[0],xmm8[1],xmm1[1]
	paddq	%xmm8, %xmm5
	punpckldq	%xmm1, %xmm9            # xmm9 = xmm9[0],xmm1[0],xmm9[1],xmm1[1]
	paddq	%xmm9, %xmm2
	paddd	%xmm6, %xmm0
	addl	$-4, %eax
	jne	.LBB0_6
# %bb.7:
	paddq	%xmm5, %xmm2
	pshufd	$238, %xmm2, %xmm0              # xmm0 = xmm2[2,3,2,3]
	paddq	%xmm2, %xmm0
	movq	%xmm0, %rax
	jmp	.LBB0_8
.LBB0_2:
	retq
.LBB0_8:
	cmpl	%ecx, %edi
	je	.LBB0_2
.LBB0_9:
	movl	%ecx, %edx
	shrl	$3, %edx
	xorl	%ecx, %edx
	movzbl	%dl, %edx
	addq	%rdx, %rax
	incl	%ecx
	jmp	.LBB0_8
.Lfunc_end0:
	.size	sum_values, .Lfunc_end0-sum_values
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function main
.LCPI1_0:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.zero	4
	.zero	4
.LCPI1_1:
	.long	2                               # 0x2
	.long	2                               # 0x2
	.zero	4
	.zero	4
.LCPI1_2:
	.byte	255                             # 0xff
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	255                             # 0xff
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
	.byte	0                               # 0x0
.LCPI1_3:
	.long	4                               # 0x4
	.long	4                               # 0x4
	.zero	4
	.zero	4
.LCPI1_4:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.text
	.globl	main
	.p2align	4
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	movl	$1000000, %eax                  # imm = 0xF4240
	cmpl	$2, %edi
	jl	.LBB1_2
# %bb.1:
	movq	8(%rsi), %rdi
	xorl	%ebx, %ebx
	xorl	%esi, %esi
	movl	$10, %edx
	callq	strtoul@PLT
	testl	%eax, %eax
	je	.LBB1_9
.LBB1_2:
	cmpl	$4, %eax
	jae	.LBB1_5
# %bb.3:
	xorl	%ebx, %ebx
	xorl	%ecx, %ecx
	jmp	.LBB1_4
.LBB1_5:
	movl	%eax, %ecx
	andl	$-4, %ecx
	movq	.LCPI1_4(%rip), %xmm0           # xmm0 = [0,1,0,0]
	pxor	%xmm1, %xmm1
	movdqa	.LCPI1_1(%rip), %xmm3           # xmm3 = [2,2,u,u]
	movq	.LCPI1_2(%rip), %xmm4           # xmm4 = [255,0,0,0,255,0,0,0,0,0,0,0,0,0,0,0]
	movdqa	.LCPI1_3(%rip), %xmm6           # xmm6 = [4,4,u,u]
	movl	%ecx, %edx
	pxor	%xmm5, %xmm5
	pxor	%xmm2, %xmm2
	.p2align	4
.LBB1_6:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm0, %xmm7
	paddd	%xmm3, %xmm7
	movdqa	%xmm0, %xmm8
	psrld	$3, %xmm8
	movdqa	%xmm7, %xmm9
	psrld	$3, %xmm9
	pxor	%xmm0, %xmm8
	pxor	%xmm7, %xmm9
	pand	%xmm4, %xmm8
	pand	%xmm4, %xmm9
	punpckldq	%xmm1, %xmm8            # xmm8 = xmm8[0],xmm1[0],xmm8[1],xmm1[1]
	paddq	%xmm8, %xmm5
	punpckldq	%xmm1, %xmm9            # xmm9 = xmm9[0],xmm1[0],xmm9[1],xmm1[1]
	paddq	%xmm9, %xmm2
	paddd	%xmm6, %xmm0
	addl	$-4, %edx
	jne	.LBB1_6
# %bb.7:
	paddq	%xmm5, %xmm2
	pshufd	$238, %xmm2, %xmm0              # xmm0 = xmm2[2,3,2,3]
	paddq	%xmm2, %xmm0
	movq	%xmm0, %rbx
	jmp	.LBB1_8
.LBB1_4:
	movl	%ecx, %edx
	shrl	$3, %edx
	xorl	%ecx, %edx
	movzbl	%dl, %edx
	addq	%rdx, %rbx
	incl	%ecx
.LBB1_8:
	cmpl	%ecx, %eax
	jne	.LBB1_4
.LBB1_9:
	leaq	.L.str(%rip), %rdi
	movq	%rbx, %rsi
	xorl	%eax, %eax
	callq	printf@PLT
	xorl	%eax, %eax
	popq	%rbx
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
