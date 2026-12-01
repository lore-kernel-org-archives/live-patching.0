Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099786;
	b=JhTnCBmkaZPRhtbJIafLg0ny/QXep9fzi44HwWxt07pk2dArZfP2uf5vSJZuDm57qLcX
	 gccZ+b898qTnCBf5ZTLjiksfohydxeiBod6lZEt3Bv8y8NX8nTyFwWeZEFXFpA+EqS+3W
	 f5ioqPEkjwXqkCOOsKg4UDv078MsDkTB5MCgoHGpqf9YK523W8ci6e2OtRwXO9zZqoLgY
	 H/1Kj6lcnLoEJ/sqb5cRRFOTLxeI6zdhSaVd8QNg8KuqhT7CPlUUB99zIFc7M/roGBKn4
	 HMVAz9GdzWCuHb9RQKrktudk09l271d6+YoUQr/jFTFefT9mFFqtakaH2v/Rq2QaSTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=83dLT3RAyag9zeYPtxjQ0/uFDRcj+DnqWXEoUyxbdmw=;
	b=zwEIVUy0uTSVjyhR/W2psXLu2VYKDCyU/eshzg0Xv1TXaq/0vNeHx7gDnu5A2PBZ+IcV
	 w1gw4b+zbKc9FUuEUvtzGUyfdWpdSanfDbvs7ab00Onyc2YOnhOY9qbkNn44/WRLfZ4TE
	 bVOVZd3XE2XNoQJFL0goDsbiT5UVvIjC+kSYLUekHX5ORb4YDtJRLSXx2xAS9pVO1Q6dD
	 XzaDqw7WI2le6dgjqOMjnfSdMOlBjGnmL7IDe/uv3QiG50mWemSaYgpS/UaiwYamlJ/IJ
	 XZrYFIuTCkJW8/It8sacO0LnuZ3KpslqUe9ofGTnfiknLI0K7eLvMMyirTZTY8Yh0Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOJoG851;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1DC606A31A;
	Tue,  1 Dec 2026 04:36:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOJoG851
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F28551F000C1;
	Tue,  1 Dec 2026 04:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099786;
	bh=83dLT3RAyag9zeYPtxjQ0/uFDRcj+DnqWXEoUyxbdmw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OOJoG851YNxdYiKLvVYzXhrv2MXF74tpCl7zI7SuPSjzq5cAGaVLzjQWwcT3Q1mQv
	 UWYngmNr7Falv8XUZYF5SzlxEF5PGboY5JHSI8WNYBO8unNfC5e3gqhVgsG4eW0K1W
	 hTCBmA/m8/7AzcXCQmC87dGXTZRbdKTaGeOeEjkVvmyEZN9wUP0A4MvsRpLdNRDa20
	 jUIr6g/l4QfgIfat5Ovt0u1c4ORsmBSyysCsQXb5WVKtUgXt6ZK5O9Pnp5MFDqw+TB
	 t6aSoO8YMbTrBfOPjbtQEHdKgQWvpNWngFvpqgPb75LbESMr1faHKkMOgpnHwCaddA
	 N0ASo46nTMm2Q==
Message-ID: <sashiko-outbox-242519@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 14/22] kallsyms: Mark the kernel text address checks
 notrace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, bpf@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
In-Reply-To: <20261201042201.3199928-15-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-15-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 04:36:24 +0000
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] kallsyms: missing notrace on in_gate_area_no_mm() called by
  is_kernel_text()
--

commit 2feaa205ac66915ee68ecd74dd6cf20dacbb4d93
Author: Song Liu <song@kernel.org>

kallsyms: Mark the kernel text address checks notrace

This commit marks is_kernel_inittext(), __is_kernel_text(), and
is_kernel_text() as notrace so out-of-line copies of these inline helpers
cannot be traced when called from core_kernel_text().

[ ... ]

> diff --git a/include/linux/kallsyms.h b/include/linux/kallsyms.h
> index d5dd54c53ace6..93c830b35aeba 100644
> --- a/include/linux/kallsyms.h
> +++ b/include/linux/kallsyms.h
> @@ -24,7 +24,7 @@
>  struct cred;
>  struct module;
> =20
> -static inline int is_kernel_text(unsigned long addr)
> +static inline int notrace is_kernel_text(unsigned long addr)
>  {
>  	if (__is_kernel_text(addr))
>  		return 1;

[Severity: Medium]
Should in_gate_area_no_mm() also be marked notrace?

When __is_kernel_text(addr) returns false (for example, on module or
.init.text addresses before core_kernel_text() reaches
is_kernel_inittext()), is_kernel_text() calls in_gate_area_no_mm(addr).
On MIPS and other architectures without __HAVE_ARCH_GATE_AREA,
in_gate_area_no_mm() in include/linux/mm.h is a plain static inline
function without notrace, so an out-of-line copy of it can still cause the
MIPS function graph tracer to recurse without bound when inline no longer
implies notrace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201042201.3199=
928-1-song@kernel.org?part=3D14
