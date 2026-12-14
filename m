Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233816;
	b=USNnuplDK2R6ke2vfrTCweZGy5JyTVLiM5I2Ye2ZGd432rpFaj2MgF70bMytAy4getnm
	 SK6uM6Y9WJPlfJBwHsVu0wSi2n8412qBPgzEs21+QLYhD+MhlwpAo0dQyBe1mb7IQQRxp
	 +J+BgJ69OZude33QRqGUPhYvXxjawaS2uFrzyzaldLmo9mcV4BhV+RMyY+M36CYBOo9v/
	 jtsH/J5VBH3TkzOcJ/OMP+OnKMSO6O21ynDxjNWshIIiSjALgTgsHGoG323S/bOfi86rL
	 2bF3laFGyLR+nKN+P8bfC/Hxrx7/yhOurIvW+3OsiT3ZzFOgApUD1K05qbY8edSdHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TXjvcTng5LSzJ9f6/YWsNrDG4ogdmOxgJftVV3IxtuA=;
	b=x79+08BBQ9HWrfMcVuvggenQhLw1fgKHIZvLoxz9GBEEiQWJNcMV/akqZPDBcTnpSmQw
	 ph8zEmvCUWrzyzZ30v6C0k9o+mSOpYM6boZea7dYSCFjPpLWs3LKPqk37NaefuYccPkx2
	 0BId7SMxdiINojgPyi9wkdioW7W3lqocRz7tj+/oKV8jcEjRbwan5TPD8w1xU53r1Bwxq
	 Hi+KW13792dcYZiA4zNI0xWbJ+L+aem/pbWM78dRsptCxHcNKkBtQfY7ElLjgKFzL6fs0
	 9LMK201W4PdraUBrAKR0gTTuRBoUeottBwiX0atvUU4bmkaBlXeo43+imqXPgzKzIqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYhGWHXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95836606A331
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:36:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iYhGWHXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9932E1F00936;
	Mon, 14 Dec 2026 07:36:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233816;
	bh=TXjvcTng5LSzJ9f6/YWsNrDG4ogdmOxgJftVV3IxtuA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iYhGWHXlwCmzypAMG7cm0MKLxk+gulvYmGdE0/jvMWtInye9y26CbVYUfhD18kLF4
	 H12qVAaweKuc3h3fG/rQ1PXkjEOSUWkKn70PHZQG52GJvcjLLWz7Lp5kXRaj244vbi
	 fuHzJjK+vBqL0mClxoJWVC8/EiGK2S1oVICXjVTnk0tv9R856i7cP7qXFC9Uo9t5w1
	 aDtYUm9ymGpNjLCK3X0oN7a6vAyZH0RQOPi186KFlG5Y1cTnhmlCXckY386n/rhtmr
	 ZkXfQJWZyUGoiJyeJgyIVPWEFtB3RaFOO+YjKTP4Fi7j48yJuHksUWE5zcXUc4E9Bc
	 yRPAoBczwidKA==
Message-ID: <sashiko-outbox-267996@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 02/22] objtool/klp: Fix abs_and_addressable test for
 arm64
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:36:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: missing Fixes trailer for abs_and_addressable test
  fix
--

commit 8e70243a795b02f8c380ecd1e8badf60a94983a1
Author: Josh Poimboeuf <jpoimboe@kernel.org>

> objtool/klp: Fix abs_and_addressable test for arm64
>
> On arm64, the abs_and_addressable test fails to build with Clang:
>
>   error: fixup value out of range
>
> The code reference to the absolute symbol becomes adrp/add.  GNU as
> emits a relocation for it, but Clang's integrated assembler tries to
> resolve it at assembly time and can't encode it.
>
> Drop the code reference for Clang on arm64.
>
> Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>

[Severity: Low]
This looks like a build fix for the abs_and_addressable test on arm64
with Clang.  Should this include:

  Fixes: 91c674845985 ("objtool/klp: Add test for absolute and __ADDRESSABL=
E symbols")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D2
