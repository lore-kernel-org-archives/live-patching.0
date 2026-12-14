Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234678;
	b=oOQKydSbHtXuiDuXFBsOSQNvYqVhSfkjBCm2ZLara5g2/Q+W2Uqm9gmwTIgu23+0FfcE
	 ez3YmXdRdD/zpafOezoK5kQJYLwY9sSo1Ef0wGoJOhGuqHOSs2U7YMzSOiHjr9+WZfzW3
	 aFQsq7WvYRhPzzES8BLNZxmNiG2R8QIFHGLPqqbWOd6Bo7JRlaL3hWvRd6Ku0HiYx97Dw
	 3G7m32KtXUH7hmw7FMqEpVCs6AyCoXk1ydOCtuENG4ZJRdFlews9VKF0Gif7+okUfjmSQ
	 bVLwwpfZ3CwVxE6iqCehzr4bVSXM0qH08y3Eug35tkLfYr+mHtJeNLyu2lI1cwr6aVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234678;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AtgTL0GFHTjxLwehxlK8TA3M0y591d3nb/RrmDgJwBY=;
	b=lSwv4booTYUcelavMbIvCaBdVvkpUQLGNcjIMO4lXySSIcjvyd0WRbNjDWN/hWEP8WAL
	 MILGqjshA+d1+WnlHYY3gm+2doGmuiU2nU+2kY8i49kvzWVpoYLHQh7dgfYxHhqxqB+xx
	 wWaLkBe9eMzV+7MJePGyrX4G31DjTaOcAw/kne+zvyGK/k+ty8rBnFkJIw6CpFV1ZpvI4
	 5Qq/SkWC0aFsfdg85jzzbxwtemCn4TKbpn/EGHSLGb9j8jVexuHUkral4VCpn7CoGDVbS
	 DwG3YoRZ/n3V7HxL7iPs9ciMbllJF7Cs2/YoeDvdwfp8SipEju+qbz8AtYgKNd5/KBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF2JyKGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0A7606A33A
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dF2JyKGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDFA91F01565;
	Mon, 14 Dec 2026 07:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234678;
	bh=AtgTL0GFHTjxLwehxlK8TA3M0y591d3nb/RrmDgJwBY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dF2JyKGxIdPCe1V5XGJabcwnVX8oRAijXUmCGSWp11ofROv+9mBa8/oy3Q+ZGo4Bs
	 s+ppSKmY2dID86h2VVz2x6lz6KOJJh/ldYQX/0rkt2B5nSvmCz4p0+9Uf1eUFtycXb
	 UjMopRHjBftcKy3X1Ag1cx1TIPvpLoqKhLkz2qZAekRHSIzlsTczr0a+8WXjMnYeBM
	 2XmyG2KxkAYlOrczo4zmAeNw0Sy46RpfITbHOaExesAitYupiPFMjNn318j5u2pm9y
	 e/MDWEZh+2RqoSBo6lWVd9FmQ09kRuRm6wqA3rOAD2IUNQvawzrSfjCO9axjXyR4xb
	 kzH1QhtYq79hQ==
Message-ID: <sashiko-outbox-268032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 14/22] objtool: Reuse string references
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <250e72a3868f6302566a9b41f8bcca6499a98e24.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <250e72a3868f6302566a9b41f8bcca6499a98e24.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:51:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool: elf_find_string() scans alignment padding and splits
  ADRP+ADD
- [Low] objtool: quadratic linear scan in elf_find_string() during klp
  diff
--

commit 4a31693c5399870d8e84dd0016ef36f5ae42ff1a
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool: Reuse string references

This commit adds elf_find_string() and updates clone_reloc() in klp-diff
to look up existing strings before calling elf_add_string(), avoiding
duplicate entries for arm64 adrp+add relocation pairs.

> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index 8bf225d70d918..f7dda8ce95d23 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -1379,9 +1379,32 @@ struct elf *elf_create_file(GElf_Ehdr *ehdr, const=
 char *name)
>  	return elf;
>  }
> =20
> -unsigned int elf_add_string(struct elf *elf, struct section *strtab, con=
st char *str)
> +int elf_find_string(struct elf *elf, struct section *strtab, const char =
*str)
>  {
> -	unsigned int offset;
> +	char *d_buf;
> +	int i;
> +
> +	if (!strtab->data)
> +		return -1;
> +
> +	d_buf =3D strtab->data->d_buf;
> +
> +	for (i =3D 0; i < strtab->data->d_size; i +=3D strlen(d_buf + i) + 1) {
> +		if (!strcmp(d_buf + i, str))
> +			return i;
> +	}
> +
> +	return -1;
> +}

[Severity: Medium]
Can elf_find_string() match zero alignment padding bytes as an empty string
and return an unaligned offset?

elf_add_string() delegates to elf_add_data(), which aligns each new string
to sec->sh.sh_addralign and leaves zero padding bytes between entries.
Because this loop steps by strlen(d_buf + i) + 1 without rounding up to
strtab->sh.sh_addralign, it inspects those padding bytes.

For an arm64 adrp+add pair referencing "" in a .str1.8 section after a
4-byte string, the first lookup misses and elf_add_string() adds "" at
offset 8.  The second lookup matches the zero padding at offset 4, splitting
the pair and forming an out-of-bounds pointer across a 4 KiB page boundary.

Validating sh_addralign and advancing i to
ALIGN(i + strlen(d_buf + i) + 1, strtab->sh.sh_addralign) skips the padding.

[ ... ]

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index e7ebbc153addd..b5010ac738dd9 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1593,7 +1593,9 @@ static int clone_reloc(struct elfs *e, struct reloc=
 *patched_reloc,
> =20
>  		__dbg_clone("\"%s\"", escape_str(str));
> =20
> -		addend =3D elf_add_string(e->out, out_sym->sec, str);
> +		addend =3D elf_find_string(e->out, out_sym->sec, str);
> +		if (addend =3D=3D -1)
> +			addend =3D elf_add_string(e->out, out_sym->sec, str);
>  		if (addend =3D=3D -1)
>  			return -1;
>  	}

[Severity: Low]
Does calling elf_find_string() on every cloned string relocation make string
cloning quadratic in klp-diff?

Previously elf_add_string() appended via elf_add_data() with power-of-two
overallocation for amortized linear scaling.  Now clone_sym_relocs() ->
clone_reloc() linearly scans the entire section from offset 0 on each string
relocation, calling both strcmp() and strlen() on every prior string.

When many functions share a string section like .rodata.str1.1, this makes
large livepatch builds quadratic, and the second half of each arm64 adrp+add
pair for a new string always rescans to the tail.  Indexing section strings
in a hash table would keep lookup and insertion amortized linear.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D14
