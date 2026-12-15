Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345607;
	b=fV6ePBvPWlO0wmdyKRYoxMC63ih9SmxnvkvcHwUXROYCzilHpVQTF+y7c68xvIgK3Chi
	 3lkwN7Bb2Y18KwEaLI9K6lyEWEesiyHlw3IdyoZSfSsRvNzXxAoSq+HUk3wz/S/XtJb1U
	 UXukdJuTuCR48FoIhhlCo9BipmqCboTBYHo6SmE0qGYVKq3XrBgoqYX5HOYq3n1Mvz9aX
	 AX16flAYZTkdzswF0yoHqHgd19Rs2wEA769JcO3lHPf1TKLHCH0M5SafMotGS+A6fBECm
	 /0oH2d+nY6l/tIZqsZs2jIWGaEoOnYBtfIeo1hseKppciTp7Edr4qIbjGXwF0KFL84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345607;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gfqBVGxUdjfUaD5NIND/iLkFr3D0we8kJUHHOFIfTh4=;
	b=2SQ+fcPbNpfuS1os/jfeqxWUg076V01o8xvA8Va6NbvFCfM3ogl/KIGw4eZkqiujLdKE
	 bWJ3IXm/8My/mYPtrDb4VhmXzYHuLMGeH+4rmQZcE/NSESOgKR1uvymFlUFr0ouQuVrze
	 kIt4K23Z+GIAl0D491TJDwN0f/X0ZvmG/qh3vbpIUIoVHLWztrWPsHTYZDnnhu0nOLb4V
	 fCAanjlGHznq7np62PnXmUOfVQWTn06eQBamV54D0t6RPqMQTbuMMFUfArR6cellW7X7e
	 feU0ge4+uD1/dAuYfMXN5iMPpWpM/3E/bKwaF3CSauSl7hrN5HsT6nuOTddpE4hJpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izepyy0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDB0606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=izepyy0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B92C1F00936;
	Tue, 15 Dec 2026 14:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345607;
	bh=gfqBVGxUdjfUaD5NIND/iLkFr3D0we8kJUHHOFIfTh4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=izepyy0FEJbZD97Fp3NnN8ipFME+WViC30SEQU73GV79yFoRJBSEy2GDx91D6xqVZ
	 0jyR8m/qaKSsO6kprCcQ2wFIEpQ9KB6JHhz3qO8vEK6TTtCICSyHsBa3+VU6GVyzMb
	 88unpEN7sU2YYtC1CZcGD0lfG0lnbKkgLaMQovHDSqs8h71urIeKYFM3PDZ8OAFX4V
	 VNzSThtnc49geMCZp24mNhjb9sVcpQ1xcYH2JIZEz/lI3gGGWB7PWPc77T9XBpbEXi
	 2TwEJb7BCN9QbVFulDYSs9Zg7K+QuRkdHx/BEz2C7Ujm7FIbPd2mgZqVZKE8b9tSLc
	 yrH7eP2yy188w==
Message-ID: <sashiko-outbox-270845@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 06/19] objtool/klp: Rewrite PC-relative data
 references to GOT on LoongArch
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-7-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-7-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:40:06 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] objtool/klp: klp_pcala_feeder() ignores intervening writes
  and non-reloc uses
- [Medium] objtool/klp: klp_check_pcala_group() scans full section
  across functions
- [Medium] objtool/klp: klp_pcala_feeder() pairs by linear offset
  without CFG analysis
- [Medium] objtool/loongarch: O(K * R_lo * R) relocation scans in
  klp_check_pcala_group()
- [Low] objtool/loongarch: %lx format mismatch for u64 reloc_offset() on
  32-bit hosts
- [Low] objtool/loongarch: host-endian bitfield decoding in
  klp_read_insn()
- [Low] objtool/loongarch: one-past-the-end symbol aliasing in
  klp_pcala_target()
--

commit 85d09f9f76f4bde3a79da1e65cc6db0c67ddc8df
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Rewrite PC-relative data references to GOT on LoongArch

