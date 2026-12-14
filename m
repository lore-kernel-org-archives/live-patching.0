Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285242;
	b=XABySHS+bE5RlxG1tyzSoAiv/PBfGB93bWKXsa0o1coBCu8EsDebb5CJbwq0a1O/qg8m
	 eWtsFM62SHj5nMbsI3ICBTlS14b7gFrNNynGi6T4FC2wp4wv5SvOVnagdjbE0Wi+EctHH
	 +ohi06p5nc7WklMtJ2OmAwnK1NImCMvJyZeVvkPT0PHHc99DGB0mpgRHezRrAZ1EVHarD
	 fGydm3oi2PO4Mhmd+yzOk3hFULM6HR4NgZkrDmmd9kjyC+A61YHCOj+tCT69OSxl0CduM
	 hPJc/w8Vxu3L+YGhzGeYF2XfPQdsemGqMal1XlhJfiPRokSS2JPCDzBa6pNrjxV050A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xbLhmhQUMQAMlyHKlu3xYmBPYAKzbwrh3tq2KDHdPZY=;
	b=esXFugcSbJf8pwLBrLNoJqoybNsTu65PLvdZaeL+S/4E3RBfLi0RdChIiVMrlNtNAQ8E
	 PWZYfwTraq8xANpBx40MbHiZ0Ku+yzdW1zfk6DFLWat0jmSFCTSuyzN3vXhYs5a1fmXH1
	 KVUSEQcfhj8ChrbKM86UO7fRHXomuFmMjD18uT4bbTx41O/hYks4k+8EuGKCzKtOfsEZw
	 VhGuwP5WsASQkZgY4PFtsHs534xX0eRReAbvAawcFvesGJFvaivLV1FJewi0qW24RJETb
	 rxbXaXuYat7Pp88swk9Jmkky9Gj1X34wdMsT4jnLXE09Io6loW9HlXv5LrAAOkJZuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXBcaY21;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 724EB606A31D;
	Mon, 14 Dec 2026 21:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXBcaY21
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4792B1F00936;
	Mon, 14 Dec 2026 21:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285242;
	bh=xbLhmhQUMQAMlyHKlu3xYmBPYAKzbwrh3tq2KDHdPZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aXBcaY21lxDMVh7qQC3BkfQg7yi9Jab3aewHwFt/z+/+6+VqDdUpBvW9ucnSQFO5Y
	 Rv7i9+TGEtk3KVgPjbINWn33NdG1yN8nvSMhMpmEAEZR99BU5Kv9z69AehP2rFUGHr
	 pcGLo+nJ4sacBSGrhfpdN1nJ4DL8TXoxJZrH0yQXS4QhHjl27vJwvMs0V1Qetsleyj
	 +SfxLQOhENmOrOSoS5DtCvO2nyMkhZDux5oFJIpp1cMxPff8Ipx/Rt6PxA1UhbR3fw
	 FRBhlJ54M3x9asK5YqDSqYEieya9r1H0w5kEumbPDzLwN15BhpPgtbNN/VlLS9CJd+
	 Mmwgpc22dLziw==
Date: Mon, 14 Dec 2026 13:53:59 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Will Deacon <will@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Message-ID: <ayBktu4oEAfNciYw@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck>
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
In-Reply-To: <ax_LyYftvekbzc5t@willie-the-truck>

On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
> > This is basically just a rebase of v4.  I hope to merge this set soon if
> > there are no objections.
> 
> No, that's not how this works. Lack of objections just means nobody has
> had a chance to look at this, or they don't care enough to review it
> ahead of everything else.
> 
> The most likely reviewer for this would be Ard, but you didn't even cc
> him.
> 
> The arm64 stuff needs to be reviewed before it gets merged, at which
> point it will go via the arm64 tree.

Ok, I'll split the series up and post the arm64 stuff separately as a
prereq, copying Ard.

-- 
Josh
