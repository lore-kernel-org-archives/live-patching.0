Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797549064;
	b=nbgc295aFER37lYKX5GoPN9rYHVHOqQhwZrJ38IoYeuRV4ZpHYXZt+Yy8lcirpX/Fw2c
	 5En1oenkfCbuUdcW4GFW8Mluc3oYAOYiU+A7rni3aH0qclCbKDvThnr78d2/YJMnbaDH7
	 2pigmx5343MpG4qXW4jpav1e04sI2Ts+g2aPCy/jafrn3QHh7XCe1HYcXZbGDHmtZyCYk
	 Xh5YEcvinDAr3vsbcL2jylKoRn+uBYvM+/5joVzVl5nbAv1GvtoomlRbZMkzzlHJmP/Hu
	 BWhS/+bJwJ3/H/ScIvPNFsyQ2JO2KBHWVEylqVMpIxncqyfIvmZwFgJijJEHqQaX8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797549064;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wF0QIQArGYDAi3Au6Oe1OwpCHCCBjPC25iPdpj32aDc=;
	b=cTYHHtrrht8dHqSq7FCyZ38Kd2STJcIlD+sUdit/iji7DYSX6oZrxuFnXFktw7Clv7PB
	 12vLQPMX7IcnlZfTnCP4BRcLqs+XmPrqspPpnn2omKx9AnRqdU3eJ3NrSxFGaJf8jYbsT
	 ZJU2JjSlT3S68nuZyqlqmurkcaWybdnd0/PO5rKaDHF3LLufeWpsqFk06HG79DZsk+nSe
	 hxMTAApeHuf0ShO4mu4rmA0gW9FkZyIByJH3KoZ5rEGmwm8KXbRSK4EhOM03oA3o0X7kD
	 EG0PFmDiIz9ZbV3KpVdeo9hODaQWuEzlobF3ak8t9MwWsrfU96st5t6gJZ/edTCPcKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keHr7jBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6E1606A31D
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=keHr7jBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B9A21F000D9;
	Thu, 17 Dec 2026 23:11:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797549064;
	bh=wF0QIQArGYDAi3Au6Oe1OwpCHCCBjPC25iPdpj32aDc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=keHr7jBknFvFCkZKRZQInL/ww3JZGcGuuCnMeqrnArlFWNWbPJtaHIu3FAClGQbJT
	 tUuSv4GK5tX/CvfcVlf77vfBsB7RBJ4awWMd4WRoqgpNJHClta6covaOG2nz1Krq/h
	 i/Q/pCoNYYOujgJ6c5z3aa8M5/yz5u2H9e5R3vYqlR5FM83pPeBIYRsZZy8bG8pwbQ
	 1U9uhZuUzDK+X+bSNLNf+OkNrDrcsKND3iF7e0Nw4MMKKbitB4git5tDqF4it4+QDc
	 ulJI+FvSIjLm+ae5ouoYWgayUj291bqnMo+PMbDidZdVYn3DfJWqd45AUt4yElyHM6
	 h7jvNnEEVZ8oQ==
Message-ID: <sashiko-outbox-276365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/6] klp-build: Fix fix-patch-lines on new and EOF
 hunks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dylan Hatch" <dylanbhatch@google.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Miroslav Benes" <mbenes@suse.cz>, "Petr
 Mladek" <pmladek@suse.com>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Song
 Liu" <song@kernel.org>
Cc: live-patching@vger.kernel.org, "Nathan Chancellor" <nathan@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, "Rong Xu" <xur@google.com>, "Wilson Felipe
 Pereira" <wfelipe@google.com>, "Kiryl Shutsemau" <kas@kernel.org>
In-Reply-To: <20261217230214.3170732-4-dylanbhatch@google.com>
References: <20261217230214.3170732-1-dylanbhatch@google.com>
 <20261217230214.3170732-4-dylanbhatch@google.com>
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
Date: Thu, 17 Dec 2026 23:11:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] klp-build: malformed-hunk fallback swallows next @@ header in
  fix-patch-lines
--

commit 8da5c98c74947a7375408f33297c668c2bca719a
Author: Dylan Hatch <dylanbhatch@google.com>

klp-build: Fix fix-patch-lines on new and EOF hunks

This commit updates scripts/livepatch/fix-patch-lines to track remaining
old and new line counts for each hunk, guard header rules with !in_hunk,
and exit hunk mode via a fallback when a non-context line is seen.

> diff --git a/scripts/livepatch/fix-patch-lines b/scripts/livepatch/fix-pa=
tch-lines
> index fa7d4f6592e6b..bbad3d07e6111 100755
> --- a/scripts/livepatch/fix-patch-lines
> +++ b/scripts/livepatch/fix-patch-lines
> @@ -9,36 +9,38 @@ BEGIN {
>  	skip    =3D 0
>  }
> =20
> -/^--- / {
> +!in_hunk && /^--- / {
>  	skip =3D $2 !~ /\.(c|h)$/
>  	print
>  	next
>  }
> =20
> -/^@@/ {
> -	if (skip) {
> +!in_hunk && /^@@/ {

[ ... ]

> +	# Defensive fallback for malformed hunks: non-context line ends hunk.
> +	if ($0 !=3D "" && $0 !~ /^ /) {
> +		in_hunk =3D 0
> +		print
> +		next
> +	}

[Severity: Low]
Does this malformed-hunk fallback swallow the next @@ hunk header?

If a truncated or over-counted hunk is immediately followed by another
@@ header, in_hunk is still 1 so the !in_hunk && /^@@/ rule is skipped.
This fallback then clears in_hunk, prints the header, and executes next
without initializing the new hunk.

The entire following hunk then runs with in_hunk =3D=3D 0, so no +#line
directives are injected for it and any removed "-- " line inside it
matches !in_hunk && /^--- / and overwrites skip for subsequent hunks.

Resetting in_hunk before the header rules without print/next, or
matching /^@@/ unconditionally, would recover without dropping the next
hunk header.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217230214.3170=
732-1-dylanbhatch@google.com?part=3D3
