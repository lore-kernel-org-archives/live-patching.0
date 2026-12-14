Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277675;
	b=KCM5vEITfRxmUT19DFW4TdsLMZO+Qke6hrYXZVroF+05zeOxRI4BSuXpB9F0+JXdZk03
	 7EjO9fOVyirWWJK2Ttq0tO8V7qxINuGNFy4iEHYlF16GLgqXhrVf414YJybOd0Agj8Kfe
	 DygKZcJeevpeiZ3rN5CY6x3nAe6dRiIsMEKkp/oqDDzgQhwngFWIWgb8E9JX0uzi2m/J0
	 cV8YkX1oN3SeHKnLUaPHphCXoVYqVfr6+wiaQTjERw5vCSsSFVdWSnX0g0sbfJSMQDT5g
	 W9lZyZVGKFg5egPpp6qjn+dtrrtQj8UjxXf7OH3CU+wuqKzFpCgYzA7sit9nuXKHJpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277675;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eOJcztRr4ascW9zdtrzGnA2LpCVLs2tPjXCJfd2+0IA=;
	b=w6RWNtl1Yuu1brefeZ6CGylghBja7bZWYaLXcYsgVSidUiFQ+pUyqfqE4vi3/QunjVMN
	 lyG/4d9Y6QGtDjDxp7yG2/L798s74ikr+E7tlxJs1RpuLLhW2eyClwXVOUXH4UyR3N6pw
	 ExYWniqEPetUgwrQ5uvAVG3MUZWGoDY/dA4fItXSUtdEY6ne3ygzFe3pb/QAHZ8AvH1/q
	 Xk6+a/d9mV1BRWwAqWIz2wE0YkbF3MWRn+UnRkJAon1dFkXdAF4PhIS2DTnwG4addk6XS
	 ou/uEL5saJthYq7f6P4PyiXZUPB/KT7uOwq4M87WvPSBOcRt6ZISWUiLcJLDFzuSc/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F99P+yQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBB7606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 19:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F99P+yQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26FAE1F00936;
	Mon, 14 Dec 2026 19:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277675;
	bh=eOJcztRr4ascW9zdtrzGnA2LpCVLs2tPjXCJfd2+0IA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F99P+yQOCTOu6JADpHBekRt++iaPpjw90XTYZ8Iq/CB0wlHR4PyTFBqC4CiidML+O
	 GDgSf8PIEo3YKj5MVhympSGAkyAzwtJ4c05Y3n5CpUjSHCWvLMyTfyCNYMJewxdZID
	 Kkat82O9gGSPf0tDY1xJUMtWJD0Q449XdEF8xr8mRTYYRQ2E04ytdvXT8BubzUax0t
	 Z5S1J1MMi9Byab49YqswhfxtfGZ/Cco+rZywcj9q7ml0aEiab5nFx17YN/RHWRm0ax
	 ACGLPRDPG/yMOeIdc4L1N9A4UzjnKtHxYxNZQyfIUYckf+pggTqwZlG22SY5BItFer
	 wEzZxmEbEgNRQ==
Message-ID: <sashiko-outbox-269379@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Song Liu" <song@kernel.org>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, live-patching@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261214193703.143922-2-kas@kernel.org>
References: <20261214193703.143922-1-kas@kernel.org>
 <20261214193703.143922-2-kas@kernel.org>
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
Date: Mon, 14 Dec 2026 19:47:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool/klp: demangled_name_len() strips .cold suffix on
  ThinLTO functions
--

commit b3b06791305c6a03be3e92407dce01065ca81b0a
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

objtool/klp: Demangle Clang .cold subfunction names

This commit marks Clang .cold subfunctions as STT_FUNC before calling
demangle_name() in elf_add_symbol() so that ThinLTO .llvm.<hash> suffixes
are stripped from their demangled names.

> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index a791f4ea6ec19..9bbdcd87d6d11 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -538,6 +538,23 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>  		entry =3D &sym->sec->symbol_list;
>  	list_add(&sym->list, entry);
> =20
> +	if (strstarts(sym->name, ".klp.sym"))
> +		sym->klp =3D 1;
> +
> +	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
> +		sym->cold =3D 1;
> +
> +		/*
> +		 * Clang doesn't mark cold subfunctions as STT_FUNC, which
> +		 * breaks several objtool assumptions.  Fake it.
> +		 *
> +		 * Do this before demangling: demangle_name() only handles
> +		 * functions and objects, so an STT_NOTYPE foo.llvm.<hash>.cold
> +		 * would keep its TU-specific hash in the demangled name.
> +		 */
> +		sym->type =3D STT_FUNC;
> +	}
> +
>  	sym->demangled_name =3D demangle_name(sym);

[Severity: Medium]
Does demangling foo.llvm.<hash>.cold here drop the .cold suffix and make
it collide with its parent foo.llvm.<hash>?

demangled_name_len() truncates at ".llvm." and returns everything before
it, so both foo.llvm.<hash> and foo.llvm.<hash>.cold now get STT_FUNC and
demangled_name "foo".  By contrast, non-promoted foo.cold keeps "foo.cold".

If a split static function is unpromoted in orig (foo and foo.cold) and
ThinLTO-promoted in patched (foo.llvm.<hash> and foo.llvm.<hash>.cold),
find_twin() via same_file() rejects the global promoted parent and matches
orig foo to patched foo.llvm.<hash>.cold instead.

Because calculate_checksums() and create_klp_sections() skip cold
subfunctions, the modified parent function is silently omitted from
.init.klp_funcs.

Even when both sides are promoted, find_twin() and find_twin_positional()
do not separate cold subfunctions from parents, so modifying or
resplitting a promoted function can fail correlation or cross-pair hot and
cold symbols.

Also, llvm_suffix() returns ".llvm.<hash>.cold" for cold subfunctions,
which never matches the ".llvm.<hash>" entry in suffix_map during
find_twin_suffixed().

Preserving ".cold" in demangle_name() so foo.llvm.<hash>.cold demangles to
"foo.cold" would keep cold subfunctions distinct from their parents.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193703.1439=
22-1-kas@kernel.org?part=3D1
