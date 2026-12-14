Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234915;
	b=xMqC8tEEH7Y3JPMhZFRR4IfN5oX0ekfiiSbf8UY3r+JmU+LS6Wlht4fL+vRJKKEnSfAi
	 dM4W/YiqCRCZCjb+/ShleTQjEWYxRYlf4UlGSh5VQQxR5EgMSGFw5a+i23wu+wjqq3v/l
	 tDKjeTQl8gahLZ1WIce8pHdtBPDcxyEEW78iOz9j9zVnIREtCltAPepgE+6xGPAngnMR2
	 9TgW8nqLX1FWcsVBGuB7KOJ81hNNenseQmYbpusqr5rTc5JRaQFqFDTK+zEoMgapyovV1
	 8SkpKVSLpIPYeoxcpcFFG3Nh16u6MBciqyDjQcQ/taPX30u6mlq2V2+T7UyupB8eFnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234915;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PoJGhqVFd+SbiY2WbQcYlrpkdUHDsFqkNYC4VDA1Z+g=;
	b=ioCsSkV/kOCq56OozwPYRFNrpv0FCtTDqjsQVXPVQ3MPWtkPEFt2Ews0Lk8762hn/1uN
	 80pBERmfRJr2bYcgitRcXpM/6jlF2jdYJ2ayXYXvdGxkYPU1kfeecmvNMBuGYcVxD5azQ
	 ecng/RplWp/wBLjghh/4Ot7QGwGrnh6bur0GW+HzmXKGJ76WutsiqjxXRwkko+yDdiCDF
	 1hV9BLImCJSLopQJoe+OleK7SWiK6tWkz8S6izIEmhtBzFy8SDJpFc8wBT806jn67Ioi9
	 Wge/F9G3CaLQOLLj1ryfSXLNU3xfFbcnH5cY3XvAbwMk5cKU/gh5VtyWfP331ag4YCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5QXtwST;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F0F2606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5QXtwST
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DC861F00936;
	Mon, 14 Dec 2026 07:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234914;
	bh=PoJGhqVFd+SbiY2WbQcYlrpkdUHDsFqkNYC4VDA1Z+g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N5QXtwSTnoPk2AE5/0oR9AOdqbmNnwoLk4wWeUSJUj2TGc1V7pL1GZfLl+DgSYkdk
	 D7h5RtQ6lp/tRQ+keAAYFZUjg7qw7YBgti6qcs3cUdq50+x8hGzVr6VN5tHA69J2HD
	 1i3wGksrNj5GGqfqgU0PBU4GqJPdkkzBYgJDBaz8AyhlTiyuRMB4+yt7xQUDXvVuSP
	 0LQs+xD/j3NOtxWZ8c36tWqe8UrnuQBFdJ5haXmOS6tlax+KbQ7FeewOw+E3DzRkZq
	 8p/WSmfvb6fBUQfGCg5Gj3FW0AGC3a3WUS9sKWnfW09KIUF/FIre+rXGwTGOUvTj69
	 hwN+vxbylX/cw==
Message-ID: <sashiko-outbox-268041@kernel.org>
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
In-Reply-To: <c493962ac97a361fb48bf1cfa700b6f9bf02c1c8.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <c493962ac97a361fb48bf1cfa700b6f9bf02c1c8.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:55:13 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] objtool/klp: mark_traceable_functions() ignores arm64 PFE
  sections
- [Medium] objtool/klp: single pfe_offset breaks mixed BTI functions on
  arm64
- [Medium] objtool/arm64: ALTERNATIVE_CB callbacks omitted from function
  checksums
- [Medium] objtool/klp: ARCH_HAS_INLINE_ALTS fails to preserve arm64 alt
  offsets
- [Low] objtool/arm64: arch_decode_instruction() omits e_machine
  validation
- [Low] objtool/arm64: arch_reloc_size() and arch_pc_relative_reloc()
  omit relocs
- [Low] objtool/arm64: get_alt_entry() over-reads 2-byte
  alt_instr.cpucap as u32
--

commit dff5100b7b6d4a3c1c4d00b12bf803507ce48782
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Introduce objtool for arm64

This commit adds basic arm64 support to objtool for the "objtool klp"
subcommands, enabling HAVE_KLP_BUILD and HAVE_OBJTOOL on arm64.

> diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
> index 9b08b2457a555..13405fe6ecee6 100644
> --- a/arch/arm64/Kconfig
> +++ b/arch/arm64/Kconfig
> @@ -212,9 +212,11 @@ config ARM64
>  	select HAVE_HW_BREAKPOINT if PERF_EVENTS
>  	select HAVE_IOREMAP_PROT
>  	select HAVE_IRQ_TIME_ACCOUNTING
> +	select HAVE_KLP_BUILD
>  	select HAVE_LIVEPATCH
>  	select HAVE_MOD_ARCH_SPECIFIC
>  	select HAVE_NMI
> +	select HAVE_OBJTOOL
>  	select HAVE_PERF_EVENTS
>  	select HAVE_PERF_EVENTS_NMI if ARM64_PSEUDO_NMI
>  	select HAVE_PERF_REGS

