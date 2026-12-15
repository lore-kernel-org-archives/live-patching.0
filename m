Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345742;
	b=2dhcVPvxKg8gNth3SvnjbMZi20PqfnCDeVWGxzH+usuJeUaaeD8O7yLGx0ddvS6C48DB
	 Sys+Ygtzazn2LWfmLzqUoJOabc+0iLn0gf55z+f00kdjzuezy9Nj8Jn6faQygUiGjpYwT
	 bX/ZHwJwUuc8ewXJjg1+bNBp9sr49ERhG6pE1ki5MDHmiKWtnIgVxq00rEY3loaJgO09l
	 g8BjMoZq+lk3YPg3MoY/NDPeWNeGYzLwBMYOdAJ9Mi3tkQWQ2K0HsLpdlEmup1Kc3zS6l
	 ChvD5BBbH4y+IcjYSs5N7R/NSOkAcRwS3X+9SHuQhgoOGaUI1EJ4InUAnua2RrA5jkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345742;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=73bZSxco0G4+1/jmpGiCwI8lWu+hPQvXqWF4OQANGgk=;
	b=hfWlIRREa1KU/nIw2REhJhmCVW0pqZMahpLRuDFlv+dYqCk4zwB5UIe5MetnKgzmKF5x
	 Tvu0+GFGhXr0Ntb2koV667jY6F3jVJaqOJgThJD9zxhp5IcKaO4viaO+eOIKJm5Av+c6U
	 BkPnxeYXDpfWfAwVu/Du95FQgDVTX+hWR72zGd4K+YY1HHYs9KU/17EvkOAprUKb/1oZx
	 2fwLJF6w0EIwhO1XHJYvgx38z0TUi/vy80DzNImqWPo5oIye5va9VbaFaKdZ5TR+NR5st
	 1tjyParHAl9U3ovGMF59B6voPPQP3ofyUWufI/7soBpVllE6cORH5y5a4uSUxec43Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Krm/10DU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBF6606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Krm/10DU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71CC51F00936;
	Tue, 15 Dec 2026 14:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345742;
	bh=73bZSxco0G4+1/jmpGiCwI8lWu+hPQvXqWF4OQANGgk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Krm/10DUxtfEr/VW+q8D5cnC7zoWPHYfCkirdwd1NVdVfBj9RNQCzlKQUSzgV3KQ4
	 sy9I06dPnwDof+lPE4F+72EYsmhOD0hSzwkcn/fScbi8LxLNSyujjBmUNHtJocLpZ8
	 l2G6ArfYajsH4li+GQoLmmXcvGtTtplLELCxJow7ODTzTLJzB77SlsITmbj6pTAWMR
	 l8zUjQsSWTrCBgJThNN70R4nO8jxvYEgJ89w+QmyxPiiRL7lJ9SagGsfe+3WRq/Fdj
	 HovqEOHoj515VMxKbUTIFQvjOMLouvErP/DtsYgmHTSXKPVtoNZQh2ADSw07eExBRI
	 SpJbB1r5/qptA==
Message-ID: <sashiko-outbox-270852@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/19] LoongArch: Mark special sections for KLP
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-15-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-15-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:42:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] LoongArch: asm/alternative.h uses ALT_INSTR_SIZE without
  asm-offsets.h
--

commit 5c12aaba8f30983d0fd52da24b17c25500900912
Author: George Guo <guodongtai@kylinos.cn>

LoongArch: Mark special sections for KLP support

This commit marks LoongArch's special sections for objtool livepatch support
by adding SHF_MERGE entry sizes to .altinstructions and __ex_table and
ANNOTATE_DATA_SPECIAL annotations to __bug_table, __jump_table, and
alternative replacements.

> diff --git a/arch/loongarch/include/asm/alternative.h b/arch/loongarch/in=
clude/asm/alternative.h
> index b5bae21fb3c85..1d3ac2f667d18 100644
> --- a/arch/loongarch/include/asm/alternative.h
> +++ b/arch/loongarch/include/asm/alternative.h
> @@ -7,6 +7,7 @@
>  #include <linux/types.h>
>  #include <linux/stddef.h>
>  #include <linux/stringify.h>
> +#include <linux/objtool.h>
>  #include <asm/asm.h>
> =20
>  struct alt_instr {
> @@ -70,22 +71,28 @@ extern void apply_alternatives(struct alt_instr *star=
t, struct alt_instr *end);
>  /* alternative assembly primitive: */
>  #define ALTERNATIVE(oldinstr, newinstr, feature)			\
>  	OLDINSTR(oldinstr, 1)						\
> -	".pushsection .altinstructions,\"a\"\n"				\
> +	".pushsection .altinstructions, \"aM\", @progbits, "            \
> +		 __stringify(ALT_INSTR_SIZE) "\n"                       \
>  	ALTINSTR_ENTRY(feature, 1)					\
>  	".popsection\n"							\
>  	".subsection 1\n" \
> +	ANNOTATE_DATA_SPECIAL "\n" \
>  	ALTINSTR_REPLACEMENT(newinstr, feature, 1)			\
> +	ANNOTATE_DATA_SPECIAL_END "\n" \
>  	".previous\n"
> =20
>  #define ALTERNATIVE_2(oldinstr, newinstr1, feature1, newinstr2, feature2=
)\
>  	OLDINSTR_2(oldinstr, 1, 2)					\
> -	".pushsection .altinstructions,\"a\"\n"				\
> +	".pushsection .altinstructions, \"aM\", @progbits, "            \
> +			__stringify(ALT_INSTR_SIZE) "\n"                \
>  	ALTINSTR_ENTRY(feature1, 1)					\
>  	ALTINSTR_ENTRY(feature2, 2)					\
>  	".popsection\n"							\
>  	".subsection 1\n" \
> +	ANNOTATE_DATA_SPECIAL "\n" \
>  	ALTINSTR_REPLACEMENT(newinstr1, feature1, 1)			\
>  	ALTINSTR_REPLACEMENT(newinstr2, feature2, 2)			\
> +	ANNOTATE_DATA_SPECIAL_END "\n" \
>  	".previous\n"

[Severity: Low]
Should arch/loongarch/include/asm/alternative.h include asm/asm-offsets.h
for ALT_INSTR_SIZE?

None of the headers included here pull in asm/asm-offsets.h, so any C file
using alternative() or ALTERNATIVE() without including it separately will
pass the literal string ALT_INSTR_SIZE to the assembler and fail to build.

Since asm-offsets.c includes asm/alternative.h before generated/asm-offsets=
.h
exists, guarding the include with #ifndef COMPILE_OFFSETS (as in
asm/asm-extable.h) avoids breaking the asm-offsets build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D14
