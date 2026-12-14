Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234426;
	b=cA5hDpt0t5JqX+059i+h4MJcmbvW+vIu0HirMkbv2JUOSlykrZ2tv5ECmu6204Mbt2S6
	 J4YSeIAW04fkExk7c0/kxp3O7eBevFr+k0DW5g6BQRhNj06S730k1lSTwAjJlJQKK2Yr3
	 dLYPrMxcAgNHssN7o6lEo9bnVWFX4dcsI4v1Um9leF4JALmm6SWuH7Y14kQJF1bg2ShDV
	 kGW+v5yusfqlZS63NlXvjWMMa33BLAbob94wFsE2uvuUh6+U5TV2uA28Yg1bq8bb4WXxn
	 yVco/ED+A3dv7u8LBWT0/lc+v8beno9C+6rWfgeyVKRQX5KgVHxSyJ6UFKE2tMNgAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234426;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o0ANf0cs1Ayy9xcXaXEOlUZgKsk2t7lV0vF2sODHSYk=;
	b=bDFEffglQKIU8nyZGeMv4T4HrJhZdA7eU8Nb+P9f24yT7XiLaGI6AsaQAX7VeEOyWtG7
	 BF8RDWtmjq+yxKvblP2rF9Qz31j5OFPXwdEspolVU5t2wYDbFCmG18WZgJyM8hBRWv6X+
	 6O6ZxDAE9sYLF/pY5CNEf8n4+N9Kq7ITEJNsnCHGE4NkEzQ647k/CHUFUokyKML5POva1
	 n4Kq85vZQ46M3CVna66p99JKNIXZW3EgVEaTiKdsBdb2Rf3oMx3YnMVAGzIbf60JVC2hQ
	 6wQ8jKGq/jxx7oyYNO/SHWTm25xq2Mis+iNrTkWrVTk+0S21wbxjlnPFFRh75F8vAUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNx9mwxd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B346606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BNx9mwxd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F131F01563;
	Mon, 14 Dec 2026 07:47:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234425;
	bh=o0ANf0cs1Ayy9xcXaXEOlUZgKsk2t7lV0vF2sODHSYk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BNx9mwxdZXqKDphgmTg6L+iiZJGZ+qIUivMYVmAsjnWwsKSNyd6visJvZBAKc+Kpy
	 7c6l00BejFTdE993QAKCSJJHOmrsGBSyurNT8Ka2mHBvYPnlzsp+bSUoQu40MBEskl
	 DG2kfAuHyPf5fpIrKkjy+Y1XpCsqTwhe+EGXumb9IoszujlV2AxdHAnus+52XfPre+
	 NDQWpzAEe5HoEQMkzND5M5P9ncT2+ciMFinPpFF5kUT5rLwnXfWz1A/sq9gGzMrHR3
	 xanlPDAApiJXdAKYJu+yU9kZgAYZD0jbYirXNcgnh6/qJ4YFt2Om9GqwgKDeJJIswz
	 0ItizwnlEB67A==
Message-ID: <sashiko-outbox-268022@kernel.org>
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
In-Reply-To: <7d948a61ef2f091df6aa00e78fc88043cd18a569.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <7d948a61ef2f091df6aa00e78fc88043cd18a569.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:47:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] klp-build: cross_compile_init() ignores make options and
  OBJCOPY overrides
--

commit c6826bf0c632c45a4cca464e82d1bade4159bf29
Author: Josh Poimboeuf <jpoimboe@kernel.org>

klp-build: Support cross-compilation

This commit adds cross-compilation support to klp-build by deriving
OBJCOPY from the LLVM or CROSS_COMPILE environment variables and using it
to strip the .BTF section from the built patch module.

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
Can cross_compile_init() pick the wrong OBJCOPY when toolchain variables
are passed via -- MAKE_OPTIONS or when OBJCOPY is overridden?

process_args() forwards -- MAKE_OPTIONS in MAKE to every Kbuild call,
while cross_compile_init() only checks the LLVM and CROSS_COMPILE
environment variables.

If CROSS_COMPILE or LLVM is passed after --, both kernel builds and module
linking succeed, and build_patch_module() then fails at the end by running
the host objcopy on the cross-compiled module.

Even with LLVM or CROSS_COMPILE exported, cross_compile_init()
unconditionally overwrites an explicit OBJCOPY override used for mixed
LLVM/GNU toolchains.

Querying OBJCOPY from Kbuild via "${MAKE[@]}" (or stripping .BTF inside
Kbuild where OBJCOPY is already set) would avoid duplicating the top-level
Makefile logic and handle all Kbuild invocation methods.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D21
