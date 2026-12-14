Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234867;
	b=nzvbf1Kh8khMApJ3tUwp91fWzv0Kf6AxdjAOZ0q0shGRC088b9xNwgdn+jyNgUkSD9Sp
	 E5xtFBkkpFQBFV36rhbd8l0khWs/ToohqDSShQSD8SKeblwFa7FLonM+YvxGsScpN5H+/
	 BcRKBRxephmxGSSFLcDteIrcIhgRy99W2m3WSA7TL78Xq/ckA+OSTr7IEwsfWTmFe20yS
	 SEswq4cHXJHSUssiSzACBzPMU2pyIATQ8zoQHh0rRUEAVC68oOEwqw2ubq69X0maL37dR
	 df0Zpgt05Zjt8Wg66t3TkRPriSgkWzS8BRApcNPklIC3pUoYp4w9NsiUgRLtf4kzy2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234867;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Is7bHK8OKNZk/q+PsLCtx/oyYGzPIIsy/Z2LLuyRn4=;
	b=aqNA7mKBEvnbuAi2QkZyJmYoOIFDMr/+LbJOoxKb9gJq37h/lZAkK9l4FToZCPrSeJHG
	 B4VBkALC+B288y2LBqKMDo14SLKq1Md0qgSstZHOWrOQd/BaoUOIOOtl48MGLPllDqzVP
	 F7azLU6wPP31hHar2RMoTNldnx5pogppBkhOLVpAFZZGFFCTzbw6Mtzfoc7HyCPV2nbpM
	 LS4cIk0SIE2lLgrYUt6/wTGgPtIIyJxjjna56AqP67ZaHGwGfkglo9XDl0RR/JNcg1cUK
	 4DdKgiyyWI71r8NPndK/1HvgyXmSC23riH1ex4hQWz+IJ8QJMo8IE0oQtjvhfjkPYBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imw7HZ08;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48B34606A327
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=imw7HZ08
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734BE1F00936;
	Mon, 14 Dec 2026 07:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234867;
	bh=8Is7bHK8OKNZk/q+PsLCtx/oyYGzPIIsy/Z2LLuyRn4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=imw7HZ08UtRmWyd+N5FiMPzWNHHrR7eJ87K71I8AqzhJXK70DmLGTQ5eL03qGcbVJ
	 pmxOqlJh6lObd9PP7SsPosHa7OoZQuZlxdBKga30kk5KRf3egKilDSBaD45NESRfOb
	 mT82DVd8wcl9RghWgc3SZRJ0re1bEOr+ScTMlJD+v938H6xvOOH9KNhkZvOVsIw6on
	 iBkK3H6tplG5Hb+cMn+KIeZqUICmZvaYYQPwDdBZEyvsISgmW43f/KBQnfeYx16wRl
	 pf0fmlaokS4br1arOpsB8OFMu4kaucLiGnZVkBu2wETiHdo3CjfqgiuJHjbJ7iQxkH
	 5rxYw83Slrudg==
Message-ID: <sashiko-outbox-268038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 20/22] objtool/klp: Introduce objtool for arm64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072835.rWMZtxH5jEYgHUWNm3riy38nx3u0ycgfIgaZfmZAOqk@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072835.rWMZtxH5jEYgHUWNm3riy38nx3u0ycgfIgaZfmZAOqk@z>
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
Date: Mon, 14 Dec 2026 07:54:26 +0000

Thank you for your contribution! Sashiko AI review found 11 potential
issues to consider:
- [Medium] objtool/klp: read_pfe_offset() drops mixed BTI/non-BTI PFE
  entries on arm64
- [Medium] objtool/klp: clone_inline_alternatives() corrupts arm64 alt
  branch offsets
- [Medium] objtool/klp: clone_symbol() interleaves relocs before arm64
  inline alts
- [Medium] objtool/tests: missing arm64 FTRACE_CFLAGS breaks klp test
  fixtures
- [Medium] objtool/klp: mark_traceable_functions() ignores arm64 PFE
  sections
- [Medium] objtool/klp: checksum omits arm64 ALTERNATIVE_CB callback
  symbols
