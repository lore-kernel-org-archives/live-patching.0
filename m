Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335762;
	b=cp/2XZypQ8L2jwTnogwEGTnDYihBRHqlN+EJJZRPVhexJPb1C9GDLUReIvNqshhUWC10
	 rpdso6noqsGp/AaXH3CTplVWff/m7Rfjvse2PWCXK1erJd+/SUuwfnprOvIW7U/IxouW5
	 yyt1WGV+6Iy81JLwdoQmaWdWBndH1mXXLlI1nLvTiCvdqGfU6WF3v5QbRFyRBw606VRgC
	 VKuZJpD8434tx9yyRoj8obJOR9Nf/i/iKefmPOAndARk0lSP1gvmcYjOzHrs3903Pi3aD
	 7uTbmOCdLAlD3MHiW0a6I+mFDcsb/pGTFMPAj6uS3rlmPbCsH9duzUxJw6milzlFZ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335762;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qrttdwlxNr6R/yiuFZFvjhf2dFaT2TI6KJ0ykCVcWE8=;
	b=p7rB3OjKi+OX0M+/z3MRpAWNR4DFa3mBzRm4T5ZF71ddsXo5lLLiZMfIXTD1HeSNQuJT
	 NmG3l3gp0au1rFPd7HV8hAtk3JhHJE97bN6uz9SmhDEArhRCAqE1bq/Ij3PW0WJQ16znY
	 DZQ89N3OQn7XE3dmVfWbo2swrfqEtTYzCkGJ8enhPPFJLDG0Rp1E5BE28kHdfuJ6ciIEL
	 95HIopU8lSn+Ol5kAKfsZqcdSgHnZRUip7GSN/Gr3vOjtQnYkyNwnleJpf5Jl2AQIelRC
	 QkMKvOe5bwBYu35GmvTT7Sw7smyer01N6oNDv2tcOoLtREkhw+2qnB2ANGR4eVrwKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCiS9WE8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB0D606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 11:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCiS9WE8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23741F00936;
	Tue, 15 Dec 2026 11:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335762;
	bh=qrttdwlxNr6R/yiuFZFvjhf2dFaT2TI6KJ0ykCVcWE8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DCiS9WE8TtC8ahzj9CmArXNWtsiY5MtBfY9H5nSp3xgviWLKFJm2gQanlGIpg22/S
	 wocW0ZQYvKC/r1fGnBdPkXZQT6Z8dDmPRNZTiQEe4h80buYVdDLKZv9hI9BH46HchY
	 f8pN2IeT+qxWxx1aEn3ZA0C20jEqbgdc1hkJf/eogkV0Oc2rgMTUipaY8E1YDyhaa4
	 Vt/nJPiskiRrAuE17zX7bqQ2mAuJfFAy+GT45CqSMindgMg87vyl8cbCFAR0WoBpgD
	 qnHGWaXGcf9b7xvJqfPdNNE9RdW7oHBu/L5fIPWqeF8pANzyyB9T5yk6VT8MW4QCng
	 QTG0lloAhCDRQ==
Message-ID: <sashiko-outbox-270526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] objtool/x86: Add arch_reloc_takes_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fima Shevrin" <efim.shevrin@virtuozzo.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Song Liu" <song@kernel.org>, "Petr Mladek" <pmladek@suse.com>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Konstantin Khorenko" <khorenko@virtuozzo.com>, live-patching@vger.kernel.org
In-Reply-To: <20261215113937.976071-3-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
 <20261215113937.976071-3-efim.shevrin@virtuozzo.com>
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
Date: Tue, 15 Dec 2026 11:56:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] objtool/x86: arch_reloc_takes_addr() misses phys_to_virt() for
  __pa_symbol()
- [Low] objtool/x86: arch_reloc_takes_addr() linearly scans from section
  offset 0
--

commit decb5912b4d4f1379f2c5dac7118538a70bda1ba
Author: Fima Shevrin <efim.shevrin@virtuozzo.com>

objtool/x86: Add arch_reloc_takes_addr()

This commit adds arch_reloc_takes_addr() to detect whether an x86
relocation takes the address of the start of its target symbol, and
updates scan_for_insn() to return the decoded struct insn so the helper
can inspect the opcode.

> diff --git a/tools/objtool/arch/x86/decode.c b/tools/objtool/arch/x86/dec=
ode.c
> index 1b387d5a195ba..373187553b377 100644
> --- a/tools/objtool/arch/x86/decode.c
> +++ b/tools/objtool/arch/x86/decode.c
> @@ -98,23 +98,21 @@ s64 arch_insn_adjusted_addend(struct instruction *ins=
n, struct reloc *reloc)
>  }
> =20
>  static void scan_for_insn(struct section *sec, unsigned long offset,
> -			  unsigned long *insn_off, unsigned int *insn_len)
> +			  unsigned long *insn_off, struct insn *insn)
>  {
>  	unsigned long o =3D 0;
> -	struct insn insn;
> =20
>  	while (1) {
> =20
> -		insn_decode(&insn, sec->data->d_buf + o, sec_size(sec) - o,
> +		insn_decode(insn, sec->data->d_buf + o, sec_size(sec) - o,
>  			    INSN_MODE_64);
> =20
> -		if (o + insn.length > offset) {
> +		if (o + insn->length > offset) {
>  			*insn_off =3D o;
> -			*insn_len =3D insn.length;
>  			return;
>  		}
> =20
> -		o +=3D insn.length;
> +		o +=3D insn->length;
>  	}
>  }

[Severity: Low]
Should scan_for_insn() start from the enclosing symbol instead of offset 0?

With arch_reloc_takes_addr() calling scan_for_insn() on R_X86_64_PC32 text
relocations during klp diff, scanning from byte 0 of a large merged
executable section (like .text without -ffunction-sections) does quadratic
instruction decoding.

Using find_func_containing() or find_symbol_containing() on sec->symbol_tree
would bound the scan to the enclosing symbol.

[ ... ]

> +bool arch_reloc_takes_addr(struct reloc *reloc)
> +{
> +	unsigned int type =3D reloc_type(reloc);
> +	s64 addend =3D reloc_addend(reloc);
> +	unsigned long insn_off;
> +	struct insn insn;
> +
> +	/* Only calls and jumps use PLT32 */
> +	if (type =3D=3D R_X86_64_PLT32)
> +		return false;
> +
> +	if (type !=3D R_X86_64_PC32 || !is_text_sec(reloc->sec->base))
> +		return !addend;
> +
> +	scan_for_insn(reloc->sec->base, reloc_offset(reloc), &insn_off, &insn);
> +
> +	switch (insn.opcode.bytes[0]) {
> +	case 0xe8:	/* call */
> +	case 0xe9:	/* jmp */
> +		return false;
> +	case 0x0f:
> +		/* jcc */
> +		if ((insn.opcode.bytes[1] & 0xf0) =3D=3D 0x80)
> +			return false;
> +		break;
> +	}
> =20
> -	return addend + insn_off + insn_len - reloc_offset(reloc);
> +	return !(addend + insn_off + insn.length - reloc_offset(reloc));
>  }

[Severity: Low]
Does arch_reloc_takes_addr() need phys_to_virt() on the addend, like
arch_insn_adjusted_addend() does?

On x86-64, __pa_symbol(func) folds +0x80000000 into the relocation addend,
as in arch_hibernation_header_save() taking __pa_symbol(restore_registers).

Without phys_to_virt(), both return paths see a non-zero addend and return
false, so klp diff misses the address-taking relocation and fails to
redirect it to the original vmlinux function.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215113937.9760=
71-1-efim.shevrin@virtuozzo.com?part=3D2
