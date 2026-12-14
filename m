Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233752;
	b=fuIcA/7AgyF4JRbdYLucby9s+yFx9LFCjFi69JWsO2rIKMlyO12gkcRKnXI8pLj28XGx
	 xWTcCKhHD4pvxf2yd9WKUz3FWgN7TkNX+ypE1PpS+awoXHGvjje0rDF3SGUHjorekau63
	 2KiwL0frh/BYMCLiQEHE6ScYaU0GtTm6RmY7X30xzeJGyGRx9viEbCoXGjaYvvA7yCuUJ
	 kQiQrrpD317Pd6JFSbRnylIeVmbM6lGt/c3c0bAqkyJrDxV6WtZoAKegx2+zQG9QhYe/8
	 xqdRtoWquyrt3zXdb30IlBEB7hTxE6hnn3j5NC9ElqI2cAwNiB3asxMgcBNEseqob1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ngOHXCXfbuBZrCfWV0WVmm7djHzA/3gz55f+b066ASk=;
	b=ygNJ4TuXXCORykX16gUw+nY6CuOXme+F8V0Sd1KeoGyPhwdhSk3qxAdCOmLdPH6R010w
	 19gtjd0Rd4LK2T6r4eQoup5RqjS4uGI/COmfKPnPByW8+4HoZyeHMRs0TovrElTz6OKP/
	 8P4GMhbWCtd/BN9JwD0z2mSkVc4Tt9EK4cWlxEvqkxt+zeGnivBu9CNO0iTmua1nRjBGU
	 n23iPu6cVOYmZOA6Pv7mpvwYZB41pI6kLdJ1yIKYU01667BXKG2OYpRmKk6cu0Y5OsWuG
	 2x1m/PzDcWdgtrsr0PHnjaGBUrlwqofNY+FpGuJsmTKiQPBlXeFSEkofi4URS8TgWmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R82y6tBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F23606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:35:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R82y6tBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C981F00936;
	Mon, 14 Dec 2026 07:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233752;
	bh=ngOHXCXfbuBZrCfWV0WVmm7djHzA/3gz55f+b066ASk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R82y6tBRuyydtDB+mDPWa2dnD4oNoIwXrcUBeDhl+PHK+3rof2vmUVXeAkx0fDmYm
	 eel39glNPFVeKiZ4f2zg4BXuL2x/PTiJn1lzht17Q8bLh40c6aF5oI87ZMzcIIjz0X
	 NpD0KwfJBFWqaa1YWuik10ph7A0KZzFIng0yS5xMlaQlWod/S52lu3wpnZvXJREQub
	 JgmevaRWlE7GGmvSZS+Rx0gQJdy+GKqusqDfMS5YJSM5TbN5Buu9Fkbv+yGyW61Ovp
	 HntuIUKe5cghUt4ZMax3un7UnQZKk7XUuYnN1+UWWjt/St8RPsO+ztyqczVN9RZAlM
	 HpGQKbjjw5t7w==
Message-ID: <sashiko-outbox-267992@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 08/22] arm64: Remove unnecessary empty alternatives
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072823.GvzjHRDlSIeLCgmK4-GoTf5DwlfkK926-wi826dr-_c@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072823.GvzjHRDlSIeLCgmK4-GoTf5DwlfkK926-wi826dr-_c@z>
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
Date: Mon, 14 Dec 2026 07:35:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: missing Fixes trailer for commit 3fed7e0059f0
--

commit edad7916281a484b042e6665b0e3f7c2bf13531c
Author: Josh Poimboeuf <jpoimboe@kernel.org>

> arm64: Remove unnecessary empty alternatives
>
> The code in arch/arm64/mm/cache.S creates three empty alternatives, all
> from calling the dcache_by_myline_op_nosync asm macro.  If \op =3D=3D cva=
u,
> it creates an empty alternative for ARM64_WORKAROUND_4311569.
>
> Since orig_len =3D=3D 0, the alternative patching code mostly ignores it,
> though it does do an unnecessary clean_dcache_range_nopatch().  It also
> triggers an objtool error ("empty alternative entry").
>
> Clean it up by moving the .ifnc check outside the alternative emit.
>
> Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>

[Severity: Low]
This fixes the empty alternatives introduced when .ifnc \op, cvau was
placed inside alternative_if ARM64_WORKAROUND_4311569 in
dcache_by_myline_op_nosync.  Should this include:

  Fixes: 3fed7e0059f0 ("arm64: errata: Workaround for SI L1 downstream cohe=
rency issue")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D8
