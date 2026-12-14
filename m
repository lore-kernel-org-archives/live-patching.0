Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237875;
	b=YkFHVKnQfITI4EB5YVQajXMJDDGktox2CG6wuU1neQbwSzLBk3wIXy5gAahTNiyPcz1x
	 6iGlIFqkhrHI5/sLicAlsaIV7EiYfd32+nIVQeB+YwhalqI8NhmhEGuYhVeV8tcADRYjO
	 A4FRL/ZPexrEEWXJCMQy820h78OFyEYPp5FQcHYRsxhwULXuQGIX5PMjDcsp9AE4wzSrB
	 LGeAo6Lco/Uaq5eUmthirCWILGJdnFB7hFjfxwcnDg4ezDRWq6W8PxzHMaPDVKj/7PSs5
	 aiiuDjM5okjJ/XM1jk5K9X9E6g/NCCrzgY1tx/2cIQNugnrLMQ3D0zivtueXvyrLO2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237875;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LQ3IoL8tXqaJqY+C6iM3i5nnWOS69jLl4uXE1wzC2jI=;
	b=0HLDSBl45BS1OWg0XzHxw8tdRwZqAZj6tzz073s2Y4P51nldJR5ysWt+8HOTIRt+Xl7V
	 /KuTnBZKtxB9YlqSwQP06uPKlQyYXgY9gMFwG0cujUYguk7tdYnoS5rZqV7SuwAzDJm6R
	 9ObADmd1M+BOSZnDU+olCmrq5+KglHOdbFM3pU0yCaVK/Ky9pwSArdyyWFX4O1tOVmse5
	 O/MfQDnR1hIe8DXQmE3RlXDcu4s73LgSq+0q0qqt0T24k4v4UkntVzAizfobXWHb/4bMj
	 36JlQv1S/cvRQbLq9y5ljag2U5ScWD2PuTE6hwDlGsAbzWbJmn+Uey1ShZf9mn0sifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=VNXzDHdN;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C92606A31D;
	Mon, 14 Dec 2026 08:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C92606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=VNXzDHdN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=LQ3IoL8tXqaJqY+C6iM3i5nnWOS69jLl4uXE1wzC2jI=; b=VNXzDHdNC0VMox+D219I9dJqnG
	YUbVrHicZGyduNEDn1mwDxttsiKB6tBNKdodr8XxSXwLkVbD+i/hL1tbm5Uum3w3gJjglyD8JB1Qv
	bC7Km4kdOkv8iTtQtPXuTOQlK5w8fnvlHjV51eiq5zbK7B3EOpzeja9crWjvFm1GQQ6K2YQoJh7n3
	77DHbr7eMWYWh08XuHxkjgc5ObkPulSPRVqoICXO0fbIsFg6hPe3ZmyGExEM1SPlctn5wDM3udV8T
	jafgNkDIS5v03spSZ7zNAsG/nxZU0mfLHYMh6/A6HeRN5ULs7sfCiSJDizDKy/BN5IiLpv1DdYwA3
	r0FFgPlQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd1fZ-0000000CV9P-202x;
	Mon, 14 Dec 2026 08:44:29 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 3EE01300454; Mon, 14 Dec 2026 09:44:28 +0100 (CET)
Date: Mon, 14 Dec 2026 09:44:28 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
	live-patching@vger.kernel.org,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 11/22] kbuild: Only run objtool if there is at least
 one command
Message-ID: <20261214084428.GJ2668804@noisy.programming.kicks-ass.net>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <eda9e547b876abe260cc16638e22987b0ccf5bb1.1797232818.git.jpoimboe@kernel.org>
 <sashiko-outbox-268020@kernel.org>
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
In-Reply-To: <sashiko-outbox-268020@kernel.org>

On Mon, Dec 14, 2026 at 07:46:45AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] kbuild: objtool-cmds-y += OBJTOOL_ARGS breaks option-only and
>   glob args
> - [Low] objtool: stale objtool-args-$(CONFIG_*) reference in
>   klp-test-design.txt
> --

WTF is sashiko now top posting? Can we please kill that ASAP?
