Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345655;
	b=S7GfqV5YfDpXTN6cy0R/GYRzN607LiQ7N1gOvbU5J9HuPPk7oXKGzH/OxY8MFPcLVb6a
	 urIY6vF2Mb3f+meUSBM6dLUfSvzCEnKRPrpaKvVWjpqeb/RXHzh3CPZyqejBninOeWMcZ
	 NkBjY5cI8Z4undmxFZEJMeNPhpAt7YMb80SjboMNm2UJw5RbnH9vMcQoLtDzT0Xqvi9NV
	 hCVV2rC67EgL7ozOhx63YMmerQL15YthihbR/7iGny8seX4cQBqGh8toGJXEL7KGhe8aN
	 1p6Neyu4n2ZBqmyT0vlLgKi9aU7MjSjdlDv0vyldUbu5zaTG/hL/Tta6yJG2orwkTiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345655;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MdC4r/Z4ZO04yazVX2Et7ardY/YI2yUwnich2k4H2M4=;
	b=uzDPuCpjBaepEGEhLjY2Xbr9TLFcTp2uXti0psCbO3gbhnd3EQvPI/KbNnO2tiPYhcSs
	 OIeqgXTkvtfu+ZrV18+qwuYLLbSMU4OsCmTIIdmMOoSTc0y8ImLqVpaRPXze3xA3XY5sn
	 x49x1k6iBT7USLRJlsHFjIKgC+aqnOhWzRhip6riL06V+Lyd3M8AbrevJmIXFaE4D+gh1
	 r9dQIfMXtamxSSkSsqtiruZWi4oVLrDMlWkCO+W3iYAcsAR3wbIG1QfhMnhN0qW+50nKf
	 MQZ/8dNjKB11/YIf92BVcjTLfsFrKe/NAEXT3UT4ZM74Ny2jv6C5uUAM1bO8pKicB1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp+hLrZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDD4606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cp+hLrZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9162E1F01564;
	Tue, 15 Dec 2026 14:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345655;
	bh=MdC4r/Z4ZO04yazVX2Et7ardY/YI2yUwnich2k4H2M4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cp+hLrZ5FFmunMdDSC/VpkW0qKdRHaZA92+PhqqO6I8NRkHg+HabEc8Abo5Afy+pq
	 2AoM/K/3btF6iWCQ2utMGxjnB+y2UfsMZFOzTqOw6BstnFjOW2A6/nQruI3MI8rWVi
	 JziZTZnk66xAEEYWmNhbfXfb8BHLtVUa1T2V9861gLkOYSkRHhJJIqwIRTAzUZisWt
	 j+4Q3JhTjayeEITcZnOAbD9s+/jyBAw7o/Q23dgyOjDQD8z8IUgWrXEQuyBDCDd1Wm
	 DJLDwm1vQM4T/mIGh/QK9fCQqKu27GqQV2A8tz0wdqdunQ0ohKpoB5UEvTb8roBAWv
	 +WjI90fYOiZvw==
Message-ID: <sashiko-outbox-270848@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 04/19] objtool/klp: Fold LoongArch paired ADD/SUB
 relocations into PCREL
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-5-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-5-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:40:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] objtool/klp: sym_for_each_reloc() skips paired ADD at first
  reloc offset
- [Low] objtool/klp: lazy LoongArch paired reloc folding breaks
  reloc_hash lookups
--

commit be03fde17d1d333c9b081c4462c93d5e39df203e
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Fold LoongArch paired ADD/SUB relocations into PCREL

This commit adds arch_normalize_paired_reloc() on LoongArch and calls it
from convert_reloc_sym() in klp-diff to rewrite paired R_LARCH_ADD/SUB
relocations of the form "sym - ." into a single R_LARCH_*_PCREL and skip
the R_LARCH_SUB half.

> diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/l=
oongarch/decode.c
> index bde8c7f54a2f4..e2cdc6f2637d3 100644
> --- a/tools/objtool/arch/loongarch/decode.c
> +++ b/tools/objtool/arch/loongarch/decode.c
> @@ -34,6 +34,68 @@ s64 arch_insn_adjusted_addend(struct instruction *insn=
, struct reloc *reloc)
[ ... ]
> +int arch_normalize_paired_reloc(struct elf *elf, struct reloc *reloc)
> +{
[ ... ]
> +	case R_LARCH_SUB32:
> +	case R_LARCH_SUB64:
> +		/*
> +		 * Skip only if the paired ADD (the preceding reloc) has
> +		 * been rewritten to PCREL; otherwise leave the pair
> +		 * intact so a failed conversion stays loud.
> +		 */
> +		add =3D reloc_idx(reloc) ? reloc - 1 : NULL;
> +		if (add && reloc_offset(add) =3D=3D reloc_offset(reloc) &&
> +		    (reloc_type(add) =3D=3D R_LARCH_32_PCREL ||
> +		     reloc_type(add) =3D=3D R_LARCH_64_PCREL))
> +			return 1;
> +		return 0;

[Severity: Low]
Can sym_for_each_reloc() skip R_LARCH_ADD and reach this case on
R_LARCH_SUB first?

read_relocs() prepends relocs to elf->reloc_hash in ascending order, so
R_LARCH_SUB precedes R_LARCH_ADD.  find_reloc_by_dest_range() uses strict
less-than on offsets, so sym_for_each_reloc() starts at R_LARCH_SUB and
skips R_LARCH_ADD when a pair sits at a symbol's first relocation offset.

should_keep_special_sym() and validate_special_section_klp_reloc() then
leave R_LARCH_SUB unskipped and never process R_LARCH_ADD.  Breaking
offset ties in find_reloc_by_dest_range() toward the lower-indexed reloc
would ensure iteration starts at R_LARCH_ADD.

[ ... ]

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index c8efe4128fd5d..38beb2ff47fea 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
[ ... ]
> @@ -1570,10 +1577,16 @@ static bool is_uncorrelated_section(struct sectio=
n *sec)
>  static int convert_reloc_sym(struct elf *elf, struct reloc *reloc)
>  {
>  	struct section *sec =3D reloc->sym->sec;
> +	int ret;
> =20
>  	if (reloc_type(reloc) =3D=3D R_NONE)
>  		return 1;
> =20
> +	/* Fold paired ADD/SUB relocs (LoongArch) into a single PCREL */
> +	ret =3D arch_normalize_paired_reloc(elf, reloc);
> +	if (ret)
> +		return ret;

[Severity: Low]
Does folding paired relocations lazily here leave elf->reloc_hash lookups
broken for other callers?

Because both R_LARCH_ADD and R_LARCH_SUB stay in elf->reloc_hash with
R_LARCH_SUB ahead of R_LARCH_ADD, find_reloc_by_dest() returns R_LARCH_SUB.
On Clang LoongArch __jump_table entries, get_alt_entry() then reads the
R_LARCH_SUB64 addend into alt->key_addend instead of R_LARCH_ADD64's.

Keeping both entries in rsec->relocs also breaks the one-reloc-per-entry
checks in read_annotate() and create_fake_symbols().  Folding the pair
upfront when loading relocations, and excluding R_LARCH_SUB from
elf->reloc_hash and rsec->relocs, would cover all callers uniformly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D4
