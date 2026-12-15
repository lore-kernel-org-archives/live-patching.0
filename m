Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345230;
	b=y6leVUVftwVYX7nVk/lmqXBMzkiMan3/mTlhBeBSYg/zN9xeeRtMzWTjLTMQN4HwyFHG
	 jByI2sMHMCtWVMkAjyd8NUCIPRjQ13lE+3JKXSx4gxY2/1ctcDDgNM5kXoW+QagO8CBcM
	 4c5HJHm91ns2lpsIm7si/EARWly/LFPajYLqyQ/DDlLEcMFqK13MouHM66cl1V9DSJuEO
	 AcuWp0jry+4i4xNXA/0W1hWlQIi+1xAs7Ps3q38AUfsxIY2bu1N/r5YxNgjhDo89xCWNz
	 j+eTZUGmiSy5kciMzTd+OkBTv1MjuyAIlhFgOxGseWYOxOojvpeq2ZZjCtQHA94DtBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UQvRn4FIR/12KbRfXavO0Q0W3cCPmyKVp0eWNnk56nE=;
	b=LnqPJu3mLvasOlxIwPMjhokDSMbNUJMRwTivlIxNicY2a4gFaZ1MB3i7gyB+hI/UpYXn
	 N67BOQUIydhRxjxqAGMcHBkBfuik1E5Tt+sLf0J0ana6RXgtQVb9dxxZSRQLrO3p/DBsH
	 mK5e94U4G2ckDPn47mmVhFaCioCaDGOqnrddbIjMpSqleqv4Mn/MU3K88ZGGLN+0rfxYJ
	 XelVLsoFhGJVn2XlxVp1qkEOdrxMgT5YCL3OqVRAUIXAuxs48O7EJFE1F0KBaL31UIoX9
	 ktTYCLrmpU/46PwwcomQP2tW6VBb6+oKWgTdYKla/VIuHLvm/1A7T1fOx51BedgJOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU29cmWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B61606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU29cmWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77FA61F01564;
	Tue, 15 Dec 2026 14:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345230;
	bh=UQvRn4FIR/12KbRfXavO0Q0W3cCPmyKVp0eWNnk56nE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CU29cmWVQMVAtFbnCFwtB9yojm1uYd43/5yAkOxP5GXp3gVj+pq4NAL/Q4mi+Y9aA
	 ZSsjAWHWpE0KL1oElecpjk3uY41ge+xsstqYtpfM5jVTA1d0isVe3whI+ERKa+nl0r
	 mPKnLE2KSZVlTEvfH/UF1pDJVD0L2QgQRFwD+hFksDvsuyIjptK17NVh8VPsyPWXZh
	 2rSqo4LucydaQu0V/FP+LSip4jZcVX1OjpP4tBHDSGjZKc1bd6PF+byM7Zsu3DYnPv
	 pJP1+DPllhWqdWquKb4VNA0vj8balNyhbegEO8GjFKx4lj1p1cVNT2DTIIS5X2PgGU
	 vZpRejJl6XrEA==
Message-ID: <sashiko-outbox-270828@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 07/19] objtool/klp: Leave LoongArch 64-bit
 PC-relative sequences alone
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-8-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-8-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:33:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/loongarch: missing R_LARCH_PCALA64_* fallbacks in
  arch/elf.h
- [Medium] objtool/loongarch: klp_is_pcala64_seq() lacks relocation and
  target checks
--

commit fc0e94e3ad27091db9768c399647f23397cd3760
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Leave LoongArch 64-bit PC-relative sequences alone

This commit detects 4-instruction LoongArch extreme code model PC-relative
sequences and skips GOT conversion and pair validation for their relocation=
s.

> diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/l=
oongarch/decode.c
> index 8f49626f6acc6..eaf248a82979e 100644
> --- a/tools/objtool/arch/loongarch/decode.c
> +++ b/tools/objtool/arch/loongarch/decode.c
> @@ -106,6 +106,43 @@ static bool klp_read_insn(struct section *sec, unsig=
ned long offset,

[ ... ]

> +static bool klp_is_pcala64_seq(struct section *sec, unsigned long hi_off=
set)
> +{
> +	union loongarch_instruction hi, lo, lo20, hi12;
> +	unsigned int rt;
> +
> +	if (!klp_read_insn(sec, hi_offset, &hi) ||
> +	    !klp_read_insn(sec, hi_offset + 4, &lo) ||
> +	    !klp_read_insn(sec, hi_offset + 8, &lo20) ||
> +	    !klp_read_insn(sec, hi_offset + 12, &hi12))
> +		return false;
> +
> +	rt =3D lo.reg2i12_format.rd;
> +
> +	return hi.reg1i20_format.opcode =3D=3D pcalau12i_op &&
> +	       lo.reg2i12_format.opcode =3D=3D addid_op &&
> +	       lo.reg2i12_format.rj =3D=3D 0 &&
> +	       rt !=3D hi.reg1i20_format.rd &&
> +	       lo20.reg1i20_format.opcode =3D=3D lu32id_op &&
> +	       lo20.reg1i20_format.rd =3D=3D rt &&
> +	       hi12.reg2i12_format.opcode =3D=3D lu52id_op &&
> +	       hi12.reg2i12_format.rj =3D=3D rt;
> +}

[Severity: Medium]
Can klp_is_pcala64_seq() falsely match a normal 32-bit pcalau12i when the
compiler schedules an unrelocated 64-bit constant load (addi.d rt, $zero,
si12; lu32i.d rt, si20; lu52i.d ru, rt, si12) right after it?

Because this only checks opcodes and registers, the R_LARCH_PCALA_HI20 is
left unconverted and skipped by klp_pcala_feeder().  Its paired downstream
R_LARCH_PCALA_LO12 then either fails the build or pairs with an earlier
pcalau12i for the same target, silently leaving a broken livepatch.

Should this also check rt !=3D 0 and verify that sec->rsec has
R_LARCH_PCALA_HI20, R_LARCH_PCALA_LO12, R_LARCH_PCALA64_LO20, and
R_LARCH_PCALA64_HI12 relocations to the same target via
klp_pcala_same_target()?

[ ... ]

> @@ -186,6 +226,25 @@ static bool klp_pcala_same_target(struct reloc *a, s=
truct reloc *b)
>  	return ta.undef =3D=3D tb.undef && ta.sec =3D=3D tb.sec && ta.offset =
=3D=3D tb.offset;
>  }
> =20
> +/* Is this reloc part of a full 64-bit sequence? */
> +static bool klp_pcala64_member(struct section *text, struct reloc *reloc)
> +{
> +	unsigned long offset =3D reloc_offset(reloc);
> +
> +	switch (reloc_type(reloc)) {
> +	case R_LARCH_PCALA_HI20:
> +		return klp_is_pcala64_seq(text, offset);
> +	case R_LARCH_PCALA_LO12:
> +		return offset >=3D LOONGARCH_INSN_SIZE &&
> +		       klp_is_pcala64_seq(text, offset - LOONGARCH_INSN_SIZE);
> +	case R_LARCH_PCALA64_LO20:
> +	case R_LARCH_PCALA64_HI12:
> +		return true;
> +	default:
> +		return false;
> +	}
> +}

[Severity: Medium]
Does this break the objtool build on hosts with an older system elf.h (such
as glibc prior to 2.36)?

tools/objtool/arch/loongarch/include/arch/elf.h provides #ifndef fallbacks
for the other R_LARCH_* constants used in this file, but jumps from
R_LARCH_PCALA_LO12 (72) to R_LARCH_GOT_PC_HI20 (75) without defining
R_LARCH_PCALA64_LO20 (73) or R_LARCH_PCALA64_HI12 (74).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D7
