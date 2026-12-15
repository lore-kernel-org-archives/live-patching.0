Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336348;
	b=O4v5T7Vy43WaTG89zJNZitjdCv24fZFjfMJ1rJ4RSYhzi8il2zyhz9/Baf1wO7Dj9FLq
	 H1O1++yIdJDwii8bnMASp+YcOvRv/YYJUU/BerpYX18yjS50WHpaBv3/89M1YvHbiKyUU
	 yqkIUzvzHOpXW6ilEX0sCL57z6moWJvy9dxLcgBCBWS/zC3YO/5DcYtdCESn6eVdX1RUG
	 l4h99wVJ+kKQRZ3tVohQsa/103OeoI82ceCdgdSyQb1yCbYPvDPFbOPqPGdPQMOtVb5ns
	 sd7X0M7jDQ1/2wLR/yfMmpGAGSqS2kqZU6UxviuoPx/tqtqwb9DCLcJpReQ0UDD3acQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=e0KtJPNnfS34BHe+1RuUvt41ZiD6tWJ383q9jenYaSY=;
	b=IJSWCfxGNamYapJEGkxNU36FXjcOVnyiNrQBExmTpldj9kFFA6XHLZpqVSNPgPlaqayB
	 +aFeNndX8wrjgqbLguwqyaOCkO5BDG836IV/SLQzLG2raeurZ+wEq38poQ890BzLdwYPo
	 CCwCKBI628aLr+Y81hjurb0If0IgQAUNltGu4d8r/U+k6UeGZFhUwiR9SrKho+GQrdZNv
	 3BgsijatONtJ63NSfc4D+fpS51F+PYuknG30NtqSF5nyj4Hge6lBAhjKyPREQWNheIA+v
	 2JrpmeBh8HKG3YJHtWJiU7fW8xqgBL2OQMZ2pLBPxjejHJPFElT/bi6lvplkyevoCBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB8PqjrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1403C606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 12:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fB8PqjrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55CD91F00936;
	Tue, 15 Dec 2026 12:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336347;
	bh=e0KtJPNnfS34BHe+1RuUvt41ZiD6tWJ383q9jenYaSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fB8PqjrYapKgI4CtTVfwrzGaGmi8MwcPEIAn5AMjREVyP7dwYK1ZQH9sz9BkrCEZG
	 tCPSqdKV8INcm8oRIuVJa1HtakVyyBE9xav6RLMEZ7IfUkRbAcT8UOdlRDtv6s/kmx
	 7vwUCQp5ymt2uJ7M8dU/v1BCT3BQE7vWW54jTf0RGEP8gl+c2U08d3YMPl6da4sIsT
	 AEmVvRP7F8Qx0tshgCwK9FIYBVstJmprkDwYVJqbekpI8jB37s4X7EwhmBjFSsj3AD
	 S1nQlla8pM9sTkL30siVmu5FgdFueJw8790mk+3TqzVK4qSuj857eJz0AoAnZvFtrE
	 ylgKoZjiZ1nvQ==
Message-ID: <sashiko-outbox-270538@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/6] objtool/klp: Reject the address of a function with
 no usable ENDBR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fima Shevrin" <efim.shevrin@virtuozzo.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Song Liu" <song@kernel.org>, "Petr Mladek" <pmladek@suse.com>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Konstantin Khorenko" <khorenko@virtuozzo.com>, live-patching@vger.kernel.org
In-Reply-To: <20261215113937.976071-4-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
 <20261215113937.976071-4-efim.shevrin@virtuozzo.com>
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
Date: Tue, 15 Dec 2026 12:05:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: orig_can_call_indirect() misses unchanged
  functions without ENDBR
- [Low] objtool/klp: ibt_can_call_indirect() linearly scans
  .ibt_endbr_seal per reloc
--

commit c2346e6a5556e7f00f8ba73c75f9dd12a9a4bd41
Author: Fima Shevrin <efim.shevrin@virtuozzo.com>

objtool/klp: Reject the address of a function with no usable ENDBR

This commit makes objtool klp diff fail when a livepatch relocation takes
the address of a function whose original lacks a usable ENDBR instruction
on an IBT-enabled kernel.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 95d0d86666d7a..c73225fd63307 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> @@ -1205,6 +1206,58 @@ static const char *find_modname(struct elfs *e)
>  	return modname;
>  }
> =20
> +/*
> + * With IBT an indirect call must land on ENDBR.  A function can not be =
called
> + * through a pointer if it has no ENDBR, or if its ENDBR is listed in
> + * .ibt_endbr_seal: the kernel overwrites such ENDBR at boot or module l=
oad.
> + */
> +static bool ibt_can_call_indirect(struct elf *elf, struct symbol *func)
> +{
> +	struct section *sec;
> +	struct reloc *reloc;
> +
> +	if (!arch_func_has_endbr(func))
> +		return false;
> +
> +	sec =3D find_section_by_name(elf, ".ibt_endbr_seal");
> +	if (!sec || !sec->rsec)
> +		return true;
> +
> +	for_each_reloc(sec->rsec, reloc) {
> +		if (reloc->sym->sec =3D=3D func->sec &&
> +		    reloc->sym->offset + reloc_addend(reloc) =3D=3D func->offset)
> +			return false;
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Does this linear scan over .ibt_endbr_seal scale poorly when diffing
vmlinux.o?

clone_reloc_klp() calls ibt_can_call_indirect() for each function-address
klp reloc, and every valid target runs the loop to completion across all
.ibt_endbr_seal entries in vmlinux.o, even for repeated references to the
same symbol.

Marking sealed functions in a single pass via a flag on struct symbol, like
mark_traceable_functions() does for __mcount_loc, would avoid the repeated
full scans.

> +
> +/*
> + * Can the original of a patched function be called through a pointer?  =
ENDBR
> + * in the patched function means the kernel is built with IBT.
> + */
> +static bool orig_can_call_indirect(struct elfs *e, struct symbol *patche=
d_sym)
> +{
> +	if (!arch_func_has_endbr(patched_sym))
> +		return true;
> +
> +	return ibt_can_call_indirect(e->orig, patched_sym->twin);
> +}

[Severity: Medium]
Can orig_can_call_indirect() miss unchanged functions that lack an ENDBR
instruction on an IBT-enabled kernel?

clone_reloc_klp() only runs when patched_sym->included is false, so the
target function is unchanged between orig and patched.  For an unchanged
__noendbr function like io_serial_in(), arch_func_has_endbr(patched_sym)
returns false and orig_can_call_indirect() returns true immediately.

This leaves the !arch_func_has_endbr(func) check in ibt_can_call_indirect()
unreachable for unchanged functions, allowing a livepatch to take their
address and raise #CP on the first indirect call.

Detecting IBT at the ELF object level (for example via .ibt_endbr_seal or
ENDBR on any defined function) instead of on the target symbol itself would
catch these functions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215113937.9760=
71-1-efim.shevrin@virtuozzo.com?part=3D3
