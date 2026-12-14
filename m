Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284875;
	b=BtZBk0ffLNaz2sqIgM7zg/xVsDz5LN0M9YFCTnIjuUAytZRAn90qsrTw9kE5n2xJ39gy
	 i2siyxBMH0KZ6gaHecFdyaW6t7Yi8EXLnLUR4J8+yrQHEEh9Bd1dDBmdWfB/WT16Z76kz
	 01EFL4+HkQObJHg8QCFRxp3dnxswiFtC279rELAhXFV6Ux6f0Z/wcQVtpouS8uGlgcOkX
	 ew9SiN1DQbnOS3w92iRPcIpOtJGkc5Qk4A6fWpnqvHsKVisnPqMEebcJA45OH+DGXPvTk
	 ENlSm5Ci3D+YWN/Ygm29yiKsptcMLr2E7rhycbZ94N0OjPeHKVoCnaT7sV5YkF/SHpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284875;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lVrG54RfKE+X+h+C0RicWBDAlwYL5hPW9FOPC3sIXYQ=;
	b=kz3OAJxs1xNGoyMEu6RZzYmz5I8M4BkXTG75HLbQyMMwRgBegvArbRs01iKpAqLZvYp6
	 pw/T9/UIHtvpnjM4DCraWYi+0tlgZjOAhrV0Ie8Z2xyYtgVs0Z/VpI5V5ras73ifa5+SN
	 fJkdfAXwWVkafWFqhGPn6aPFGWfvtchH4bGtAZbYMlmvyNcSSHTFxDlW8COc6r8ZexlL9
	 0knHDU00f7uGb8FpBVvQHCuZDionZFag9wK9A0UWc6btJj+KO9GlTJ2X6mKn4LxyK6Sql
	 y94NWp8rXohgs5VkMgbdU9lrUuUYNMN100bVckSvufmxlrf2hb/s4h0UllP2GxrLW4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na820MG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580C4606A31D;
	Mon, 14 Dec 2026 21:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Na820MG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B6A1F00936;
	Mon, 14 Dec 2026 21:47:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284875;
	bh=lVrG54RfKE+X+h+C0RicWBDAlwYL5hPW9FOPC3sIXYQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Na820MG3xrjAnQ92DA43eEEbLuELJOqyLNWVeEoDVAkOn3UWKZxr2uiUbZQBntbeJ
	 2/P0Jqns9aAF7awO9fWZMJck1G2153a184hpkgsLVwS3HkYydN5kk8x0volvtsGuHN
	 yWczJmsyGTD8g0g4kt9Jp8HuaFcxoq4QAGqhdm++8UT53XeeR0vgi3YvPlWDlkXsBI
	 4e9ZX2IDkWzJMfvI0OzopChswi5wnIOsPNA/JxukrQDCLg6imzFiaJKlKNMn2nvDVJ
	 56XzxXkC7ZrzcYfUx0JNZ6KvAogDeM19R1Qesu6ewCXF1pjK65VceBFfWHou7GCswR
	 ewUisCDJDgzLg==
Date: Mon, 14 Dec 2026 13:47:52 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: x86@kernel.org, "Jason A . Donenfeld" <Jason@zx2c4.com>, 
	Eric Biggers <ebiggers@kernel.org>, linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Song Liu <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <ayBjHKUNVUlqKaEn@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
 <ayBGqsQXvSn9X1B_@jpoimboe>
 <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <d2b3a383-4a9e-4258-be9a-19e8fb3443f4@app.fastmail.com>

On Mon, Dec 14, 2026 at 10:05:43PM +0100, Ard Biesheuvel wrote:
> 
> 
> On Mon, 14 Dec 2026, at 21:50, Josh Poimboeuf wrote:
> > On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> >> (cc the other libcrypto co-maintainers)
> >> 
> >> Full thread for this patch starts at
> >> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
> >> 
> >> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> >> > Data embedded in .text pollutes i-cache and confuses objtool and other
> >> > tools that try to disassemble it.  Move it to .rodata.
> >> >
> >> 
> >> I agree with the patch in principle but this justification is bogus.
> >> 
> >> The data object in question is 64-byte aligned, so it never shares an
> >> I-cache line with actual code.
> >> 
> >> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> >> that mark code and data regions in executable sections. Teaching
> >> objtool to parse those seems like a more future proof approach here,
> >
> > In fact, patch 15 already does that (so technically this one isn't
> > needed I believe)
> >
> 
> We'd still need to update this code to actually emit the mapping
> symbols, no?

The assemblers seem to insert them automatically:

   Num:    Value          Size Type    Bind   Vis      Ndx Name
     1: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT    2 $x
     2: 0000000000000e40     0 NOTYPE  LOCAL  DEFAULT    2 $d
     3: 0000000000000f90     0 NOTYPE  LOCAL  DEFAULT    2 $x
     4: 0000000000000000  3620 FUNC    GLOBAL DEFAULT    2 sha256_block_data_order
     5: 0000000000000f90  3328 FUNC    GLOBAL DEFAULT    2 sha256_block_neon
     ...

> >> rather than tweaking the code to placate the tool (which is something
> >> we should really stop doing imho).
> >
> > This was not "placating the tool", this was intended to improve the code
> > (bogus as the justification may have been).
> >
> 
> Fair enough.
> 
> >> However, I do agree that explicitly putting data in a code section
> >> like this driver does is something that should be avoided, for the
> >> mere reason that it does not *need* to be there (and who knows
> >> which instructions those SHA constants disassemble to).
> >> 
> >> As Will points out, touching the perlasm we incorporate from
> >> OpenSSL/Cryptogams is best avoided in general, but there is prior
> >> art for tweaks such as this one, so I don't think that is a
> >> showstopper here.
> >> 
> >> Given that this code is incorporated into the same module that
> >> carries the generic fallback (since the SHA-2 instructions are
> >> optional in the architecture), we might just as well replace
> >> those references with sha256_K[]/sha512_K[] (assuming Eric is on
> >> board with that) and move the #ifndef __KERNEL__ to the module's
> >> own tables are omitted from the build.
> >
> > This code expects the data to be NULL-terminated, so unless we tweak the
> > perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
> > NULL-terminated (which should be fine AFAICT).
> >
> 
> I'd completely missed that, tbh.

Assuming this patch turns out not to be needed, I'll just drop it from
the series altogether, though I can post it separately if you think it's
worthwhile.

-- 
Josh
