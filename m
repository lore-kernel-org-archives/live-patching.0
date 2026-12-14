Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234474;
	b=0sGWflU/1oaVylq2eIWGr+/IxeKh5NkoC5dmxkoF0GI/G4Jd4w3psGokAmGbMLVPGILk
	 t57SbU500epdqPzpM8/i7uCB0wp3OBMRdywYnifvuBS09AKZDHd90GNZGDYugGOSvSKsf
	 Z86NyBkCsZIXTx3LrxoMbTklML/kfN1OwGpzTf1oS0tKsZ/vFD6Wzbg9wTJ6bB6YI0d0c
	 3edQB6tScK7nlP1vmEhlbxNU5tczPT60i746PvBFOclne/w40gpQ32aIBv7CT1QOUhv2r
	 6JjZnnH1736soG0UtajgEWcjt7EOxTBx7M7r1xI0gogoMpcSuiSz+wkbEkHgixoeKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234474;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oR8/ezugIYpQTkhHzRjli46qjck6V56BGNX6vXO7C2M=;
	b=JnPEUKOUqQ2+9pbga4R06MvznYBPlueIdQTiXNaHjqxLQYN9CMNKWoYK+xhXBna/NAKA
	 EGmrfSX6UnrtZXPwX+IiT5yxPMYn4XlnvIWS7UY8bRELINl1YEQHqtfWd0/DLBAqU0Sc0
	 rnS+2C4r+zhUi4AIcLkz+uEWfU3VjMY2x/bgdWGNdEMGxv3BXPSO3PC+FQ6F7j9oRHGH8
	 zwWt8XVyjECavLYWUCRYqzZcFT2P4YKWZic6bB+9GN5vL2wX4qmUIPkrWrlwyykicyVLj
	 Uo7ZIaL2uSQHkTxMcEeKElJdqWIEJQv+EbhJDZ5kziSgmW0V/Wz0qLsufbUwVu+1Uaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHJ0jQei;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F47606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHJ0jQei
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CEA1F01563;
	Mon, 14 Dec 2026 07:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234474;
	bh=oR8/ezugIYpQTkhHzRjli46qjck6V56BGNX6vXO7C2M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHJ0jQeimol2AyLHNgvqre+l5Gm9kxz1PuDWK2NiCwfddmhaHcVUpKXyp1xXCA33t
	 HVCZIOopOhikq6zVCbFZUPgYvU4dqNTLx2buRQbgwLWdF8e6li5U4vq9GKLmbxX4IQ
	 co5ZBlT3/WbnUsXjqRAo8ObRky1zSgwwK/Ioxitz3Yj6sxoGqci5d6DYwzHJimAWJ/
	 oSGiLqoy4277BpNQePbaPJZA2jPHZkizcOkpkoRpxHrHUdlfIWiQO7+Ur5djdBKDZX
	 T/vjosIvvKvp8MIcNsPoe68Djhq8kO6B2uCYK4euKNjxdgoZOYoOAmemUhZYgFDpij
	 VdO6CGziQHnGA==
Message-ID: <sashiko-outbox-268027@kernel.org>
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
In-Reply-To: <0de7606c072df3439d172560510a9fd9a29791bc.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <0de7606c072df3439d172560510a9fd9a29791bc.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:47:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool: find_symbol_by_offset() can return mapping symbol via
  sym->alias
--

commit 44e9f737189dfef82ad4154f4839a1172c5970da
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool/klp: Filter arm64 mapping symbols in find_symbol_by_offset()

This commit filters out arm64 mapping symbols in find_symbol_by_offset()
alongside section symbols.

> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index 2b8d3ab869017..0eed690cb2b55 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -160,7 +160,7 @@ struct symbol *find_symbol_by_offset(struct section *=
sec, unsigned long offset)
>  	struct symbol *sym;
>
>  	__sym_for_each(sym, tree, offset, offset) {
> -		if (sym->offset =3D=3D offset && !is_sec_sym(sym))
> +		if (sym->offset =3D=3D offset && !is_sec_sym(sym) && !is_mapping_sym(s=
ym))
>  			return sym->alias;
>  	}

[Severity: Low]
Can this still return a mapping symbol through sym->alias?

Unlike section symbols, arm64 mapping symbols are zero-length STT_NOTYPE
symbols, the same type and length as a local assembly label.  When a
mapping symbol appears after a co-located zero-length STT_NOTYPE label in
.symtab, elf_add_symbol() points the label's alias at the mapping symbol:

tools/objtool/elf.c:elf_add_symbol() {
    ...
	__sym_for_each(iter, &sym->sec->symbol_tree, sym->offset, sym->offset) {
		if (!is_undef_sym(iter) && iter->offset =3D=3D sym->offset &&
		    iter->type =3D=3D sym->type && iter->len =3D=3D sym->len)
			iter->alias =3D sym;
	}
    ...
}

find_symbol_by_offset() then matches the label and returns its sym->alias,
handing the mapping symbol to callers such as find_call_destination().
Excluding mapping symbols from alias updates in elf_add_symbol() (or
checking !is_mapping_sym(sym->alias) here) would prevent that.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D17
