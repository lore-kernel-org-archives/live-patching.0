Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100623;
	b=24MvjqHKCkR115zZEoCII0isxGAbbhrPNZulS+GJLK27hoo3FOhaXNVKHJ+muZTjeV8g
	 vKeCvtK9KNftvIhKmw6NtBTj/BMZji+Gt4mY8F+tVo2/nZTUeQYHGqjO3PFGSfyrunWG5
	 yZH3spug8qso+1IFJ9eqIPTk4PcohO0oq8Sp5TnzVuU44HzHQS6BhjApAWuIfCjAK8MKi
	 OfY8GX4EypywPXgRPgoWVhVrfLu/IbQV1gRTUHac5dQ15KK7ohIBy3jerZehkOoZtO4OU
	 yer9tAsoOUBLWqSJbV1dRtqdLon2D6/PjAPgtHcYyGmbl/n1Dj5PGMd9l6YsFfNtgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=yEyFbw04UBO/nVZvoo5eaMxPFjWxn8Eq9ZgcKeRIIqQ=;
	b=reuj9k/+YFS22WBD6HsM7wHcxpJSm+fWesnLVe8+AU+SzfWjhZWp+Iystjd+LihJ8tSl
	 kOTqCJd94bcB952Wm8DWSbaqAuv0PvU/S0NMwGCzOROQDxxMrJWn2BoeegScZjG6SjAOr
	 l24wNZvWEjqsgihFJjcIVbs5sztd1X69w1fX1xeifYIiqK/YwNcM8t9i53GnYTVVeId5x
	 +M/BaiSB3YQ5HpJbELlRmdBY6uYMIb+74eiKD4jUs7VhpLznZ2VR+1Gbk35uNPmgO9XVw
	 26OoFD5dodmvP2o4+FWlxez8hPfXpk/DJSzPilsGj6F3mdN0BqDX6nm8ZfuGmqzMKYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCVxB6sM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16770606A31A;
	Tue,  1 Dec 2026 04:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCVxB6sM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992DF1F00893;
	Tue,  1 Dec 2026 04:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100622;
	bh=yEyFbw04UBO/nVZvoo5eaMxPFjWxn8Eq9ZgcKeRIIqQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DCVxB6sMngaYHAaWVUK602w+MnGHYe3YVB0VOKukruAWR0p0UsW9AUqICcFsIAL1D
	 HuhfbD5WIT+liDtGnnBdCu0LOn6xqthc39RqbzeHwmjKOvm6PI7lDvus0TLt0kzMIN
	 u7YGAEmUwtFUMdZQ8XwFef/2zQKJmPQxW26IlW6BJBLvymOiDpkQTqW7UbAheCIarM
	 ZLai7kbRfdMTa2xkdxAs1LlMC45AbTSAQvB6CLfZyEw70FDL7IFIhBDLMjKLrAR7bS
	 HuWKSIgaXoHG2T4xDGSojgwpIF0VLP11WKljSwOjzwBzVeZjEtI668MS9p5K7xySKV
	 m8ifSArByCTkQ==
Message-ID: <sashiko-outbox-242544@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 20/22] powerpc: Mark helpers called from noinstr code
 notrace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, bpf@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
In-Reply-To: <20261201042201.3199928-21-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-21-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:50:21 +0000
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] powerpc: missing notrace on 64-bit byte-swapped MMIO helpers
  in asm/io.h
- [Medium] powerpc: missing notrace on return register helpers in
  asm/ptrace.h
- [Medium] powerpc: missing notrace on ftrace enable helpers in
  asm/ftrace.h
- [Low] powerpc: missing notrace on CMPXCHG_GEN() in asm/cmpxchg.h
--

commit 8cbdd62036fd779308aae93f2caa0e8f191ee974
Author: Song Liu <song@kernel.org>

powerpc: Mark helpers called from noinstr code notrace

This commit adds explicit notrace annotations to inline helpers across
PowerPC headers and watchdog code that are called from noinstr and
untraced contexts.

