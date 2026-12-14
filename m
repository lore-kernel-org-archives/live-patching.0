Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234948;
	b=WZrGYzelnj/oBqzSyzXcQg682KDQjVOS1L/aCUkwTwVkSk9NZ8QWbSnQxNnkDa1T1M2G
	 Rynt84h1uyau952k4pLwfKsg7GX3HLZ9rD1b8QJYFR1oJjl8KYbdMSONMNip2EwDmuJCs
	 0/A+BpFaXS5mjqz33aJsJ4HQtaXA7/UTvn9z75SaSrewXOOhJGvIt78ihdUZhtCrf7YTk
	 mPHl/cN8XCzrCAEj/BSgI8pQaC1xqsVfrMWAYVTdAAu4IGZ+89LcRwYlt8zbGVxzVWtRj
	 jhnMLaEDYZgOSbdolXtc/iJEo7eaESSlOAPYF57UnAAGVp/8gGQtv7jJK89l4F0aSKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234948;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YqT2BheC9PualxWFkvAZhe+pxqgYzJ1wHgOptUhsx84=;
	b=AP/mPm2dmpmeCiv4ke+jey+rVMS42KxUYf9yliZpG+Yc56jd+MTuJGiq8TSx6fCcZQrk
	 DE+4K5nc8/xMaVtUSHrKlemFZjaL78zHJ7/HyPDK+3VDbp9G7IspiVLTXFwoJDyoP5NLX
	 WdivnLsAPYETaEdVOrt6VnMt81lLoJdEsehxTxgZQtZglUpDV2EJrev1/skzSiwtKEFpR
	 ftx8imRva7huf4d6WUUH5fUFTCoNYLNCIMveS9QZM4w8eCFfNBK6TvXKmgwrdwCrG1s8x
	 jNbkISeemySCNp2MCVirtxtfcNXVi46SRQIoc1yE/OLaYtLdp4Xgsfn3VQ9bX6yQD+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqlTIt6I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71087606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HqlTIt6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 673751F00936;
	Mon, 14 Dec 2026 07:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234948;
	bh=YqT2BheC9PualxWFkvAZhe+pxqgYzJ1wHgOptUhsx84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HqlTIt6IVy0CB7lkUYu3qS3qii0aFySe4V3X8MHn2+iBi5opsH8YIYSX8FFRgBgbY
	 Hzkn7sJ2bv4M5AOOKe2RK/bWj95Qv2Uol+znNA3it5kL9FTyVSkRRSBmPpPDY6FXu3
	 2cjBq+qw9GkD4e1lz8XqARpv1tifBBIon7kzG83/NygX/9DuUUuCXd/sdDVCKj9uTB
	 JrJmDyRUfiGUzyFJRUYWe+Uwn0eY9czKd002i2JIRec2jGifmWmDTbpQXpIkypCxbS
	 xTgD153wl/btoPPpH/lO0cDSUWsQpufSfcgZzLdiygZd0B9IhkgPU99GYfW7s2cbld
	 lwvriXvINJE/w==
Message-ID: <sashiko-outbox-268044@kernel.org>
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
In-Reply-To: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:55:46 +0000

Thank you for your contribution! Sashiko AI review found 10 potential
issues to consider:
- [Medium] objtool/klp: mark_traceable_functions() ignores
  __patchable_function_entries
- [Medium] objtool/klp: single file-wide pfe_offset drops PFE entries
  under arm64 BTI
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() fails on
  out-of-range section addends
- [Medium] objtool/klp: func_pfx_size() misses arm64 kCFI prefix inside
  prior $d region
- [Medium] objtool/klp: clone_sym_relocs() drops relocs in non-x86
  function prefix area
- [Low] objtool/klp: __clone_symbol() misaligns function entry when
  sh_addralign > pfx
- [Low] objtool/klp: func_pfx_size() falsely detects prefixes on
  non-prefixed functions
- [Low] objtool/klp: PFE helpers match section 0 undef STT_FUNC for
  R_NONE/undef relocs
- [Low] objtool/klp: read_pfe_offset() aborts before checking for
  changed functions
- [Low] objtool/klp: convert_reloc_secsym_to_sym() drops x86
  dedicated-section fast path
--

commit d6c19be4aee4eebec2d7322937a1c6afd5f87e9c
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Add arm64 support for prefix/PFE detection

This commit adds arm64 support to objtool klp diff for detecting function
prefix areas (used by kCFI and ftrace with call ops) and extracting
__patchable_function_entries sections.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index b5010ac738dd9..6c15222864a73 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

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

[Severity: Medium]
Can a single file-wide elf->pfe_offset drop PFE entries on arm64 BTI
kernels?

With CONFIG_ARM64_BTI_KERNEL and CONFIG_DYNAMIC_FTRACE_WITH_ARGS (without
CALL_OPS, such as when CONFIG_CFI is enabled), indirect-call targets emit
BTI C at func+0 with the patchable NOPs at func+4, while functions without
BTI C place the NOPs at func+0.  read_pfe_offset() returns on the first
matching relocation, recording either 0 or 4 for the whole file.
convert_pfe_reloc() then requires an exact match at target - pfe_offset
and skips every function with the other layout, silently omitting its
__patchable_function_entries entry from the livepatch module.

[Severity: Low]
Could an R_NONE or undefined-symbol PFE relocation match an undefined
STT_FUNC symbol in section 0?

