Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233746;
	b=KM0tzjTuISdF0GDER1k92FJg3J2K05/nHMO5qJ4B92hgwrV6HwAQ9CjrKpLdF1DMEKx4
	 i9G2NrCVilJTpZ1FkNgljRuhFHIn4c2Gd+mVwEN46IGYDAp9Y8lQksN0IFGsoG+tOBxwx
	 l8qfBA30Z05M56Pr59biKryr4IPwIf08Uo5vAvCIiSfq9RKf0klhkPAr0KG84q3EYv+bE
	 apAeEw0I24j3YnAVncAmV3j8XqdtxvqAl0ypTv8asuQ/eyCQAgKyfWJzVfY4ykFnxXn6r
	 hEF9aX7hRIhkDEu7HVq6e2fQcW0AdehWElXNV53OwEj7f6KmjJKjwOIA27ffWLikGBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wy2c9mkQFQcuFscAsE68lKsn4sZDSr3nYf2EgBl5IMI=;
	b=5W9090/PzzipPKhewuQLS0pPRzaMFDvPS1RTWxvGxnOQoZ64DtByzRNedNiKJCQP5m8W
	 gqRNxDptOK1h5vfuYSFE/BhsYCOJ97g5/MBRdI+pIO45UF6Ckn0HKV60ilT+wOvLsoeMV
	 1m3eMqE0NCn4chz9Lpji5IakFMCboX8DobHZRQz2h43pKjhQTWEBmjwxfybn9uAky2EyQ
	 3mCacIudXDIRiDYPUp2nXHZtMbUqVexDhsKG+C438F7PNhF4I+IPYPDEDh+Tg9OZd1CtN
	 gMvdoEXYK3v9BAn0Nqi52DQu9IbnJS7zd+E4xzKAiLZyFIo1JR4fe+FCzbwQ2aycO9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMnIvY2g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFDB606A331
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMnIvY2g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F8E61F01564;
	Mon, 14 Dec 2026 07:35:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233745;
	bh=Wy2c9mkQFQcuFscAsE68lKsn4sZDSr3nYf2EgBl5IMI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NMnIvY2gojCRprlCFY906Qch9FUxtG4A/bYTbRxdF8gX6xvPncC5a93MRzNe4EGBS
	 4KTh4r8RWQL2ah8ethRFQoQKipG0ZMFlnauLnxkeOkDfBwC0Au/ZYJj+DCQp+w0wA+
	 /vIIJJkUccpbq6rFXSyoHEYgnTY9slkhMKKIxmlV0P0Q2dcGaLmj2mqGHcBVH1h8qE
	 +r4fq0WXwdpMa+LeOEFeMe42h+9QqwY5iMFzKeo3dMJNwvrZpCNGIHhdODsn9OXu+w
	 6NrfKhiZd0PqiMmNZxdFtDxqHj8EnY/k24Po/tAXM0lG8ALYxpJ52PZFr59ODyTsGc
	 2LwxsawH2dHHQ==
Message-ID: <sashiko-outbox-267989@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 05/22] arm64: Rename TRAMP_VALIAS -> TRAMP_VALIAS_ASM
 in asm-offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <20261214072820.Air6hHri_uAwTWfP3_786zbNP-56j-rGE-Zrdz6Ot2E@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072820.Air6hHri_uAwTWfP3_786zbNP-56j-rGE-Zrdz6Ot2E@z>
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
Date: Mon, 14 Dec 2026 07:35:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: commit message misstates source of TRAMP_VALIAS macro
  conflict
--

commit 7d5f45b2972a0dc6dbf880506d8d3cc55f8c7dab
Author: Josh Poimboeuf <jpoimboe@kernel.org>

arm64: Rename TRAMP_VALIAS -> TRAMP_VALIAS_ASM in asm-offsets

This commit renames the asm-offsets TRAMP_VALIAS constant to TRAMP_VALIAS_A=
SM
in asm-offsets.c and updates its references in entry.S.

> This is needed by a later patch which adds new includes to asm-offsets.c
> that would otherwise conflict with the C version.

[Severity: Low]
Should this say that a later patch adds new includes of asm-offsets.h rather
than new includes to asm-offsets.c?

In asm-offsets.c, DEFINE() emits a #define into generated/asm-offsets.h via
inline assembly without defining a C macro in asm-offsets.c itself, which
already includes asm/fixmap.h.  The collision happens when headers included
by C code pull in asm-offsets.h alongside asm/fixmap.h or asm/vectors.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D5
