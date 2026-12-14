Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234255;
	b=2yrWqWvzLUX7JQR51g0r6jc3j4vRn2/4hqWH78eocMNfcNV17fUhg5jhYRUr0cT0IPDR
	 yUD/0Qfx7pEdm/RI3zk+gaL7vVgprqP00xC2UUcUOU0Mu6/08pD96rE/3lg4sCc4vRNfD
	 2yYxrnGlj6Y1iQn3T23POm8Zjy+A+UN5hj7aRBSqnLNYFz5c32pZu6+BuLH0gygzYYYDM
	 EIpuJ11O1y4jhmFO7vmVgB4mCf31NJxvKlVPTj9dEJ1+4vuWBXJJi4h8c84ynMK0xEiOj
	 enLSWT1yNWEErKuOmpBFcAgjxU+Y0VVXe2B55Z4ruXtnP1lMTqh2juIWxE+loxHPPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Rn2dqgwgsmMm96K1UIja15NBgfCmYIYg7CKL24Xph3A=;
	b=Jfrgze/rdS3QXVu3j0fJdfVO1VIfsf+B+sWwiTHI7ab0669f+k+lXRbQmUVq0PCJTAt/
	 0jZPCd0Jrv1ObjinBuAqROv+nfDcxRo4Aqc/O3GvSRbOkUduE5encyFLDKgArINj80zq3
	 x6MMEH8qdCQ3+B9hKHnOEMz4KcEveNG8/rg8ZHDLotmcgt56SnmLwcw06AZssA5nkaWHO
	 5er3TrAkBbGkIaP9WKY7NMLUrdpCc31nRx9lS5F7rP7wguqplrk9CE4V/VmrXirvY34TE
	 NNC9RKHTdIh/fUGUvX7r2fmw4PZJx6TWY9JczpQeN6PUcvtMIanx9+Ap3Dc4NM62yOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTP1ohP8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B96B8606A338
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:44:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iTP1ohP8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C41491F00936;
	Mon, 14 Dec 2026 07:44:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234255;
	bh=Rn2dqgwgsmMm96K1UIja15NBgfCmYIYg7CKL24Xph3A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iTP1ohP8tsd56ROZ2Coc3G/nYnHNfKPNuKwUAM2ZuROwGXnrd3RqkL0sfbbp6Wrnv
	 v9UFFPrLNerCwnaw4UC5LtmIiA8aOo/WlHXO6E0NN3CWHwfoz268EimMcmt0TSaL+V
	 e1F29gq2dsxwWuSg013KOMtewwU6IzEx85yqQad6fsyBrCZ5Gsc8LF/MKjPIqosrFd
	 wpwK3VMWUryTEaknCeM5kHW708ercmIBema9dMHh46PicBoA/Z0nHh+DNBScg7lSOI
	 LsZdemBCY3x0JuxxA/4tQoHfsPV260o9TYqzfWYLtG23wdD4P3RH+02VwuhfDnpagd
	 dprq0it8+v5cg==
Message-ID: <sashiko-outbox-268013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 21/22] klp-build: Support cross-compilation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072836.oIvkpwe9gZiXcc010DeZ4FtfKQHprCQ4on3IuZex6Gk@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072836.oIvkpwe9gZiXcc010DeZ4FtfKQHprCQ4on3IuZex6Gk@z>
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
Date: Mon, 14 Dec 2026 07:44:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] livepatch: cross_compile_init() ignores MAKE_OPTIONS,
  MAKEFLAGS, and OBJCOPY
--

commit 7961837c97fe230127dac0eca17d2929034a2d17
Author: Josh Poimboeuf <jpoimboe@kernel.org>

klp-build: Support cross-compilation

This commit adds cross-compilation support to klp-build by deriving
OBJCOPY from the LLVM or CROSS_COMPILE environment variables and using it
instead of a hardcoded objcopy when stripping .BTF from the livepatch
module.

> diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
> index a303a15c4d2e7..5c453e683b2cc 100755
> --- a/scripts/livepatch/klp-build
> +++ b/scripts/livepatch/klp-build
> @@ -448,6 +448,25 @@ validate_patches() {
>  	revert_patches
>  }
> =20
> +cross_compile_init() {
> +	if [[ -v LLVM && -n "$LLVM" ]]; then
> +		local prefix=3D""
> +		local suffix=3D""
> +
> +		if [[ "$LLVM" =3D=3D */ ]]; then
> +			# LLVM=3D/path/to/bin/
> +			prefix=3D"$LLVM"
> +		elif [[ "$LLVM" =3D=3D -* ]]; then
> +			# LLVM=3D-14
> +			suffix=3D"$LLVM"
> +		fi
> +
> +		OBJCOPY=3D"${prefix}llvm-objcopy${suffix}"
> +	else
> +		OBJCOPY=3D"${CROSS_COMPILE:-}objcopy"
> +	fi
> +}

[Severity: Medium]
Does cross_compile_init() miss cross-compilation options passed after --,
in MAKEFLAGS, or via an explicit OBJCOPY override?

process_args() builds MAKE=3D("make" "${make_args[@]}") from -- options, so
passing -- ARCH=3Darm64 CROSS_COMPILE=3Daarch64-linux-gnu- lets both kernel
builds and the module link succeed while OBJCOPY stays set to host objcopy.
build_patch_module() then fails at the end on the target-architecture .ko.

It also unconditionally overwrites OBJCOPY, discarding explicit overrides
used with mixed GNU/LLVM toolchains (as in Documentation/kbuild/llvm.rst).

Querying Kbuild's resolved OBJCOPY via
"${MAKE[@]}" -s run-command KBUILD_RUN_COMMAND=3D'echo $(OBJCOPY)' would
automatically honor exported variables, MAKEFLAGS, -- MAKE_OPTIONS, and
explicit OBJCOPY overrides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D21
