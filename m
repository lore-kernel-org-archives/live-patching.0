Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851384;
	b=uxFHSmIcFYTJbDl0QHuyzJBFD9YTgCpTxwmH9NigE5gQ4uDxoR0JTjGCEz42mrApz+Vv
	 2O7iugNRC8MDPCvwtBDBhFvle9pjllwsSsgZPtGXOHGCOpzd5ZC0CfyvWhUvmVGgTKFGw
	 qOtKQGZsoTgjVJaGstqT9Q1NvY9s8JpaogunleQqGvL70cEBowTGVfrLP6af/ZhPCtgyh
	 B6pIThRA+kTgBpD63fKtArtLpyCnAWlJax4l1tmRToeoE5j173NtvFdkRsuSL5BJ+arIz
	 Bm9ruDY9s7szD/+XNkpBM3wYF/M2Cusr+e0mQu1axXCxhKX9e4AveGyAebOvHi3gDSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rxKfYt0LCm2DfVreIqMuYTD6r3DvoJXIDaFtJtxUQVY=;
	b=psRQR2noNYQtjT6zbY9NWpVIelhkUjXoQxjgpRu3UaFDu27sC0PojwSkdTgRQvzXTc5/
	 N0az0AfmhNOT8Xvgz7G24R5uSY2xvpPVEzHqSwjjWouaCXvozmNdezt7foEF+o0cS1VTE
	 oyhghFdQjehYQouRQaMevmZl1eUVcS72GvXTjIogCSCrPd+I7UpfoG1MMwMeDCM+fFIA2
	 ubr0w8f64GdbZhvQTMQCs07HmgdVyeE4Q1Nwug1dRwqgL1tV9RIlPBl5ty4/NTnodPoxE
	 BF56y2gSYmOu7iszz3wJnF/uVjhDuiwWjP5CzMC5cX3oE5gBjpJcZkgS9VB2n3E7wQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2IrN68R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 091AA606A31A;
	Wed,  9 Dec 2026 21:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2IrN68R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45AE11F00A06;
	Wed,  9 Dec 2026 21:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851383;
	bh=rxKfYt0LCm2DfVreIqMuYTD6r3DvoJXIDaFtJtxUQVY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H2IrN68R58QdURhr+fUgZ9E/wZr2LbYk5NqW58HeB0f4+qUWt9Gl26Xv+XM9cvLSP
	 0/z1bxLfQNpeVMP6CwNXrCFQjwAShZMtMvfqlEL8quuGAgDCtsDi9OT5bCyU1YE6B4
	 OoeTxwtkoksMSzAuNIYqQtu2KEvuJXbT8s0yWReVYpyiJ3Oy7SzlrAAQqwE2VwXnFF
	 O/8sf1UL0iIJF0HG/xS8aEmfH2MYJVaJXRFIlB+Uu1iqqf2hrXZzAxpXBSPfl0rTeV
	 0a75n9fyj63r7eNhBgkY6PcYNLHGhFoQtzrED3BAgctdBOKt6DjwokVDsWYUXZpg5H
	 Wd2G7lIfdJU/Q==
Message-ID: <sashiko-outbox-259743@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 29/31] powerpc: Make helpers called from noinstr code
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Christophe Leroy" <chleroy@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>
In-Reply-To: <20261208212023.2149318-30-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-30-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 21:23:02 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] powerpc: msr_check_and_clear() left plain inline on notrace
  exit path
- [Medium] powerpc: cputime.h user entry/exit helpers left
  non-__always_inline
- [Medium] powerpc: exit_must_hard_disable() left plain inline on
  notrace exit path
- [Medium] powerpc: mfsr() and mtsr() left plain inline on 32-bit KUAP
  irq paths
- [Medium] powerpc: instruction_pointer_set() left plain inline, traced
  under KUAP
--

commit 7d0aa62a0583386dbf6866c8c1510241e72f1680
Author: Song Liu <song@kernel.org>

powerpc: Make helpers called from noinstr code __always_inline

This commit converts powerpc inline helpers called from noinstr and
notrace paths to __always_inline so that out-of-line copies are not
emitted when inline no longer implies notrace.

