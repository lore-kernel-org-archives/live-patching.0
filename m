Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345384;
	b=QFLqi97ADbIp1WDum5fgBd/OlJtXjOI0hT61Is7yVuf8MxIPRm/yQST9dm1xmjaX11TM
	 iWOg1jMasqQj0nfY4/UDAnRD2c+RkwPURtnU7Fkj8m0pis80bB49RuXgq8LC1GWd9ById
	 d4K+ZTLUT8Culx8KOb0b3iFVX1t59DRF81vK7IJyibUDzkWgazlcThcLzJkkBXDojagQq
	 GB32S4AYNXPWcr4Iyn9ILACHKhN0Lqn9nCzZ4AYUBCKVSlfPxfqa7eZgBD0gJLe3CDHEr
	 mGE7C+H6RhhmBwVY2E9UVUlFDsxvTjXvJWTH8WDroOucf6mryI7ExQErOYOYaxS7Pzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345384;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LGCXrUyLkgVfWaKHiBD+hkFqPTdg0X2H9koKVvvCdtE=;
	b=wL0ZrxDm6fN2xW3qn4mtVeAJczqROx/6hgJuYJnNQCFj+zxaSrbzISlp7Kk16vXKavE6
	 cVWFCT1OLz5WQv+pfUroThmMCuZKyaqkosr98oQvUmjK+Dq1yLCC0C2dIPyHG7rXzNuOv
	 RAufVfV7A7xji6brAvxQEu6O520LFoXicX0Tjp6GE8fPFz7N0IUrxUPO45n/lLTARmYVE
	 0M4BmVABLIzrfyS0fpADq78HFXXt8iLzrYpzchb4fA+gRcTdd1SP/wyvjQsUzkvjV6B+F
	 XKDQkkR6VIa3i9G8owJj5ZjXoLxTUjtoeB2uNTfy4ugQhaRvTQFXsajf3kejGNgQxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWnnbBmo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA9F606A6A7
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:36:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XWnnbBmo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8ABB1F01565;
	Tue, 15 Dec 2026 14:36:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345383;
	bh=LGCXrUyLkgVfWaKHiBD+hkFqPTdg0X2H9koKVvvCdtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XWnnbBmoqt4KjHscxZ2GPgbPm41rIckY0k0FXGHjgnCOncT7t3UXAYjoLaT6MUEcw
	 qtAjSajZuHoUxj+qqZXb9vzCz26OnzK8Lxg3RcNq9FBI0fhCLRz9eVJbBVyqkt17qF
	 yO/G/SpoVOG0HpWmQAdBCew/34erf9Bi4EiLHMY1Mw9OFFXi5/hQSVwqmh67lIW2OE
	 6EoCu4B/9cfacCyOVygCCTkwdyiT3Hnb7LtqCahNqAxvcUSIBWQHas1QlidFyMIWP5
	 cSMgGP16ODUwiNx6gagMTMM1XEbmrhMaixb/ZlgmeoenRUltDk/5kCGwEZasQHYiIw
	 yAs5R/sE+fWUA==
Message-ID: <sashiko-outbox-270835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/19] objtool/LoongArch: Add arch_adjusted_addend()
 for KLP support
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org, WangYuli <wangyl5933@chinaunicom.cn>
In-Reply-To: <20261215141916.16384-9-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-9-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:36:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/loongarch: arch_adjusted_addend() ignores jump-table
  PCREL addend bias
- [Medium] objtool/klp: convert_reloc_secsym_to_sym() misuses biased
  addend on .L labels
--

commit f1434422a63245f05d16832965cb2bef90f2bcf6
Author: George Guo <guodongtai@kylinos.cn>

objtool/LoongArch: Add arch_adjusted_addend() for KLP support

This commit implements arch_adjusted_addend() for LoongArch by returning
reloc_addend(reloc) directly.

> diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/l=
oongarch/decode.c
> index eaf248a82979e..e4b968b1dd803 100644
> --- a/tools/objtool/arch/loongarch/decode.c
> +++ b/tools/objtool/arch/loongarch/decode.c
> @@ -378,6 +378,11 @@ int arch_klp_convert_reloc_to_got(struct elf *elf, s=
truct section *sec,
>  	return 0;
>  }
> =20
> +u64 arch_adjusted_addend(struct reloc *reloc)
> +{
> +	return reloc_addend(reloc);
> +}
> +
>  bool arch_pc_relative_reloc(struct reloc *reloc)
>  {
>  	return false;

[Severity: Medium]
Does arch_adjusted_addend() miss the PCREL addend bias on LoongArch switch
jump-table relocations?

Under -fPIC/-fPIE, R_LARCH_32_PCREL and R_LARCH_64_PCREL jump-table
relocations bias r_addend by +(reloc_offset(reloc) - reloc_offset(table)),
as handled in arch_jump_table_sym_offset().  convert_reloc_secsym_to_sym()
passes arch_adjusted_addend(reloc) to find_symbol_containing_inclusive().

When a jump-table entry targets a label near the end of the function, the
biased addend overshoots the function.  Under -ffunction-sections this
returns NULL and fails the livepatch build; in a multi-function text section
it resolves to the next function and corrupts control flow at runtime.

[Severity: Medium]
Does the is_local_label() path in convert_reloc_secsym_to_sym() have the
same biased-addend issue when LoongArch jump-table relocations reference
local text labels (.L*)?

tools/objtool/klp-diff.c:convert_reloc_secsym_to_sym() {
    ...
		if (is_local_label(sym)) {
			unsigned long offset =3D sym->offset + reloc_addend(reloc);

			if (is_text_sec(sec)) {
				sym =3D find_symbol_containing_inclusive(sec, offset);
				if (!sym) {
					return 1;
				}
    ...
}

Added in commit "objtool/klp: Convert local label references", this path
adds the raw jump-table addend to sym->offset before calling
find_symbol_containing_inclusive().

When that biased offset overshoots the function under -ffunction-sections,
returning 1 makes clone_sym_relocs() silently drop the relocation, leaving
a zeroed jump-table entry that jumps into .rodata at runtime; in a
multi-function section it resolves to the next function.

Looking up the containing function using the unbiased target offset while
keeping set_reloc_addend() relative to sym->offset would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D8
