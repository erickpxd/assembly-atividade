	.file	"loop.c"
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	4, 0x0                          # -- Begin function sum_values
.LCPI0_0:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.zero	4
	.zero	4
.LCPI0_1:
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
.LCPI0_2:
	.long	2                               # 0x2
	.long	2                               # 0x2
	.zero	4
	.zero	4
.LCPI0_3:
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
.LCPI0_4:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.text
	.globl	sum_values
	.type	sum_values,@function
sum_values:                             # @sum_values
	.cfi_startproc
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	testl	%edi, %edi
	je	.LBB0_1
# %bb.2:
	leal	1(%rdi), %eax
	andl	$-2, %eax
	decl	%edi
	movd	%edi, %xmm0
	pshufd	$80, %xmm0, %xmm0               # xmm0 = xmm0[0,0,1,1]
	movq	.LCPI0_4(%rip), %xmm4           # xmm4 = [0,1,0,0]
	pxor	%xmm5, %xmm5
	movq	.LCPI0_1(%rip), %xmm6           # xmm6 = [255,0,0,0,255,0,0,0,0,0,0,0,0,0,0,0]
	movdqa	.LCPI0_2(%rip), %xmm7           # xmm7 = [2,2,u,u]
	pxor	%xmm1, %xmm1
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm4, %xmm3
	movdqa	%xmm1, %xmm2
	movdqa	%xmm4, %xmm1
	psrld	$3, %xmm1
	pxor	%xmm4, %xmm1
	pand	%xmm6, %xmm1
	punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
	paddq	%xmm2, %xmm1
	paddd	%xmm7, %xmm4
	addl	$-2, %eax
	jne	.LBB0_3
# %bb.4:
	movdqa	.LCPI0_3(%rip), %xmm4           # xmm4 = [2147483648,2147483648,2147483648,2147483648]
	pxor	%xmm4, %xmm0
	pxor	%xmm4, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pshufd	$80, %xmm3, %xmm0               # xmm0 = xmm3[0,0,1,1]
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	paddq	%xmm0, %xmm1
	movq	%xmm1, %rax
	retq
.LBB0_1:
	xorl	%eax, %eax
	retq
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
.LCPI1_2:
	.long	2                               # 0x2
	.long	2                               # 0x2
	.zero	4
	.zero	4
.LCPI1_3:
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
	.long	2147483648                      # 0x80000000
.LCPI1_4:
	.long	0                               # 0x0
	.long	1                               # 0x1
	.long	0                               # 0x0
	.long	0                               # 0x0
	.text
	.globl	main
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
	je	.LBB1_5
.LBB1_2:
	leal	1(%rax), %ecx
	andl	$-2, %ecx
	decl	%eax
	movd	%eax, %xmm0
	pshufd	$80, %xmm0, %xmm0               # xmm0 = xmm0[0,0,1,1]
	movq	.LCPI1_4(%rip), %xmm4           # xmm4 = [0,1,0,0]
	pxor	%xmm5, %xmm5
	movq	.LCPI1_1(%rip), %xmm6           # xmm6 = [255,0,0,0,255,0,0,0,0,0,0,0,0,0,0,0]
	movdqa	.LCPI1_2(%rip), %xmm7           # xmm7 = [2,2,u,u]
	pxor	%xmm1, %xmm1
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	movdqa	%xmm4, %xmm3
	movdqa	%xmm1, %xmm2
	movdqa	%xmm4, %xmm1
	psrld	$3, %xmm1
	pxor	%xmm4, %xmm1
	pand	%xmm6, %xmm1
	punpckldq	%xmm5, %xmm1            # xmm1 = xmm1[0],xmm5[0],xmm1[1],xmm5[1]
	paddq	%xmm2, %xmm1
	paddd	%xmm7, %xmm4
	addl	$-2, %ecx
	jne	.LBB1_3
# %bb.4:
	movdqa	.LCPI1_3(%rip), %xmm4           # xmm4 = [2147483648,2147483648,2147483648,2147483648]
	pxor	%xmm4, %xmm0
	pxor	%xmm4, %xmm3
	pcmpgtd	%xmm0, %xmm3
	pshufd	$80, %xmm3, %xmm0               # xmm0 = xmm3[0,0,1,1]
	pand	%xmm0, %xmm2
	pandn	%xmm1, %xmm0
	por	%xmm2, %xmm0
	pshufd	$238, %xmm0, %xmm1              # xmm1 = xmm0[2,3,2,3]
	paddq	%xmm0, %xmm1
	movq	%xmm1, %rbx
.LBB1_5:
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