read_symbols() inserts all SHN_UNDEF symbols into section 0's symbol_tree
at offset 0 with length 0, and neither find_func_containing() nor
find_func_by_offset() filters out section 0.  If a PFE section starts with
an R_NONE or null-symbol relocation (e.g., from a discarded weak function)
and section 0 contains an undefined STT_FUNC symbol, read_pfe_offset()
matches it and sets elf->pfe_offset to 0 for the entire file.  For the
same reason, convert_pfe_reloc() can rewrite a non-R_NONE null-symbol PFE
relocation to an arbitrary undefined STT_FUNC symbol when pfe_offset is 0.
Skipping relocations with reloc_type(reloc) =3D=3D R_NONE or
is_undef_sym(reloc->sym) in both helpers would avoid this.

[ ... ]

> +	if (has_pfe) {
> +		ERROR("can't find __patchable_function_entries offset");
> +		return -1;
> +	}

[Severity: Low]
Should read_pfe_offset() abort here before cmd_klp_diff() checks whether
any functions changed?

__patchable_function_entries can legitimately hold entries without an
STT_FUNC symbol (such as overridden weak functions).  If an object's PFE
section contains only such entries, read_pfe_offset() fails even when the
object has no changed functions and mark_changed_functions() would
otherwise exit 0.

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

[Severity: Medium]
Can find_data_mapping_sym() miss an arm64 kCFI prefix when the preceding
bytes are already in a $d region?

Under the AArch64 ELF ABI, $d and $x mapping symbols mark state
transitions rather than individual words (as decode_instructions() tracks
in tools/objtool/check.c).  When a function in a shared text section
follows a preceding function's literal pool or jump table, the assembler
does not emit a second $d symbol at exact offset func->offset - 4.
func_pfx_size() then returns 0, __clone_symbol() omits the 4-byte kCFI
type hash, and an indirect call to the livepatched function traps with a
kCFI failure at runtime.

> +	/* arm64 CALL_OPS (mutually exclusive with kCFI) */
> +	if (elf->pfe_offset < 0 && func->offset >=3D -elf->pfe_offset)
> +		return -elf->pfe_offset;
> +
> +	return 0;
> +}

[Severity: Low]
Can func_pfx_size() falsely detect a prefix on non-prefixed functions in
shared text sections?

Neither branch verifies that the bytes before func->offset are outside a
preceding symbol or that func actually has a CALL_OPS PFE entry at
func->offset - 8.  In a CALL_OPS kernel, a non-traceable function at
offset >=3D 8 in a shared section (such as a .cold subfunction in
.text.unlikely, which elf_add_symbol() marks STT_FUNC) causes
__clone_symbol() to copy 8 bytes of the preceding function into the output
section.  Similarly, a 4-byte $d literal pool at the end of a preceding
function can trigger a false 4-byte kCFI prefix copy.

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

[Severity: Medium]
Does clone_sym_relocs() drop relocations inside this cloned prefix area?

clone_sym_relocs() still scans only [patched_sym->offset,
patched_sym->offset + patched_sym->len), ignoring relocations at
patched_sym->offset - pfx_size.  On arm64 with CONFIG_CFI, assembly
functions declared with SYM_TYPED_FUNC_START (such as aesbs_ecb_encrypt()
in arch/arm64/crypto/aes-neonbs-core.S) emit .4byte __kcfi_typeid_<name>
at func->offset - 4 as zero bytes with an R_AARCH64_ABS32 relocation.
Dropping that relocation leaves an unrelocated zero hash in the livepatch
module and causes a kCFI trap on indirect calls.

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

[Severity: Low]
Does adding pfx_size to offset misalign out_sym when sh_addralign exceeds
pfx_size?

elf_add_data() aligns the start of the copied prefix buffer to
out_sec->sh.sh_addralign, so offset +=3D pfx_size places the function entry
at pfx_size mod sh_addralign instead of 0 mod sh_addralign.  With
CONFIG_DEBUG_FORCE_FUNCTION_ALIGN_64B on arm64 (or any over-aligned
function where sh_addralign > pfx_size), this breaks the function's
alignment and shifts internally aligned literals or tables.

[ ... ]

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
Is removing the dedicated-section fast path a regression for relocations
with negative or past-the-end addends?

find_symbol_containing_inclusive() only matches offsets within [0,
sym->len].  For a static LIST_HEAD in a dedicated -fdata-sections section,
list_for_each_entry() can emit a section-symbol relocation with a negative
addend (-offsetof(struct item, list)), which wraps to a large unsigned
offset and now makes convert_reloc_secsym_to_sym() return -1 for non-empty
.data.*/.bss.* sections, aborting clone_sym_relocs().

[Severity: Low]
Does removing the dedicated-section fast path also cause a build-time
scaling regression on x86_64?

Every R_X86_64_PC32 relocation in a text section targeting a dedicated
single-symbol section now reaches arch_adjusted_addend() ->
scan_for_insn(), which decodes instructions linearly from offset 0 of the
text section up to reloc_offset(reloc) on each relocation, turning O(R)
conversion into O(R * offset).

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
Does validate_traceable_functions() still fail for every changed function
on arm64 livepatch kernels?

On arm64, CONFIG_LIVEPATCH depends on DYNAMIC_FTRACE_WITH_ARGS, which
unconditionally selects FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY and
disables all __mcount_loc emitters.  mark_traceable_functions() only scans
__mcount_loc and returns immediately when it is absent, leaving
func->traceable unset on every arm64 function so
validate_traceable_functions() rejects them all.  In addition,
read_pfe_offset() is only called on e.patched here and never on e.orig,
which mark_traceable_functions(e->orig) will also need for CALL_OPS PFE
relocations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D16
