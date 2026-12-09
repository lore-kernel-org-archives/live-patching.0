Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851381;
	b=3uAaguQzYysE2LMIS2L3zj0ppOaIK318/7X6D9DefHsg/KrTLNkbr/QP5G27lMjTsfjs
	 A9jTN8bMu631U15YtefOoq/Bga42CtxSLvG14lFsm6WpPi3q5Oa89wkOJ9+qakMWuymWo
	 ruaRrktchkNsRPJGjO6zLY21iZbDiQOP9JDg4a9vDGnfWPkhKXcb0PzVLm+wOobYOosvS
	 w178eZUJzHpDL8nG7BgMRMWyjr/bVstf2OW1u5L++Ae2ZS/OTq77QC40jqrfMscd5Na7z
	 AME/0Lgo5RNXA9JUz352VOvXXGEzlHjjweSxzaw3XLtO5Uc3KeW0oBds99EqGQhA+yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851381;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qfr0Jii9EUJMDbmY4KlKkAo1zD+n2apAND+0rpqveXA=;
	b=UJkj5wqWk9pIQuV5kWwGaihmYwUPm7DlfTAf9ir0VcqiW7y1DZNWi+A1yYtDZa5REgXh
	 0QnuxiiLvZAGinOyFmKS1ubJ8nhmqA6EppUD+LwPKKpTQgjDY/jx1hHtWDvZS9a7oB+Ke
	 bCkhKfBWH2AX/ZyZfef6xkAWuHWxbXdpSv8TVLpTu2D+RFbj0lJ59w6V4pHGh6zpMjRWk
	 wgoOK91z8DAqMPnxdx9V9DB6DSVa4zXZBKBklXSxnls3S113jDHT16rmUUgswU5rncc5P
	 eaVmmuKudnb1BtSZVytzHKdg88iebwxoL4M6SGXGM1vSVHkBV0zxnxYhaJ7ksxil5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/RvIxmb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87D2606A31A;
	Wed,  9 Dec 2026 21:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/RvIxmb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA361F00A1B;
	Wed,  9 Dec 2026 21:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851380;
	bh=qfr0Jii9EUJMDbmY4KlKkAo1zD+n2apAND+0rpqveXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O/RvIxmb42lcQlp19weAXtMHNffCkfROQZgiv2lpH3LwxHbzvwb/x+6QyzPNNXfv9
	 zMjzraLP02m17jIaiK9SGAKDvyep7goDklX0ekr28XGclVR6hyyAOFt3pRFG4DwinL
	 1Zf153IRMZWuZmAP9HBRuFW+QZKE35ASqxypMgglFxBojKhHO67owYhfLMan7a9grq
	 bP1ILjvhVqcOE7LbBwavlGZMcD+6hUOq6Y6tfMGpW6QFDfmVHEXfwyVeXr8VtV3OAR
	 JYJk9wEE14TSV3Y0+PFfCNHiCqmZ+KHzV+ETPsyqkVYVahVAkGX3BifNvxFIMNJ2Kg
	 zFCxBIiNq3zlA==
Message-ID: <sashiko-outbox-259732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 18/31] irqflags: Make the arch irqflags helpers
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Russell
 King" <linux@armlinux.org.uk>, "Guo Ren" <guoren@kernel.org>, "Huacai Chen" <chenhuacai@kernel.org>, "WANG
 Xuerui" <kernel@xen0n.name>, "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>, "James
 E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Christophe Leroy" <chleroy@kernel.org>, "Paul
 Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, "Albert
 Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, "Chris
 Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Arnd
 Bergmann" <arnd@arndb.de>
In-Reply-To: <20261208212023.2149318-19-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-19-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] powerpc: msr_check_and_clear() left plain inline despite
  notrace caller
--

commit 2ca860b25c3c6b5ec97a887b5fdbfce59c5b7a0e
Author: Song Liu <song@kernel.org>

irqflags: Make the arch irqflags helpers __always_inline

This commit converts the architecture irqflags helpers (and powerpc's
__hard_irq_enable(), __hard_irq_disable(), and wrtee()) from static
inline to static __always_inline so out-of-line copies cannot be traced
once inline no longer implies notrace.

> diff --git a/arch/powerpc/include/asm/reg.h b/arch/powerpc/include/asm/re=
g.h
> index 541a493e13bfc..48a6358ff0104 100644
> --- a/arch/powerpc/include/asm/reg.h
> +++ b/arch/powerpc/include/asm/reg.h
> @@ -1417,7 +1417,7 @@ static inline void mtmsr_isync(unsigned long val)
>  #define wrtspr(rn)	asm volatile("mtspr " __stringify(rn) ",2" : : : "mem=
ory")
>  #define wrtspr_sync(rn)	asm volatile("mtspr " __stringify(rn) ",2; sync"=
 : : : "memory")
> =20
> -static inline void wrtee(unsigned long val)
> +static __always_inline void wrtee(unsigned long val)
>  {
>  	if (__builtin_constant_p(val))
>  		asm volatile("wrteei %0" : : "i" ((val & MSR_EE) ? 1 : 0) : "memory");

[Severity: Medium]
As reported by bot+bpf-ci@kernel.org on v3 [1], should msr_check_and_clear()
just below wrtee() also be converted to static __always_inline?

restore_math() in arch/powerpc/kernel/process.c is notrace and calls
msr_check_and_clear() on Book3S-64 exception exit while hard IRQs are
disabled and soft-IRQ state is unreconciled (__msr_check_and_clear() is
already notrace for this reason).

Once inline no longer implies notrace, an out-of-line copy of
msr_check_and_clear() can be traced from restore_math(), letting ftrace
callbacks that call local_irq_save()/local_irq_restore() trigger soft-IRQ
state warnings.

[1] https://lore.kernel.org/r/26e0cda240be5b175f113ccbe299c7e04bdeb8037d73c=
9918d60cacad9ac30ea@mail.kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D18
