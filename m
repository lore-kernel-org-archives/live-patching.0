Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234715;
	b=NsNfJS9kZLqzwdPZxpl9bEV3drksbKpeh/tlT60/DChTOvc+qD8ETZPpzIyi824YYCiv
	 qqrQn90HSTC29os3cBBBxy/YCtD4nv5nXBC8GeEmZy8MXhCE+5fVrpz/FakhKavuFxgPp
	 OWL2H0YSOgRluZlkgb7yQspFNGcGGccZ/7xdnOx+7jGqtAuZP1YWPiJu9/NldjwARiHb4
	 vqj6kvpQ+ir3DHsTMiqyucrWn192pNrIYNtYQccpEd4BauB1ljXi/w50bIP/7QAg2POBr
	 u24tc0XWYiT22eXoAF5+xVo3DmKQMaFPMGhjO6bdqKb+mNr1p+SUVG2ChcIPKukgy5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234715;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DaW1ksGxwnwV2EGTA7vV8p1vdx9HgpDO087gaYi6q68=;
	b=psx2dNQ5rcmNgSRhH1xnIqHLtL1lzn5x3qN2blbvUtN074hspakH8izvGi5Vkl+DvvlQ
	 NSPd5IOyCnQrX67/7sYUF2Jws1lZHbHTCCYSkVEywlQBXEbhuJMxlmiW6mt9/QD4HiTFo
	 cvCiudfXiC+7ykS36p0gAAXn23PKZ9yJ/Q/28aXKpDC4oGArOkJqnw9OEoc901XZdQaQF
	 FanF2+k8MrbBQ7ne94aa4fvGFzXOshxxgsPk9TY30OT1nZFeQn/LvNSk8zcGKQ8/KgYov
	 ccEFCxT1UDpgZRrDlxFvvtdNOOs9m+9m347hsuWnoYI8D6DKcpjBPz0t74NRHgSWaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vqd8MIum;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9BE9606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vqd8MIum
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111031F01563;
	Mon, 14 Dec 2026 07:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234714;
	bh=DaW1ksGxwnwV2EGTA7vV8p1vdx9HgpDO087gaYi6q68=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vqd8MIumHTgEG5kwm6XRqdldeHnoGINsmMbF0Hqv6FGzL1eRmCc8fHR+58ACp9aus
	 CbtBvCyBlZ8EThCi51teVr7TYzwOb7IlFiZJxBM0M2k400zsD1U5br+TFlofPCCs27
	 PHrClbOa5ucfbt/UZjL+xkLv6BjLPiW0Gljho8pKTpDJwdGqhWlLQUy8vAlc/V+K/6
	 i62bc5uKFLhrsPE63/+YOorJzG6efQzbx3hFlI8sP4DEFQYmy9AQQ0FytWO5s+2JeA
	 i0GtaCnCu16WA+zOLcZQmqrS67qfBtlkIQ7nTj+Zq/PR/7dpVFjL+tjvFgcYgxa49f
	 /HndaeAnN5YBA==
Message-ID: <sashiko-outbox-268033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 19/22] objtool/klp: Clone inline alternative
 replacements
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <99696689f204ffd4cd83f5a2d03f4c75b9ca35bf.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <99696689f204ffd4cd83f5a2d03f4c75b9ca35bf.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:51:53 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] objtool/klp: clone_inline_alternatives() breaks on
  multi-function sections
- [Medium] objtool/klp: clone_sym_relocs() shifts inline alternative
  offsets
- [Medium] objtool/klp: clone_inline_alternatives() collapses offset
  gaps
- [Medium] objtool/klp: non-mapping local labels break
  clone_inline_alternatives()
--

commit 710fb54c19edfb580705e33a69384e5cd06e1c32
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Clone inline alternative replacements

