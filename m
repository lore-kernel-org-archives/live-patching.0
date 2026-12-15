Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345410;
	b=tf8FNHNxKcj01O+BX+II3GlaECaZuEJRVkA/cbqq5drLsdLp4vZ/+vEDt/WChv6r63n9
	 pyN5KLTCVImy5HsPEUm7ir3bzjySJvTAfZDYClxFkd+HjyyKAWOOhkbmtyP6hoOfMjBJx
	 //+GJivs9mRfjJ0nzNbJjxsLDy4nf41d6RgtgWP9DBsO7s9xV6N9i8ASel9Dnuf3NhgBB
	 YravlhCqri+Jh79olygQOhz/N8OtKcVlBUyhBv4hxiL4wzj75R5zwBzp5z/Zi5+05rdKH
	 4FEcPNd55IrS8zPNF7JdOdGnPVDACDb/iuQd026f60LTn+Iwsv1Dyx3WK24B/y5ylZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345410;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IocCcBIayrS1Ktv7Nfs+ROBTJ7bDygRP+WyntdMbRy4=;
	b=KVGaumgSDMHrNYL9kcpRMOBkunHE5g9inmqVA1AZwLF3SkFZ0EIbRKJ+IXuvtuUuJaXU
	 dVJR342uBEw7A9PxzbfqSZQFEXzKrlTOjEzXfWkcXFNBrAt+G83LXir9EVQsyR/XyelZD
	 T46pC2IaZc7hAYH02zbFkWbx5WzoTxvlMg0MG6S4R1kp1RVPqJYdrQhZh7M0t2INM7sPV
	 jDLsK+o81cfX4kKbuO97/izV1Fg+2W6Tt04aaZ/3NmturqhhBCXJO6iuRNigrrPTuPV+A
	 0aQULSDO8MOhzRvYXguBRHUXI6m704KNXltp75QYLKzyHZCb1mcPX5yMZdHhlArzEng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFbZAZde;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7533606A68A
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:36:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFbZAZde
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2981F00936;
	Tue, 15 Dec 2026 14:36:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345410;
	bh=IocCcBIayrS1Ktv7Nfs+ROBTJ7bDygRP+WyntdMbRy4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OFbZAZdebAqrOrN3vLX0tqE0BoxrVJzaxs5cxTsunXBkYujp03kUqfxi4GoJDH4Ro
	 aw8IK4ToMXx1E91AiUSUdpDwhP+/74z4NVzu0nlYsvcjNxQPdVRQkr4Njw1cXOX2hv
	 YEm8Nhrxv9kLCZ9YM22CTXEtUXtMLTl4OARJOynwYscEiSgkzfV6gSXKEZI85SgGlx
	 k0tNqvVEl624ZnKCvUGKVpv5DTus1JXIpUMq3LFQ8HuNoywcUgeRk3PSoDlk4ne/Uk
	 HqeVqXeyyj08Ul8ZrKib6fgD6PaC91LXs9HgCIKNCMVAo0g7PiP2sXmI2YhROdF0Au
	 Wv8YXmSPmqWig==
Message-ID: <sashiko-outbox-270837@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/19] klp-build: Add LoongArch syscall patching
 macro
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-13-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-13-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:36:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] livepatch: GCC-only optimize attribute in LoongArch
  __KLP_SYSCALL_DEFINEx()
- [Medium] livepatch: missing Clang 23 -Wattribute-alias ignore on
  LoongArch
--

commit eaa0e29454bfbffca4a9b53bcb8447847702f4b4
Author: George Guo <guodongtai@kylinos.cn>

klp-build: Add LoongArch syscall patching macro

This commit adds a LoongArch implementation of __KLP_SYSCALL_DEFINEx() in
include/linux/livepatch_helpers.h to support syscall livepatching on
LoongArch.

> diff --git a/include/linux/livepatch_helpers.h b/include/linux/livepatch_=
helpers.h
> index fe02c7b2f769e..4ceec1f22314d 100644
> --- a/include/linux/livepatch_helpers.h
> +++ b/include/linux/livepatch_helpers.h
> @@ -92,6 +92,28 @@
>  	}								\
>  	static inline long __klp_do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))
> =20
> +#elif defined(CONFIG_LOONGARCH)
> +
> +#define __KLP_SYSCALL_DEFINEx(x, name, ...)				\
> +	__diag_push();							\
> +	__diag_ignore(GCC, 8, "-Wattribute-alias",			\
> +		      "Type aliasing is used to sanitize syscall arguments");\
> +	asmlinkage long sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))	\
> +		__attribute__((alias(__stringify(__se_sys##name))));	\

[Severity: Medium]
Should this also include the Clang 23 __diag_ignore() directives from
__SYSCALL_DEFINEx() in include/linux/syscalls.h?

__SYSCALL_DEFINEx() suppresses -Wunknown-warning-option and -Wattribute-ali=
as
for Clang 23 and newer around the alias from sys##name to __se_sys##name.
Without those pragmas, building a LoongArch livepatch that uses
KLP_SYSCALL_DEFINE*() on a syscall with non-long arguments fails under Clang
23+ with CONFIG_WERROR=3Dy.

> +	ALLOW_ERROR_INJECTION(sys##name, ERRNO);			\
> +	static inline long __klp_do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__));\
> +	asmlinkage long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));	\
> +	asmlinkage long __attribute__((optimize("-fno-optimize-sibling-calls"))=
)\
> +			__se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))	\
> +	{								\
> +		long ret =3D __klp_do_sys##name(__MAP(x,__SC_CAST,__VA_ARGS__));\
> +		__MAP(x,__SC_TEST,__VA_ARGS__);				\
> +		__PROTECT(x, ret,__MAP(x,__SC_ARGS,__VA_ARGS__));	\
> +		return ret;						\
> +	}								\

[Severity: High]
Does __attribute__((optimize("-fno-optimize-sibling-calls"))) break Clang
builds of LoongArch livepatches?

Clang does not support GCC's optimize attribute and emits
-Wunknown-attributes, which fails the build under CONFIG_WERROR=3Dy on
Clang-built LoongArch kernels (supported by scripts/livepatch/klp-build).

Without -Werror, Clang ignores the attribute.  LoongArch livepatch kernels
use CONFIG_UNWINDER_ORC without CONFIG_FRAME_POINTER, so
-fno-optimize-sibling-calls is not enabled globally, and __klp_do_sys##name
is static inline rather than __always_inline, allowing a tail call.

Because __klp_do_sys##name has no original twin, klp-diff omits it from
klp_func_ext.  During unpatch, klp_check_stack() misses a task sleeping ins=
ide
a tail-called __klp_do_sys##name, so klp_free_patch_finish() can drop the
module reference and rmmod can free the livepatch text (use-after-free).

The commit message also says this mirrors generic __SYSCALL_DEFINEx(), which
has no optimize attribute.  Tail-call inhibition could be handled portably
for GCC and Clang (for example with prevent_tail_call_optimization() or
__has_attribute(disable_tail_calls)) and noted in the commit message.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D12
