Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246179;
	b=eRj/c0nIAiHVflGxRqFDSDQeZ4yMxUh6FM9Ki3ErKeRAQtCeY4dnP5wYHntjCoSm4OvF
	 IXXfHZrKKts7JgVvSqzZG/K6A6D2sVwZ9tqC12gQmpFx/Gu8yKeyw2mdsiUhRALUnBaTi
	 D3hNQ5l2xA/3dvOrM+7bvD4Pay9uKS2mb3TkJ8ajCTL0xfZ8BIqWIwC9OoNYQSEP0ApIi
	 qcxmZZd7eVjkZZ0MQgMuDupZNa7bB0vE8rCHC7yokxSrYad6S2zy1XdF2k6zhQk2/njJH
	 JNe9OMLfkTWi3Yx8dRsRhsS0WSlYHFz9qFi2cl9LWIUVmzwZ3i7JAixf0cT3ajaCamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246179;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1J/vMEWUFs4BpgsqPeeSbUmd6M5u9IT375gnZR+VLyo=;
	b=0qaXUDQZubVDFJacsMstZn/LBAMwCxa0ZoKmtDOUou/duFibyq2QGTpK5Q6pYB4nbUA/
	 wELpPjITKxvz21DPIykhEAR+e/DuT+2kbyncdK0B56okOwj3wWSoUyA4OdqZd6bPS4y90
	 p2LbGI7F+k1Ecy9KrARFwCo/h2D+R6LpvaAY/ke2aUYN5zkzO7TRjB9tQ4CFeN/Uz9reO
	 wekWlgXq+QjTVd3EYH+Hy+sTpI6MsgycctxZSt5+W44O4fW5gqEjOGDtQsc6e2VRtpsKw
	 kCbaYPmjOQCjy6YFznpiz+94PVOjMPkzDGteuOkddDRcWYcL5ge06wtDQcXNF9S8IEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUbrfAiG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5B9606A327;
	Mon, 14 Dec 2026 11:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EUbrfAiG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134CD1F01563;
	Mon, 14 Dec 2026 11:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246178;
	bh=1J/vMEWUFs4BpgsqPeeSbUmd6M5u9IT375gnZR+VLyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EUbrfAiGJKb1bGtBTlIjWBE9CsGTFEZe4YMUJaNQg6/BqiRo8kbCZWD3Ak4dJs9XM
	 hbidVJn2OPibYuKxzc6ON95g6RHMA5JkZh4MP/tuL5WVPdclTYVlLEVmzo2Y6zIg0G
	 M1qmrUXx6KI2HWTJJU92VSklfW6zfhWHch7c62djW4hi0hKDHgne/9rfH2JSnG+Q9V
	 NED5Ae6qfN9kvBBI7Rlm19AGy2jwQXK4an7kYMqvzcAtmBSbt3U3vyobyj4PVCXfLJ
	 ZNvrhtnSbYgRmOJrae+EvhAm0uHQz7jUNgI+LsiGXcLaNWqLT1VVbx8tAWxhapidsN
	 AOb7cKyOrnaFA==
Date: Mon, 14 Dec 2026 11:02:52 +0000
From: Will Deacon <will@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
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
Message-ID: <ax_M3Ienu9ewumSO@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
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
In-Reply-To: <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>

On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> Data embedded in .text pollutes i-cache and confuses objtool and other
> tools that try to disassemble it.  Move it to .rodata.

Sounds like an objtool problem to me... Can it handle compiler-generated
literal pools? What about kcfi hashes?

Which tools apart from objtool get "confused"? What actually goes wrong?

> 
> Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> ---
>  lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
>  1 file changed, 12 insertions(+), 6 deletions(-)

Worth noting that this perl script is inherited from openssl, so it
would be nice to avoid changing if it possible.

Will
