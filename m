Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233932;
	b=IH1MzeTtKZTy616ogkpISyzBppiFd9fIcnsxlxqXoOjLA9es3nRg5Dp/Jip1KUmVP3Vz
	 Dsn/b8WjYzEWEZHcoQRKsw9VuwnJEVXh+t1GGQpyualxiULnSsivWZ0aDQvDA3JOk8tRr
	 J82A+EEJkc9/RnUiZ5jynVr/xU3suw08Zy+Hf1dT3Oj+p38rGnqIefYfqXOD8WI3RNRnM
	 YaZGIZI+6yEN37oZ81sSD2ZQDjtv2dAfp50xd3agXG+qZMj6a+06OIgSO5GvEG4Nitvfw
	 6SMUEND9fP+LRUQGkatZexeWHQ3CTvaXCM2aCBDyNVypBb8fhQkK/AeIxA2IXuCInHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233932;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+pIlpFxZSXJFPt08PTGPghSQlqycxybnWKW2Qinb/ZU=;
	b=u/oDigNJTi66FbW6JCvlkQzO4TOIKlPh7OckvBeabYvjerme471lKW5psqezjHqqyGOp
	 RmYrQR10iuNVilFsC7ew8SBJR7XfEItmHeFKJgw2aXZp1jy9231YAkyJhj5eWW1m/zLWC
	 8Xqf8jE6GoDqcuUtYVAYMwalds4+zH/GFkMdcFMiz5AfkFEJIsKZYhirp5j+prF1NVOun
	 RZPONDqs/zl1lIFXJXyiRcfbMfD0NTdBMXMwYsnPtT+myx2ipL+RWF7ecPxP/wDBlxGjz
	 t3UOCmRkSISi9FwB+vDgt5ChqA55ophlSRJOKJ8HhigyDLpYr5070ey7Bm+Bs6r66xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIsUt0uK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D41B606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZIsUt0uK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FF481F01563;
	Mon, 14 Dec 2026 07:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233932;
	bh=+pIlpFxZSXJFPt08PTGPghSQlqycxybnWKW2Qinb/ZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZIsUt0uKDGc9Ma9fmdAwgN/8Zz8nEWdOrNQLkmEzNJns4RV0wP1X2OxU/W160Edcv
	 3QpXuEulMiGh+1cJ283A0LZTaY1c45vvCV1xc4JRvxeVWTCoTOcthrWv4rMLMSTlMW
	 q5vt7pQLHtH2jW03xUHjSZtudITa+L0N5P43c4fxNJ6OW5/Q+7zetUx62amY316bqA
	 KIpfG70m2v/F06MmBrDDPKyawDwAjGQWiRQ+0rYo7r/bxfje4JPviKz0Sz+E7SadfJ
	 uH2avJbLzUAa6sbi5MIXD5zlaTboRIa4Yh3Ag61RwRHmisgsrqODV8Va8N1bTiCjJU
	 BVkpOJ0mrcjwg==
Message-ID: <sashiko-outbox-268003@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/22] objtool: Ignore jumps to the end of the
 function for checksum runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072827.skvWHhqPycML7nORvmWNeUMMOjNz4ttgbqX_MGHzLTY@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072827.skvWHhqPycML7nORvmWNeUMMOjNz4ttgbqX_MGHzLTY@z>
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
Date: Mon, 14 Dec 2026 07:38:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool: add_jump_destinations() skips checks for --noinstr
  and --unret
--

commit 8f4ae246261b5e1032403e2c06a3678950db5399
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool: Ignore jumps to the end of the function for checksum runs

This commit moves validate_branch_enabled() earlier in
tools/objtool/check.c and updates add_jump_destinations() to ignore
unresolved jumps to the end of a function whenever branch validation is
disabled.

> diff --git a/tools/objtool/check.c b/tools/objtool/check.c
> index 931c5c412f15d..8658fbae04b36 100644
> --- a/tools/objtool/check.c
> +++ b/tools/objtool/check.c

[ ... ]

> @@ -1598,8 +1614,12 @@ static int add_jump_destinations(struct objtool_fi=
le *file)
>  			/*
>  			 * GCOV/KCOV dead code can jump to the end of
>  			 * the function/section.
> +			 *
> +			 * Clang on arm64 also does this sometimes for
> +			 * undefined behavior.
>  			 */
> -			if (file->ignore_unreachables && func &&
> +			if ((!validate_branch_enabled() || file->ignore_unreachables) &&
> +			    func &&
>  			    dest_sec =3D=3D insn->sec &&
>  			    dest_off =3D=3D func->offset + func->len)
>  				continue;

[Severity: Medium]
Should this condition check opts.checksum instead of
!validate_branch_enabled()?

validate_branch_enabled() only checks opts.stackval, opts.orc, and
opts.uaccess, so it is false for standalone --noinstr and --unret runs
such as the vmlinux.o pass in scripts/Makefile.vmlinux_o.

Leaving insn->jump_dest NULL in those runs causes
validate_noinstr_sections() -> validate_insn() to silently ignore the
jump, and causes validate_unret() to downgrade the decoding error into a
misleading "unresolved jump target after linking?!?" warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D12
