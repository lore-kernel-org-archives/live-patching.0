Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345693;
	b=n7Bq0Kbb6c99W4saKbbG+LbyfCgTpn9w6Ih6sJBtD6ijb5SqAycY5kdrBb1IOA7cpLAd
	 a3UQW3+gJolcdsgE3emhk+jmpCi/rPKxGIdtdaeISalUJeq+XFHHUJILl6vxkREQkxhgq
	 ujDkIFhhFWpyhLV9j3VeXbu0yz7zWmJQURZ0OE8Y8zTuJqEbK95amba9vKKA7Q28b7RzT
	 bDyN+WmUq5mqEj5SbntUJI1JCVQEQLUA2KYuIKVTKdrivNZHJP5idVt8fXa4eMYc9LeRQ
	 sYTibBV8FD0YWeQqudmKuGWwFrCoALn9cigaXkrNpFyaG8k1vLLzpt44Y8cNrHsNIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=X8Czjxib/XYJswVsGxB2hMiBU3JvLROp1iFX/aq2Nn0=;
	b=b4VeDDRVYzOA9EKcdmCTMQQPdX3/p3xLPqkoNRgbCSMx5i3pcww/oCUFO+bZbqgqfGVp
	 kBJjvFOFB7k0DszM9Wxq5n2k9cEVurSmaSbR9J2rFsnuzH8l0pD5j19xCtP/nIPFWQ5nG
	 ktxkgyN2stB1/XXNt6LhJ/sHsXCmZDYXzZFue2X2tA8jdweEOQ3sS/ByezX8KWwd86Yqr
	 qrYwtASINC/b91nE7ONnUnthVXMNnkd92Ge3uyG//1flB6BKKGhqJs5Z5DKHgPJBKshdI
	 k4upMyQJH6aKz1NR8AJOlUpY+3o8ZumRXACOpL5ihg8N0EM1KqSLfdU2fmqg9lR1DXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqJ+AhvS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4532606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:41:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqJ+AhvS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77ED81F00936;
	Tue, 15 Dec 2026 14:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345693;
	bh=X8Czjxib/XYJswVsGxB2hMiBU3JvLROp1iFX/aq2Nn0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kqJ+AhvSYsYkIdUhEK0lFORBIqeal2/B/l1CACEwYT9TUjW2oqsuJTke7RF6oxHmD
	 jenNrMwnG9KtxlDyKrpKtgMICZ2Xp92QHQHEKlEJ2IUQfYV5IojBfRM4y5yIySvVY2
	 wOggR07HWu/r/tOW4f5ws3r3BewtoJZksABEHgbYb1witFsAcfWp2kl1XHY0NuzHAZ
	 13L5MleBngTnmWhLqA5Tjq77vCihHcKFdD0zfqhHJvfhT5P8HZomsm3ADrJ16Povlw
	 +ovzSwouBmrsJ3OEdbHtK0NZN5mtOR+xjJ32KDWxe8R6UsIxu4EXPcxwRuSKbZtAG9
	 dDoub6CtprnwA==
Message-ID: <sashiko-outbox-270849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/19] livepatch/klp-build: use -fPIC and drop
 direct-extern-access on LoongArch
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-12-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-12-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:41:32 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] livepatch/klp-build: -fPIC enables GCC semantic interposition
  on LoongArch
- [Low] livepatch/klp-build: undisclosed CONFIG_RELOCATABLE and
  explicit-relocs checks
- [Low] livepatch/klp-build: commit message misattributes
  -mdirect-extern-access
--

commit 28622ac82e48635ca50941a11f2fb888d584d6fb
Author: George Guo <guodongtai@kylinos.cn>

livepatch/klp-build: use -fPIC and drop direct-extern-access on LoongArch

This commit updates scripts/livepatch/klp-build on LoongArch to require
CONFIG_AS_HAS_EXPLICIT_RELOCS and CONFIG_RELOCATABLE, add -fPIC via
KCFLAGS, and override KBUILD_CFLAGS_KERNEL to disable direct external
symbol access.

> This optimization was added by commit 38b10b269d04
> ("LoongArch: Tweak CFLAGS for Clang compatibility") as a nice-to-have that
> reduces GOT accesses.

[Severity: Low]
This isn't a bug, but commit 38b10b269d04 ("LoongArch: Tweak CFLAGS for
Clang compatibility") only wrapped -mdirect-extern-access with cc-option.

