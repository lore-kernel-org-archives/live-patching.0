Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247791;
	b=2uU5YFziFnunECI4W1xw6G1miiaRy7hltga0dmFE0GDD4EHraSJXFYiijGVfs0Nz8N/h
	 UFzQtL7N35BpetpEpzOZ+inGieHannCTmVaR8Z7ap9kmC7fKXaxMz1CVUfPhU1EZ596S9
	 6GVwqn2fswbcQh+Nwvz0vc8Kt01+xD9PY8D2pI+j0PbRx5bzAv1DrqLByvsczto2zwogU
	 TmsFzM0+AHeYS9J4ARuCrAKO6kDKYU4xNsQnxID+tGswWMgyjj3ZgphNsDB4dNXKt5GA8
	 o0bp8hUkxUYPwnCKacrjFQ42l8R1X80Lh9WMTZeJz37rgpIhbp2KR2ITBp9QZ+HNorQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247791;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ujOozid0XqkuXcsJz9SNXoaWGF/n8GYSYSfHfinyyF0=;
	b=llCjO1q8/1kbhRv7sRPVLUoIFVkFeu5L0i0ebQfaTirHWcZXQCmMpqFaTYdRI2pdpl3v
	 1SmOkhKfDu+8hBhvHtm93KWaIFlCk7JFV82QeqP4DHOpF+QyuyUGWpJ1cbbCnCQtoE2Q+
	 3ID3HWnDFKQt8+x7jHH1QjjxSorVJWfLcnbNKBZrx9R9Q7LywIU6vYvO/H4WcLU8AEewK
	 XoQRFGyIvucSAEHjUE76LaGlL6msf16dFA1cDFaYC37Lu2xIOXf3Z/75wRGdmlXyyWjLb
	 ycCz/pIeCsaxARt1b/C11G+XpDRxi+LCXquLvOrHezzkrsbpMXXc2G3ALtgYNkuobIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcTZ3Z5N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026DE606A695;
	Mon, 14 Dec 2026 11:29:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fcTZ3Z5N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD7B01F00936;
	Mon, 14 Dec 2026 11:29:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247790;
	bh=ujOozid0XqkuXcsJz9SNXoaWGF/n8GYSYSfHfinyyF0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fcTZ3Z5NcD4NFS+HMZGNx0tzmJkt9GJc/JmoXmS3/5ZrRo6C5GCVrU0KsOGLslaPK
	 2uCn8KAzQSIsFbhAKlnlD2/okmndmNXhsm3v5m6AoTVdX7CXDJ8IhdB/artmZ2Zqv6
	 xTyl6AE4eFsYZG6v1cdGr9uKh1W0vNq3xE1WNJ41ACrGSshOUD8EN34dd0reULsNMD
	 zBue5s/xduS3dCBjuYyT13xee1NZtr3otX1GnoenrUfFeCICd6Wh/mIV1g1VkxllFR
	 JV1vOaR8aXGjglZ+B9Wh6s4QfHUzLTOQnwRiuFaK8QwdMrq3HZuU2O0zOuvpge0Lmi
	 1SJrOyl3s3B/w==
Date: Mon, 14 Dec 2026 11:29:44 +0000
From: Will Deacon <will@kernel.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>,
	ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <ax_TKJ6gcZs9wmgI@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <ax_M3Ienu9ewumSO@willie-the-truck>
 <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>

On Mon, Dec 14, 2026 at 12:21:20PM +0100, Peter Zijlstra wrote:
> On Mon, Dec 14, 2026 at 11:02:52AM +0000, Will Deacon wrote:
> > On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > > Data embedded in .text pollutes i-cache and confuses objtool and other
> > > tools that try to disassemble it.  Move it to .rodata.
> > 
> > Sounds like an objtool problem to me... Can it handle compiler-generated
> > literal pools? What about kcfi hashes?
> > 
> > Which tools apart from objtool get "confused"? What actually goes wrong?
> 
> So objtool does a linear disassemble of the entire section; it expects
> everything to be a valid instruction.
> 
> How do things like objdump and friends know what is an instruction and
> what is data on arm64? Are they 'guided' by the symbol table, or is
> there extra magic?
> 
> Gemini seems to suggest AArgh64 ELF has "$x" and "$d"
> STB_LOCAL,STT_NOTYPE symbols denoting start of eXecutable and Data
> regions. So we'd need to honour those symbols while iterating the
> section I suppose and toggle between X/D state.

Yeah, I think they're called "mapping symbols" if it helps to find out
more info [1]!

Will

[1] https://sourceware.org/binutils/docs-2.32/as/AArch64-Mapping-Symbols.html
