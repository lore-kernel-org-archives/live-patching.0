Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345325;
	b=ImdnP8/IwuuYL5AInWyOOh9PjxxsbWUCcg3mwYCxMfW5vy/0LtdjMJp0DW5mP1D8MUYE
	 398xg68rt00uajhthmK/75yYm375qxa3GEzqixeZOPJmZ+Dj8hykNmYUPK+Pne3v5ZPtQ
	 1AAHZn9H5h+Iw6FC70aq0vWCPeWhBYFbgnUg1+Uy2npzpVXzPvCsJTzlLscf0bvKT28b0
	 +ktT5gw2ra/6FYYd/gGZC7owOfC/LFHbtttlmKSlDaPRXfGyF1LFm8w7jfKAURnwDjMN4
	 hTmfSdKNEFJdApk1cTw/vBJVavY/Fw5wH8g1ZoAgVvjin3MW1V4UNHXDJ40QEGpg9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/7IEwC+kr9mE24q57pvMqlR8zF99ySE/JOZb1QtW0Lc=;
	b=12KweHS/EotSkgNMwcMoR7tE2UKqYAIuRV1rLpsv6h7iJBxMuONdXMo7Ny9N1LmOKhLI
	 MMBteX7Lg7inqwsxo7HwBUivSlyrF9rZVGoWhRSDgPyfGnvapnjIUk/hwTLDBlvEiBkQx
	 xpMh98+W54zblUm299tzVpEL7EHjSRw7G6UFLrZYEGoDo0iMm+qIJpB03yGvF9LIa5Vax
	 /UKzsBvxhMbBgUatCOox4MV/JYoempP+59lTEHw5s7DXpx2Av5rSoY6yN23y8eg614mna
	 WkFn0OZaQ3n7/dN50WUMhDncXak4Wfx4tBK6AjjnmsZm/1VEDI15y4NmuKT7fDxwkow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJPS0WRZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE24606A332
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lJPS0WRZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEEED1F01568;
	Tue, 15 Dec 2026 14:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345324;
	bh=/7IEwC+kr9mE24q57pvMqlR8zF99ySE/JOZb1QtW0Lc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lJPS0WRZ5nMn45/w15C6iTmPjO3MvUChzYQJ3NUA0MGggEC7qss/Xb+AzXfKsiOzh
	 jFTsz9yImJ0HX3n50gWNftaRHGWfzCb/Oq0x+OYsZDBb9Jnovk07u6gV2+ei41cax5
	 58xOnHRBCy1VIqHF0HSxHFcY4vnMVpoSmjWwTgUuBNbL1mu6jnwYnHZKESdT+N+7qg
	 d+5wMQG1Ioh0sCaPy1dCh3peu4wUyAZ55NqB5QfvHtPdHkT+ml09iZYp40u5JTp8DS
	 IVyPqR2S78ES3KvQIRW0EvgKYZVM/2muNR3mMRe2qo85ZIXW2fATuRBod3EqnpAvX/
	 B8C7NQ1veu9GA==
Message-ID: <sashiko-outbox-270832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/19] objtool/klp: Keep LoongArch tablejump
 annotation table entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-6-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-6-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:35:23 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] objtool/klp: per-word tablejump_annotate filtering breaks
  entry pairing
- [Medium] objtool/klp: two-pass convert_reloc_sym() corrupts .LJTI*
  table relocs
- [Low] objtool/klp: quadratic O(N^2) scaling on shared rodata tablejump
  entries
--

commit e7eb19e1bff37975a2c3a78a91579b0abfa6cd2c
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Keep LoongArch tablejump annotation table entries

This commit updates should_keep_special_sym() in klp-diff to keep
.discard.tablejump_annotate entries whenever their referenced symbol has
been cloned, so that LoongArch jump-table words referencing .rodata
section symbols are not dropped.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 38beb2ff47fea..408609e701fbf 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -2090,6 +2090,7 @@ static int create_fake_symbols(struct elf *elf)
>  static bool should_keep_special_sym(struct elf *elf, struct symbol *sym)
>  {
>  	bool annotate_insn =3D !strcmp(sym->sec->name, ".discard.annotate_insn"=
);
> +	bool tablejump_annotate =3D !strcmp(sym->sec->name, ".discard.tablejump=
_annotate");
>  	struct reloc *reloc;
> =20
>  	if (is_sec_sym(sym) || !sym->sec->rsec)
> @@ -2102,6 +2103,16 @@ static bool should_keep_special_sym(struct elf *el=
f, struct symbol *sym)
>  		if (!reloc->sym->clone || is_undef_sym(reloc->sym->clone))
>  			continue;
> =20
> +		/*
> +		 * .discard.tablejump_annotate (LoongArch -mannotate-tablejump)
> +		 * holds pairs of words: a jump instruction and its jump table.
> +		 * The table word references the table via its .rodata section
> +		 * symbol, which the is_func_sym() rule below would drop,
> +		 * breaking the pairing.  Keep both words of each entry.
> +		 */
> +		if (tablejump_annotate)
> +			return true;

[Severity: Medium]
Can evaluating each .discard.tablejump_annotate word independently still
emit unpaired entries?

Because create_fake_symbols() splits each 2-word (instruction, table)
pair into two separate fake symbols, keeping any word whose target was
cloned breaks pairing in both directions:

When a cloned function shares .rodata with uncloned functions, the
section symbol is cloned, keeping uncloned table words without their
instruction words.  get_rodata_table_size_by_table_annotate() then hits
a section mismatch and breaks out early, miscomputing *table_size as 0.

Conversely, if a jump table immediately follows a named object symbol,
find_symbol_containing_inclusive() falls back to offset - 1 and rewrites
the table relocation to that symbol.  If it is uncloned or undefined,
the table word is dropped and reloc++ can read past rsec->relocs.

Creating a single 2-word fake symbol per pair in create_fake_symbols()
would let the existing is_func_sym() check keep or drop each pair
atomically without a special case here.

[Severity: Medium]
Does calling convert_reloc_sym() in both should_keep_special_sym() and
clone_sym_relocs() mis-retarget .LJTI* table relocations?

First, should_keep_special_sym() calls convert_reloc_secsym_to_sym(),
which rewrites a .L* label in place to sec->sym (.rodata) and returns
early.  Second, clone_sym_relocs() calls it again; is_sec_sym() is now
true, so it falls through to find_symbol_containing_inclusive().

If a named object symbol in .rodata ends right before the jump table,
the offset - 1 fallback retargets the cloned table relocation to that
object symbol instead of .rodata, causing arch_find_switch_table() to
fail when validating the livepatch module.

[Severity: Low]
Will keeping every table-side word that references a shared cloned
.rodata section symbol cause quadratic scaling in klp-diff?

For a shared .rodata section in vmlinux.o, this keeps O(N) orphaned
table words from uncloned functions.  clone_sym_relocs() linearly scans
all N relocations via for_each_reloc() for each kept symbol, turning
cloning into O(N^2) work and bloating the output object.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D5