The flag was originally added by commit 11cd8a648301 ("LoongArch: Adjust
symbol addressing for AS_HAS_EXPLICIT_RELOCS"), and the Clang counterpart
-fdirect-access-external-data was added by commit cbfd44bd5c6e
("LoongArch: Explicitly set -fdirect-access-external-data for vmlinux").

> diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
> index 5c453e683b2cc..f7f0cb57b551f 100755
> --- a/scripts/livepatch/klp-build
> +++ b/scripts/livepatch/klp-build
> @@ -294,6 +294,13 @@ validate_config() {
>  	[[ -x "$OBJTOOL" ]] && "$OBJTOOL" klp 2>&1 | command grep -q "not imple=
mented" && \
>  		die "objtool not built with KLP support; install xxhash-devel/libxxhas=
h-dev (version >=3D 0.8) and recompile"
> =20
> +	if [[ -v CONFIG_LOONGARCH ]]; then
> +		[[ -v CONFIG_AS_HAS_EXPLICIT_RELOCS ]] ||	\
> +			die "LoongArch klp-build requires CONFIG_AS_HAS_EXPLICIT_RELOCS=3Dy"
> +		[[ -v CONFIG_RELOCATABLE ]] ||			\
> +			die "LoongArch klp-build requires CONFIG_RELOCATABLE=3Dy"
> +	fi
> +
>  	return 0
>  }

[Severity: Low]
Are both CONFIG_AS_HAS_EXPLICIT_RELOCS=3Dy and CONFIG_RELOCATABLE=3Dy stric=
tly
required here, and should these checks be documented in the commit message?

CONFIG_RELOCATABLE is optional and off by default in
arch/loongarch/Kconfig, while .got, .plt, and .got.plt are unconditionally
defined in arch/loongarch/kernel/vmlinux.lds.S and module GOT allocation
does not depend on CONFIG_RELOCATABLE.

If non-relocatable builds cannot link with -fPIC, explaining that
constraint in the commit message would clarify why standard non-relocatable
LoongArch kernels are rejected.

[ ... ]

> @@ -572,6 +579,31 @@ build_kernel() {
>  	local log=3D"$TMP_DIR/build.log"
>  	local cmd=3D()

[ ... ]

> +	if [[ -v CONFIG_LOONGARCH ]]; then
> +		ARCH_KCFLAGS=3D"-fPIC"
> +
> +		if [[ "${CONFIG_CC_IS_CLANG:-}" =3D=3D "y" ]]; then
> +			ARCH_KBUILD_CFLAGS_KERNEL=3D"-fno-direct-access-external-data"
> +		else
> +			ARCH_KBUILD_CFLAGS_KERNEL=3D"-mno-direct-extern-access"
> +		fi
> +
> +		status "LoongArch detected: adding $ARCH_KBUILD_CFLAGS_KERNEL to KBUIL=
D_CFLAGS_KERNEL"
> +	fi

[ ... ]

> -	cmd+=3D("KCFLAGS=3D-ffunction-sections -fdata-sections")
> +	cmd+=3D("KCFLAGS=3D-ffunction-sections -fdata-sections${ARCH_KCFLAGS:+ =
$ARCH_KCFLAGS}")
> +	# -fPIC is added for KLP via KCFLAGS above; the arch adds -fPIE via
> +	# KBUILD_CFLAGS_KERNEL, which kbuild places after KCFLAGS on the
> +	# built-in compile line.  -fPIC/-fPIE is last-one-wins, so -fPIE would
> +	# win.  Setting KBUILD_CFLAGS_KERNEL on the command line replaces the
> +	# arch value (not append), which drops -fPIE and lets -fPIC win.  Only
> +	# do this when an arch needs it (LoongArch).
> +	if [[ -n "$ARCH_KBUILD_CFLAGS_KERNEL" ]]; then
> +		cmd+=3D("KBUILD_CFLAGS_KERNEL=3D$ARCH_KBUILD_CFLAGS_KERNEL")
> +	fi

[Severity: Medium]
Can adding -fPIC cause objtool klp diff to miss inlined callers on GCC
builds?

Normal LoongArch builds use -fPIE for vmlinux and -fno-pic for modules, so
GCC treats same-unit non-static functions as non-interposable and inlines
them.  Under GCC, -fPIC enables -fsemantic-interposition by default, which
forbids inlining and IPA cloning across non-static functions in a unit.

If a patch modifies a non-static function that GCC inlined into a same-unit
caller in the running kernel, both klp-build builds emit an out-of-line
call instead.  objtool klp diff then sees the caller unchanged and omits
it, leaving the running kernel executing the unpatched inlined copy.

Building the running relocatable kernel with -fPIC -mno-direct-extern-access
to match klp-build is also not viable, because relocate_kernel() reads
extern symbols such as _text and boot_command_line before
relocate_relative() relocates .got.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D11
