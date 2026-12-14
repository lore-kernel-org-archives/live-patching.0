Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234909;
	b=3DE0fSqsg/EqM/scgyTpI6qpUYdhaxp/ULriNrR1s4qOrN8Q1YxaWTjjelGHHVr7L9vx
	 cahGwFowDh17xuemPp3g2VqbzbsQ2mdDonajNTKgLz2AZpr/EV0VKyaL8aw1mjmbnhEPB
	 +Fp8H43HLwC09XR3Zj6shA8N0g90vjQXKEAYmwsYEzElT9IhrRpZTtsKqpzmZ0kwPlkvS
	 4S1Uhts5/4T7xMLy0koQZhVUNg3Y06vnqpaNHGe0QSjXf8mcSSHnYTuM7z3LuxUNfierG
	 NU4oXG8ZZV6zxoXJa8+C5Yn6uZkdO/HBb2dWVmmhfA2M10EcsL0lYnh7P7+2h0pB93g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cuMwyRjo5YdK763fpq2ZkXmHzvGFRWG3siw4h+URRX8=;
	b=tuvYdVBB7IXc8TwsVylAawZqc2irnJsTAFci1YmxPsYvnyzqjegC8iSXcTGyysRLA+oc
	 tl/Q7ZNCYVDSArJA3Kz1vzsuWtNlbpS5rvXeFG+Z/srmXrFV+PmlFM0/2sA3xGDAwE3Cp
	 U218H+T4niOor0oplPnTgUV/pp9xWDMPgsmVPhv4H5nq4ISx9jHeTnNotYxJN9IY3pdsA
	 1L2zqJccDOPktF5dKuPVGo3a/KKyqOZsqSU5sabybAQvZkTQx44cCoylQY5E23ms41yTG
	 aIozLVNUX264Y7a21DzXR9rAcB+1C2gwr9l/Pl5UHnXSxV7OzoE4BrhOGeTbXv9II2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0xl9hqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02598606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:55:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0xl9hqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39C1F1F01564;
	Mon, 14 Dec 2026 07:55:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234908;
	bh=cuMwyRjo5YdK763fpq2ZkXmHzvGFRWG3siw4h+URRX8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E0xl9hqTK8m1Y0X1uMRIl/X72GOhsZyO96UEryg0EPYSH+yjsX7Sxsm5RbpbjkB6Q
	 EYyWxFYcROZTsUP6gaVSzKnTSQbLSax9LevbwVQXq6OZs8x6HNvsq90AGoxoJb45bf
	 n/tyeRN3WTOwAjlAzesZNM62hANOw1ddQIFj+9rR2cj+v4FpYUGeJOGUzs98LLsxEs
	 XYR8rPEITvh46OW7q0DvLrQDGGIAjXeAirXboIUNRRF0PDkfiVQqXyblAVnPaueMe0
	 yBY5oKNQyKu5FlX9ODY/HuWT+skci+4VIywIwUicwREJX+2BwTI6exwCZ+CF1M0cpw
	 3HQ6c4BOS4NMg==
Message-ID: <sashiko-outbox-268040@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 16/22] objtool/klp: Add arm64 support for prefix/PFE
 detection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072831.DM-thPcBoa4lZ6IT3x1QN3N2mt9K5n3iZ9rSpoeebyk@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072831.DM-thPcBoa4lZ6IT3x1QN3N2mt9K5n3iZ9rSpoeebyk@z>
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
Date: Mon, 14 Dec 2026 07:55:07 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] objtool/klp: mark_traceable_functions() ignores
  __patchable_function_entries
- [Medium] objtool/klp: global pfe_offset in convert_pfe_reloc() drops
  mixed-BTI entries
- [Medium] objtool/klp: inaccurate kCFI $d and CALL_OPS prefix detection
  in func_pfx_size()
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() fails
  out-of-bounds section relocs
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() regresses x86_64
  PC32 decode
- [Medium] objtool/klp: clone_sym_relocs() drops relocations in cloned
  function prefix
- [Low] objtool/klp: create_fake_symbols() fails or OOB-reads empty PFE
  sections
- [Low] objtool/klp: read_pfe_offset() misses R_NONE and fails on
  symbolless PFE
--

commit 615d6b17090d7cfb36643fae34f5db730ac957af
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Add arm64 support for prefix/PFE detection

