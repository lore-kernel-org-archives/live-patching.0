Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304329;
	b=1ucGyUbPowEgaDTpYk2fsLwK0C7T1V0zPe4ieKYojoqVz0Oyl7X3RZywP4oTtPdSPdWG
	 b3aYctGAAcrz8qLHLsJHrQDjNAdhwZMCqEDtSyR0gwwghcCDVUXPKAfU7H77Pv12J0dVE
	 4TSFAmuNXJow57aSwdYxHbAQl8dNAfacSQ95r35aMhkiP3fCvZ35VfxPNUWNNXaEAMqJg
	 iDI41e8DnI0U7QegNSF5tfXPtemnxjwEvjshw6B/DnVy3OXTnjXAR2A14TtnjKYy14l4g
	 GrHGlrWsAFVQ5RhRVY3OeseN+okD+slVQ/MdwfkrioKmo9QfYHDJp8CwVxABngZIBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304329;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LyX5nGeVrX+exnsULi1Xb1XdH2YTVsbYmtzsDsTa5jM=;
	b=xQXpPUNi4/bDHIcRQiAamrfBQdWWFu2a9ehcs3qQUOnT9v0MCuM7td5UAwUt0kaXXyET
	 wRTn9O69jc5WX9HNlqz3Z0mIz7nBxN9FWtsqm6HCMiLm/gscVngQep3TvFB1NVKvURy6E
	 IHOTTEfzZJ/WFgogUYuz4USN6Ox8rdCcuacJERgspE2DdftI1GMtCgTIXm6BC8qv41prt
	 IyVpRWu+dGoUjS7P2pDoPAO6jsyygh+fjiKCj8P4VAsfhGthDXj0ypFlABY0XKvKs0uQc
	 1rF3hJ6cSsV+5+Wbx9eTCdg5SZkM3CXwkxL5qdyCQDj02VHNQ8/zQd/x3xo+XyQ99tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMOSArRf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66382606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 03:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMOSArRf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0921F01564;
	Tue, 15 Dec 2026 03:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304329;
	bh=LyX5nGeVrX+exnsULi1Xb1XdH2YTVsbYmtzsDsTa5jM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OMOSArRfI3JFak2pIVrfzRzpCljmxflL7NRsjG8wi3vG4+Pmx/2IBb3C3rkSuOrjG
	 X95SjzP/S+4Dmi/fAZwhSm7cPhC29YBxJ9oZsUij6uCDt9TSm1exjssyMBE/kgcNrN
	 3lF1MnzUYtK4M9qTYT+pxJPeuPBmBG6zkwScB/FD0Wy1bwFYxlTZPWJxQxR3JM5mmz
	 UwV9fc+TeEBUv0Hi6sHSTz76nMK17XzMGNjVR0K/btXQvfOF08WuMFqcX0RFpOTMpv
	 ahhg7yG6N5b1D1WA4H8mIH9+ABcIy1XiHmoqPxu9Ruze5YpstRTzrU9saaz9Wpmhas
	 YeS1aN68iic4Q==
Message-ID: <sashiko-outbox-269905@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in
 __patchable_function_entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261215025438.40243-1-dongtai.guo@linux.dev>
References: <20261215025438.40243-1-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 03:12:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: mark_traceable_functions() breaks mixed arm64
  BTI PFE offsets
- [Medium] objtool/klp: validate_traceable_functions() uses patched
  pfe_offset on orig
--

commit 6c8b8ec93b9b094ff94639e783047b610816e873
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Find ftrace call sites in __patchable_function_entries

This commit extends mark_traceable_functions() to scan
__patchable_function_entries sections in addition to __mcount_loc,
subtracting e->patched->pfe_offset from each entry target so architectures
using FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY can pass traceability
validation.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index ba7b8da8c1d41..e92ad3e455615 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1238,22 +1238,42 @@ static int mark_changed_functions(struct elfs *e)
[ ... ]
> +	for_each_sec(elf, sec) {
> +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> +			continue;
> +
> +		for_each_reloc(sec->rsec, reloc) {
> +			unsigned long target =3D reloc->sym->offset + reloc_addend(reloc);
> +			struct symbol *func;
> =20
> -		func =3D find_func_containing(reloc->sym->sec,
> -					    reloc->sym->offset + reloc_addend(reloc));
> -		if (func)
> -			func->traceable =3D 1;
> +			func =3D find_func_containing(reloc->sym->sec,
> +						    target - pfe_offset);
> +			if (func)
> +				func->traceable =3D 1;
> +		}
>  	}
>  }

[Severity: Medium]
Can subtracting a single object-wide pfe_offset break when an arm64 BTI
object mixes functions with and without BTI C?

With CONFIG_ARM64_BTI_KERNEL without CALL_OPS (for example CONFIG_CFI),
global functions start with BTI C (entry at +4), while non-address-taken
static functions omit it (entry at +0).  read_pfe_offset() latches the first
entry it matches, setting pfe_offset to 4 for the whole object.

For a non-BTI static function, target - 4 underflows when func->offset is 0
(under -ffunction-sections), so klp diff falsely rejects a valid traceable
function.  In a multi-function section it lands in the preceding function,
which can falsely mark a notrace neighbor as traceable.

When pfe_offset >=3D 0, target already lies inside the function, so adjusti=
ng
target is only needed when pfe_offset < 0.

> @@ -1266,7 +1286,7 @@ static int validate_traceable_functions(struct elfs=
 *e)
>  	struct symbol *patched_sym;
>  	bool error =3D false;
> =20
> -	mark_traceable_functions(e->orig);
> +	mark_traceable_functions(e->orig, e->patched->pfe_offset);

[Severity: Medium]
What happens here if e->patched has no __patchable_function_entries
sections?

cmd_klp_diff() only calls read_pfe_offset() on e.patched, which leaves
pfe_offset at 0 when no __patchable_function_entries section exists.  If a
livepatch marks a file's only traceable function as notrace, e->orig still
has CALL_OPS entries at func->offset - 8 while e->patched->pfe_offset is 0.

mark_traceable_functions(e->orig, 0) then looks up target instead of
target + 8, missing the original function and falsely failing with "no
ftrace call site, can't patch".  Running read_pfe_offset() on e.orig would
avoid relying on e->patched to describe e->orig's layout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025438.4024=
3-1-dongtai.guo@linux.dev?part=3D1
