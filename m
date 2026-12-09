Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851385;
	b=uLvezl1fHn1a+OesEbaXSf0RVhEMrbgq8Yi2l6Gesy7S3shbw3124H17D61ySg9viH/l
	 PnJpDN1PkXA8oY294M6qTRJRo/V5NsTTDPxrS4yW9xtUN9MS8DFRDUb8ZZs9WnSZypJya
	 /99/LvmI8qvUmNS84Yb7LozPf5hgFMRVKo1WorxmBrCgnWJ+RzWSZQw1lKGJYmeVz3dCb
	 6rhjUrDVik0P8h4PQFWLZSXs7+x1WRmioSWOUw4bkCOtHdnDBUp/naUMDetHeZ5s6GA8U
	 9mfwlkcuZ2HgMsQ97ZxRYDz5kBNHDpHaQIZrODxoEE1H/4xo7vYJICOLwoBqyi+WhwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v1YZKs+k98s1gEmLI/eD9/aKcAPWbLkM95iIjzu0PQU=;
	b=gE4+nxuEVhAww2wcFa1TU7GdZsUixI3uTDT7I5eyRiijJzyE3UEbnzJbhDif+Dx9Whks
	 f3l8kGuJLhJHp+6HgC1r8aDK9bb+MFF4Y0gD0f756H6FBrkvd6R2ZnrDGpu1fOatnaitw
	 8moK/KJ9eNBhLTbL49T74Pt+GjWM9xz7A5eZiPZN8xR4ClBy/LTJTl/mJHC/mIBi2UXq4
	 7k8tfH6Pp6+mFq7DY4GG87+QV636KLFjLJ5OG7PGRc9nHpw9/d3Z3VDmRREb0+n3l4Sd5
	 vsv1Hc6JLNyOiygADM3ebgPhsupFwq8j9wwjLtIsY/Qa/CD5g16w4KBtiVj/5qSJKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JZVnudo/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A1C606A31A;
	Wed,  9 Dec 2026 21:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JZVnudo/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F96F1F00A1F;
	Wed,  9 Dec 2026 21:23:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851385;
	bh=v1YZKs+k98s1gEmLI/eD9/aKcAPWbLkM95iIjzu0PQU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JZVnudo/mSbgPuZvlTodQCvnMdnBhuFwqIluC+R8bsDbZIYtZ9UL56bISHNAbRjoR
	 NNbgX7m9yxxSXBgkxXsDBH97Cx/HBNJhcghFirYlisLqvcHyS6FD7kN8MabAhrIwIv
	 82gS38Z7VkhkuupjjZNBepf9tGxg22D13V8M2zvSJMtb4E3+jg+KCTvmkfe/0wx48W
	 DbPg0eC0bpgFYpVKuY1jUoL/QE6D0OOux5k3Ms9z4+5Mczcy8QQb7bqBt1j8yoyjSt
	 S9cuU9gtMRwDndvbrvQRiJtXufjfqIFeUJy37a81jjEt38vHyrRNKXnnqWb5DRHaFq
	 fZfKqKkT8xHXw==
Message-ID: <sashiko-outbox-259744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 30/31] riscv: Make helpers called from noinstr code
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Anup Patel" <anup@brainfault.org>
In-Reply-To: <20261208212023.2149318-31-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-31-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:23:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] riscv: __riscv_v_vstate_restore() remains plain inline in
  noinstr KVM path
- [Medium] riscv: timer and MMIO helpers in notrace sched_clock() remain
  plain inline
- [Medium] riscv: stack unwinder helpers in notrace walk_stackframe()
  remain plain inline
--

commit c0a75c080f9638c99390edcfe59eaf5239bede8c
Author: Song Liu <song@kernel.org>

riscv: Make helpers called from noinstr code __always_inline

This commit converts several RISC-V helpers called from noinstr code
(cpu_relax(), cpu_do_idle(), wait_for_interrupt(), the SBI domain idle
state helpers, and riscv_v_vstate_discard() with its callees) from
static inline to static __always_inline so clang does not emit
out-of-line copies outside .noinstr.text.

> Make these helpers __always_inline, which implies notrace, together
> with wait_for_interrupt(), which cpu_do_idle() calls, and the helpers
> that riscv_v_vstate_discard() calls.

[Severity: Medium]
Should the RISC-V timer and raw MMIO helpers called from notrace
sched_clock() callbacks also be converted to __always_inline?

drivers/clocksource/timer-riscv.c:riscv_sched_clock() calls
get_cycles64(), get_cycles(), and get_cycles_hi() in asm/timex.h.
timer-clint.c:clint_get_cycles64() and CONFIG_RISCV_M_MODE get_cycles()
reach __raw_readq() and __raw_readl() in asm/mmio.h, all of which remain
plain static inline.

Once commit "compiler_types: Move notrace from inline to
__always_inline" removes notrace from inline, any out-of-line copy
becomes ftrace-traceable, which can recurse through the trace clock or
run tracing inside sched_clock_noinstr() while RCU is not watching.

[Severity: Medium]
Do the helpers called from notrace walk_stackframe() also need
__always_inline?

noinstr arch_stack_walk() in arch/riscv/kernel/stacktrace.c calls
notrace walk_stackframe(), which invokes plain static inline
fp_is_valid(), instruction_pointer(), user_stack_pointer(),
frame_pointer(), and (without CONFIG_FRAME_POINTER) kstack_end().

Once notrace is removed from inline, any out-of-line copy of these
helpers becomes ftrace-traceable when walk_stackframe() runs from
function_graph tracing or CONFIG_TRACE_IRQFLAGS / lockdep via
return_address(), tracing unwinder internals or recursing in ftrace.

[ ... ]

> diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vec=
tor.h
> index 3381a535abb4d..4132deed89545 100644
> --- a/arch/riscv/include/asm/vector.h
> +++ b/arch/riscv/include/asm/vector.h
> @@ -272,7 +272,7 @@ static inline void __riscv_v_vstate_restore(struct __=
riscv_v_ext_state *restore_
>  	riscv_v_disable();
>  }
> =20
> -static inline void __riscv_v_vstate_discard(void)
> +static __always_inline void __riscv_v_vstate_discard(void)
>  {
>  	unsigned long vl, vtype_inval =3D 1UL << (BITS_PER_LONG - 1);

[Severity: High]
Should __riscv_v_vstate_restore() right above __riscv_v_vstate_discard()
also be static __always_inline?

noinstr kvm_riscv_vcpu_enter_exit() in arch/riscv/kvm/vcpu.c calls
__always_inline __kvm_riscv_vector_restore() ->
__riscv_v_vstate_restore() between guest_state_enter_irqoff() and
guest_state_exit_irqoff(), while RCU is not watching.

With clang and CONFIG_KVM=3Dm, a plain static inline is not inlined into
a noinstr caller, leaving an out-of-line copy in kvm.ko outside
.noinstr.text.  Tracing or probing it during guest entry then runs
RCU-dependent instrumentation in an RCU extended quiescent state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D30