> diff --git a/arch/powerpc/include/asm/cmpxchg.h b/arch/powerpc/include/as=
m/cmpxchg.h
> index dbb50c06f0bf4..fe298147f024b 100644
> --- a/arch/powerpc/include/asm/cmpxchg.h
> +++ b/arch/powerpc/include/asm/cmpxchg.h
> @@ -14,7 +14,7 @@
>  #endif
> =20
>  #define XCHG_GEN(type, sfx, cl)				\
> -static inline u32 __xchg_##type##sfx(volatile void *p, u32 val)	\
> +static inline notrace u32 __xchg_##type##sfx(volatile void *p, u32 val)	\
>  {								\
>  	unsigned int prev, prev_mask, tmp, bitoff, off;		\
>  								\

[Severity: Low]
Should the companion CMPXCHG_GEN() macro right below XCHG_GEN() also be
marked notrace?  On !CONFIG_PPC_HAS_LBARX_LHARX builds it still defines
the sub-word __cmpxchg_u8* and __cmpxchg_u16* helpers as plain static
inline functions:

arch/powerpc/include/asm/cmpxchg.h:
#define CMPXCHG_GEN(type, sfx, br, br2, cl)			\
static inline							\
u32 __cmpxchg_##type##sfx(volatile void *p, u32 old, u32 new)	\

> diff --git a/arch/powerpc/include/asm/entry-common.h b/arch/powerpc/inclu=
de/asm/entry-common.h
> index 8e91489fdf2bb..c487636dba787 100644
> --- a/arch/powerpc/include/asm/entry-common.h
> +++ b/arch/powerpc/include/asm/entry-common.h

[ ... ]

> @@ -320,7 +320,7 @@ static inline bool nmi_disables_ftrace(struct pt_regs=
 *regs)
>  	return true;
>  }
> =20
> -static inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
> +static inline notrace void arch_interrupt_nmi_enter_prepare(struct pt_re=
gs *regs,
>  						    struct interrupt_nmi_state *state)
>  {
>  #ifdef CONFIG_PPC64
> @@ -358,7 +358,7 @@ static inline void arch_interrupt_nmi_enter_prepare(s=
truct pt_regs *regs,
>  #endif
>  }
> =20
> -static inline void arch_interrupt_nmi_exit_prepare(struct pt_regs *regs,
> +static inline notrace void arch_interrupt_nmi_exit_prepare(struct pt_reg=
s *regs,
>  						   struct interrupt_nmi_state *state)
>  {
>  	/*

[Severity: Medium]
Should this_cpu_get_ftrace_enabled() and this_cpu_set_ftrace_enabled() in
arch/powerpc/include/asm/ftrace.h also be marked notrace?

arch_interrupt_nmi_enter_prepare() and arch_interrupt_nmi_exit_prepare()
call them before irqentry_nmi_enter() and after irqentry_nmi_exit() to
save, disable and restore per-CPU ftrace state while paca->ftrace_enabled
is still non-zero (including in real mode when MSR_DR is 0).  In
arch/powerpc/include/asm/ftrace.h those helpers are still plain static
inline functions, so an out-of-line copy can be traced in NMI entry/exit
once inline no longer implies notrace.

> diff --git a/arch/powerpc/include/asm/io.h b/arch/powerpc/include/asm/io.h
> index 7a89754842d69..3295964f7bce9 100644
> --- a/arch/powerpc/include/asm/io.h
> +++ b/arch/powerpc/include/asm/io.h

[ ... ]

> @@ -151,7 +151,7 @@ static inline u##size name(const volatile u##size __i=
omem *addr)	\
>  }
> =20
>  #define DEF_MMIO_OUT_D(name, size, insn)				\
> -static inline void name(volatile u##size __iomem *addr, u##size val)	\
> +static inline notrace void name(volatile u##size __iomem *addr, u##size =
val)	\
>  {									\
>  	__asm__ __volatile__("sync;"#insn"%U0%X0 %1,%0"			\
>  		: "=3Dm<>" (*addr) : "r" (val) : "memory");	\

[Severity: Medium]
Should the byte-swapped 64-bit MMIO helpers (in_le64() and out_le64() on
big-endian, and in_be64() and out_be64() on little-endian) in
arch/powerpc/include/asm/io.h also be marked notrace?

DEF_MMIO_IN_D and DEF_MMIO_OUT_D only generate the native-endian 64-bit
accessors, while the opposite-endian 64-bit wrappers around swab64() just
below them remain plain static inline functions.  On little-endian builds,
in_be64() is called from the noinstr CPU teardown path via
xive_teardown_cpu() -> xive_cleanup_cpu_ipi() ->
xive_do_source_set_mask() -> xive_esb_read(), so an out-of-line copy of
in_be64() can be traced while a CPU is going offline.

> diff --git a/arch/powerpc/include/asm/ptrace.h b/arch/powerpc/include/asm=
/ptrace.h
> index d53c4dd4d8b67..7e8f89d4b8f48 100644
> --- a/arch/powerpc/include/asm/ptrace.h
> +++ b/arch/powerpc/include/asm/ptrace.h

[ ... ]

> @@ -305,23 +305,23 @@ static inline void regs_set_return_value(struct pt_=
regs *regs, unsigned long rc)
>  	regs->gpr[3] =3D rc;
>  }
> =20
> -static inline bool cpu_has_msr_ri(void)
> +static inline notrace bool cpu_has_msr_ri(void)
>  {
>  	return !IS_ENABLED(CONFIG_BOOKE);
>  }
> =20
> -static inline bool regs_is_unrecoverable(struct pt_regs *regs)
> +static inline notrace bool regs_is_unrecoverable(struct pt_regs *regs)
>  {
>  	return unlikely(cpu_has_msr_ri() && !(regs->msr & MSR_RI));
>  }
> =20
> -static inline void regs_set_recoverable(struct pt_regs *regs)
> +static inline notrace void regs_set_recoverable(struct pt_regs *regs)
>  {
>  	if (cpu_has_msr_ri())
>  		regs_set_return_msr(regs, regs->msr | MSR_RI);
>  }
> =20
> -static inline void regs_set_unrecoverable(struct pt_regs *regs)
> +static inline notrace void regs_set_unrecoverable(struct pt_regs *regs)
>  {
>  	if (cpu_has_msr_ri())
>  		regs_set_return_msr(regs, regs->msr & ~MSR_RI);

[Severity: Medium]
Should regs_set_return_msr(), regs_set_return_ip() and
set_return_regs_changed() in arch/powerpc/include/asm/ptrace.h also be
marked notrace?

regs_set_recoverable() and regs_set_unrecoverable() call
regs_set_return_msr() -> set_return_regs_changed(), and
arch_interrupt_nmi_exit_prepare() (which runs on NMI exit after
irqentry_nmi_exit()) and nap_adjust_return() call regs_set_return_ip() ->
set_return_regs_changed().  Because those three helpers remain plain
static inline functions, an out-of-line copy could be traced during NMI
exit once inline no longer implies notrace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201042201.3199=
928-1-song@kernel.org?part=3D20