This commit adds an architecture hook in objtool klp diff to rewrite
LoongArch PC-relative data references (pcalau12i/addi.d with
R_LARCH_PCALA_HI20/LO12) into GOT-indirect references (pcalau12i/ld.d with
R_LARCH_GOT_PC_HI20/LO12) for symbols outside the livepatch module.

> diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/l=
oongarch/decode.c
> index e2cdc6f2637d3..8f49626f6acc6 100644
> --- a/tools/objtool/arch/loongarch/decode.c
> +++ b/tools/objtool/arch/loongarch/decode.c
> @@ -96,6 +96,223 @@ int arch_normalize_paired_reloc(struct elf *elf, stru=
ct reloc *reloc)
>  	return 0;
>  }
> =20
> +static bool klp_read_insn(struct section *sec, unsigned long offset,
> +			  union loongarch_instruction *insn)
> +{
> +	if (offset + sizeof(*insn) > sec_size(sec))
> +		return false;
> +
> +	memcpy(insn, sec->data->d_buf + offset, sizeof(*insn));
> +	return true;
> +}

[Severity: Low]
Does klp_read_insn() handle big-endian build hosts cross-compiling for
LoongArch?

LoongArch instructions are little-endian, yet klp_read_insn() copies raw
bytes straight into union loongarch_instruction without le32toh(), and
arch_klp_convert_reloc_to_got() writes lo back without htole32().

Both struct reg1i20_format and struct reg2i12_format also use LSB-only
bitfields, so big-endian hosts will misread instructions and corrupt
rewritten opcodes, unlike arch_jump_opcode_bytes() which uses explicit
endianness conversion.

[ ... ]

> +static void klp_pcala_target(struct reloc *reloc, struct klp_pcala_targe=
t *t)
> +{
> +	struct symbol *sym =3D reloc->sym;
> +
> +	if (is_undef_sym(sym)) {
> +		t->undef =3D sym;
> +		t->sec =3D NULL;
> +		t->offset =3D reloc_addend(reloc);
> +		return;
> +	}
> +
> +	t->undef =3D NULL;
> +	t->sec =3D sym->sec;
> +	t->offset =3D sym->offset + reloc_addend(reloc);
> +}

[Severity: Low]
Can klp_pcala_target() alias a one-past-the-end reference to one symbol
with an adjacent symbol in the same section?

For defined symbols, only (sym->sec, sym->offset + addend) is compared.
In a shared data section without -fdata-sections, &arr[N]
(sym_a + sym_a->len) has the same section offset as an immediately
following sym_b + 0.

If sym_b is accessed via a direct R_LARCH_PCALA_LO12 load or store,
klp_pcala_same_target() groups it with sym_a + sym_a->len and causes
klp_check_pcala_group() to reject converting sym_a.

[ ... ]

> +static struct reloc *klp_pcala_feeder(struct section *text, struct reloc=
 *lo,
> +				      unsigned int rj)
> +{
> +	union loongarch_instruction insn;
> +	struct reloc *r, *best =3D NULL;
> +
> +	for_each_reloc(text->rsec, r) {
> +		if (reloc_type(r) !=3D R_LARCH_PCALA_HI20 ||
> +		    reloc_offset(r) >=3D reloc_offset(lo))
> +			continue;
> +
> +		if (!klp_read_insn(text, reloc_offset(r), &insn) ||
> +		    insn.reg1i20_format.opcode !=3D pcalau12i_op ||
> +		    insn.reg1i20_format.rd !=3D rj)
> +			continue;
> +
> +		if (!best || reloc_offset(r) > reloc_offset(best))
> +			best =3D r;
> +	}
> +
> +	return best;
> +}

[Severity: Medium]
Can klp_pcala_feeder() miscompile sequences where non-relocated
instructions modify or consume the pcalau12i register?

Because klp_pcala_feeder() only scans R_LARCH_PCALA_HI20 relocations, it
skips intervening instructions that modify rj, such as an indexed add
folded between pcalau12i and addi.d (pcalau12i $t0, %pc_hi20(arr); alsl.d
$t0, $t0, $a0; addi.d $t0, $t0, %pc_lo12(arr)).