This commit adds clone_inline_alternatives() to clone arm64 inline
alternative replacement blocks immediately after their function without
alignment padding, preserving their relative offsets.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 54dedc4f34f53..ba7b8da8c1d41 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> @@ -1101,6 +1102,37 @@ static const char *sym_bind(struct symbol *sym)
>  	}
>  }
> =20
> +static struct symbol *clone_symbol(struct elfs *e, struct symbol *patche=
d_sym,
> +				   bool data_too);
> +
> +/*
> + * For arm64 alternatives, the replacement instructions come immediately=
 after
> + * the function.  Clone any such blocks of instructions in place to pres=
erve
> + * their offsets relative to the function in case they have hard-coded PC
> + * relative branches.
> + */
> +static int clone_inline_alternatives(struct elfs *e, struct symbol *patc=
hed_sym)
> +{
> +	struct symbol *next;
> +
> +	if (!__is_defined(ARCH_HAS_INLINE_ALTS) || !is_func_sym(patched_sym))
> +		return 0;
> +
> +	next =3D patched_sym;
> +	sec_for_each_sym_continue(patched_sym->sec, next) {
> +		if (next->offset < (patched_sym->offset + patched_sym->len) ||
> +		    is_mapping_sym(next))
> +			continue;
> +		if (!next->fake)
> +			break;

[Severity: Medium]
Does this break on multi-function sections such as .sched.text,
.text.unlikely, or multi-function assembly files like
arch/arm64/mm/cache.S?

On arm64, alternative replacements go into .subsection 1, so all functions
in a multi-function section precede all replacement blocks.  For a non-last
function, the loop breaks at the next real function and leaves its
alternatives to be cloned later at a shifted offset, breaking get_alt_insn(=
).

Conversely, when cloning the last function in the section, all preceding
functions' trailing .subsection 1 fake symbols follow it consecutively and
get cloned along with their relocations.

[Severity: Medium]
Can a non-mapping zero-length local label at the end of patched_sym or at
an alternative boundary terminate this loop early?

Because create_fake_symbols() runs after read_symbols(), pre-existing
.symtab symbols at the same offset precede fake symbols in
sec->symbol_list.

A .L* local label (matched by is_local_label()) or a SYM_INNER_LABEL is
not skipped by is_mapping_sym(), so it hits !next->fake and breaks out
before the inline alternatives are cloned in place, leaving them to be
cloned later at an unrelated offset.

> +		next->unalign =3D 1;
> +		if (!clone_symbol(e, next, true))
> +			return -1;
> +	}

[Severity: Medium]
What happens if there is a gap between patched_sym and its first fake
symbol, or between consecutive fake symbols?

Setting next->unalign =3D 1 packs each fake symbol at sec_size(out_sec)
without checking next->offset or preserving padding.  If a literal pool
skipped by is_mapping_sym() or .align 2 padding in alternative_if leaves a
gap, the replacement shifts closer to the function, breaking get_alt_insn().

Also, if next was already cloned earlier, clone_symbol() returns
next->clone immediately without checking whether its placement matches the
expected relative offset.

[ ... ]

> @@ -1125,7 +1157,13 @@ static struct symbol *clone_symbol(struct elfs *e,=
 struct symbol *patched_sym,
>  	if (!__clone_symbol(e->out, patched_sym, data_too))
>  		return NULL;
> =20
> -	if (data_too && clone_sym_relocs(e, patched_sym))
> +	if (!data_too || is_undef_sym(patched_sym))
> +		return patched_sym->clone;
> +
> +	if (clone_sym_relocs(e, patched_sym))
> +		return NULL;
> +
> +	if (clone_inline_alternatives(e, patched_sym))
>  		return NULL;

[Severity: Medium]
Can clone_sym_relocs() append other symbols into out_sec before
clone_inline_alternatives() runs, shifting the alternative offsets?

When patched_sym has a non-klp relocation to another symbol in the same
section, clone_reloc() recursively calls clone_symbol() with data_too set,
appending that symbol to out_sec right after patched_sym (or cloning a fake
alternative before next->unalign is set).

The same happens between consecutive alternatives because
clone_inline_alternatives() calls full clone_symbol() on each one before
cloning the next.

Cloning the raw data of patched_sym and all of its inline alternatives via
__clone_symbol() before running clone_sym_relocs() on any of them would
keep their relative offsets intact.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D19
