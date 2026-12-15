Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346123;
	b=qlWj8czuM1QrchDr9Y42YEzXPhIDbFC1lOOrx8B91MhtNQe8CE1KQGpRFW9HTDkGXU23
	 3SionUmRLojA2LJrNl7YUZD9TPvQc0XFyCbtNff//U3hJccZnKaW7OH3YpWOr7/wOazPg
	 3w+BnDT470o07+WyLIqQn8Vpx42UhTLCQt5TAYA/pPDnA190Wsh3tHOofDap6Xlw5THNk
	 cUSlmv+XqJZS06UCaRJc8Jj7aeh4TgnFNafX7Sn0eX+cVisjPkwnj2e811yjowdpJqk8h
	 KcF1suoSPgge78SNBf4tcZzUv7EyHAtX6uOrOX+AOT8ucg3drWjuTEyVOI/hRraPqQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346123;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=URg22vmEMLXJOGoQUONzThYHvajnutO6czAdtyl1C6s=;
	b=KP2//beUC7iUNg7fy9Bpeb1S/wDtEPm/y/Unql86siLqsW1vPPOBNTwnWyJqIOd1DIsm
	 YUs2OB+RzMX6p+Wp/7RFcFH1H2sm7WMmslKopahoXqbEFiwklcYCq4aRXAwTU5QfqvYIj
	 +YrXOvpqEM+pvC+jTdue84hua6NMBF5uN63XNj6pgJKTPn0NCWLldhRS7/Hd2GyMA/g28
	 W7Q0SCFbAD4AVhEYwcWYDN7U7EfMn15JZN3z+GjSEF296yzCbWDQf/JociSjiNlw6awkz
	 5/P5SFTJWJkboJRMMwLilSyP+P35RWrY+agv/yPs9eb6CwMqgOuWsZ83HtPXeIKQIaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF6PrQoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A169606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF6PrQoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9041F00936;
	Tue, 15 Dec 2026 14:48:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346123;
	bh=URg22vmEMLXJOGoQUONzThYHvajnutO6czAdtyl1C6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SF6PrQoyp8XSEX7PEIfl3ITzfuKpfYNuJn9Rjx+uTcneg9AJIEvkyq8cl9TY87c41
	 Zp+seLNW+ipzuzNH9T1Hj9SzHO8End5yF17gYARhNUgdT72EGKCBX3cBNZwQTS7n0w
	 H8oGqZBdub3dRaYm1fRRs+WLDFdyZFMH2O63K+YxBeSiN6skgPTDyQ/DgTIXtGW00a
	 jveYwOBWPEEz7FNWZdQwiaDNTWPE56R7uqE4adlAwLOKlcdqbYEExp0vveu++RRgsQ
	 5haootwQITFplNghWhnyT97site2zgTXXaB9TWzPFr1Yz8BDX/53yVZAgQv1oQuVY8
	 Cd/sq1LxV0dHA==
Message-ID: <sashiko-outbox-270877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/19] LoongArch: Add livepatch build (KLP) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org, WangYuli <wangyl5933@chinaunicom.cn>
In-Reply-To: <20261215141916.16384-17-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-17-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:48:42 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] loongarch: unconditional HAVE_KLP_BUILD forces OBJTOOL
  without HAVE_OBJTOOL
- [Medium] objtool/loongarch: missing R_LARCH_PCALA64_* fallbacks in
  arch/elf.h
- [Medium] loongarch: KLP_BUILD delay-objtool fails validation on EFI
  header in .head.text
--

commit 0eefa8c937a6c817e5dea989372f0cddfe87e354
Author: George Guo <guodongtai@kylinos.cn>

LoongArch: Add livepatch build (KLP) support

This commit enables livepatch build (KLP) support for LoongArch by selecting
HAVE_KLP_BUILD in arch/loongarch/Kconfig and setting ARCH_HAS_KLP in
tools/objtool/Makefile.

> diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
> index b5ed4881d3c01..3c8a82b50c8ae 100644
> --- a/arch/loongarch/Kconfig
> +++ b/arch/loongarch/Kconfig
> @@ -158,6 +158,7 @@ config LOONGARCH
>  	select HAVE_IOREMAP_PROT
>  	select HAVE_IRQ_EXIT_ON_IRQ_STACK
>  	select HAVE_IRQ_TIME_ACCOUNTING
> +	select HAVE_KLP_BUILD
>  	select HAVE_KPROBES
>  	select HAVE_KPROBES_ON_FTRACE
>  	select HAVE_KRETPROBES

[Severity: Medium]
Can selecting HAVE_KLP_BUILD unconditionally break builds where HAVE_OBJTOOL
is not selected?

In kernel/livepatch/Kconfig, KLP_BUILD defaults to y and selects OBJTOOL
whenever LIVEPATCH and HAVE_KLP_BUILD are enabled.  Enabling CONFIG_LIVEPAT=
CH
on 32-bit LoongArch or with an older assembler then forces CONFIG_OBJTOOL=
=3Dy,
bypassing the HAVE_OBJTOOL guard.

scripts/livepatch/klp-build also requires CONFIG_64BIT,
CONFIG_AS_HAS_EXPLICIT_RELOCS, and CONFIG_RELOCATABLE.  Should HAVE_KLP_BUI=
LD
be guarded with "if HAVE_OBJTOOL" (or "if HAVE_OBJTOOL && RELOCATABLE"),
matching HAVE_STACK_VALIDATION?

[Severity: Medium]
Does enabling HAVE_KLP_BUILD break link-time objtool validation of head.o on
LoongArch64 livepatch builds?

When CONFIG_LIVEPATCH=3Dy is set, KLP_BUILD becomes y and delay-objtool in
scripts/Makefile.lib moves objtool validation from per-object checking to
vmlinux.o.  OBJECT_FILES_NON_STANDARD_head.o in arch/loongarch/kernel/Makef=
ile
has no effect on link-time validation of vmlinux.o.

With default CONFIG_EFI_STUB=3Dy, arch/loongarch/kernel/head.S places raw PE
header data in executable .head.text.  Objtool decodes those non-zero words=
 as
instructions, so validate_reachable_instructions() emits spurious
unreachable-instruction warnings and fails builds under CONFIG_OBJTOOL_WERR=
OR.

> diff --git a/tools/objtool/Makefile b/tools/objtool/Makefile
> index 59bb8a3a05109..d433d230472ce 100644
> --- a/tools/objtool/Makefile
> +++ b/tools/objtool/Makefile
> @@ -8,7 +8,8 @@ ifeq ($(SRCARCH),x86)
>  endif
> =20
>  ifeq ($(SRCARCH),loongarch)
> -	BUILD_ORC	   :=3D y
> +	BUILD_ORC    :=3D y
> +	ARCH_HAS_KLP :=3D y
>  endif
> =20
>  ifeq ($(SRCARCH),arm64)

[Severity: Medium]
Will building host objtool for LoongArch fail on hosts with an older system
elf.h (predating glibc 2.38, or using musl)?

Commit "objtool/klp: Leave LoongArch 64-bit PC-relative sequences alone"
added unconditional references to R_LARCH_PCALA64_LO20 and
R_LARCH_PCALA64_HI12 in klp_pcala64_member() in
tools/objtool/arch/loongarch/decode.c.

However, tools/objtool/arch/loongarch/include/arch/elf.h lacks #ifndef
fallbacks for those two relocations (73 and 74), even though it defines
fallbacks for the adjacent R_LARCH_PCALA_LO12 and R_LARCH_GOT_PC_HI20
relocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D16
