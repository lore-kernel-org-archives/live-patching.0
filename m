Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345135;
	b=vYYv6F1LqoSmIAhpTXa1bjalJyi5jJ/Vdp/GGsCjXCIpaAoGahUNj+9SjPxNIGRy22i+
	 l79FEIHTU5hHRfpidQVrHPtzqh2i7ZmIG1zpmmvAtmjxr9h743c67az6nFbHEuWKZNZQt
	 DoLUxA6EqxR27PRl8QRoG4bcPMXE73SY5vwcZZzAEN7d5GMjEX79+c065eWvFRcOd00Zn
	 V9h/pZZCf01Waw/wdDTtB2RF8f7r8pKpk2QI/BJ1wG45mYYaC48IANXWqeLTddU0VMZ6A
	 aD6ESwrOXq0bCSCpPJBEoybDbSZtUXSIzD3kbnClRy3Q9cxh9L5wq8UZARRh+o1OUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CfRjmD6yY0wV8cwvlbj6HnVg/TmKgG1WeEEgC/+Yg5s=;
	b=qafu7R8hiby2naJZ9jFkMOWy8C+9Zj3weutqEwhcXxq3IwVVqzud01bMUmIEP7/mx8n3
	 563Gl1QZlyCzt31401rj1p4ap/vRctjkFJkoRkStu7kouTs99Kyc8udSZ+doBRLdYeHPy
	 08Okpk4jwjr5vw8ilyhUvEeyHSCmCpw+2Ya2kwdjmcBsNbd9C2KFuZ+GIhqrN58UF8rf8
	 sUup667/O6waf0oD25lECYMS19LJh8DPCpDeaxnwYKXdN/JnpGbBlvmz8RHLVXDgceMF7
	 GZa016E7A0+NT3PdAQ0FDcl1qSsoV95++kn2IuNrUmxVtR6qXGH4H5V0Z6Z9mYHKeIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OidHLA+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DEC606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OidHLA+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC671F00936;
	Tue, 15 Dec 2026 14:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345134;
	bh=CfRjmD6yY0wV8cwvlbj6HnVg/TmKgG1WeEEgC/+Yg5s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OidHLA+qamE7Z23Ly0eTY0s31yvLgunMewQU0vH9bBhz8Nn6IMLwoMl5/j2zgvLZ2
	 r1IbxTHVlG2dRDuWo7FjGxb74EO3odNJbkKlSWHZymyCLUHCld0FFxGAu+1yo4VOsd
	 2QaJmE75qr0snwDy3Iu+vjZrgZWCVJC21PLx8cmVCJbtdTdyabqSXXF1KUBF/3tXMz
	 ztoydeUDdACwYatEggULS7grKfwqamEP69CuTE3+urgZYV0n5KCwyS3o+sxUI0W/Uk
	 pMRDh9Ki/qGoYV2wlYaUEmBq+CHOyCaep2hxxAZSUZgl5Qj4/szUZacjaYZj1qsPdC
	 He/lgufWQi5FQ==
Message-ID: <sashiko-outbox-270823@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 03/19] objtool/klp: Add LoongArch jump opcode bytes
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-4-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-4-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:32:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] objtool/loongarch: big-endian bitfield opcode read in
  arch_jump_opcode_bytes()
- [Low] objtool/loongarch: strict-aliasing UB in
  arch_jump_opcode_bytes()
- [Low] objtool/loongarch: arch_jump_opcode_bytes() masks jirl register
  offset
--

commit 140b321d2feb5c30cbe3fb41ab531a88dd801583
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Add LoongArch jump opcode bytes support

This commit implements arch_jump_opcode_bytes() for LoongArch to mask out
embedded branch offsets from jump and call instructions while preserving
their opcodes and register operands for position-independent klp
checksums.

> diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/l=
oongarch/decode.c
> index 6cd288150f495..bde8c7f54a2f4 100644
> --- a/tools/objtool/arch/loongarch/decode.c
> +++ b/tools/objtool/arch/loongarch/decode.c
> @@ -427,6 +427,47 @@ unsigned long arch_jump_table_sym_offset(struct relo=
c *reloc, struct reloc *tabl
>  	}
>  }
> =20
> +size_t arch_jump_opcode_bytes(struct objtool_file *file, struct instruct=
ion *insn,
> +			      unsigned char *buf)
> +{
> +	union loongarch_instruction *code;
> +	u32 insn_word;
> +
> +	insn_word =3D le32toh(*(u32 *)(insn->sec->data->d_buf + insn->offset));
> +	code =3D (union loongarch_instruction *)&insn_word;
> +
> +	switch (code->reg0i26_format.opcode) {

[Severity: Low]
Does code->reg0i26_format.opcode read the wrong bits on big-endian hosts?

struct reg0i26_format in tools/arch/loongarch/include/asm/inst.h has only
a little-endian bitfield layout.  After le32toh() converts insn_word to
host order, a big-endian host reads bits 5..0 instead of bits 31..26,
leaving branch offsets unmasked or applying the wrong mask.

Switching on (insn_word >> 26) avoids the bitfield layout issue.

[Severity: Low]
Does casting &insn_word to union loongarch_instruction * violate strict
aliasing?

tools/objtool/Makefile builds with -O2 and no -fno-strict-aliasing, so
reading a u32 through a cast union pointer is undefined behavior and can
miscompile the opcode switch, corrupting klp checksums.  Using
(insn_word >> 26) avoids the cast as well.

[ ... ]

> +	case jirl_op:
> +	case beq_op:
> +	case bne_op:
> +	case blt_op:
> +	case bge_op:
> +	case bltu_op:
> +	case bgeu_op:
> +		/* reg2i16: keep opcode + rj/rd at bits[9:0] */
> +		insn_word &=3D 0xfc0003ff;
> +		break;

[Severity: Low]
Should jirl_op be left unmasked here?

Unlike the conditional branches, jirl adds its 16-bit immediate to rj
rather than the program counter, which is why copy_alt_insns() in
arch/loongarch/kernel/alternative.c excludes jirl_op from branch offset
patching.

Masking bits 25..10 strips that register-relative offset, so if a jirl
decoded as an unconditional jump reaches checksum_update_insn() without a
relocation, klp checksums can miss changes to the offset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D3
