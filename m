Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335751;
	b=sqxbVlxSgVc3rI8vanCuZdmXeRNObCv7Z+TqIJrCBe+ss68Z+23WSoTkyVSAz2gBg46I
	 9j2bTZYY9v8R6AWRb87rTw1kaFzhSJsuOeWOFQcWB1JwscKtRI7WtR/TJ9h0LZE3iEhC2
	 nvN88oSbrtruXifA+Ehz6q5SmT1+XEja8+9poBIdJ+OCFTbXZTXQjZkbiJ6JqbmzaeHje
	 4QEhvFkcqlJQvp2SvXHSxLPjP+JDT4ns8sIsHNb4rb5IsBl2obyLSMZUN4Y5TYHxFOuFf
	 ZH1KRK91MmowJKquam0dJyYDTA+wMxKpGe17bioi8UKfzYDpGxstZEiImoyMGcDR7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hYVnHoTZrefJQlSIn8o4rphJ7nDLoG7xDDktdM3K4Sc=;
	b=qxzYtCU3cqIO6ycqYpHMYmiXdp8NQZN465/lsWgEt0gvpYOqTvyGOLsLf5nV7IWuXV8x
	 WVjL2SEN7ztbrQQ3NWPWqvD0q6YWgkU1u6GNyQa80KKLMOrAhgZZfjgOJCWvBkq6DzfwW
	 dshCZ1fQe4SXE9mMrrUimLIVmWntwlZCEzR9JOp39KMQ0BoaDIqeQblbljt0JVtikH79P
	 PmIjDJsAR5QDAYdba7kuFWP8jeJBTT1j1CwgD83PCnq1PyFg7HUynVyaVss2rtLh29tDS
	 9HProfgX7Ns3EAT+ebaNYDqD8D+EVj0MQNVv+tZlGTet6tUqclnAFFF/wF9x9KWitHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmvAYFRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98066606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 11:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmvAYFRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17481F01565;
	Tue, 15 Dec 2026 11:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335751;
	bh=hYVnHoTZrefJQlSIn8o4rphJ7nDLoG7xDDktdM3K4Sc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmvAYFRIu7Yp2U0bQyBk4dzVSxJyAWNtqckoyx6zCGloLoo6v8j9/xqGCyP6w3KxX
	 wNQZoJQPw1eASsIgQKy0aKt0UwVJ2WsvRJwFHwQaAPvRLKCVCanD653zPqAuaHYUUD
	 s39Rd0xVTSw4j6GfZman2wa+TSeCSDE5Rqlvsqjijlt84dcZy2IBTyw+IYn3tJex3m
	 BCXdhGHtJ2oI0cj4V45aqfefJY96QmO7gPFC8ucClHHqnEgSrlH54AHprbgQRxVMPu
	 b/j5Ltf2mDqj685BSI2AHgKhffVcRKjRsmoByOC85DAuXAJL9OnDI3VOnL8EcbK7g6
	 z2jP/3bHzBbww==
Message-ID: <sashiko-outbox-270525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/6] objtool/klp: Reference the original function when
 its address is taken
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fima Shevrin" <efim.shevrin@virtuozzo.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Song Liu" <song@kernel.org>, "Petr Mladek" <pmladek@suse.com>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Konstantin Khorenko" <khorenko@virtuozzo.com>, live-patching@vger.kernel.org
In-Reply-To: <20261215113937.976071-6-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
 <20261215113937.976071-6-efim.shevrin@virtuozzo.com>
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
Date: Tue, 15 Dec 2026 11:55:50 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: missing kCFI/FineIBT preamble check in
  orig_can_call_indirect()
- [Medium] objtool/klp: deferred module KLP relocs emitted for
  .altinstr_replacement
--

commit 59f8f703e65b7a140b93b99587dfe1d669c6840e
Author: Fima Shevrin <efim.shevrin@virtuozzo.com>

objtool/klp: Reference the original function when its address is taken

This patch updates klp_reloc_needed() so that text relocations taking the
address of a changed included function emit a klp relocation to the original
function instead of a regular relocation to the patch module copy, using the
klp symbol as the placeholder in clone_reloc_klp().

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index c73225fd63307..1d41ee9f1cb31 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> @@ -1274,9 +1274,21 @@ static bool klp_reloc_needed(struct reloc *patched=
_reloc)
>  	if (patched_sym->dont_correlate)
>  		return false;
> =20
> -	/* For included functions, a regular reloc will do. */
> +	/*
> +	 * For included functions, a regular reloc will do.  But if text takes
> +	 * the address of a changed function, use the original function: the
> +	 * pointer can be used after the patch module is unloaded.
> +	 *
> +	 * Calls, jumps and references into the middle of the function need the
> +	 * copy.  Only a changed, not cold function has a klp_func, see
> +	 * create_klp_sections().  If IBT does not let the original be called
> +	 * indirectly, there is only the copy to point to.
> +	 */
>  	if (patched_sym->included)
> -		return false;
> +		return patched_sym->changed && !is_cold_func(patched_sym) &&
> +		       is_text_sec(patched_reloc->sec->base) &&

[Severity: Medium]
Can is_text_sec() match .altinstr_replacement and emit a deferred module
klp relocation that is applied too late?

.altinstr_replacement has SHF_EXECINSTR, so for a loadable module livepatch
an alternative taking the address of a changed included function now gets a
deferred .klp.rela.<mod>..altinstr_replacement entry instead of a regular
relocation.

During load_module(), apply_relocations() skips non-vmlinux klp relocations
and post_relocation() -> module_finalize() -> apply_alternatives() copies
the unrelocated bytes into .text before do_init_module() ->
klp_init_object_loaded() applies the relocation, leaving .text unrelocated.

Excluding auxiliary special sections with
!is_special_section_aux(patched_reloc->sec->base) would avoid this.

> +		       takes_func_addr(patched_reloc) &&
> +		       orig_can_call_indirect(e, patched_sym);

[Severity: Medium]
Does orig_can_call_indirect() miss kCFI and FineIBT preamble validation?

orig_can_call_indirect() only checks ENDBR and .ibt_endbr_seal, returning
true whenever IBT is disabled.  Under CONFIG_CFI without IBT, if a changed
static function was not address-taken in the original object, Clang omits
__cfi_<func> in e->orig while emitting it in e->patched.

Redirecting the pointer from the cloned copy (which carries __cfi_<func>)
to the original then causes indirect callers validating the kCFI type hash
to trap with ud2.  Under FineIBT, a changed function signature or an
unsealed original lacking __cfi_<func> similarly traps on indirect calls.

Should orig_can_call_indirect() also check via get_func_prefix() that
patched_sym->twin has a __cfi_ prefix with matching type hash bytes when
patched_sym has one?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215113937.9760=
71-1-efim.shevrin@virtuozzo.com?part=3D5
