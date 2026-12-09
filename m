Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851374;
	b=KUMKPw3ncAQva6q9BC9HKjbHifcCKP0FLe7voW4Q/SYLb99UqEe4jY0I2w8jX+5yXMgZ
	 84l5wIlhbae8GSbFdyGLQ8EZij5HI1CX7ipcMhBkraMS/utNrOUynsQ1cjKBnTlMR5fP7
	 oOQF1Wdv8PTyQN77qpkFu+/YPXpLlab2NDG+6y9ztvklEJ8t0vIAGFYwD308WBw8N2HRX
	 K4XAMGyzE60Dl+bE8DNbjtiqtNPutrff4/r0MBOEAXdxWYRCMikhzA09HqS5aLe9Gt7kC
	 0t9NRSKyHRls74yHiC2gs92h7Xh/2enZAaC8SOfF3iNc5nO654+O3FVO6M+2+KOegzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851374;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FlVLjTtsvP4SEfy0pJdIS26wM4RMMJOlb07AbDR/5p0=;
	b=FwbiacGu/dThtACPfoQCcAJB+QmCivJkAlHBvgsjsK/Jze/K8E+DzLVZ3tDJNaAq2U0v
	 WJ8xPQptihYbJLDjTqEX49mRL8NZ65B0TsF1L2Lda2ic+nipT+B6+BitClTRd5yNmzGZv
	 lvCFTQPHEsqlR0SbfTFnN5i3vYQ++pnc7eUQcgC4L0ATu/GCr5Qpe1z3FyF/w5Rxr+UCj
	 /s+Q7bTkyC/Epp9wxvtFxB0HvKPaF0UftejEya/+fRvGvajRCxOuTD5d7vYGsNYCVHrEO
	 lo9H1tsEYbf5WkESmnj5qpShCWSg0aYxD9+o7Ap+SakyHk+ShSUXRkVtleiD9HBOcbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCLIKYas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499A5606A31A;
	Wed,  9 Dec 2026 21:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kCLIKYas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043F11F0092B;
	Wed,  9 Dec 2026 21:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851373;
	bh=FlVLjTtsvP4SEfy0pJdIS26wM4RMMJOlb07AbDR/5p0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kCLIKYasirS0XK+sB3izgodSIciJwTuDM0yHgo9GrvCP7VL1NeLYkA5IZbCg99Mxt
	 YpjyjENK92HbrBhi4DoN1nBKPwDf2TvmEs0cw03Ump7XX1WNwRAi5GTAoVnD10OHLq
	 8fvd1yHYVcev0lXofjRcZtq//l5Lo2+D7xfg58TIFAyMvi6KMmjxh8HsrMACaEU/3R
	 HzkDyVUHC6ROLsga4X5ZyWYAnlGPR45hig2S2wzPhS9oLOT1m602xIaKxL8uIp3SHo
	 kw5XaaS9kSQCNwNt8/8P5YXfD4e+COeP86MeFrJLCv33jWvqK9K2XB9ABJmDruvQqM
	 rX0KovhqfGE3A==
Message-ID: <sashiko-outbox-259715@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 01/31] x86/paravirt: Make the native pv_ops helpers
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, x86@kernel.org, "Juergen Gross" <jgross@suse.com>
In-Reply-To: <20261208212023.2149318-2-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-2-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:52 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] x86/paravirt: native_lkgs() omitted from __always_inline
  conversion
- [Medium] x86/paravirt: desc.h pv_ops helpers still call plain inline
  callees
--

commit f3253752bd9e4420b6dc0ef04d3e56607aeb086a
Author: Song Liu <song@kernel.org>

x86/paravirt: Make the native pv_ops helpers __always_inline

This commit converts several static inline native pv_ops helper functions
across x86 headers to static __always_inline so direct calls are inlined
and out-of-line copies referenced by pv_ops remain untraced.

> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> index 00aeae8435297..f2510475b0d37 100644
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h

[ ... ]

> @@ -251,7 +252,7 @@ static inline void native_idt_invalidate(void)
>   * original writeable version when needed.
>   */
>  #ifdef CONFIG_X86_64
> -static inline void native_load_tr_desc(void)
> +static __always_inline void native_load_tr_desc(void)
>  {
>  	struct desc_ptr gdt;
>  	int cpu =3D raw_smp_processor_id();

[Severity: Medium]
Should native_store_gdt(), get_cpu_gdt_ro(), and get_cpu_gdt_rw() also be
__always_inline?

native_load_tr_desc() calls native_store_gdt() and get_cpu_gdt_ro(), while
native_load_tls() and native_set_ldt() call get_cpu_gdt_rw().  All three
callees remain plain static inline, and pv_ops takes the addresses of their
callers in paravirt.o, which is built with -pg.

Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from plain inline, out-of-line copies of these callees can be
emitted with ftrace instrumentation (for example under
CONFIG_CC_OPTIMIZE_FOR_SIZE).

During secondary CPU bring-up, start_secondary() ->
cpu_init_exception_handling() -> load_TR_desc() runs before TR, the IDT,
and RCU are initialized.  Tracing native_store_gdt() or get_cpu_gdt_ro()
there can trigger RCU-not-watching warnings or ftrace/RCU races on hotplug.

[ ... ]

> diff --git a/arch/x86/include/asm/gsseg.h b/arch/x86/include/asm/gsseg.h
> index ab6a595cea70f..bf645b7759daa 100644
> --- a/arch/x86/include/asm/gsseg.h
> +++ b/arch/x86/include/asm/gsseg.h
> @@ -25,7 +25,7 @@ static inline void native_lkgs(unsigned int selector)
>  			    : [sel] "+D" (sel));
>  }
> =20
> -static inline void native_load_gs_index(unsigned int selector)
> +static __always_inline void native_load_gs_index(unsigned int selector)
>  {
>  	if (cpu_feature_enabled(X86_FEATURE_LKGS)) {
>  		native_lkgs(selector);

[Severity: Medium]
Should native_lkgs() also be __always_inline?

native_lkgs() is called directly by native_load_gs_index() and is itself
assigned to pv_ops.cpu.load_gs_index in lkgs_init(), but it remains plain
static inline.

Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from plain inline, a traceable out-of-line copy of
native_lkgs() can be emitted in -pg-compiled units such as
arch/x86/power/cpu.c and arch/x86/kernel/process_64.c.

On LKGS-capable x86_64 CPUs, that allows ftrace or function_graph tracing
to run inside notrace __restore_processor_state() during resume or
__notrace_funcgraph __switch_to() during context switches, risking crashes
or tracing corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D1
