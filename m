Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345308;
	b=rkecFuXtyUAff5Dtx/9Qq0YyYw/VjLyDWJIPKDeqtxHyp5UqX8Xcan1RwVqGzfe71ljU
	 rA2NZo/dK+OzT5CGQBjnpVIX+CzSVWkgq/y2UOxWGAyA8z+wS8yLi8872SKgGj6aet6IG
	 BUX4ahfm2/VXpUPCc5MRqsfffjCwkD9yti1Z64jXjOj3MrUpqG25SqMalqY2HTT3un5Oj
	 UXqw5JOUP3O+2ChGVyvuMzE36sq4DvvHJdeqIWOfoSAaNCzg6CoQ7BhN3BpIB308H9I8W
	 Z+ZanYSb4+SNaKA5uP1dDsTvyUubTR0nR1Si8Oo51SCUoSWmN8ygpRXkDMMkBXaOstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Of1KxptPsLJFdXhzRHa2ncnr97TJhfqhWey6l2kzRmo=;
	b=eTU2qgUiTQLZsWkf4Ms/0HwTYwRE8IsQIFePJtQDkFO26bFhQAsJD/8e5cHZiEKv43A9
	 SQskxr1RC9FZpZkvg2mu8LpeOlG3pqyBGGVaeYSXdm8lEtsjWC7oxhOEFA9p9C6nlC7ew
	 Y5r0jaQGbEOMPQVhIQ+/MFg/po4p3pZmKXYTqYJateyAK6txSThFe5fFRo/ACQdIy3XFD
	 oMLx+gzT04EivDiJN7ZgBA/hgnbnL+lCgxFHQOXO9fwBP9fqvtrF3nnfw4coKtoy9dQbD
	 YFOOFnlqIKsSjVGINwWO3hFAlRBTwOfJ071VKtX/5pXZ1jGPFrmGRJcaft4qnl4MEfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IA/8nHzV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89FD5606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IA/8nHzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F6E31F01564;
	Tue, 15 Dec 2026 14:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345308;
	bh=Of1KxptPsLJFdXhzRHa2ncnr97TJhfqhWey6l2kzRmo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IA/8nHzVmON8wQZwkFiUoFyl69W23UN90EhVrlENkQkWa2fAwWPqGN6izCPR9Oit4
	 fuRipkow+pxj1lv1bg4xD77bAA/QJLkVgSQapBeFK/u/uH+NQFTUm4fA4ct0W/zd4s
	 M4DfYIZW/w+oYzWZsuifu4aKUdWhIlLgooPDx2S5Xt9zKUvxtsC0eDQ89jcqHMlIwb
	 Udf3OVQA3B4f0xU2ZHGKW/GYs6F9tNzqnFrss77/x2Mz/Z1saAeq597EEvD0Z9ed+S
	 L8eOCRzg/3aK1dtvFo3xBjKmjyK6fQ9XVPoB7V7GYIG6SoAfc9gN4xLOWnZuZSyBOq
	 pgmoqnDkTr+Zg==
Message-ID: <sashiko-outbox-270831@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 01/19] objtool/klp: Convert local label references
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-2-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-2-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:35:07 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() mishandles
  non-text .L* labels
- [Medium] objtool/klp: missing arch_adjusted_addend() and s64 addend
  truncation
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() silently drops
  text .L* relocs
- [Low] objtool/klp: commit message misdescribes Clang .LJTI* section
  flags
- [Low] objtool/klp: missing Fixes trailer for .LJTI* and local-label
  bug fix
--

commit 51d0c29f66b584913bbb58e12392bbfd681ac159
Author: George Guo <guodongtai@kylinos.cn>

> objtool/klp: Convert local label references
>
> Some toolchains reference an object through a local assembler label (.L*)
> rather than a section symbol plus offset.  The assembler keeps the label
> because a "section + constant offset" reference would go stale under
> linker relaxation, while a symbol reference can be recomputed afterwards.
> Such labels are assembler-local, absent from kallsyms, and are never
> cloned into the livepatch object.
>
> Two toolchains hit this:
>
>   - GCC/GAS on LoongArch references special section entries (__ex_table,
>     __bug_table, __jump_table, .altinstructions) through local text
>     labels instead of a section symbol.
>
>   - Clang emits a switch jump table through a local label (.LJTI*) in a
>     SHF_MERGE|SHF_STRINGS .rodata section, where the table shares the
>     section with the livepatch's klp_func name strings.

[Severity: Low]
Is this description of the Clang jump table section accurate?

Any section with SHF_STRINGS matches is_uncorrelated_section() via
is_string_sec(), so convert_reloc_sym() dispatches it to
convert_reloc_sym_to_secsym() and never reaches
convert_reloc_secsym_to_sym().

clone_reloc() also treats SHF_STRINGS sections as NUL-terminated C strings,
and create_klp_sections() places klp_func name strings in .rodata.klp.str1.1
rather than plain .rodata.