- [Low] objtool/arm64: arch_disas_info_init() passes zero
  bfd_mach_aarch64
- [Low] objtool/arm64: get_alt_entry() overreads 2-byte cpucap into
  alt->feature
- [Low] objtool/arm64: arch_decode_instruction() omits EM_AARCH64
  validation
- [Low] objtool/arm64: R_DATA64 and R_TEXT64 use 8-byte PREL64 instead
  of PREL32
- [Low] objtool/arm64: arch_reloc_size() omits R_AARCH64_ABS16
--

commit ce32a1bb0302c5c783de4802eb54afb21e59a9f7
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Introduce objtool for arm64

This commit adds basic arm64 architecture support to objtool for the
"objtool klp" subcommands and enables HAVE_OBJTOOL and HAVE_KLP_BUILD on
arm64.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 9b08b2457a555..13405fe6ecee6 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -212,9 +212,11 @@ config ARM64
>  	select HAVE_HW_BREAKPOINT if PERF_EVENTS
>  	select HAVE_IOREMAP_PROT
>  	select HAVE_IRQ_TIME_ACCOUNTING
> +	select HAVE_KLP_BUILD

[Severity: Medium]
Does enabling HAVE_KLP_BUILD break objtool klp diff on arm64 because
mark_traceable_functions() only inspects __mcount_loc?

On arm64, CONFIG_LIVEPATCH uses FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY,
so object files emit __patchable_function_entries rather than __mcount_loc.
Because mark_traceable_functions() in tools/objtool/klp-diff.c returns early
when __mcount_loc is absent, func->traceable stays 0 for every function and
validate_traceable_functions() rejects every changed function with "no ftra=
ce
call site, can't patch".

When adding __patchable_function_entries support there, note that arm64
objects can have multiple __patchable_function_entries sections and
cmd_klp_diff() currently only calls read_pfe_offset() on e.patched, not
e.orig.

>  	select HAVE_LIVEPATCH
>  	select HAVE_MOD_ARCH_SPECIFIC
>  	select HAVE_NMI
> +	select HAVE_OBJTOOL

[Severity: Medium]
Can read_pfe_offset() and convert_pfe_reloc() in tools/objtool/klp-diff.c
silently drop __patchable_function_entries entries when an arm64 object mix=
es
BTI and non-BTI functions?

With CONFIG_ARM64_BTI_KERNEL=3Dy and CONFIG_DYNAMIC_FTRACE_WITH_CALL_OPS=3D=
n (such
as with CONFIG_CFI=3Dy), functions with a BTI landing pad place their patch=
able
NOPs at func->offset + 4, while non-BTI functions place them at func->offse=
t.
read_pfe_offset() caches a single elf->pfe_offset from the first matching
relocation, and convert_pfe_reloc() requires an exact find_func_by_offset()
match after subtracting it.

For any function whose BTI state differs from the first one inspected,
convert_pfe_reloc() returns 1 and should_keep_special_sym() silently drops =
its
__patchable_function_entries entry, leaving the patched function unregister=
ed
with ftrace and unable to be patched again by later livepatches.

> diff --git a/tools/objtool/Makefile b/tools/objtool/Makefile
> index db99c4759b2c3..59bb8a3a05109 100644
> --- a/tools/objtool/Makefile
> +++ b/tools/objtool/Makefile
> @@ -11,6 +11,10 @@ ifeq ($(SRCARCH),loongarch)
>  	BUILD_ORC	   :=3D y
>  endif
> =20
> +ifeq ($(SRCARCH),arm64)
> +	ARCH_HAS_KLP :=3D y
> +endif

[Severity: Medium]
Will running the objtool klp test suite on arm64 fail because
tools/objtool/tests/lib.sh leaves FTRACE_CFLAGS empty for arm64?

lib.sh only populates FTRACE_CFLAGS when KLP_TEST_ARCH is x86, so arm64
fixtures are compiled without -fpatchable-function-entry=3D2 and emit no ft=
race
call sites.  Every generic klp diff test that modifies a function then fails
validate_traceable_functions().

[ ... ]

