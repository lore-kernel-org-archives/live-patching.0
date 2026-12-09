Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851383;
	b=IhLnaLObW2rGby9PY3hWWbqob8jVNTG9QNIbWfQExE66Ha/I1DrJ0SgV9VTIh/cEFd4f
	 KeqPRGojYExo8QIsdo5jjl2E/RsMPQm5T6ys3CfPcF9KiEEggPgyKdWS9kkzxHyjBuOiT
	 2NeRFWY3xxDtLY+v7XmTsJAK09F+GJ/WwkQqkyJl+/ObsusHIu0SXXGVhIsi0jHx62QTW
	 /CRxToTOKMq8hD8melRX8jdJ6gseJf52CTpTS2CAj5RxhGWQPKn63vzg751Ag2G6PTLsB
	 MciAyESCnR7bJTDBtVSoA0J6+xRljzPRc+LfFh8CtJOM3ikVaJ/W2i610rpHL3AkCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851383;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ovEh+n3ABJTAR1ZDvCeysX4bp5il8WR0TKNrlJZ/t38=;
	b=zDzjYiNvVeFFsWm/7FvFyD6Zg8OXVzqEuUadDq4zWkDTVuxETSBIFDCY+BaPuo+1yYME
	 Blegj/tBPO8utKCfvzEUZ/8qhN6jxv3T/NEXLxhJmxGiMrLHwsnD0NZsC1kStPhpvBO8t
	 9Aj+eWWHIrRt/fGefsHem6ELhTGz1RglkL8hkGItlYTLOhJjXZ02lQwza2IxtIQtHUxgf
	 sgFl1eGS4lu8Gf2G4lvWen0fGTtjZop1Gje1nVSwFkIeQclDttPXPF7gB6vhbxfroADp5
	 YnxkWNFrAFZxUDx1dKJg1Cp3zOg7I5qnnlNWYDpeQ/zrSR0ku5Kwq+MWLcQXmxRNY9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bOuD4/gu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB0D606A31A;
	Wed,  9 Dec 2026 21:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bOuD4/gu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1186C1F00A04;
	Wed,  9 Dec 2026 21:23:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851382;
	bh=ovEh+n3ABJTAR1ZDvCeysX4bp5il8WR0TKNrlJZ/t38=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bOuD4/gum4W84u/qtnbLeJFH9KL7U4pM1qm33WM34lsH4hiVxvsUVBN1i2KNK6VfI
	 R7SXPG/0s+efoOMw1Y5VLFAc+YjwOW8SErjA0f8hz+11LLb16XPgHgT+GnZG3iohnl
	 m8RKPhoUXg9463HOdSzP5+jubiLLfAJxDOQYKqJOig3xX6Iv+Ohsg2k7ouOhLi4xAT
	 oj1kCN14aHXp5bSOlM7KMdyv6kbsznbQMvQygezBO/Ct71nV7zZUIfbPiKfoCKNo5d
	 3LvS+Wd0GSe5MaPW4ETLeG2UlA1sT37b6lCLpI/0N2N3yaCmJ4BwSFhouJIe6rU8uB
	 J71r9Y5vLk1Nw==
Message-ID: <sashiko-outbox-259742@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 28/31] arm64: Make the stack unwinder helpers
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>
In-Reply-To: <20261208212023.2149318-29-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-29-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:23:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: commit message contradicts
  arch_bpf_unwind_consume_entry() linkage
--

commit 7a728427318932303ee36048b012d0aff4c1f790
Author: Song Liu <song@kernel.org>

arm64: Make the stack unwinder helpers __always_inline

This commit marks the stack unwinder helper functions in
arch/arm64/include/asm/stacktrace.h and
arch/arm64/include/asm/stacktrace/common.h as __always_inline so the
compiler does not emit out-of-line copies.

> Make these helpers __always_inline, which implies notrace, as the
> helpers in stacktrace.c already are.

[Severity: Low]
Is this accurate for all unwinder helpers in
arch/arm64/kernel/stacktrace.c?  arch_bpf_unwind_consume_entry(), which
noinstr arch_bpf_stack_walk() passes to kunwind_stack_walk(), is still a
plain static bool rather than static __always_inline bool.  Either
arch_bpf_unwind_consume_entry() should also be marked __always_inline or
this statement should be narrowed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D28