This commit adds arm64 support in objtool klp diff for detecting function
prefix areas (for kCFI and ftrace call ops) and handling
__patchable_function_entries sections.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index b5010ac738dd9..6c15222864a73 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> +static int read_pfe_offset(struct elf *elf)
> +{
> +	bool has_pfe =3D false;
> +	struct section *sec;
> +
> +	if (__is_defined(ARCH_HAS_PREFIX_SYMBOLS))
> +		return 0;
> +
> +	for_each_sec(elf, sec) {
> +		struct reloc *reloc;
> +
> +		if (strcmp(sec->name, "__patchable_function_entries"))
> +			continue;
> +		if (!sec->rsec)
> +			continue;
> +
> +		has_pfe =3D true;
> +
> +		for_each_reloc(sec->rsec, reloc) {
> +			unsigned long target =3D reloc->sym->offset + reloc_addend(reloc);
> +			struct symbol *func;
> +
> +			/* arm64 func */
> +			func =3D find_func_containing(reloc->sym->sec, target);
> +			if (func) {
> +				elf->pfe_offset =3D target - func->offset;
> +				return 0;
> +			}
> +
> +			/* arm64 CALL_OPS */
> +			func =3D find_func_by_offset(reloc->sym->sec, target + 8);
> +			if (func) {
> +				elf->pfe_offset =3D -8;
> +				return 0;
> +			}
> +		}
> +	}
> +
> +	if (has_pfe) {
> +		ERROR("can't find __patchable_function_entries offset");
> +		return -1;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can read_pfe_offset() misdetect elf->pfe_offset if an R_NONE relocation
appears before valid entries?  Unlike convert_reloc_sym(), this loop does n=
ot
skip reloc_type(reloc) =3D=3D R_NONE, so a disabled relocation referencing =
offset
0 can match find_func_containing() and lock elf->pfe_offset to 0 on BTI (+4)
or CALL_OPS (-8) builds.

Also, because has_pfe is set whenever sec->rsec is non-NULL, an object whose
__patchable_function_entries only contains symbolless entries (such as remo=
ved
weak functions or syscall -ENOSYS stubs) causes cmd_klp_diff() to fail with=
 -1
before mark_changed_functions(), even when no functions changed.

[ ... ]

> +static unsigned long func_pfx_size(struct elf *elf, struct symbol *func)
> +{
> +	if (__is_defined(ARCH_HAS_PREFIX_SYMBOLS))
> +		return 0;
> +
> +	/* arm64 kCFI $d data mapping symbol */
> +	if (func->offset >=3D 4 &&
> +	    find_data_mapping_sym(func->sec, func->offset - 4))
> +		return 4;
> +
> +	/* arm64 CALL_OPS (mutually exclusive with kCFI) */
> +	if (elf->pfe_offset < 0 && func->offset >=3D -elf->pfe_offset)
> +		return -elf->pfe_offset;
> +
> +	return 0;
> +}

[Severity: Medium]
Can find_data_mapping_sym(func->sec, func->offset - 4) miss a kCFI type hash
in a multi-function text section?  Under AAELF64 mapping symbol rules, $d a=
nd
$x mark persistent state transitions rather than per-word annotations, so i=
f a
preceding function ends with an inline literal pool already in $d state, no
new $d symbol is emitted at func->offset - 4.  Omitting the 4-byte kCFI hash
causes a runtime kCFI trap on indirect calls to the livepatched function.

Conversely, without CONFIG_CFI, a preceding function ending with a 4-byte $d
literal pool at func->offset - 4 falsely matches and gets copied as a prefi=
x.

In the CALL_OPS branch, returning -elf->pfe_offset whenever func->offset >=
=3D 8
does not check whether func actually has a __patchable_function_entries ent=
ry,
so cloned notrace functions copy 8 preceding bytes from the section as a bo=
gus
prefix.

[ ... ]

> @@ -348,6 +441,9 @@ static bool is_special_section(struct section *sec)
>  		"__ex_table",
>  		"__jump_table",
>  		"__mcount_loc",
> +#ifndef ARCH_HAS_PREFIX_SYMBOLS
> +		"__patchable_function_entries",
> +#endif

[Severity: Low]
Does adding __patchable_function_entries to specials[] expose empty or
relocation-less PFE sections to create_fake_symbols()?  While
read_pfe_offset() skips sections with !sec->rsec, create_fake_symbols()
aborts with an error when sec->rsec is NULL.  If sec->rsec exists with zero
entries and sh_entsize =3D=3D 0, create_fake_symbols() also passes the
zero-element calloc() buffer sec->rsec->relocs to arch_reloc_size(), causing
an out-of-bounds read or NULL pointer dereference.

[ ... ]

> @@ -950,17 +1046,22 @@ static struct symbol *__clone_symbol(struct elf *e=
lf, struct symbol *patched_sym
>  			void *data =3D NULL;
>  			size_t size;
> =20
> +			/* Clone (non-x86) function prefix area */
> +			pfx_size =3D is_func_sym(patched_sym) ? func_pfx_size(elf, patched_sy=
m) : 0;
> +
>  			/* bss doesn't have data */
>  			if (patched_sym->sec->data && patched_sym->sec->data->d_buf)
> -				data =3D patched_sym->sec->data->d_buf + patched_sym->offset;
> +				data =3D patched_sym->sec->data->d_buf + patched_sym->offset - pfx_s=
ize;
> =20
>  			if (is_sec_sym(patched_sym))
>  				size =3D sec_size(patched_sym->sec);
>  			else
> -				size =3D patched_sym->len;
> +				size =3D patched_sym->len + pfx_size;
> =20
>  			if (!elf_add_data(elf, out_sec, data, size))
>  				return NULL;
> +
> +			offset +=3D pfx_size;
>  		}
>  	}

[Severity: Medium]
Does clone_sym_relocs() drop relocations inside the cloned function prefix?
__clone_symbol() copies the raw bytes from patched_sym->offset - pfx_size,
but clone_sym_relocs() still only clones relocations in [patched_sym->offse=
t,
patched_sym->offset + patched_sym->len).  On arm64 with CONFIG_CFI,
SYM_TYPED_FUNC_START assembly functions emit an R_AARCH64_ABS32 relocation =
to
__kcfi_typeid_<name> at func->offset - 4, so dropping it leaves the cloned
4-byte kCFI hash zeroed and triggers a runtime kCFI trap on indirect calls.

[ ... ]

> @@ -1276,21 +1377,41 @@ static int convert_reloc_sym_to_secsym(struct elf=
 *elf, struct reloc *reloc)
>  	return 0;
>  }
> =20
> +/*
> + * __patchable_function_entries relocs point to the patchable entry NOPs,
> + * which are at 'pfe_offset' bytes from the function symbol.
> + *
> + * Some entries (e.g., removed weak functions, syscall -ENOSYS stubs) do=
n't
> + * have a corresponding function symbol.  Skip those with a return value=
 of 1.
> + */
> +static int convert_pfe_reloc(struct elf *elf, struct reloc *reloc)
> +{
> +	struct symbol *func;
> +
> +	func =3D find_func_by_offset(reloc->sym->sec,
> +				   reloc->sym->offset +
> +				   reloc_addend(reloc) - elf->pfe_offset);
> +	if (!func)
> +		return 1;
> +
> +	reloc->sym =3D func;
> +	set_reloc_sym(elf, reloc, func->idx);
> +	set_reloc_addend(elf, reloc, elf->pfe_offset);
> +	return 0;
> +}

