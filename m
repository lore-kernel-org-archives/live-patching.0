Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452464;
	b=oymBhJeR1pIaF/iLCK2SYD5FVkLQDxtqkn6B5J9v2uuy5rgap58QXLgG4V2NbEsyu67b
	 U8+7WZtQpTOtjOH2MM5A0MLPurcHtLezyjRKwEzBAt+GUp2ugo1Yi65BcmxjqOuwha2Qc
	 H8GL9PUvMqy/mgL3jO1uA2QAkLLf0iW7KL1Spt+brHx9za4Vm1ZmGA2cYEpUuH5UDddWn
	 lkPdcG9SOnhUsOB0S1IaqLjHRe1fiDoNQ6zqr5M5BEg7jm45+8WAp74nYyQiGqjEkvKWy
	 YQU6XP+mEd1fO1AifhP9gtNp5WBB2xMOP3gWoKobd9kzJTqmf/uYZLMNm9oO3xbcYeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452464;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=erRHes+66jjt9/D6pJkRaQo6JcJ67yt9uS6AJv/2y/k=;
	b=IUwFeEzPFljiUKD5H3dryNCiE079fqbaAdrU0ya+ilej93yxXOd/DOLXg1ytw8XZ/3Im
	 cKBOJajfIVDGi+HGbRb+FJs5jl4iwy8izPLLj88ETeWtEUCo5jwqNXT8TmjGKILwZsSal
	 o6LkLMKdDNax/DESACGnfihzWgM+Gfa2Uvp+nXv2W6cJ8NurKtwTXBQW/V3/x1MiGYtaF
	 dCY7M7oh1W1xhjfUJ2gZY77/i9wryDpVOryVUKj/Ak7W6a2EBPt0es+SoYFlueil00RAv
	 3q9C0JerSMc/+HLEb6jOA0Mq/+iS+5NKmWBQ/FrYWQW7OtSjuulYLtcIKuEDavD1dAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg7lfPio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 917DF60A3813;
	Wed, 16 Dec 2026 20:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kg7lfPio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E131F01809;
	Wed, 16 Dec 2026 20:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452464;
	bh=erRHes+66jjt9/D6pJkRaQo6JcJ67yt9uS6AJv/2y/k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kg7lfPioN7J6tcUeDpk5akgPhSvOxRYfHEGIehQBkdX5RLMQmOFjQmAIyxDqT8mm1
	 nt581t4WhUoidpF276gX12GwytVRl6YFqSjKMl8tYJY+fFR2AQL1KsC+S/Vb3G0su5
	 mEQYbawFBSZOPqlbEDVChNZzBSP4NvWRDAlIluVGPfMdosAFUiHD5TZLZZYqqJJGCb
	 1Mu/Nvri/PzewNhnCEXNoT890LlOFny/eMu9HVGyLISnBc3Lzs3UunA22Rz+MeMT84
	 YvIzWPm5vwGAbwEZDNathGGoozPuD8mTOT1v635tUHgtT1NX7X/mOC5hNJZjPEd0Pk
	 J+hnL82P6PiIA==
Date: Wed, 16 Dec 2026 12:20:51 -0800
From: Eric Biggers <ebiggers@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261216202051.GG2008@quark>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>

On Mon, Dec 14, 2026 at 01:14:45PM +0100, Ard Biesheuvel wrote:
> I agree with the patch in principle but this justification is bogus.
> 
> The data object in question is 64-byte aligned, so it never shares an
> I-cache line with actual code.
> 
> As Peter also noted, the ELF psABI for AArch64 defines mapping symbols
> that mark code and data regions in executable sections. Teaching
> objtool to parse those seems like a more future proof approach here,
> rather than tweaking the code to placate the tool (which is something
> we should really stop doing imho).
> 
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

Yes, using the already-existing rodata copies of the same table in the C
code (sha256_K and sha512_K) would be ideal.  When I looked into it a
while ago there were some issues with assembly code requiring alignment
or padding that the C code didn't, but that could be added
unconditionally.  The tables would have to be made global symbols rather
than static.  I vaguely remember there being another problem too.
Regardless, it should be possible.

- Eric
