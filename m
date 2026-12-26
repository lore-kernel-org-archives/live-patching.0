Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287623;
	b=hVZB0ULi6x0IeWeM0lg3SqVi8l78goKWGtCkbGJV00+g4vxH+VCO61CFqIy5Ni0MdZxd
	 yq1Kptdyb3kwPk4tdyaGoe9OoSVI+2Ifx/yL96KQjreNywM4XcWecS1jTO0vutDjZlTdy
	 7UJbB4NTYZdIKsNFL4qf1UkkkSQK9U8Gt010XQXiF4+thIiAiKAn0rBSZTJH3i4nZDoQF
	 X+TuDnNpXLiAKB8GLwGkVsuiDrVeXaHsXL5Uc2kBl3hL8BxmjmsmkJ//WrQwewrSzsd3r
	 XFVVLX0uzXbeAWQdpbCVdGn+WxiTI+NViOJx/DjnkjwqosxAnB69ULvmjT2JRFoeJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287623;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ysdzbzsFJBXF4kLzPwDRQ+Dr4kyrdQGb3ZKPcSUQXkM=;
	b=YNS8EfzfuniaVg1rXtDRrknJTff2Hz4mZ9ITuVCXNTqJ+Sv5QhxPuotmy6+/JydY1UCJ
	 4N82B0BFS/0RKrAYt8IfLbJ/OplpIrw31pbWEqcXcUjhSH/yqv7NYUE0qFllyZYBIqcxW
	 GN18SpeY739fbdOeXcjS2CUglZgp+WVQjl8mY29LrAzmKPZ0a/4lMM6iEL3bBRoG9YqUJ
	 kWvToIBODkQBb+Lxi0S3LIkkmBCpA5AHemmYiqRd4hJSzdrxWYFTD+Y8L8APd2/+WbR9W
	 5x5iNlCbtyVYjc5x5Y77w9a2yYDyWiw02beHFzSuCQvylmMwWz6ApvrFSG8wXRkDnDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUAHq0XB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04676606A31A
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 12:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VUAHq0XB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CA521F000DA;
	Sat, 26 Dec 2026 12:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287622;
	bh=ysdzbzsFJBXF4kLzPwDRQ+Dr4kyrdQGb3ZKPcSUQXkM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VUAHq0XBcbWGYxb9AXdpzZ4RcKD7gY36UmBmPD47zxI6nKPvf3Srsjh33bqbFDMWJ
	 0h+CP7zE51UYh15HgpXnKRxrvkZoPGRbVT++5LFBKwdsUoNNcSY+/A8Kfq7WxiJAGi
	 UWrySwcQkgI/BB3PDM62HZ4qIagQ6zzj/R6K7MzDUmqwn8MPb3Q4FaoTp9uaeCEdF5
	 Gza9VgJkRbnhmmVE2hswUm9U5YMTbrNrmIVvn0UzAo22HGv04BNLaahi+jIpqYBveH
	 O1Ok6fHoAkQjiH3yQytL2ARPhJnsQ2Q1Jgma8IpHO3SX+AtBKKh7MgvGO/iWqAgtyU
	 +OE0G6jfx7ePQ==
Message-ID: <sashiko-outbox-288928@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/6] objtool/klp: Find ftrace call sites in
 __patchable_function_entries
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, mbenes@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261226115523.224712-3-dongtai.guo@linux.dev>
References: <20261226115523.224712-1-dongtai.guo@linux.dev>
 <20261226115523.224712-3-dongtai.guo@linux.dev>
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
Date: Sat, 26 Dec 2026 12:20:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] objtool/klp: create_fake_symbols() fails on arm64 R_NONE PFE
  relocations
- [Medium] objtool/klp: missing is_undef_sym() check in PFE relocation
  lookups
--

commit c7ccbfd404389eb2c6488f31d7cdde33cea5aaba
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Find ftrace call sites in __patchable_function_entries

This commit scans __patchable_function_entries sections in addition to
__mcount_loc when marking traceable functions, reads the PFE offset
separately for the original and patched objects, and skips R_NONE
relocations while allowing objects without usable PFE entries.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 49442f65ae9dd..4d0b27da96d90 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> @@ -294,34 +293,30 @@ static int read_pfe_offset(struct elf *elf)
>  		if (!sec->rsec)
>  			continue;
> =20
> -		has_pfe =3D true;
> -
>  		for_each_reloc(sec->rsec, reloc) {
> -			unsigned long target =3D reloc->sym->offset + reloc_addend(reloc);
> +			unsigned long target;
>  			struct symbol *func;
> =20
> +			if (reloc_type(reloc) =3D=3D R_NONE)
> +				continue;
> +
> +			target =3D reloc->sym->offset + reloc_addend(reloc);
> +
>  			/* arm64 func */
>  			func =3D find_func_containing(reloc->sym->sec, target);
>  			if (func) {
>  				elf->pfe_offset =3D target - func->offset;
> -				return 0;
> +				return;
>  			}

[Severity: Medium]
Can a non-R_NONE relocation to an undefined symbol still match an undefined
STT_FUNC here and set elf->pfe_offset to 0?

read_symbols() puts symbol 0 (STN_UNDEF) and all SHN_UNDEF symbols into
section 0 at offset 0.  With ld.lld -r, a relocation to a discarded section
can be rewritten to symbol 0 while keeping its original relocation type
(such as R_AARCH64_ABS64), bypassing the R_NONE check so
find_func_containing() returns an arbitrary undefined function.

On arm64 with CONFIG_DYNAMIC_FTRACE_WITH_CALL_OPS, pfe_offset must be -8.
Setting it to 0 causes mark_traceable_functions() to miss traceable
functions and __clone_symbol() to omit the 8-byte CALL_OPS prefix.

mark_traceable_functions() and convert_pfe_reloc() have the same gap.
Skipping is_undef_sym(reloc->sym) in these lookups (or in find_pfe_func())
avoids querying section 0.

[ ... ]

> -	if (has_pfe) {
> -		ERROR("can't find __patchable_function_entries offset");
> -		return -1;
> -	}
> -
> -	return 0;
>  }

[Severity: Medium]
Does create_fake_symbols() fail on arm64 when a __patchable_function_entries
section in e.patched starts with an R_NONE relocation?

Compiler-emitted __patchable_function_entries sections have sh_entsize =3D=
=3D 0
and 8-byte entries on arm64, but create_fake_symbols() derives entry_size
from the first relocation only:

tools/objtool/klp-diff.c:create_fake_symbols() {
    ...
	entry_size =3D sec->sh.sh_entsize;
	if (!entry_size) {
		entry_size =3D arch_reloc_size(sec->rsec->relocs);
		if (sec_size(sec) !=3D entry_size * sec_num_entries(sec->rsec)) {
			ERROR("%s: missing special section entsize or annotations", sec->name);
			return -1;
		}
	}
    ...
}

On arm64, arch_reloc_size() returns 4 for R_AARCH64_NONE (its default case),
so the size check fails and klp diff aborts even though read_pfe_offset()
now allows objects with R_NONE or no usable PFE entries.

Skipping R_NONE relocations when determining entry_size, or returning 8 for
R_AARCH64_NONE in arm64's arch_reloc_size(), would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226115523.2247=
12-1-dongtai.guo@linux.dev?part=3D2
