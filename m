Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234361;
	b=HaHTNm8G5tvXXINNmSIZPeUlIEDa2vyOufTvk5zHmHRifxEMz5Rz20gUo2mQzUIsBNFg
	 yvnpsL+lVFZsLYVRzKwrN9CQmxmDbQd6J4d/wJGartX2Gvl6ObMVGt2CxBThBjXnvT8er
	 R5mgsPNslMeSlI2LMI2fdj/fVcnFKOIJcK7SYwYgKUEYWk0bFU49+9xSffcd5ezkh88VC
	 /R9qK9tcbrb0mE5QfHHZlQsz/wllBMq2L6Ax+9EknoOlHPT0ztyHgE2VzD7cae/+K1R3O
	 WaTBmZqdFZ4OuFa2m/lNzj1ebzhPOxvDdIcOgHI58rmdwn/RPgADutdN0yvElshKX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234361;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=u0PLFLqtEzFQNfn5BcRywpg1uhwGtS26GdBNjhFlh/c=;
	b=SB85ckZbVOTyP1sijzYbL4cQsOfEXVs6MjVZSD8EPCEV4lB+m1BgQPIBxFJ1Y5mc7sbY
	 51GdiJGYISC9VNqoTTfEMptOwHgPI/f2cGhvqIWLPaHFfio8ztzJvueBocxsGA17Immuh
	 eiBIuK+B0P9eOSKMaJJt9s3t3E/vvt7vNBX46St9WffHk/lvwfB+Kt2z269MkXFeGj4V+
	 mRHpF/2vKIC3lqAQd8URa2ciu/Zm6WSRbqNQEe62unjPl+wQHsXcqTDDVLBycFNmgjknY
	 QNVNuk5S5HUJF0V683iGc0F5DCiDx6lh0713I/CNYHz7I9pcXUm5AXX6gA0uBRA4t7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhIu9gZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3507D606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JhIu9gZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9C51F00936;
	Mon, 14 Dec 2026 07:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234360;
	bh=u0PLFLqtEzFQNfn5BcRywpg1uhwGtS26GdBNjhFlh/c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JhIu9gZWHCLbOy/ZWpHYam4uXTSwXVDJZ5IcWM3hDB0+o9mLpwChj5puK2alEyNc3
	 z30/1vwbihtZPg1AnFVzuyNqsgDtx/qK9+KSXom+iSDeAc7NAu/QNuvGZqOVzVP7Yy
	 iRPNcWnSnu8Z1YtmK3zJKx0i+YpRPemJZE/VNyRVRFN0jXxC7wQAPL295HF2JXZJUe
	 CkP3EvDP8P/+msFkR01uUwz/rwROIRfNyor/xF5ItxeI4JYZSIC9On2/wzzKi0rM2u
	 Fa9tjfQCznrXRccdbGfc6zoCoTbHqGLMXr2FQQOmESCDOIuabOKcS4nk/sEd7qCztY
	 7dEYWA5mZ4J5g==
Message-ID: <sashiko-outbox-268019@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 17/22] objtool/klp: Filter arm64 mapping symbols in
 find_symbol_by_offset()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072832.cRkL2SFVKg-GjU1jF4UOpBL9vxD_68Adv6KJHUkA_cU@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072832.cRkL2SFVKg-GjU1jF4UOpBL9vxD_68Adv6KJHUkA_cU@z>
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
Date: Mon, 14 Dec 2026 07:45:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool: find_symbol_by_offset() can still return mapping
  symbol via alias
--

commit 8efe4ab4175199edf959d17ca65449f0cbbb63bf
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Filter arm64 mapping symbols in find_symbol_by_offset()

This commit filters out arm64 mapping symbols ($x/$d) in
find_symbol_by_offset(), matching the existing section symbol filter.

> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index 2b8d3ab869017..0eed690cb2b55 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -160,7 +160,7 @@ struct symbol *find_symbol_by_offset(struct section *=
sec, unsigned long offset)
>  	struct symbol *sym;
> =20
>  	__sym_for_each(sym, tree, offset, offset) {
> -		if (sym->offset =3D=3D offset && !is_sec_sym(sym))
> +		if (sym->offset =3D=3D offset && !is_sec_sym(sym) && !is_mapping_sym(s=
ym))
>  			return sym->alias;
>  	}

[Severity: Medium]
Can find_symbol_by_offset() still return a mapping symbol through
sym->alias?

In elf_add_symbol(), alias assignment does not skip mapping symbols:

tools/objtool/elf.c:elf_add_symbol() {
    ...
	__sym_for_each(iter, &sym->sec->symbol_tree, sym->offset, sym->offset) {
		if (!is_undef_sym(iter) && iter->offset =3D=3D sym->offset &&
		    iter->type =3D=3D sym->type && iter->len =3D=3D sym->len)
			iter->alias =3D sym;
	}
    ...
}

Arm64 mapping symbols ($x/$d) are zero-length STT_NOTYPE symbols.  When a
co-located local label such as SYM_INNER_LABEL(..., SYM_L_LOCAL) precedes
a mapping symbol in .symtab, elf_add_symbol() overwrites that label's
alias to point to the mapping symbol.

find_symbol_by_offset() then matches the local label, passes
!is_mapping_sym(sym), and returns the mapping symbol via sym->alias.
Callers such as find_call_destination() then record and hash the mapping
symbol instead of the real call target.

Should elf_add_symbol() exclude mapping symbols when assigning aliases so
sym->alias never points to one?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D17
