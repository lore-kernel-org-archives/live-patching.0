Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783254;
	b=pizKSKLNocUCHemvRs+MaBD4rquJVXkk4TyQMxjGlQREkmzdoY9mGkIdU+aFZtnFm8E9
	 jKk/1nlDhXi6pc/eDSS4PnVyuPIFBWvNAeT7ndMOPtPwdq0hjCUwoJn2ilsYl+gfJpf71
	 cPAuwPiVM1sRHUyHZ9RrjWjg9AIJnm2YxJbm/02S1/G2/kqYqHyV1NlSJL2vEV4iPUQDk
	 kmfjW7ubC+ZtcO8TXNFgs5gCYrLse7V1I6BVs2j9yBHjQMAGonotUj1H3OvuS/Mtosj4p
	 FwomRiftkXxp5pkTXHOvjOItghN8xu/SfB/LkD0WRz9W3Sn58XMsbruVdQb75WV+SCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783254;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=arsgTr/1iDMRtrue6AEXASZOsGtwjzwZvIMl33gL+oc=;
	b=jRXfnN4buaQ1FQoaZp/OAstM6yjE0R2Wji+e5Fiy2udb6DFwHqab7F9R+AKbamehvzHa
	 Pk0hMhMdW1OA6OXFSzvlhivlTyjd5JssMv3ZYF3BRPW6GCtYv5bzFkYeXSKJIq4Kacl/9
	 a+B2YjXJjxYuXOYPyeAlMN7/2lglBU/QdH7xIqT7RmM35LI+/pW3z0cfua3L3s2Ih6EoB
	 2Bv3bkXDhLOVvLnYq5yg4DjF95sPO7geeRuwTZBcr/ecmj0HhFRsuO+NqXafb/j0H4pC1
	 Xg/3YZoYUM4adC1z1ZSgEo6VtxLrj+9p0/EfAqVoZwFc702cv0st1v9lBUD2NJa4oPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOrSkYWC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E83606A31A
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 16:14:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QOrSkYWC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838051F000D9;
	Sun, 20 Dec 2026 16:14:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783253;
	bh=arsgTr/1iDMRtrue6AEXASZOsGtwjzwZvIMl33gL+oc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QOrSkYWCAR5m5yuRzdTBC53QfHck0ecptRdGO815WQ1/ysUiIEgs7NWu7iSPxRA4x
	 5Eb9UzwUtmIpu3GaFONCsO/fbQgIn/TbTDJZIuovDzwB81t1Z6zHUvA3unpzt493G+
	 ZutDD4nzat9UC1K21NfiQoTwn1hPTFmt3gFGDRoUDrz9S3WOx0fGh9MR2q/k3mFROc
	 aNrd4BuAg3fHqxmSxN7eQmc1IIAMTjJuukpBUMX3VZ1kMRBiYET6PnxPypvaIPo3di
	 Ryq6aeBxrMcn96M5DQSKKrGpGfh5KoWRfizv2KKnkTf4k2iJK5zHCKWK6sbqYtw17A
	 kAj+aQ6SndJ0A==
Message-ID: <sashiko-outbox-280516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/5] objtool/klp: Find ftrace call sites in
 __patchable_function_entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, mbenes@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261220155739.400833-3-dongtai.guo@linux.dev>
References: <20261220155739.400833-1-dongtai.guo@linux.dev>
 <20261220155739.400833-3-dongtai.guo@linux.dev>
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
Date: Sun, 20 Dec 2026 16:14:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] objtool/klp: read_pfe_offset() fails on objects with only orphan
  PFE entries
- [Low] objtool/klp: mark_traceable_functions() lacks
  ARCH_HAS_PREFIX_SYMBOLS guard
--

commit fbf8fbe7b795a6654a2c0a06a6ed4d7121bbf561
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Find ftrace call sites in __patchable_function_entries

This commit extends mark_traceable_functions() to scan
__patchable_function_entries sections in addition to __mcount_loc, and
moves read_pfe_offset() to run on both the original and patched objects
after detecting changes.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 49442f65ae9dd..66f7df6cb8ad5 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1258,16 +1258,34 @@ static void mark_traceable_functions(struct elf *=
elf)

[ ... ]

> +	/*
> +	 * With FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY the call sites are
> +	 * recorded in __patchable_function_entries.  An object can have many
> +	 * sections with that name, typically one per function.
> +	 */
> +	for_each_sec(elf, sec) {
> +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> +			continue;
> =20
> -		func =3D find_func_containing(reloc->sym->sec,
> -					    reloc->sym->offset + reloc_addend(reloc));
> -		if (func)
> -			func->traceable =3D 1;
> +		for_each_reloc(sec->rsec, reloc) {
> +			unsigned long target =3D reloc->sym->offset + reloc_addend(reloc);
> +			struct symbol *func;
> +
> +			func =3D find_pfe_func(reloc->sym->sec, target, elf->pfe_offset);
> +			if (func)
> +				func->traceable =3D 1;
> +		}
>  	}
>  }

[Severity: Low]
Should this loop be skipped when ARCH_HAS_PREFIX_SYMBOLS is defined?

On x86, CONFIG_CALL_PADDING emits __patchable_function_entries for every
function, including notrace ones, and those sections are discarded at link
time rather than used for ftrace.

Because read_pfe_offset() returns early on ARCH_HAS_PREFIX_SYMBOLS,
elf->pfe_offset remains 0.  This loop then walks every per-function
__patchable_function_entries section in vmlinux.o and marks every __pfx_*
symbol as traceable.

Returning early when __is_defined(ARCH_HAS_PREFIX_SYMBOLS) before this loop
would match read_pfe_offset(), func_pfx_size(), and is_special_section().

[ ... ]

> @@ -2502,6 +2517,18 @@ int cmd_klp_diff(int argc, const char **argv)
>  	if (ret > 0)
>  		return 0;
> =20
> +	/*
> +	 * Read the offsets only if something changed: read_pfe_offset() fails
> +	 * if no PFE entry has a function symbol.
> +	 *
> +	 * The patched object may have no PFE entries even if the original does.
> +	 */
> +	if (read_pfe_offset(e.orig))
> +		return -1;
> +
> +	if (read_pfe_offset(e.patched))
> +		return -1;
> +
>  	if (validate_traceable_functions(&e))
>  		return -1;

[Severity: Low]
Can calling read_pfe_offset() unconditionally on both e.orig and e.patched
fail on objects whose __patchable_function_entries sections contain only
orphan entries without function symbols (such as removed weak functions)?

If e.orig has only orphan PFE entries and a patch adds a new traceable
function in e.patched, mark_changed_functions() returns 0 and
read_pfe_offset(e.orig) now aborts klp diff, whereas previously
read_pfe_offset(e.patched) succeeded using the new function.

The same failure hits e.patched when an object's only traceable function is
made notrace while an orphan PFE entry remains.

Modifying a notrace function in an object whose e.orig has only orphan PFE
entries also aborts in read_pfe_offset(e.orig) before
validate_traceable_functions() can report "no ftrace call site, can't patch=
".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220155739.4008=
33-1-dongtai.guo@linux.dev?part=3D2
