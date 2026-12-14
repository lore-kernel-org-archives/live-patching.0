Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245904;
	b=A9/egczl/SLv0gsB3JfTWQ3UB2tgz73fvwfqEzAUoDeSr/MW49z/cKv0oFH3sbIYbPDy
	 g8Nl92Eg16BIJes8cmtxW4loWbwg863XjvXpjOaKVNFFmORoLtfLP1HcgMtcF1YEa9/Ae
	 MOS+/vSPoq0FvYN1vBmsr+iNEu7DLRAGP+4pf8TNcJWurs/1Om9Twy811WvCXah1FRDln
	 e4Drya1LVUzDDtzQzV8v5dD5nLreTv9XogPqDyr/HuvbABJbUtIYPWmOwyNwx4n0DCEXa
	 znGAODWM5EILsttCBQweVb0S200Aos8Ocq6834PYL1mLeZRgcA8LeNseuOG9em2DOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245904;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=80WiByFl8fxsqdo/BSqsMohR0/BnEaFP3f+naJnif4c=;
	b=tguSA5gTAMoyRoTE2M3A8SWKB8PqF5U3S+mSiMIXRy0gu79/CMRlGMqE3UIYW/Bea5gx
	 ldXezpvCfEI1ck4QZ/M5Il/yr1fWBiiXSQqQ+IELkCQBxRhz/UE4vASPiMslra5uw2q1A
	 r4zB9H/FMoNtCj/NXEhUTUQ3UxdodQQcCpxXkWfznUJao72SQLJBPjG/llMd3FMgycPWJ
	 AbT9hXrcgr4QBwDPQ+TrDU4G+21A+LJQ9Ptb3vl7TbkU3jTvkExt/JrwOc+J6yQEBE/lI
	 97BbXwNfhU4xHgRJfmnNEW9EhfOr9m5VVG29Z2wljWl4aPpF984HPqLsCEQZxbAB1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRVcLCml;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD8A606A329;
	Mon, 14 Dec 2026 10:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CRVcLCml
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C57011F00936;
	Mon, 14 Dec 2026 10:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245904;
	bh=80WiByFl8fxsqdo/BSqsMohR0/BnEaFP3f+naJnif4c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CRVcLCmllsBuIq1KAwhHwlKz42BnaL/Rk6TFuHOKpiUEUmBjldfVXqSd1ITB9+DrU
	 /OgnXU0XLSd9TZ2YxTx5xFq0vmxFGfFVKvGeLJEOsLGUdv5Htyf/HCrraQux94qMzy
	 3lvQZ8wS4hlPQDIl1T+MVj9Wh7AwaT/goQDN1mk2DQWdOPKdS42XgPX40D0BJOXVjL
	 VBs9Q7K/0EyIQPoFmAyYZKKE3lLPlsQG+YvMwau1AhOoAfop1YTq7XPgfWIaSzoPE7
	 S/6v70Wl6e0VsBJmKvhDsIB5YZsLesd83SYTffp7G/4JN/Dr5aaBtLrcEZI5nGS/U1
	 R0Nd4ij20g8EA==
Date: Mon, 14 Dec 2026 10:58:17 +0000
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
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Message-ID: <ax_LyYftvekbzc5t@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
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
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>

On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
> This is basically just a rebase of v4.  I hope to merge this set soon if
> there are no objections.

No, that's not how this works. Lack of objections just means nobody has
had a chance to look at this, or they don't care enough to review it
ahead of everything else.

The most likely reviewer for this would be Ard, but you didn't even cc
him.

The arm64 stuff needs to be reviewed before it gets merged, at which
point it will go via the arm64 tree.

Will
