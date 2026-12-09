Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851375;
	b=yHzhUvx5OAvFxZ/9GezQdxBhVZ6TVLpbAvLfYd7PfOpmvmEAh/3ptVDGaJ3oC2i49ULz
	 G8Ds61MLShSHLUUnsh3bP8mF9WodPAwDCdNt1HjSrBCUt1rBZYaT9HK5FkB9bKC1w+o4d
	 hcGxBhyiE3NlmM5j2H2peXrr27YiFn6QaKmvWf+VIRfSY70b/H0EHrernRFFj081LmYQk
	 tcZoXSN0mj+vWECxhtVIdI5awHATUON43Dof+0pOQenJqcxj+rodmMFv2sv5nNnVi0HWh
	 c1/UcpAsJvl82liKE0BlUTj6N0wvKcnasGPvjD3mMccnI5OurGpPBae+4BDlbpv+Fgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F8PeZ6f90RFfNFsPhj4o4yH3iqB1pxMSj6DxR/vsGn8=;
	b=a+RdRWiVejBorCGjYTKW7ZLtJQZQwNfLq0PuiLtrI0fYNQcwJCuJG+nnIsXc1OuIqcpG
	 FPQP2lEEZ2GsTG3VM9yFlt/ImIlnrR9A/+MnmI0oK0FRDP94WFiByJbA4n4jBLXMV17uJ
	 VY75E1515IeWJndtdFpPL0ltrSyrwtqncg1FyyQcJAZ3FyzuYOMSgLQERsBKU36VisgQx
	 9HgVXhSBY4SeHD1VX9KSmWqoFKSfQV3RFiyJlfx/NciETIn+xcs01wox5PEJHG786Ae5m
	 rRV33I4lEWwJgLmIZi4ne4d4KNLFHuU2dDcxW424R3XME0OBTqeZwkQQ/kAgjIWswfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPivtbMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0529E606A31A;
	Wed,  9 Dec 2026 21:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BPivtbMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27BF51F00936;
	Wed,  9 Dec 2026 21:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851374;
	bh=F8PeZ6f90RFfNFsPhj4o4yH3iqB1pxMSj6DxR/vsGn8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BPivtbMI/5lndCiLnrVpfijqME66RcOqWjB2c0KmlA7BvsfI7n3i8x2ITBy64/h5v
	 dok5pJlSb4QEor0z7SaVo8lk8B2JAK1nTbY6nw4JwJ6yzdBwPlvUWE7DGvwmru9zU/
	 gjbQYL6jIl37tEXIgAx0vvG/OyEiA8vW5ROAJlxwBIClOGOmG0nXqdj7rnDH3+3Mau
	 8K91NWdj1VNzBMvkjHyrLJPtNE92cMDWCKgvSpAgWr51IXPkeTTkjUqzMZPemqhvNs
	 LTcNBpMnLFb461Vj5TEiUrko4J4Gev1lfhATAeX2ID0sPbIfdFibbBcaXlhVFH+PqK
	 4d+zqkyXzgQjQ==
Message-ID: <sashiko-outbox-259716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 02/31] x86: Make the CPU state helpers used by resume
 and kexec __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, x86@kernel.org, "Juergen Gross" <jgross@suse.com>
In-Reply-To: <20261208212023.2149318-3-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-3-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] x86: native_lkgs() remains plain inline in load_gs_index()
  call chain
- [Low] x86/paravirt: wrmsrq_safe() omitted from __always_inline
  conversion
- [Low] x86: force_reload_TR() and 32-bit native_load_tr_desc() lack
  __always_inline
--

commit e069b5fd3417fba54e29a9093e813ff553c38527
Author: Song Liu <song@kernel.org>

x86: Make the CPU state helpers used by resume and kexec __always_inline

This commit converts the x86 CPU state helpers called from
__restore_processor_state() and machine_kexec(), along with the paravirt
MSR accessors, from plain inline to __always_inline so they do not rely
on inline implying notrace.

> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> index f2510475b0d37..8613eb53e6819 100644
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h

[ ... ]

> @@ -236,7 +236,7 @@ static inline void native_gdt_invalidate(void)
>  	native_load_gdt(&invalid_gdt);
>  }
> =20
> -static inline void native_idt_invalidate(void)
> +static __always_inline void native_idt_invalidate(void)
>  {
>  	const struct desc_ptr invalid_idt =3D {
>  		.address =3D 0,

[Severity: Low]
Should force_reload_TR(), get_current_gdt_rw(), and the 32-bit
native_load_tr_desc() in this header also be __always_inline?

On CONFIG_X86_32, noinstr doublefault_shim() calls force_reload_TR() ->
get_current_gdt_rw() / native_load_tr_desc() in doublefault_32.o, which is
compiled with -pg.

With clang, __no_profile in noinstr prevents inlining plain inline helpers.
Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from inline, ftrace can run before ltr restores the normal
TSS and before irqentry_nmi_enter(), risking RCU splats or a triple fault.

> diff --git a/arch/x86/include/asm/gsseg.h b/arch/x86/include/asm/gsseg.h
> index bf645b7759daa..22032a56a4b64 100644
> --- a/arch/x86/include/asm/gsseg.h
> +++ b/arch/x86/include/asm/gsseg.h
> @@ -52,7 +52,7 @@ static inline void __init lkgs_init(void)
> =20
>  #ifndef CONFIG_PARAVIRT_XXL
> =20
> -static inline void load_gs_index(unsigned int selector)
> +static __always_inline void load_gs_index(unsigned int selector)
>  {
>  #ifdef CONFIG_X86_64
>  	native_load_gs_index(selector);

[Severity: Medium]
Should native_lkgs() in this header also be __always_inline?

On CONFIG_X86_64 with X86_FEATURE_LKGS, load_gs_index() ->
native_load_gs_index() calls native_lkgs(), which is still plain static
inline.  lkgs_init() also assigns native_lkgs to pv_ops.cpu.load_gs_index
under CONFIG_PARAVIRT_XXL.

Both notrace __restore_processor_state() in cpu.o and __notrace_funcgraph
__switch_to() -> x86_fsgsbase_load() -> loadseg() in process_64.o call
load_gs_index() in translation units built with -pg.

Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from plain inline, an out-of-line native_lkgs() becomes
traced, breaking the resume notrace contract and risking function_graph
return-stack corruption during __switch_to().

[ ... ]

> diff --git a/arch/x86/include/asm/paravirt.h b/arch/x86/include/asm/parav=
irt.h
> index 0591aa38fd859..dc635b65c24dd 100644
> --- a/arch/x86/include/asm/paravirt.h
> +++ b/arch/x86/include/asm/paravirt.h

[ ... ]

> @@ -167,7 +167,7 @@ do {						\
>  	val =3D paravirt_read_msr(msr);		\
>  } while (0)
> =20
> -static inline void wrmsrq(u32 msr, u64 val)
> +static __always_inline void wrmsrq(u32 msr, u64 val)
>  {
>  	paravirt_write_msr(msr, val);
>  }

[Severity: Low]
Should wrmsrq_safe() right below wrmsrq() also be __always_inline?

It is the only remaining plain static inline paravirt MSR accessor in this
header and the sole caller of paravirt_write_msr_safe().  Leaving it as
plain inline defeats the __always_inline conversion of
paravirt_write_msr_safe() for wrmsrq_safe() callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D2
