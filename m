Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234490;
	b=va5s/v7AFNiaUrby0Q3zyMQGzLaWcf9ho/8Hd974aDRWV0mPctLOX5yPKIH7eAOQAs0a
	 oJadsDteEjA1REuAeCbtKtOrgFoRnr8g9LE+EqAMHSsGh2Yv3z0cXvNUJPGgiCyhI7vbm
	 0ndU9GeaDl3YrWzH7X/rQa0t5fVDO7/0usb/rFVZkBCeiy7Tcv4ghXF2jv5CjS1zNEywh
	 HpS2PPCY3cVBL8HCCg4FF03GmGlLvtCABkHF6hRc0cO4wKz8gNUqeVpdCDfc2kYeXldlg
	 2TMza9h2vFvgLolhkWixomKY71afL1X4WNMgfuGblHhAxl1dpwBWux5KWVWuxj0Fz3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234490;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2LTFny21IAsFyTCRfAfhar8zt1bJSuY2kskU/KzRzts=;
	b=ohrp/Mi/FWj+JHRK8WbdTNGX4IYk32d+OmqlynMPVohsxIliztfxynt+GSdqXgvM5aW0
	 1fcCaw9KV5ySQhEpI/bpq3RLuGLPSnY3c4DdrLuVhH9T9oVBIYkx6D0MR96TGzrpkh/V7
	 tZiVNNa9E4ytyhfWqijWw/zAYVeagbzfURfFffmvsSbTtSj5JwgCCS2h5zOGaYSBvtMxq
	 P5V6SIEzvNgqct8ysVER4xg0C66Wg+Uy3HYri/9iZem+kKzkKvuw7HSiIW2jOAW3qJaNj
	 JRvYPbKuQsLzWjCvATyBEbADrjlLPZsTlH4UAEWWOBCOHmDOzgG3ZjCO1e0CCnwP35A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlqYQbt7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D834606A327
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NlqYQbt7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8A21F01563;
	Mon, 14 Dec 2026 07:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234490;
	bh=2LTFny21IAsFyTCRfAfhar8zt1bJSuY2kskU/KzRzts=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NlqYQbt7D6E7ywBQb24CWp5V2igr1Y1Lsgd68LUdtOMkvno6RuUVMHNIixctaRwHF
	 7BD9JKcE5OMWRQAu1a4DOwb97dOJXG7dfLgQe/X5Gy6cetWmGY2wTZRtpJf5dZIntV
	 aBS2rF5ZU4U+dCJ3MXKSsubMZWObq7UwcKTnshNBiggDqkpsM2/+syHs8iXlF+Eh5C
	 OS1nPf8pg/k22KDQoWyq+jyf51SzqbKHxc1GrprYvqD9unhaeuHXMB0xFDmDgJSuN/
	 37IBN/daFbHHDcyS9VuacuIxpzx33HKxHA4D78n+WtVDLBZKBwFsNCBbodPfczb8AG
	 zuqnONSWjOZcg==
Message-ID: <sashiko-outbox-268028@kernel.org>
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
In-Reply-To: <20261214072834._pCitqFZuF41Li86Tnw8U8zu5fL5bojASAoAv3w4MUM@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072834._pCitqFZuF41Li86Tnw8U8zu5fL5bojASAoAv3w4MUM@z>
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
Date: Mon, 14 Dec 2026 07:48:09 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] objtool/klp: clone_inline_alternatives() breaks on shared
  text sections
- [Medium] objtool/klp: clone_inline_alternatives() collapses offset
  gaps
- [Medium] objtool/klp: interleaved reloc cloning shifts inline
  alternative offsets
- [Medium] objtool/klp: clone_inline_alternatives() breaks early on
  local labels
--

commit d608d0ad03b105634245236d4672aa45c142baec
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Clone inline alternative replacements

This commit adds an align parameter to elf_add_data() and introduces
clone_inline_alternatives() in klp-diff so that arm64 inline alternative
replacement blocks are cloned right after their owning function without
realignment.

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
Does clone_inline_alternatives() work for functions in shared text sections?

On arm64, alternative replacements are emitted into .subsection 1, which is
per ELF section rather than per function.  Explicit __section() attributes
such as __sched in kernel/sched/core.c override -ffunction-sections and put
multiple functions into one .sched.text section, with all subsection 0
functions first and all subsection 1 replacement blocks concatenated at the
end.

When cloning a non-last function in such a section, this loop hits the next
function (!next->fake) and breaks without cloning its alternatives.  Those
alternatives are later cloned by clone_special_sections() at an unrelated
aligned offset, so get_alt_insn() on arm64 rewrites PC-relative branches to
the wrong runtime target.

Conversely, when cloning the last function in the section, the loop walks
through all of .subsection 1 and clones fake symbols belonging to earlier
unchanged functions, pulling unrelated code and relocations into the
livepatch module.

[Severity: Medium]
Can a zero-length local label at the end of a function or between
alternatives make this loop break early?

Original ELF symbols such as Clang .Ltmp* / .Lfunc_end* labels or assembly
labels do not contain '$', so is_mapping_sym() returns false.  Because
__sym_insert() descends right on equal offsets and elf_add_symbol() links
each new symbol after rb_prev(), fake symbols created later by
create_fake_symbols() sort after pre-existing symbols at the same offset in
sec->symbol_list.

If a local label sits at patched_sym->offset + patched_sym->len or between
two alternative blocks, the loop hits !next->fake and breaks before visiting
the inline alternatives, leaving them to be cloned later at an unrelated
offset and breaking PC-relative branches in get_alt_insn().

> +		next->unalign =3D 1;
> +		if (!clone_symbol(e, next, true))
> +			return -1;
> +	}
> +
> +	return 0;
> +}

[Severity: Medium]
Does setting next->unalign =3D 1 silently collapse any offset gap between t=
he
function and its inline alternatives?

With align set to false, __clone_symbol() appends each fake symbol directly
at sec_size(out_sec) with zero padding.  Any intervening bytes between
patched_sym->offset + patched_sym->len and the first ANNOTATE_DATA_SPECIAL
block, or between consecutive blocks, are dropped without preserving the
input offset delta.

For example, a compiler constant pool under a $d mapping symbol is skipped
by is_mapping_sym(), and alternative_if emits .align 2 padding before
ANNOTATE_DATA_SPECIAL.  Collapsing that gap shifts the replacement block
relative to the cloned function and causes get_alt_insn() on arm64 to patch
PC-relative branches to the wrong address.  Preserving the exact input delta
(next->offset - patched_sym->offset), or checking that it matches after
cloning, would avoid this.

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
Can running clone_sym_relocs() before clone_inline_alternatives() shift the
inline alternatives' offsets?

clone_sym_relocs() calls clone_reloc(), which recursively invokes
clone_symbol() with data_too set for non-KLP relocations.  If patched_sym
has a non-KLP relocation targeting another symbol in the same section (such
as a .L* local symbol or another included function in a shared section),
__clone_symbol() appends that target to out_sec before
clone_inline_alternatives() runs.

The same interleaving occurs inside clone_inline_alternatives(), because it
calls full clone_symbol(e, next, true) on each fake symbol: a non-KLP
same-section relocation in an earlier alternative block appends its target
before later alternative blocks are emitted.

Any data inserted in between shifts the replacement blocks relative to the
function and corrupts PC-relative branches patched by get_alt_insn().
Emitting patched_sym and all of its inline alternative blocks via
__clone_symbol() before running clone_sym_relocs() on any of them would
preserve their relative offsets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D19
