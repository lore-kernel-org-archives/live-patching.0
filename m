Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345161;
	b=b3w7I3dAGpepCzc7cWxacDaGUl0AXq+CGZl2p6KOxchy8D50u990OjqvmSqtclzeSyEn
	 hxvLTHim9tB5UTduAKKHVTjMF3nKyQfGwDb9WqXpzjIxgMmtxXv8DaMSsIU71+wr1XOun
	 yThYemxKUI3bzHoVMUmVKmpcUDv2SckBfuzejktBQW/ft/5BCvj/a9g/1TdvPdGKpnHx4
	 vkxCHme4/KWIq/opJnhVWHHvlQ7ydgLaGLh5CBY7f4uopytbtaZD5LFw+CJUBezzZXLhi
	 snO+zeYgNxjpptzABh0gH+jqYwpNk+gzhq5u8z5IIoTsh1neTIqAGWGsYTdu1AX+fqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345161;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gv36cDRYrj86zMjEDqygZ3k9TDEe5m81wfmNpQ2RBUE=;
	b=MyGeombmcEX++jeFyf+VUgTqF10TwOQE8zm3PEXIgXYrb9zZMcMRy3EZM5LWBxdXAu1C
	 +OsCoGESDHVJwY+qevaJOp0lmsgK3PCAa1US4tASgfaSKpOl+pnq00+RmTM9/+p1FCYYI
	 bZzBpaiXqBkOnmdecFdlKoeHJL2d+hL4QbN62QlpzLXnKK5e0VY+ZP/vuMwIaxyrsDOpg
	 f8gd4WmWp6QMaBv0nZ+GLgC5fa4Jws7IU+BKx/7XRl4DZZlxhP+cvg4u/URQ6bzLyVt+0
	 oUEw9bR6F5CC+OfSr8JA7usgik8TYMukMm+wq6PoUbc34PLzxJWnX1YZW804w1iaB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZKC2RzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3BD606A33E
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:32:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZKC2RzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788171F01573;
	Tue, 15 Dec 2026 14:32:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345161;
	bh=gv36cDRYrj86zMjEDqygZ3k9TDEe5m81wfmNpQ2RBUE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BZKC2RzIuHy9Z0V0KLOAYqQLLNtXK5GV6n2eK2aVUDgKcoj2hS8ZKDZ3p6UoWtle8
	 DUSJK/KNoNmSbOR69yBxFBsK3hQ9JtI1bnmcNY7zBmnzWhkRc+Xv5n8SLnLNt5HRMB
	 jiW2BxQxaAyj2wiBKS6gJg/7L/YtmyiGGqbr4XqKHS1lPYKq+4X3zKjBu/3hH7MTZb
	 6p2RgPOUvKALvrlLStxmc03WFzBYqKc2LTWwbZIwuM+vXb4mo8RGGA8SVWiDqS8b0o
	 QTASwClRUdcqul2j2k4BT/Zcc1xtiAgYtyN2W1RlXx9dY9VEOC9cl1wZDE101bF/B7
	 lPLUEWNp+lZMA==
Message-ID: <sashiko-outbox-270824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 10/19] objtool/LoongArch: Add
 arch_alt_ignore_new_reloc()
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-11-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-11-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:32:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: should_keep_special_sym() misses
  arch_alt_ignore_new_reloc()
- [Low] objtool/LoongArch: nonexistent commit SHA f9aab77c454e in commit
  message
--

commit b1dbd223fc79d74e28d1af8ebd74406b27b14fe4
Author: George Guo <guodongtai@kylinos.cn>

objtool/LoongArch: Add arch_alt_ignore_new_reloc()

This commit implements arch_alt_ignore_new_reloc() for LoongArch to fix an
undefined reference when building objtool with klp support and to ignore
zero-length alternative replacement relocations.

> Since commit f9aab77c454e ("objtool/klp: Ignore replacement offset of
> empty x86 alternatives"), klp-diff calls arch_alt_ignore_new_reloc() for

[Severity: Low]
Commit f9aab77c454e does not exist in the repository; the commit with that
subject is 636f230ce21e ("objtool/klp: Ignore replacement offset of empty
x86 alternatives").

> diff --git a/tools/objtool/arch/loongarch/special.c b/tools/objtool/arch/=
loongarch/special.c
> index aba774109437f..ad9ce70e1a4a3 100644
> --- a/tools/objtool/arch/loongarch/special.c
> +++ b/tools/objtool/arch/loongarch/special.c
> @@ -1,8 +1,36 @@
[ ... ]
> +bool arch_alt_ignore_new_reloc(struct section *sec, unsigned long offset)
> +{
> +	unsigned long entry_off;
> +
> +	if (strcmp(sec->name, ".altinstructions"))
> +		return false;
> +
> +	entry_off =3D offset - (offset % ALT_ENTRY_SIZE);
> +
> +	if (offset - entry_off !=3D ALT_NEW_OFFSET)
> +		return false;
> +
> +	return !*(unsigned char *)(sec->data->d_buf + entry_off +
> +				   ALT_NEW_LEN_OFFSET);
> +}

[Severity: Medium]
Does should_keep_special_sym() also need to call
arch_alt_ignore_new_reloc() for LoongArch empty alternatives?

Unlike x86's separate .altinstr_replacement section, LoongArch places
replacements in .subsection 1 of the enclosing text section alongside
STT_FUNC symbols.  should_keep_special_sym() inspects every relocation
of an .altinstructions entry before clone_sym_relocs() runs:

tools/objtool/klp-diff.c:should_keep_special_sym() {
    ...
	sym_for_each_reloc(elf, sym, reloc) {
		if (convert_reloc_sym(elf, reloc))
			continue;

		if (!reloc->sym->clone || is_undef_sym(reloc->sym->clone))
			continue;
    ...
		if (is_func_sym(reloc->sym) ||
		    (annotate_insn && is_notype_sym(reloc->sym)))
			return true;
	}
}

If an unchanged function in a shared text section has a zero-length
replacement at the start of .subsection 1 right after a patched function,
convert_reloc_sym() -> find_symbol_containing_inclusive() falls back to
offset - 1 and resolves it to the patched STT_FUNC symbol.

should_keep_special_sym() then retains the unchanged function's
.altinstructions entry with its ALT_ORIG_OFFSET relocation targeting
unpatched vmlinux text.  Loading the livepatch module can fail relocation
or run apply_alternatives() against live vmlinux text.

Skipping ignored replacement relocations via arch_alt_ignore_new_reloc()
before convert_reloc_sym() in should_keep_special_sym() avoids retaining
these unrelated entries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D10
