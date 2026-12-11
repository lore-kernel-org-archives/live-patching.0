Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974409;
	b=WCaRoseX5VBJ+GQv0Ez9+BwFUxn458iNZEDd+5q3N+aviho7VshDQMm25bvPDAdYpUKa
	 RmrLAXdA+6EaALVPYTCSAFIrx1uuSn4b6kI2UhrxiX04e0XP8YnYtiIM+ohNg7u9tc8GC
	 x3nyUa+H9cubbWUQbvE5a38WuzAP8+ORnr+e4RqvxgXZ0FVnDtoeUwVwuLgfGkFkophtA
	 pxP0BHLu14mtzoMqZdLG0zIt38HCUFrohX7dfRO4xASTMzyRbwAwq3oOYm1MsmtI5Nylh
	 T0IroL1IPqwE/4AmF0muJAN6aCxEhWhvNm3a0Xl0e1mvOioskXj4MeUmiHzXQ7qldHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974409;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W8EldMYLX+vYOH21Rq32FAn2oYz6qBOj104lNrU+VHw=;
	b=ujhrd7G3AJf+7TqGc1QUdcBMeWWHP9g1m8PigCDz3OenNNZoTnpAgBYrJT2uXqwUr3F3
	 CqUdVtFamoNF6EfRqsedvIPUGpZRNtzixDSM3l8sl8Tz0NToG7rstN38WRbNbsYbIerQf
	 vybWpqSZM/9tLURTCZf+8VD/O+LzcrJd5uAOCw3D8AvQfHdGBguHXJEkAxiPChs33XspT
	 MhUCY3Xj2TTobIEyc3n9BeDP+HVkhxSSh1XlByiji3zkLrtrpexUabQOfLQTune5sohaI
	 TkZ2sbsG15JES00U7aS7zVT1KbIilYZmS6fqHFQQwoSoY7LB1fcM9i5sbda8TvfPVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4YfQXEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD4D606A31D;
	Fri, 11 Dec 2026 07:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4YfQXEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6E21F0092B;
	Fri, 11 Dec 2026 07:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974409;
	bh=W8EldMYLX+vYOH21Rq32FAn2oYz6qBOj104lNrU+VHw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S4YfQXEzXyqviU4d0kKgWqtIKCcixlmJ5PbUvsTshW0Hw8W+Mp01ahVMrw7E7cn+1
	 oxt2IoUtD5gm2pAjvhiNkQdhPBpBLECEwM2Qn8RBLcEdEb1uE0EsMgiihEu+znFxKe
	 v01EVVotEsxnfp4qWIDA3oKhCDzw6Q8x2r7NEEfVV8taWCGyJFcOxF9Oio1n5DWSEX
	 Ygurr/D069bWDMHYRn02K/V/hd5K0C+AxWFDvMAgl1iEi3k2hLzXZMtRJMxv4uYjLF
	 EPn977cuXbXwLeE5FkEyQUyFwdqUgtzhDaPj0pFV25t15SFXtQptkQ1RqJRhSJwJot
	 dJG/XmEKehcbQ==
Message-ID: <sashiko-outbox-262792@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislaw Gruszka" <stf_xl@wp.pl>, linux-modules@vger.kernel.org, "Sami
 Tolvanen" <samitolvanen@google.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>
Cc: linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, "Daniel
 Gomez" <da.gomez@kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Jordan
 Rome" <linux@jordanrome.com>, "Viktor Malik" <vmalik@redhat.com>, "Petr
 Mladek" <pmladek@suse.com>
In-Reply-To: <20261211071623.20407-4-stf_xl@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
 <20261211071623.20407-4-stf_xl@wp.pl>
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
Date: Fri, 11 Dec 2026 07:33:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] module/kallsyms: symbol_classify() missing SHN_LORESERVE check
--

commit a54c2f6783ec451facedb2b5ac1eadc2f95f887d
Author: Stanislaw Gruszka <stf_xl@wp.pl>

module/kallsyms: enable indexed text lookup for livepatch modules

This commit removes the early livepatch return from symbol_classify() so
that eligible livepatch core text symbols are indexed for binary search
while preserving all other livepatch symbols.

> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 12239bdd519b2..ccf71ac44d1c8 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -89,17 +89,19 @@ static enum symbol_class symbol_classify(struct modul=
e *mod,
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
> +	enum symbol_class lp_or_ignored =3D
> +		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;
> =20
> -	if (symnum =3D=3D 0 || is_livepatch_module(mod))
> +	if (symnum =3D=3D 0)
>  		return SYM_CORE_OTHER;
> =20
>  	if (src->st_shndx =3D=3D SHN_UNDEF ||
>  	    src->st_shndx >=3D info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return SYM_IGNORED;
> +		return lp_or_ignored;

[Severity: Low]
Should symbol_classify() also exclude reserved ELF section indices
(src->st_shndx >=3D SHN_LORESERVE), as elf_type() does?

elf_validity_cache_sechdrs() does not reject e_shnum >=3D SHN_LORESERVE.
A livepatch module with e_shnum > SHN_LIVEPATCH and a core text section
at index SHN_LIVEPATCH now classifies SHN_LIVEPATCH symbols as
SYM_CORE_TEXT and inserts them into mod->core_kallsyms.text_idxtab.

copy_module_elf() aliases mod->klp_info->sechdrs[symndx].sh_addr to
mod->core_kallsyms.symtab, so deferred relocation later writes
sym->st_value without synchronization while RCU readers search
text_idxtab:

CPU0                              CPU1
klp_module_coming()
  ...
  klp_resolve_symbols()
    sym->st_value =3D addr;
                                  module_address_lookup()
                                    bsearch_text_symbol()
                                      kallsyms_symbol_value()  <-- data race

Because bsearch_text_symbol() assumes text_idxtab stays sorted and
updates *bestval and *nextval without bounds clamping, an unresolved or
concurrently mutated SHN_LIVEPATCH entry corrupts kallsyms lookup
results and symbol size calculations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211071623.2040=
7-1-stf_xl@wp.pl?part=3D3