[Severity: Medium]
Does objtool klp diff fail on every changed function on arm64 because
mark_traceable_functions() only scans __mcount_loc?

Livepatch-capable arm64 builds use FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENT=
RY
and emit __patchable_function_entries instead of __mcount_loc.
mark_traceable_functions() returns early and leaves sym->traceable unset,
causing validate_traceable_functions() to abort on every changed function.

Handling __patchable_function_entries in mark_traceable_functions() also
needs read_pfe_offset(e.orig) (currently only called on e.patched) and
adjusting targets by -elf->pfe_offset for CONFIG_DYNAMIC_FTRACE_WITH_CALL_O=
PS.
Separately, tools/objtool/tests/lib.sh only sets FTRACE_CFLAGS for x86.

[Severity: Medium]
Can a single file-wide elf->pfe_offset drop __patchable_function_entries
records on arm64 when CONFIG_ARM64_BTI_KERNEL is enabled without
CONFIG_DYNAMIC_FTRACE_WITH_CALL_OPS?

Under that configuration (for example with CONFIG_CFI=3Dy), indirect-call
targets start with BTI C (PFE offset +4), while other static functions omit
BTI C (offset +0).

read_pfe_offset() records only the first matching offset, so
convert_pfe_reloc() fails find_func_by_offset() for functions with the other
offset and silently drops their __patchable_function_entries entries.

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
Should arch_decode_instruction() verify that file->elf->ehdr.e_machine is
EM_AARCH64, as x86 and loongarch do?

Without that check, an arm64 objtool silently mis-decodes foreign ELF objec=
ts
as 4-byte AArch64 instructions, which breaks the cross-build preflight check
in tools/objtool/tests/lib.sh:klp_preflight().

[ ... ]

> +bool arch_pc_relative_reloc(struct reloc *reloc)
> +{
> +	switch (reloc_type(reloc)) {
> +	case R_AARCH64_PREL64:
> +	case R_AARCH64_PREL32:
> +	case R_AARCH64_PREL16:
> +	case R_AARCH64_LD_PREL_LO19:
> +	case R_AARCH64_ADR_PREL_LO21:
> +	case R_AARCH64_ADR_PREL_PG_HI21:
> +	case R_AARCH64_ADR_PREL_PG_HI21_NC:
> +	case R_AARCH64_JUMP26:
> +	case R_AARCH64_CALL26:
> +	case R_AARCH64_CONDBR19:
> +	case R_AARCH64_TSTBR14:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}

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

Returning 4 instead of 2 causes create_fake_symbols() in
tools/objtool/klp-diff.c to reject any unannotated special section using
R_AARCH64_ABS16.  In addition, arch_pc_relative_reloc() omits
R_AARCH64_MOVW_PREL_G0..G3 (including the _NC variants) and R_AARCH64_PLT32.

[ ... ]

> diff --git a/tools/objtool/arch/arm64/include/arch/elf.h b/tools/objtool/=
arch/arm64/include/arch/elf.h
> new file mode 100644
> index 0000000000000..418b90885c501
> --- /dev/null
> +++ b/tools/objtool/arch/arm64/include/arch/elf.h

[ ... ]

> +#define ARCH_HAS_INLINE_ALTS 1

[Severity: Medium]
Does enabling ARCH_HAS_INLINE_ALTS fail to preserve the relative offset
between a cloned function and its inline alternative replacement block?

In tools/objtool/klp-diff.c:clone_symbol(), clone_sym_relocs() runs before
clone_inline_alternatives(), so a same-section relocation target can be
emitted between patched_sym and its inline alternatives.

In clone_inline_alternatives(), sec_for_each_sym_continue() also breaks on
the next real function in shared sections (such as .sched.text) where
.subsection 1 follows all functions, and setting next->unalign =3D 1 drops =
any
padding or literal-pool gap before the alternative block.

Because arch/arm64/kernel/alternative.c:get_alt_insn() adjusts PC-relative
branches using the replacement's offset, shifting the block causes runtime
alternative patching to rewrite branches to wrong targets.

[ ... ]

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
Will get_alt_entry() in tools/objtool/special.c over-read arm64's 2-byte
alt_instr.cpucap field as a 4-byte unsigned int?

get_alt_entry() copies sizeof(alt->feature) bytes from offset +
entry->feature without width or endianness handling, pulling orig_len and
alt_len into alt->feature.  disas_alt_name() then misinterprets those upper
bytes as alternative flags, and big-endian hosts byte-swap cpucap.

[ ... ]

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
Are ALTERNATIVE_CB callback symbols omitted from function checksums on arm6=
4?

When alt->new_len is 0, get_alt_entry() in tools/objtool/special.c skips the
replacement relocation and checksum_update_insn() skips the synthetic fake
NOP.  Changing only an ALTERNATIVE_CB callback symbol therefore yields the
same checksum and is silently missed by objtool klp diff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D20