> diff --git a/arch/powerpc/include/asm/entry-common.h b/arch/powerpc/inclu=
de/asm/entry-common.h
> index 037a9b86eb1a7..7338dcc73af70 100644
> --- a/arch/powerpc/include/asm/entry-common.h
> +++ b/arch/powerpc/include/asm/entry-common.h
> @@ -480,8 +480,8 @@ static __always_inline void arch_enter_from_user_mode=
(struct pt_regs *regs)
> =20
>  #define arch_enter_from_user_mode arch_enter_from_user_mode
> =20
> -static inline void arch_exit_to_user_mode_prepare(struct pt_regs *regs,
> -						  unsigned long ti_work)
> +static __always_inline void arch_exit_to_user_mode_prepare(struct pt_reg=
s *regs,
> +							   unsigned long ti_work)
>  {
>  	unsigned long mathflags;

[Severity: Medium]
Should account_cpu_user_entry(), account_cpu_user_exit(), and
account_stolen_time() in arch/powerpc/include/asm/cputime.h also be
__always_inline?

arch_enter_from_user_mode() and arch_exit_to_user_mode() call them while
RCU is not watching.  When CONFIG_VIRT_CPU_ACCOUNTING_NATIVE is disabled
(forced by CONFIG_NO_HZ_FULL), account_cpu_user_entry() and
account_cpu_user_exit() are plain static inline without notrace.

Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from plain inline, clang can emit traceable out-of-line
copies on user entry/exit paths, risking ftrace and RCU warnings.

With CONFIG_VIRT_CPU_ACCOUNTING_NATIVE enabled, all three are static
notrace inline rather than __always_inline, so out-of-line copies can
still land outside .noinstr.text.

[ ... ]

> diff --git a/arch/powerpc/include/asm/hw_irq.h b/arch/powerpc/include/asm=
/hw_irq.h
> index 6a03abfff7564..05ce267bb03d5 100644
> --- a/arch/powerpc/include/asm/hw_irq.h
> +++ b/arch/powerpc/include/asm/hw_irq.h
> @@ -328,7 +328,7 @@ static inline bool lazy_irq_pending(void)
>   * Should be called with IRQs hard disabled.
>   * For use in RI disabled code or other constrained situations.
>   */
> -static inline bool lazy_irq_pending_nocheck(void)
> +static __always_inline bool lazy_irq_pending_nocheck(void)
>  {
>  	return __lazy_irq_pending(local_paca->irq_happened);
>  }

[Severity: Medium]
Does exit_must_hard_disable() in arch/powerpc/kernel/interrupt.c also
need __always_inline?

prep_irq_for_enabled_exit() calls exit_must_hard_disable() alongside
__hard_EE_RI_disable() and lazy_irq_pending_nocheck(), right after
user_enter_irqoff() while RCU is not watching on syscall and interrupt
exit.

Both definitions of exit_must_hard_disable() are plain static inline
without notrace, so after commit "compiler_types: Move notrace from
inline to __always_inline", clang can emit a traceable out-of-line copy
on those exit paths.

[ ... ]

> diff --git a/arch/powerpc/include/asm/ptrace.h b/arch/powerpc/include/asm=
/ptrace.h
> index 43c633a8f2894..4e2c0a73f6a6b 100644
> --- a/arch/powerpc/include/asm/ptrace.h
> +++ b/arch/powerpc/include/asm/ptrace.h
> @@ -188,13 +188,13 @@ static __always_inline void regs_set_return_ip(stru=
ct pt_regs *regs, unsigned lo
>  	set_return_regs_changed();
>  }
> =20
> -static inline void regs_set_return_msr(struct pt_regs *regs, unsigned lo=
ng msr)
> +static __always_inline void regs_set_return_msr(struct pt_regs *regs, un=
signed long msr)
>  {
>  	regs->msr =3D msr;
>  	set_return_regs_changed();
>  }
> =20
> -static inline void regs_add_return_ip(struct pt_regs *regs, long offset)
> +static __always_inline void regs_add_return_ip(struct pt_regs *regs, lon=
g offset)
>  {
>  	regs_set_return_ip(regs, regs->nip + offset);
>  }

[Severity: Medium]
Can instruction_pointer_set(), right below regs_add_return_ip(), end up
traced while KUAP is unlocked?

noinstr irqentry_exit() reaches rseq_update_user_cs() via
exit_to_user_mode_loop(), which calls instruction_pointer_set() inside
scoped_user_rw_access() with KUAP unlocked.  Because
instruction_pointer_set() remains plain static inline, clang can emit an
out-of-line copy in kernel/entry/common.o.

After commit "compiler_types: Move notrace from inline to
__always_inline", that copy becomes ftrace-instrumented.  Running ftrace
callbacks with KUAP unlocked triggers kuap_assert_locked() warnings in
replay_soft_interrupts_irqrestore() or clobbers the outer KUAP state.

[ ... ]

> diff --git a/arch/powerpc/include/asm/reg.h b/arch/powerpc/include/asm/re=
g.h
> index 48a6358ff0104..ad1cb7de3958b 100644
> --- a/arch/powerpc/include/asm/reg.h
> +++ b/arch/powerpc/include/asm/reg.h
> @@ -1402,7 +1402,7 @@ typedef u32 ppc_inst_t;
>  #define __MTMSR		"mtmsr"
>  #endif
> =20
> -static inline void mtmsr_isync(unsigned long val)
> +static __always_inline void mtmsr_isync(unsigned long val)
>  {
>  	asm volatile(__MTMSR " %0; " ASM_FTR_IFCLR("isync", "nop", %1) : :
>  			"r" (val), "i" (CPU_FTR_ARCH_206) : "memory");

[Severity: Medium]
As reported by bot+bpf-ci@kernel.org on v3 [1], should
msr_check_and_clear() below mtmsr_isync() also be __always_inline?

notrace restore_math() calls msr_check_and_clear() ->
__msr_check_and_clear() (which is explicitly notrace) on exception exit
with hard interrupts disabled and soft-IRQ state unreconciled.

Leaving msr_check_and_clear() as plain static inline lets clang emit a
traceable out-of-line copy after commit "compiler_types: Move notrace
from inline to __always_inline", triggering ftrace/soft-mask warnings.

[Severity: Medium]
What about mfsr() and mtsr() further down in arch/powerpc/include/asm/reg.h?

On 32-bit Book3S with CONFIG_PPC_KUAP, kuap_lock_one() and
kuap_unlock_one() call mfsr() and mtsr() from
arch_interrupt_enter_prepare() and notrace interrupt_exit_kernel_prepare()
(after EE and RI are disabled).

Both remain plain static inline, so clang can emit traceable out-of-line
copies after commit "compiler_types: Move notrace from inline to
__always_inline" and also defeat __builtin_constant_p(idx) folding.

[1] https://lore.kernel.org/r/26e0cda240be5b175f113ccbe299c7e04bdeb8037d73c=
9918d60cacad9ac30ea@mail.kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D29