Rewriting that sequence to GOT-indirect adds the index to the GOT slot
address instead of &arr, causing an out-of-bounds load at runtime.  The
same silent corruption happens if a non-relocated instruction also reads
the pcalau12i result or overwrites rj in between.

[Severity: Medium]
Is pairing by the highest preceding section offset in klp_pcala_feeder()
sound when control flow branches or basic blocks are reordered?

If BB1 runs pcalau12i $t0, %pc_hi20(symA) and branches around BB2
(pcalau12i $t0, %pc_hi20(symA + 8)) to BB3 (ld.d $a0, $t0,
%pc_lo12(symA + 8)), klp_pcala_feeder() pairs BB3 with BB2.  Checking
symA + 0 then skips BB3 and silently rewrites BB1 to GOT-indirect.

Offset-only matching also falsely rejects valid CFG layouts, such as two
branches writing the same register with pcalau12i before merging at one
addi.d, or a pcalau12i at a higher offset branching backward to addi.d.

[ ... ]

> +static int klp_check_pcala_group(struct section *text, struct reloc *rel=
oc)
> +{
> +	union loongarch_instruction insn;
> +	struct reloc *lo, *hi;
> +	bool lo_in, hi_in;
> +
> +	for_each_reloc(text->rsec, lo) {
> +		if (reloc_type(lo) !=3D R_LARCH_PCALA_LO12)
> +			continue;

[Severity: Medium]
Should klp_check_pcala_group() and klp_pcala_feeder() restrict their
relocation scans to the cloned function's offset range?

clone_sym_relocs() already slices relocations to the cloned symbol's
[start, end) range because sections like .sched.text or .text.unlikely hold
many functions, but those bounds are not passed here.

Scanning all of text->rsec causes false rejections when an unrelated,
unpatched function in the same section accesses the same target with a
direct %pc_lo12 load or store, and lets klp_pcala_feeder() pair
relocations across function boundaries.

> +		if (!klp_read_insn(text, reloc_offset(lo), &insn)) {
> +			ERROR("%s+0x%lx: PCALA_LO12 past end of section",
> +			      text->name, reloc_offset(lo));
> +			return -1;
> +		}

[Severity: Low]
Will passing reloc_offset() to %lx fail to compile on 32-bit hosts under
-Werror -Wall?

reloc_offset() returns u64 (uint64_t), which is unsigned long long on
ILP32 hosts.  All five ERROR() calls in klp_check_pcala_group() use %lx
for reloc_offset(), and the shared-pcalau12i message also truncates s64
reloc_addend() via (unsigned long); using PRIx64 avoids both issues.

[ ... ]

> +	/* Every converted pcalau12i must feed at least one %pc_lo12 */
> +	if (reloc_type(reloc) =3D=3D R_LARCH_PCALA_HI20) {
> +		for_each_reloc(text->rsec, lo) {
> +			if (reloc_type(lo) !=3D R_LARCH_PCALA_LO12 ||
> +			    !klp_read_insn(text, reloc_offset(lo), &insn))
> +				continue;
> +
> +			if (klp_pcala_feeder(text, lo, insn.reg2i12_format.rj) =3D=3D reloc)
> +				return 0;
> +		}

[Severity: Medium]
Does this nested full-section scan scale on large merged text sections in
vmlinux.o?

For every KLP PCALA relocation, klp_check_pcala_group() scans all
relocations in text->rsec and calls the linear-scan klp_pcala_feeder() for
every R_LARCH_PCALA_LO12 in the section, then repeats the nested scan a
second time here for R_LARCH_PCALA_HI20.

Across K relocations in a large merged section (such as .text.unlikely or
an unsplit .text), this is O(K * R_lo * R) and can stall klp-build.
Bounding the scan to the function and tracking the latest pcalau12i per
register in a single linear pass would reduce each check to O(R_func).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D6
