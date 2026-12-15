Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345476;
	b=uMTdl0XfD0xN6lH3Zz4N+/7zMO9fAsS5I2TFPN5WrvmL8HoGtgcqkFsMHBoId7CA1GjG
	 vB8N6+i83NILOTFVT7uGdAfTJS46ae8TzOUMSkDE7QAV22d0mbdYdzeGoq6ehyfOsn0ZA
	 IEztM+TAIXRd/w9HnGWRQS+4h0GcKdQLk24F/6AxK6/mFWI67TgULDmqnrftNl5VhgoMS
	 GXMp48hM95jbGj2XojFeYM21q0NUV4Qgr+s7y8wHmXlpjnocQO0+q+IuCzLxogCayEdRT
	 sTXCFyOIQCsS52L5XCeAXpbK7NLv/J7jMeA/YLAGDhrJVgLRHPHQCLE1H0zH8PKl+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345476;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ELd1kHJZvlHWdB+OJm7aXWm1ft3hSToON9n8D0fExHw=;
	b=NrFBMKPukdPZ7Z818acv9YV3ihO2NjQx1Wy6rpAXET8iXdUSZ1yBS1zctUC6YDY4CU8p
	 /oGO1s2X+Qy/PR6wtxxvfcVmWpHX4DgF6sbzp56Y1dclQa0qP+2Qn8GRArCIYE40tiFcR
	 eiumvzjQ3Gc7+FBmfh07BP9K5hTLfehEjj0z/jkleO97Eb4H6azf0uRpyiyLKuv/BEZa1
	 iGF9cH2yCMckQZKsF0YcpdYrh/ROsDo05chiEqaxCtOw5U4CRbLlk2E+sGn/B6WSBipoU
	 D/CA2Ikvm/TbWigIaTHlNFQIXtBm6Ut5uRBvkn4MxX48rn76sxfj1feRcsdT8LGjiAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8H5lycM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B2EB606A33B
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H8H5lycM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F6DB1F00936;
	Tue, 15 Dec 2026 14:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345476;
	bh=ELd1kHJZvlHWdB+OJm7aXWm1ft3hSToON9n8D0fExHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H8H5lycMyRdkyD+3btfVR5drw1gB7BTyoEma16jAG34VctRTd7WBlER5x0XIo0lYq
	 oupZSHD+sHRwtbKJ4BzDSptjdqfgK9xcj91CkR2tGbN3PBGwZHGlFAOJt/7AJmKeec
	 p2L/VQppeZdTglpHmXdqACKG5iat5pi076uSQoekO/r5IcZwWxauqx77RASCZ4EU2S
	 T4utMDRnD6uKF9fzgl6Y7b/uXQLk624BUIyaEg+ymwKYBs3024EwXnZlQSU8WrimcF
	 m1w1z8X47nLufV/LmUSyl1NWnMiXeTdju1u38hJ4hwpYXG9GeWgFF00YQwb49uvUKk
	 QIga9hKAlSw8A==
Message-ID: <sashiko-outbox-270839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/19] objtool/klp: Fix ANNOTATE_DATA_SPECIAL parsing
 for local label references
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-3-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-3-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:37:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() skips non-text .L*
  symbol lookup
- [Low] objtool/klp: missing Fixes trailer for create_fake_symbols() bug
  fix
--

commit 99388ec9799f634c3d3533e824e06442e3f88458
Author: George Guo <guodongtai@kylinos.cn>

> objtool/klp: Fix ANNOTATE_DATA_SPECIAL parsing for local label references
>
> create_fake_symbols() takes each annotated entry's offset, and the
> offset of the next annotation, from the annotation relocation's addend
> alone.  That works only when the relocation points at the special
> section's section symbol.  GCC/GAS on LoongArch points it at the
> entry's local label instead, with a zero addend, so every entry gets
> offset 0:
>
>   - an entry followed by another annotation gets size 0 - 0 =3D 0, an
>     empty fake symbol that is never kept;
>   - the last entry in the section has no next annotation, so the
>     fallback sizes it to the rest of the section, i.e. the whole
>     section.
>
> If any entry in the section belongs to a patched function,
> should_keep_special_sym() keeps that whole-section symbol, and the
> output module gets the entire section (e.g. the entire __bug_table,
> thousands of entries and klp relocations) instead of just the patched
> function's entries.
>
> Compute both offsets as sym->offset + addend.  With a section symbol,
> sym->offset is 0 and the addend carries the position; with a local
> label, the addend is 0 and sym->offset carries it.
>
> Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
> Signed-off-by: George Guo <guodongtai@kylinos.cn>

[Severity: Low]
This fixes a bug in create_fake_symbols() introduced when klp diff was
added.  Should it include:

  Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diff=
ing object files")

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 8334d45f0d634..c8efe4128fd5d 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1997,7 +1997,14 @@ static int create_fake_symbols(struct elf *elf)
>  		if (annotype(elf, sec, reloc) !=3D ANNOTYPE_DATA_SPECIAL)
>  			continue;
> =20
> -		offset =3D reloc_addend(reloc);
> +		/*
> +		 * The annotated location may be referenced via the section
> +		 * symbol plus addend, or via a local label (GCC/GAS on
> +		 * LoongArch).  For a section symbol the addend carries the
> +		 * position; for a local label sym->offset does.
> +		 * sym->offset + addend covers both forms.
> +		 */
> +		offset =3D reloc->sym->offset + reloc_addend(reloc);
> =20
>  		/*
>  		 * Find the start of the next entry so the fake symbol size can
> @@ -2012,7 +2019,7 @@ static int create_fake_symbols(struct elf *elf)
>  			    next_reloc->sym->sec !=3D reloc->sym->sec)
>  				continue;
> =20
> -			size =3D reloc_addend(next_reloc) - offset;
> +			size =3D (next_reloc->sym->offset + reloc_addend(next_reloc)) - offse=
t;
>  			last =3D false;
>  			break;
>  		}

[Severity: Medium]
Can convert_reloc_secsym_to_sym() still leave non-text local label
relocations pointing at sec->sym instead of the sized or fake symbol?

In commit "objtool/klp: Convert local label references",
convert_reloc_secsym_to_sym() rewrites non-text .L* symbols to sec->sym
and returns early:

tools/objtool/klp-diff.c:convert_reloc_secsym_to_sym() {
    ...
				reloc->sym =3D sec->sym;
				set_reloc_sym(elf, reloc, sec->sym->idx);
				set_reloc_addend(elf, reloc, offset);
			}
		}

		return 0;
	}

	sym =3D find_symbol_containing_inclusive(sec, arch_adjusted_addend(reloc));
    ...
}

Because is_local_label() matches every .L* symbol, a Clang .L__const.*
constant in .rodata (or a local label into a special section with fake
symbols from create_fake_symbols()) skips the lookup and stays on
sec->sym.

Cloning sec->sym in __clone_symbol() copies the entire section and all of
its relocations.  If out_sec already has cloned data, __clone_symbol()
also leaves out_sym->offset at 0 while elf_add_data() appends the section
at a non-zero offset, silently pointing the relocation at the wrong bytes.

Falling through to find_symbol_containing_inclusive() after rewriting to
sec->sym would resolve sized objects and fake symbols while still keeping
sec->sym for anonymous .rodata labels like .LJTI* via the
is_rodata_sec(sec) check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D2
