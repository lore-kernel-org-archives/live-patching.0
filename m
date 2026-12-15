Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364183;
	b=rS/UoxVah+c3ZP6TsMDyrwy7bdGzC3CPVMBm2nPopD+hJcl/2TtRIK9+CXg9wakNIKvR
	 hxX0qfcrrVz8iqZa90+qn+HUVz3uKadOlRObXgYRpG07dWEuKAg52G8HdVyzukQnUtlul
	 2ada6f+D1bCZsJY4zMbuJ281J4QzYHyeuPqbuw/EO1kUfTFAYHNZEK3pTxZ/uXH/jcORe
	 3fxVYhhHyza1KKX4w5tZCHRVWtTIK52rOLjGT4JJrdIw+OXvjsI9Lp/13TUfQW/wWSGw5
	 jk8Bx/4aFMFhuduErTGZXCHFkF3jhFfU94U8V2BQu0B0hexIBdjsl8enI4+k//i9DFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hwk6bbXgH9RRtbPD2GnI++q9OeH/lGDnGDerZ6IpK7M=;
	b=efGj2WG7DMlfiehtKVuzmmqY9ylIqHzAHHukzREwsahl/n2+QoDEdyCTaJGzy2JzPzZ8
	 kdFDj/8y1uDPWdUmrRqyI9aOZ+SNZ/lE6Y8Z/e4mL6YNHXZ6J2BPhuKMqFCutoXMEOGsX
	 ordGF+WBfjPkel0CUTqFVDuq3fuNHkl3Vw7Tg4nRMevPT+shXD4LMveyMW9u0FwgWWNOw
	 tm+kmLLRByd8LLglwYOq+da+aGVfQMqzp3rhq7PIHJScWnOaMfIZ3ovvnc1DS0Zz7s4Hh
	 v8CyfSUpTPXVAWHNQwhlyR90kygRZpj9bTsSUFYfZTN8UOdcwQM8pSBER3MXy3lMS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0Ge0tcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F1B606A321
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X0Ge0tcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E481F00936;
	Tue, 15 Dec 2026 19:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364183;
	bh=hwk6bbXgH9RRtbPD2GnI++q9OeH/lGDnGDerZ6IpK7M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X0Ge0tcMXQX7gTrvzoyZYMMdyRnX9ZgPDXhj/sN/jECEdZw5BLbA+sRPKwtVjrGiL
	 zBs4AY/yxnvYsCMj9dU2rSgFwZ3GQckf/GoQot/F756BVyeWLhMuA6PX+VNk10OzFu
	 JtFoUMuqVZwAZmce8zggoFt8HWRtozZbwMIfasGHkP7/I4wlqZf1F0+O3Nh4j1R0nh
	 Yi49tMJvahuHrhs+qtdD/HxvaE/f7WoHPyJJogM5ZVrQ5hiFRlL+3plKteGVvqCXOg
	 uY/ZWHvkH4hcwnKmRDb0q6oHjNml7fL2edO1Vkhk2wJwoGT0ZSls37cx7hudSU+Pke
	 3WW5QAn3ROafA==
Message-ID: <sashiko-outbox-271374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] objtool/klp: Demangle Clang .cold subfunction
 names
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Song Liu" <song@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, live-patching@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261215193314.676198-3-kas@kernel.org>
References: <20261215193314.676198-1-kas@kernel.org>
 <20261215193314.676198-3-kas@kernel.org>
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
Date: Tue, 15 Dec 2026 19:49:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: Fixes trailer cites 020b71dcafee instead of
  0b8fc6adc3d9
--

commit 2148bd5354873da36312239e4dcb5de36229706b
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

> objtool/klp: Demangle Clang .cold subfunction names
>
> Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks
> them, but only after demangle_name(), which skips anything that is not a
> function or object.  When ThinLTO promotes a split function, its cold
> subfunction foo.llvm.<hash>.cold therefore keeps the hash in its
> demangled name.
>
> That hash changes with any change to the translation unit.  The parent's
> checksum covers the demangled name of its cold subfunction, so every
> promoted function in the unit that has one is reported as changed.  The
> cold subfunction fails to correlate and shows up as a new function.  The
> livepatch carries functions the patch never touched, and if any of them
> is notrace, klp diff rejects the patch.
>
> On a ThinLTO kernel, a one-hunk change to __filemap_get_folio_mpol()
> pulled in folio_wait_bit_common() and do_read_cache_folio() this way.
> folio_wait_bit_common() is inline, hence notrace, so the patch could not
> be applied.
>
> Mark cold subfunctions as functions before demangling them.
>
> Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()=
")
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

[Severity: Low]
Should the Fixes tag point to 0b8fc6adc3d9 ("objtool/klp: Use
sym->demangled_name for symbol_name hash") instead?

Commit 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()")
only changed demangled_name_len() and did not touch elf_add_symbol().  The
ordering bug was introduced when demangle_name() was moved ahead of the
.cold check that sets sym->type =3D STT_FUNC.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193314.6761=
98-1-kas@kernel.org?part=3D2
