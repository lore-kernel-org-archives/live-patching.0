Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281403;
	b=N/nZ2ymiHEE63cYWGA1aHnBBrMDXK5N5hdm61h2H0Ttj7t4Z4ZiuSqJUbHlKzzCI/mL4
	 chVx+g8KkMBJnrNh8kiui8DZjoneW5q5QNoX6NKxNm9QwrHhnIrW4jo+kfqRkmNyszDo1
	 p++nbIu1MLgLCN6V3WhJtyFrHPcanREXfqSZ1pDFsicpg2lHDgEd+Ft2cP3B/Xyb3AwFL
	 nGWqJ4mpgSr2Msf9HBi3ZNfu+Ka5ugBW8ajcs1qvnkZjEp9vChyybEVaOdENliKl74BtG
	 ZpIQOsxj4If/4d3B8IOrdLORDIIjzaxvvySwB+JVCAXqe7g7M/VNoovOE9EdST3M7DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pp8UQ4xDWfJHH8EoIOpcldHmLFL7Q6NWvZKjcnikdh8=;
	b=ypEhffPQswEIbOg6YxwFCRZW3pzESN5fbX4Ttz/U44Vj5K2IJ4sdTLjKTHwDXVYlCOxZ
	 ceOPI/0PpX1t/YT0xBDAxlc213xgXazjh8EWNxYxrqP9cPJgPF4m4LWqOQbEHbCmDiwMl
	 3amOCRgWouPhMBCj08ULm951T37/5Qfkwi6hY/A+lXwwWnOJf3XOIdXRqfj2Nxaz3zM7m
	 gGZQLn3KRrxntbUnFNL601q/36zPWWoToL0Wow6rm3SlPejzinK1Adizdpt6tHTlgaKjf
	 JcG7RxeoMibEZGbYnAn3Sn99sPwsceWlb/HGVzJSG7PTazcAcOZSjpRL2qotW6YILfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OipoAx7q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C8AC606A31D;
	Mon, 14 Dec 2026 20:50:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OipoAx7q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E5F1F00936;
	Mon, 14 Dec 2026 20:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797281402;
	bh=Pp8UQ4xDWfJHH8EoIOpcldHmLFL7Q6NWvZKjcnikdh8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OipoAx7qcEfqjqYo+jLV/OScK+f++J8OELvYM2fVrOccmxiyCCDyDj3Fxy1OVw9es
	 o1U9cTRD3PxJsD3o0eVqI1pBMhrojdrCkz0cVu9gQ2R2EhqQFidk4ZNGHzMIXkt8VT
	 zHxONbWGBPcxFcsV02fwj/hlcYxKDn7abK/LZNbWfLc/GFTjfcSrBga05kvm6k5DsU
	 kKjKNeL0gE45I3OnS1lZtP575U0ArCtwUZe6CBybJTALzakaphCBSD7GeSA3G/3ohN
	 7rEa4OojhjIxM1sYfsntNTiNBGw+Mj2LYb80nvYgVEsk5wwx68OMK03xY+0zyf3Wz/
	 UDTHE1kXWmOLw==
Date: Mon, 14 Dec 2026 12:50:00 -0800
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
Message-ID: <ayBGqsQXvSn9X1B_@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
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
In-Reply-To: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>

On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> (cc the other libcrypto co-maintainers)
> 
> Full thread for this patch starts at
> 3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org
> 
> On Mon, 14 Dec 2026, at 08:28, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.
> >
> 
> I agree with the patch in principle but this justification is bogus.
> 
> The data object in question is 64-byte aligned, so it never shares an
> I-cache line with actual code.
> 
> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> that mark code and data regions in executable sections. Teaching
> objtool to parse those seems like a more future proof approach here,

In fact, patch 15 already does that (so technically this one isn't
needed I believe)

> rather than tweaking the code to placate the tool (which is something
> we should really stop doing imho).

This was not "placating the tool", this was intended to improve the code
(bogus as the justification may have been).

> However, I do agree that explicitly putting data in a code section
> like this driver does is something that should be avoided, for the
> mere reason that it does not *need* to be there (and who knows
> which instructions those SHA constants disassemble to).
> 
> As Will points out, touching the perlasm we incorporate from
> OpenSSL/Cryptogams is best avoided in general, but there is prior
> art for tweaks such as this one, so I don't think that is a
> showstopper here.
> 
> Given that this code is incorporated into the same module that
> carries the generic fallback (since the SHA-2 instructions are
> optional in the architecture), we might just as well replace
> those references with sha256_K[]/sha512_K[] (assuming Eric is on
> board with that) and move the #ifndef __KERNEL__ to the module's
> own tables are omitted from the build.

This code expects the data to be NULL-terminated, so unless we tweak the
perlasm algorithms, we'd need to change sha256_K[] and sha512_K[] to be
NULL-terminated (which should be fine AFAICT).

-- 
Josh