[Severity: Medium]
Will subtracting a single global elf->pfe_offset drop PFE entries on arm64
builds with CONFIG_ARM64_BTI_KERNEL and CONFIG_DYNAMIC_FTRACE_WITH_ARGS
(without CALL_OPS, such as when CONFIG_CFI is enabled)?

In those objects, functions with a leading BTI C have their PFE relocation =
at
func + 4 while non-BTI functions have it at func + 0 in the same file.
Because read_pfe_offset() locks elf->pfe_offset to the first matching entry,
any cloned function with the other layout misses find_func_by_offset() and
its __patchable_function_entries entry is silently dropped, leaving the
livepatched function untraceable.  For non-negative offsets, using
find_func_containing() and setting the addend to target - func->offset would
handle both layouts.

>  /* Return -1 error, 0 success, 1 skip */
>  static int convert_reloc_secsym_to_sym(struct elf *elf, struct reloc *re=
loc)
>  {
>  	struct symbol *sym =3D reloc->sym;
>  	struct section *sec =3D sym->sec;
> =20
> +	if (!strcmp(reloc->sec->name, ".rela__patchable_function_entries"))
> +		return convert_pfe_reloc(elf, reloc);
> +
>  	if (!is_sec_sym(sym))
>  		return 0;
> =20
> -	/* If the symbol has a dedicated section, it's easy to find */
> -	sym =3D find_symbol_by_offset(sec, 0);
> -	if (sym && sym->len =3D=3D sec_size(sec))
> -		goto found_sym;
> -
> -	/* No dedicated section; find the symbol manually */
>  	sym =3D find_symbol_containing_inclusive(sec, arch_adjusted_addend(relo=
c));

[Severity: Medium]
Does removing the dedicated-section fast path regress out-of-bounds addends
against single-symbol sections?  Under -ffunction-sections -fdata-sections,
compiler optimizations that emit a negative or past-end addend (such as
arr - 1) previously resolved directly to the sole symbol in the section.
With find_symbol_containing_inclusive(), those addends return NULL, aborting
cmd_klp_diff() with -1 on .data/.bss/.text sections or leaving an uncorrela=
ted
STT_SECTION symbol on .rodata sections and breaking pointer identity.

[Severity: Medium]
Does removing this fast path also introduce an x86_64 build-time performance
regression?  Previously, dedicated single-symbol sections resolved in O(1)
without calling arch_adjusted_addend().  Now every R_X86_64_PC32
section-symbol relocation in cloned text sections calls arch_adjusted_adden=
d()
-> scan_for_insn(), linearly decoding instructions from offset 0 of
reloc->sec->base on every relocation, which becomes quadratic in merged
vmlinux.o text sections.

[ ... ]

> @@ -2297,6 +2436,9 @@ int cmd_klp_diff(int argc, const char **argv)
>  	if (read_sym_checksums(e.patched))
>  		return -1;
> =20
> +	if (read_pfe_offset(e.patched))
> +		return -1;
> +
>  	if (correlate_symbols(&e))
>  		return -1;

[Severity: Medium]
Does validate_traceable_functions() still abort on every changed arm64
function?  mark_traceable_functions(e->orig) only inspects __mcount_loc, but
arm64 livepatch builds select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY and
emit __patchable_function_entries instead, leaving traceable =3D=3D 0 for e=
very
function in e->orig and failing with "no ftrace call site, can't patch".

In addition, read_pfe_offset() is only called on e.patched and not e.orig,
which mark_traceable_functions() will need when scanning all
__patchable_function_entries sections with negative CALL_OPS offsets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D16