> diff --git a/tools/objtool/arch/arm64/decode.c b/tools/objtool/arch/arm64=
/decode.c
> new file mode 100644
> index 0000000000000..47658c76e1af0
> --- /dev/null
> +++ b/tools/objtool/arch/arm64/decode.c

[ ... ]

> +int arch_decode_instruction(struct objtool_file *file, const struct sect=
ion *sec,
> +			    unsigned long offset, unsigned int maxlen,
> +			    struct instruction *insn)
> +{
> +	u32 ins;
> +
> +	if (maxlen < 4) {
> +		ERROR_INSN(insn, "can't decode instruction");
> +		return -1;
> +	}

[Severity: Low]
Should arch_decode_instruction() check that file->elf->ehdr.e_machine is
EM_AARCH64, as the x86 and loongarch decoders do?

Without that check, an arm64 objtool binary silently decodes foreign ELF
objects whose .text size is a multiple of 4 bytes instead of rejecting them,
defeating the architecture-mismatch preflight check in
tools/objtool/tests/lib.sh:klp_preflight().

[ ... ]

> +unsigned int arch_reloc_size(struct reloc *reloc)
> +{
> +	switch (reloc_type(reloc)) {
> +	case R_AARCH64_ABS64:
> +	case R_AARCH64_PREL64:
> +		return 8;
> +	case R_AARCH64_PREL16:
> +		return 2;
> +	default:
> +		return 4;
> +	}
> +}

[Severity: Low]
Is R_AARCH64_ABS16 missing from the 2-byte case in arch_reloc_size()?

It currently falls through to default and returns 4, which would cause
create_fake_symbols() in tools/objtool/klp-diff.c to miscalculate the entry
size for any special section using 16-bit absolute relocations.

> +
> +#ifdef DISAS
> +int arch_disas_info_init(struct disassemble_info *dinfo)
> +{
> +	return disas_info_init(dinfo, bfd_arch_aarch64,
> +			       bfd_mach_arm_unknown, bfd_mach_aarch64,
> +			       NULL);
> +}
> +#endif /* DISAS */

[Severity: Low]
Doesn't disas_context_create() always fail on arm64 because bfd_mach_aarch64
is defined as 0 in binutils bfd.h?

disas_context_create() in tools/objtool/disas.c treats dinfo->mach =3D=3D 0=
 as an
initialization error and warns "failed to init disassembly arch", disabling
--disas and other disassembly output on arm64.

[ ... ]

> diff --git a/tools/objtool/arch/arm64/include/arch/elf.h b/tools/objtool/=
arch/arm64/include/arch/elf.h
> new file mode 100644
> index 0000000000000..418b90885c501
> --- /dev/null
> +++ b/tools/objtool/arch/arm64/include/arch/elf.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: GPL-2.0-or-later */
> +#ifndef _OBJTOOL_ARCH_ELF_H
> +#define _OBJTOOL_ARCH_ELF_H
> +
> +#define R_NONE		R_AARCH64_NONE
> +#define R_ABS64		R_AARCH64_ABS64
> +#define R_ABS32		R_AARCH64_ABS32
> +#define R_DATA32	R_AARCH64_PREL32
> +#define R_DATA64	R_AARCH64_PREL64
> +#define R_TEXT32	R_AARCH64_PREL32
> +#define R_TEXT64	R_AARCH64_PREL64

[Severity: Low]
Should R_DATA64 and R_TEXT64 be R_AARCH64_PREL32 rather than
R_AARCH64_PREL64?

The 32/64 suffix selects the ELF class, not an 8-byte relocation width.  The
site-section generators in tools/objtool/check.c (such as
create_cfi_sections()) allocate 4-byte entries and call
elf_init_reloc_text_sym(), so emitting 8-byte R_AARCH64_PREL64 relocations
would overwrite adjacent entries and overflow past the end of the section if
those options are used on arm64.

> +
> +#define ARCH_HAS_INLINE_ALTS 1

[Severity: Medium]
Can defining ARCH_HAS_INLINE_ALTS corrupt arm64 alternative branch targets
when clone_inline_alternatives() shifts the distance between a function and
its .subsection 1 replacement block?

At module load time, get_alt_insn() in arch/arm64/kernel/alternative.c
computes the branch destination from altinsnptr + offset, so the byte offset
between a function and its inline alternative must stay identical.  In a
multi-function section such as .sched.text, .subsection 1 places all
replacement blocks after all .subsection 0 functions; because
clone_inline_alternatives() in tools/objtool/klp-diff.c breaks on the next
non-fake symbol, patching any function before the last skips its alternative
and lets clone_special_sections() append it without the intervening functio=
ns,
corrupting the patched branch target.

Even in a single-function section, setting next->unalign =3D 1 drops any pa=
dding
or literal-pool gap between the end of patched_sym and next->offset, which
similarly shifts altinsnptr and corrupts branch offsets.

[Severity: Medium]
Won't clone_symbol() in tools/objtool/klp-diff.c also displace arm64 inline
alternatives by interleaving referenced same-section symbols before them?

clone_symbol() calls clone_sym_relocs(e, patched_sym) before
clone_inline_alternatives(e, patched_sym).  If the patched function referen=
ces
another included symbol in the same text section, clone_sym_relocs() appends
that symbol into out_sec right after the function, shifting the inline
alternative blocks cloned afterward and causing get_alt_insn() to patch a
wrong branch target into kernel text.

Calling clone_symbol() per fake symbol inside clone_inline_alternatives() h=
as
the same ordering issue if an earlier alternative references another symbol=
 in
the same section before later alternatives are appended.

> diff --git a/tools/objtool/arch/arm64/include/arch/special.h b/tools/objt=
ool/arch/arm64/include/arch/special.h
> new file mode 100644
> index 0000000000000..8ae804a83ea49
> --- /dev/null
> +++ b/tools/objtool/arch/arm64/include/arch/special.h

[ ... ]

> +#define ALT_ENTRY_SIZE 12
> +#define ALT_ORIG_OFFSET 0
> +#define ALT_NEW_OFFSET 4
> +#define ALT_FEATURE_OFFSET 8
> +#define ALT_ORIG_LEN_OFFSET 10
> +#define ALT_NEW_LEN_OFFSET 11

[Severity: Low]
Does get_alt_entry() in tools/objtool/special.c overread arm64's 2-byte cpu=
cap
field into alt->feature?

struct alt_instr on arm64 places u16 cpucap at offset 8 followed by orig_len
and alt_len at offsets 10 and 11, but get_alt_entry() unconditionally copies
sizeof(alt->feature) (4 bytes) without byte-swapping.  This leaks orig_len =
and
alt_len into the upper 16 bits of alt->feature on little-endian hosts (and
byte-swaps cpucap on big-endian cross-build hosts), polluting function
checksums and causing disas.c to interpret those bytes as x86 alternative
flags.

> diff --git a/tools/objtool/arch/arm64/special.c b/tools/objtool/arch/arm6=
4/special.c
> new file mode 100644
> index 0000000000000..5a6424a59e1c5
> --- /dev/null
> +++ b/tools/objtool/arch/arm64/special.c
> @@ -0,0 +1,30 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +#include <objtool/special.h>
> +
> +/*
> + * On arm64 a zero-length replacement means the alternative has a callba=
ck,
> + * whose address is stored in the replacement offset.  It must be preser=
ved.
> + */
> +bool arch_alt_ignore_new_reloc(struct section *sec, unsigned long offset)
> +{
> +	return false;
> +}

[Severity: Medium]
Is the callback target symbol of arm64 ALTERNATIVE_CB entries omitted from
function checksums during objtool klp checksum?

Although arch_alt_ignore_new_reloc() preserves the callback relocation at
ALT_NEW_OFFSET when cloning, get_alt_entry() in tools/objtool/special.c ski=
ps
reading new_reloc whenever entry->group is true and alt->new_len is 0.
handle_group_alt() then substitutes a synthetic fake NOP that
checksum_update_insn() in tools/objtool/klp-checksum.c skips via insn->fake,
so changing only the callback symbol of an ALTERNATIVE_CB site produces an
identical checksum and causes objtool klp diff to silently omit the changed
function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D20
