Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234432;
	b=R98K23JfF0F3QBnIjIgGB6fM2fBrYuMEgs1n7Nz1K5DQexJdw94HoXmudxgWtgUb6UaF
	 blp7+5HBMDDOanXyjSh7rCCnHppFBKvnRJEPOVrCC8rtymt/QjVFugkzaTX4nf0oaBh4R
	 QFe7vg6HvC0pbUld8uCDBA2P7icKsfvoOerAgQviFQaJjCL069PG+r9k3FkITCh4Rhwb0
	 VCG4KnIkBR0dvOfeyXyDYoPehmGlrWUkxACCxDzB1D2PB2MWhGthv4BCKXGTNT7ZcZ+HW
	 yLRGK5YFYmSuup1pgQ3sMh9r4LuRJmF7Oz+nDZZcykhgzMF0wP0pL8JYYWPISqlhOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1IXrA7MB3RqxrKvslUSGuYfDK6w0DuLr8XpqICLwrrs=;
	b=A6NscY0K3+1F4WxB/xfrmrFWpNTS6UaSVM/kKyO4RGf6UgFxv4LFI3Z4uUwCfRbsEvk+
	 jdfG0gBrzWGcgrKCAlbVArwX1vzCYe82OQLCd3UFNDglhQgDNpAAcxhsVfkseFZrVEYjQ
	 YJJlnJ9u7RWSBWv81thkabOlDKUeG+uM5AHgMIRmoUX15qrrCpDLqgGFRiRiz1Buh4c3s
	 Q6mUU8wQwB5dcau7zqNXVnu0WQDeGJTAZDvPO+br1TUzb8bk4duwc8kONzweafYYegpBP
	 Wa48g5J4rn4XNDhztx2K5LHJNNcmglodEY1KSAcmFriiHQDtAOEwZk1FdMGGxEVLTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njACGkcC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D32606A686
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njACGkcC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE5E1F01565;
	Mon, 14 Dec 2026 07:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234431;
	bh=1IXrA7MB3RqxrKvslUSGuYfDK6w0DuLr8XpqICLwrrs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=njACGkcCm0V7tAvqoDtNP0yjRWZWZCxMpH9nuuHJt9y6QZvUJqmHsuWkypfj+hJKz
	 mB6smaWf1V9UNlnsVtScaTeJnH3bn1vznJA9qpjrPZ64mIWC7JjqzCWLwNE/9IMHrp
	 CEafraZXfrWTJxofl7wu7dCkMTm5urVaHEHTAich1a8XjAX44MdNr15H9YrSsBNNRO
	 m2tdw99Ew2CBSG+QE9azuzicxO5YrodPtoo4koe6Z/VCqMpoujPl0xEJevn4U7DGy7
	 mGOdSpVksXM2xfMf0lTVwjl9ZeshOosIgCrHMW4/UABTc2ABtP5ouwgc6pISId1g4l
	 p9aXoMQSrmsbQ==
Message-ID: <sashiko-outbox-268024@kernel.org>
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
In-Reply-To: <20261214072829.9imwcjm5OEh8fTGgAD07LRFwqOLkR7ZfksfHozrU2Qo@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072829.9imwcjm5OEh8fTGgAD07LRFwqOLkR7ZfksfHozrU2Qo@z>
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
Date: Mon, 14 Dec 2026 07:47:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool: elf_find_string() matches sh_addralign zero padding
  as empty string
--

commit 4776118bf982ee663ef254db522c1ff08ec46a84
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool: Reuse string references

This commit adds elf_find_string() and updates clone_reloc() to look up
existing strings in the output string section before appending new ones,
so duplicate string references share the same offset.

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
Can this loop match sh_addralign zero padding as an empty string?

elf_add_data() aligns each appended string to sec->sh.sh_addralign in a
zeroed buffer, leaving zero padding between entries when sh_addralign > 1
(like .rodata.*.str1.8).  Because elf_find_string() advances i without
aligning to sh_addralign, it treats those padding bytes as empty strings.

If an 8-byte aligned section holds a 4-byte string at offset 0 and an
arm64 adrp+add pair references "", the first reloc adds "" at offset 8
(leaving zeroes at 4..7) while the second matches the padding at offset 4.
That gives adrp and add different addends and corrupts the access.

Advancing i with ALIGN(i + strlen(d_buf + i) + 1, strtab->sh.sh_addralign)
(after validating sh_addralign) would skip the alignment padding.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D14