> convert_reloc_secsym_to_sym() only handled the section symbol form and
> returned early for a label reference, so the label was never converted
> and the reference resolved incorrectly, with no error at build or load
> time:
>
>   - GCC: should_keep_special_sym() cannot correlate the entry with an
>     included function and silently drops it, so the livepatch module is
>     missing the patched function's __ex_table / __bug_table /
>     __jump_table entries.
>
>   - Clang: the jump table is not cloned, and its base label resolves into
>     the name strings that occupy the same offset; the switch's indirect
>     jump then lands on a wild address and the patched function oopses at
>     runtime.
>
> Redirect a local label reference off the label, mirroring the section
> symbol case:
>
>   - In a text section, to the containing function symbol.  A label with
>     no containing function symbol (e.g. hand-written asm in a plain .text
>     section) can't be correlated; skip it rather than failing, since such
>     entries belong to unchanged code and are dropped anyway.
>
>   - In a non-text section (e.g. the .rodata jump table), to the section
>     symbol plus the full offset.
>
> Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
> Suggested-by: Joe Lawrence <joe.lawrence@redhat.com>
> Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
> Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
> Signed-off-by: George Guo <guodongtai@kylinos.cn>

[Severity: Low]
This fixes a regression in Clang .LJTI* jump table handling and a local
text label omission.  Should this include:

  Fixes: d5b0f025281f ("objtool/klp: Fix pointer comparisons for rodata obj=
ects")
  Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diff=
ing object files")

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index e92ad3e455615..8334d45f0d634 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1468,8 +1468,55 @@ static int convert_reloc_secsym_to_sym(struct elf =
*elf, struct reloc *reloc)
>  	if (!strcmp(reloc->sec->name, ".rela__patchable_function_entries"))
>  		return convert_pfe_reloc(elf, reloc);
> =20
> -	if (!is_sec_sym(sym))
> +	if (!is_sec_sym(sym)) {
> +		/*
> +		 * Most toolchains reference special-section entries via the
> +		 * section symbol plus an offset.  GCC/GAS on LoongArch instead
> +		 * references a local text label (.L*): LoongArch linker
> +		 * relaxation is the reason GAS keeps the label rather than
> +		 * reducing it to a section symbol reference.  Such a label is
> +		 * never cloned into the livepatch object, so the entry would be
> +		 * silently dropped.  Redirect the relocation to the containing
> +		 * function, mirroring the section-symbol case below.
> +		 */
> +		if (is_local_label(sym)) {
> +			unsigned long offset =3D sym->offset + reloc_addend(reloc);
> +
> +			if (is_text_sec(sec)) {
> +				sym =3D find_symbol_containing_inclusive(sec, offset);

[Severity: Medium]
Should the symbol lookup use arch_adjusted_addend(reloc) instead of raw
reloc_addend(reloc)?

On x86_64, R_X86_64_PC32 and R_X86_64_PLT32 relocations carry negative
addends that arch_adjusted_addend() compensates for.  Without that
adjustment, a local text label near the start of a function can resolve
into the preceding function or underflow and drop the relocation.

Also, storing sym->offset + reloc_addend(reloc) in unsigned long narrows
the signed 64-bit addend on 32-bit hosts, so passing it to
set_reloc_addend() zero-extends negative values like -4 into large
positive 64-bit addends.

> +				if (!sym) {
> +					/*
> +					 * A local label with no containing function
> +					 * symbol (e.g. hand-written asm in a plain .text
> +					 * section).  It can't be correlated to a function,
> +					 * so skip it rather than failing the build; such
> +					 * entries belong to unchanged code and are dropped
> +					 * anyway.
> +					 */
> +					return 1;
> +				}

[Severity: Medium]
Can returning 1 here silently drop required relocations in
clone_sym_relocs()?

should_keep_special_sym() and validate_special_section_klp_reloc() skip
on any non-zero return, so returning -1 already ignores unchanged
special-section entries without failing the build.

In clone_sym_relocs(), however, a positive return silently omits the
relocation instead of reporting an error, which can leave an unrelocated
zero offset in a cloned function or kept __ex_table entry.  Returning -1
here, matching the section-symbol path below, avoids that.

> +				reloc->sym =3D sym;
> +				set_reloc_sym(elf, reloc, sym->idx);
> +				set_reloc_addend(elf, reloc, offset - sym->offset);
> +			} else {
> +				/*
> +				 * A local label in a non-text section, e.g. Clang's
> +				 * .LJTI* switch jump table in .rodata.  It isn't
> +				 * cloned into the livepatch either, so redirect the
> +				 * reloc to the section symbol plus the full offset,
> +				 * mirroring the section-symbol case below.
> +				 */
> +				if (!sec->sym && !elf_create_section_symbol(elf, sec))
> +					return -1;
> +				reloc->sym =3D sec->sym;
> +				set_reloc_sym(elf, reloc, sec->sym->idx);
> +				set_reloc_addend(elf, reloc, offset);
> +			}
> +		}
> +
>  		return 0;
> +	}

[Severity: Medium]
Does rewriting every non-text .L* symbol to sec->sym and returning 0
mishandle sized local constants, mutable sections, and repeated calls?

is_local_label() also matches sized Clang constants such as .L__const.*,
so redirecting them to sec->sym causes __clone_symbol() to clone the
entire section and all of its relocations.  Skipping the is_rodata_sec()
check below can also duplicate a mutable .data or .bss section.

The rewrite is also not idempotent across repeated convert_reloc_sym()
calls in clone_special_section().  A second call enters the STT_SECTION
path, failing with -1 on non-rodata sections, flipping .L__const.* back
to .L*, or binding .LJTI* to an adjacent preceding named object.

This block also duplicates convert_reloc_sym_to_secsym().  Limiting
conversion to zero-length labels, trying named-symbol lookup first, and
falling back to convert_reloc_sym_to_secsym() only for rodata sections
would avoid these problems.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D1
