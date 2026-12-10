Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874078;
	b=24HxsM+mWVbVAwAVeS0LJKx9bIfw4L2zYMrR2skYjwSF79MvcrwfR6vMpAFRP00BtL06
	 alNL0pRMxG1DptVLUGYyDQBb39nLm5r7qOvpS9MbpKgtsoBoGpyCtn43dJdOmsyY26+od
	 uiXBWs6RsPjpsWoMSzZ4bDpXhFrt14kt69pZEeUOgFwuk4lUA40TxZ5aVbMw7WBkOhn2q
	 xN8cFmbHbRQCU34s7QLbAxmi6l77sFW6jMcDKWu+dkcAPlLw90ztYcr6rC6ZRGvM2o5Ay
	 g0Z+mX6YLbqUSQv10AX0H2W2rS+gdc3QrMXnHOkdeGdRzS95Hl5D4uqNunX4uZskKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vqh4BLQ2iB9qIg/y3/IKYNKFksHxadvP4SY9rxEnem4=;
	b=eZlpq36MD1C6RcSWTPGFCWmPbmT6TNwvBB4QX7DFpf/PbEKlinlj4g5KtkDlMfSyojUq
	 BuYWOF4HcTXDjn0gBY/ptjFplAccsXakVd976WPCEDo6dPKIAceoXOrvr6+47C7piSWy3
	 5QDY6dE9AaDgdVK9CsWbTbGOeAHxWoWVnX6TtCZ8otD34FtNMJ1MdwHrVZDH19j/mdtVn
	 0soHpo1vbTHRGqUclP53fMagy5WKCOaURj+C+NeELw5SVHs5GuEwcOOc+ztv3Rh+IfyIp
	 C8d4k+liMurQK1S/C/ff3+GPXvTgRdb3r/VEN45+U8CSqaf8+p0yW0AlQpY8ax6LJRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMCsSUw4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2065606A31A
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMCsSUw4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D277A1F0092B;
	Thu, 10 Dec 2026 03:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796874078;
	bh=vqh4BLQ2iB9qIg/y3/IKYNKFksHxadvP4SY9rxEnem4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZMCsSUw40vBilODjf07Jm0PnJu4eRzIhgdLCt0bjtzBMP4B+bjd23/DaNxocBv4Cx
	 CM4ycllqUM3uZSm4276SQnFFwDg8O0gYAbxzobEwtxnObSWbmkge3pD1CFD1OpncIk
	 PSHTb6kxkh99rL7RYXxXv+qzZvG8cQRQwJoCLMnDKcm+H3xlJ4LJMcEm79hRPmZShI
	 Q2eiyWYbBbKY6ISY9NxZEkWVKI45W1S0UGgrmTxWxa857SFxYHHwlPoSrGW9x1xdzr
	 xj+hO1SHgbesOk7U9kjNRSbGZi2KR0foTJ8JSareJOPDMU0wxu9UgVjO6N0OvNHbOV
	 ukK8NYT194uGQ==
Message-ID: <sashiko-outbox-260100@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/7] objtool/klp: Compute sympos for colliding non-local
 symbols
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dylan Hatch" <dylanbhatch@google.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Miroslav Benes" <mbenes@suse.cz>, "Petr
 Mladek" <pmladek@suse.com>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Song
 Liu" <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org
In-Reply-To: <20261210031759.1376541-7-dylanbhatch@google.com>
References: <20261210031759.1376541-1-dylanbhatch@google.com>
 <20261210031759.1376541-7-dylanbhatch@google.com>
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
Date: Thu, 10 Dec 2026 03:41:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: find_vmlinux_sympos() fails on hidden
  SHN_UNDEF/STT_NOTYPE
--

commit 08dbb3c2ba9f6e2b0d5a7e5e3d8a3c4f56e485a2
Author: Dylan Hatch <dylanbhatch@google.com>

objtool/klp: Compute sympos for colliding non-local symbols

This commit extends objtool's klp sympos calculation and .klp.symid
generation to handle non-local symbols that share a name with local
symbols in vmlinux or loadable modules.

