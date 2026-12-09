Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851377;
	b=bbKCN9tfZPqh4rh7xAE9esWmpz4/FYmK5SHKsxFz8zbPUR7kUcuf/CumEHOZEJeSbzPM
	 Y6moWsv4jh/OpPaUFxSyQPybPR+/aXFVTUJfoNsASJ/dJoJrM7zGkCTTKZ3RyaBxTBKfd
	 6Q+gHvpMoZ3Y10MS5GJdDbHZj3usXgv7F/VMb/BAqQkQWXZDVnJqKCUdAfPdP5FhTjrg3
	 oUqY6OAHxI/dVRDoUjqSxPxspIqBkmB3AFO43XhSFVsJaTsIC9+mQjX9mzD67DCUM5AK/
	 FrNdst7laQFxnLbRTnhUL2DHiVD1lZ20EYLROJcXnFg4hYDYQ9y1deiQmIxALyftrnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851377;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KH6avziDVevINJ61fotx9g7HdQIVMsq7S8LGbdOfNrU=;
	b=26HJt/CHzOBcZ+R38yWnvDw0CAOL1GCznC4outagf+oVhEE0TRCxrMfUKv2E58RDcNui
	 NjMwWpdDrrBv9YZgzDbcla7cTrwIuW1ipTuLf+zKS6+u0vMWY5o3+bWGP2vhQ7+SFdR7a
	 RELuEuw/njfxY3nQNnkoC8JT6Ws16dstINlg0uazWXJe0Ht5sLaXbunDuHKPr+13369dn
	 iQFj6xSz25j1xHuJPm2u68LzI6Ff9S3vCoJGogDdC88QshxEsH7t9qmcu5p7P+2TzRJV7
	 Nj7+V3q8AXYHLe+y3BKhNvlHlU5bEOdzQWBISFNQRh+KU3w+bwB5XXThJHkgTaxqi/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMsCybHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC38606A31D;
	Wed,  9 Dec 2026 21:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMsCybHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4AA11F00936;
	Wed,  9 Dec 2026 21:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851377;
	bh=KH6avziDVevINJ61fotx9g7HdQIVMsq7S8LGbdOfNrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RMsCybHVklUm1h6PbFxplNO8hvOqFXAV+wkMJNF+Pl/Zs/P5n5IcNRjLZFOuKxYui
	 1+wQAt+qjmagkCLnl7CtHvQLvKMwLbyqYQfIQ4SQZGGuWBAfahX+ya+6X3j8bk3Jtr
	 727+ja7ktTSCBFOjuW2p8r1PJol5KLDNwe2qrsx2AB7t4iLI5yEHa6L07Yra/bkQ3V
	 ETD8rCb62yhwwf1s3SagO932lfBsPrpmJtCorMzTJJA6IznjD4ZhZ7KvLsLnfZ3DBz
	 7lw8qyqdXnDA6JNuBjifLyeA7nLB0oHCrfUdLMFttCY3SOuT8FGOKL7BF6MlFIBSu0
	 Q5lMm11QBqM7Q==
Message-ID: <sashiko-outbox-259719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 05/31] bpf: Make the bpf_mem_alloc fast path helpers
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, bpf@vger.kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, x86@kernel.org
In-Reply-To: <20261208212023.2149318-6-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-6-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: mips local_add_return() remains plain __inline__ in
  notrace memalloc
--

commit ee2f5ea1bd6fa20d026406ac93dd1856a7341441
Author: Song Liu <song@kernel.org>

bpf: Make the bpf_mem_alloc fast path helpers __always_inline

This commit marks local_dec(), local_add_return() on x86, and the llist
addition helpers as __always_inline so the bpf_mem_alloc fast paths remain
untraced when notrace is removed from inline.

> diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
> index 9aa06aa2644de..3272f2f647715 100644
> --- a/arch/x86/include/asm/local.h
> +++ b/arch/x86/include/asm/local.h

[ ... ]

> @@ -103,7 +103,7 @@ static inline bool local_add_negative(long i, local_t=
 *l)
>   *
>   * Atomically adds @i to @l and returns @i + @l
>   */
> -static inline long local_add_return(long i, local_t *l)
> +static __always_inline long local_add_return(long i, local_t *l)
>  {
>  	long __i =3D i;
>  	asm volatile(_ASM_XADD "%0, %1"

[Severity: Medium]
Should local_add_return() in arch/mips/include/asm/local.h also be marked
__always_inline?

On MIPS, local_inc_return() expands to local_add_return(), which stays
plain static __inline__ across the series even though commit "arm, mips,
sh: Make the atomic helpers __always_inline" updates
arch/mips/include/asm/atomic.h.

Because local_add_return() has a runtime kernel_uses_llsc branch and
several call sites in kernel/bpf/memalloc.c, the compiler can emit it out
of line (especially under CONFIG_CC_OPTIMIZE_FOR_SIZE).

Once commit "compiler_types: Move notrace from inline to __always_inline"
drops notrace from inline, an out-of-line copy gets _mcount and bypasses
__within_notrace_func().  That lets ftrace or BPF kprobes attach inside
unit_alloc(), risking free-list corruption or an LL/SC livelock.

Marking local_add_return() and its sibling helpers in
arch/mips/include/asm/local.h as __always_inline before removing notrace
from inline would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D5