> diff --git a/tools/objtool/klp-sympos.c b/tools/objtool/klp-sympos.c
> index dfca9dd746812..409dc328d892f 100644
> --- a/tools/objtool/klp-sympos.c
> +++ b/tools/objtool/klp-sympos.c

[ ... ]

> @@ -310,23 +310,33 @@ static int find_vmlinux_symid_addr(u64 id, u64 *add=
r)
>  }
> =20
>  /*
> - * Find the sympos of a vmlinux-local symbol by ranking its final address
> - * among the duplicately named symbols in the linked orig vmlinux, repli=
cating
> + * Find the sympos of a vmlinux symbol by ranking its final address among
> + * the duplicately named symbols in the linked orig vmlinux, replicating
>   * the order in which kallsyms_on_each_match_symbol() counts them.
>   */
>  static unsigned long find_vmlinux_sympos(struct symbol *sym)
>  {
> -	unsigned long nr_matches =3D 0, sympos =3D 1;
> +	unsigned long nr_matches =3D 0, nr_nonlocal =3D 0, sympos =3D 1;
>  	u32 key =3D str_hash(sym->name);
>  	struct vmlinux_sym *vsym;
>  	bool found =3D false;
> -	u64 id, addr;
> +	u64 id, addr =3D 0;
> =20
> -	hash_for_each_possible(vmlinux.syms, vsym, hash, key)
> -		if (!strcmp(vsym->name, sym->name))
> -			nr_matches++;
> +	hash_for_each_possible(vmlinux.syms, vsym, hash, key) {
> +		if (strcmp(vsym->name, sym->name))
> +			continue;
> +
> +		nr_matches++;
> +		if (!vsym->local) {
> +			addr =3D vsym->addr;
> +			nr_nonlocal++;
> +		}
> +	}
> =20
>  	if (!nr_matches) {
> +		if (is_undef_sym(sym))
> +			return 0;
> +
>  		ERROR("can't find symbol %s in orig vmlinux", sym->name);
>  		return ULONG_MAX;
>  	}
> @@ -339,12 +349,15 @@ static unsigned long find_vmlinux_sympos(struct sym=
bol *sym)
>  	if (nr_matches =3D=3D 1)
>  		return 0;
> =20
> -	if (find_vmlinux_o_symid(sym, &id))
> -		return ULONG_MAX;
> -
> -	if (find_vmlinux_symid_addr(id, &addr)) {
> -		ERROR("no %s entry for symbol %s in orig vmlinux", KLP_SYMID_SEC,
> -		      sym->name);
> +	if (!find_vmlinux_o_symid(sym, &id)) {
> +		if (find_vmlinux_symid_addr(id, &addr)) {
> +			ERROR("no %s entry for symbol %s in orig vmlinux",
> +			      KLP_SYMID_SEC, sym->name);
> +			return ULONG_MAX;
> +		}
> +	} else if (is_local_sym(sym) || nr_nonlocal !=3D 1) {
> +		ERROR("no %s entry for symbol %s in orig vmlinux.o",
> +		      KLP_SYMID_SEC, sym->name);
>  		return ULONG_MAX;
>  	}

[Severity: Low]
Can this nr_nonlocal !=3D 1 fallback fail under CONFIG_LTO_CLANG_THIN with
-shared -Bsymbolic?

symid_needed() skips SHN_UNDEF linker-script symbols and STT_NOTYPE
assembly symbols, leaving them on this fallback.  Under CONFIG_LTO_CLANG,
CC_FLAGS_LTO adds -fvisibility=3Dhidden, so C extern references to those
symbols carry STV_HIDDEN, which propagates to the resolved definition.

When vmlinux is linked with -shared -Bsymbolic (as on arm64 and riscv),
the linker demotes STV_HIDDEN globals and weaks to STB_LOCAL.  If such a
symbol collides with an STB_LOCAL symbol, every match has vsym->local set,
leaving nr_nonlocal at 0 and aborting klp diff with a missing symid error.

For defined non-local STT_NOTYPE symbols, symid_needed() could emit a
.klp.symid entry directly, though colliding SHN_UNDEF symbols would still
need another way to be disambiguated after -shared -Bsymbolic localization.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210031759.1376=
541-1-dylanbhatch@google.com?part=3D6
