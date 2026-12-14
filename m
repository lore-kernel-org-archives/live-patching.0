Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247286;
	b=JXJtrdqpDJZH4OdHD/j9kaUBpOGP5UU5vK/eWn6aG0/P3IVjErKIYI8eEP3YDecLWOxC
	 x4GZQjdGm6DiZb/tcGIJn+gOY3Z1P3IxOM3FDtNapEPcLuVRd038uNd6gxRIrR/3UQ0GK
	 ZQyhEecYbKrlPfG55UmjTAc3U+jHESVw1NdNPihNOH0eFeayhq9FLHuLaVUPaPk/XhBeF
	 e/GQiCzlNicI+YKiB/MeN6BPenoqe5BmAsw+RqUqh/UaSgrYwaigm5I6u3Flu34cGJSBS
	 YagNEAlEfHyL+84GQIO5hvcdUS8H5rL3wWSp1VGw607Hh/62K5m80eeHZOVAO5iJIQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247286;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BI3c3pFcmHzPE2eeuarLi9p6N+M2U+IXlG77dB1HebM=;
	b=SXJT2olinitLYFtkNtkEgKSsajrej7GMg/e6+g8w7X3LEvHBFgAi6MAw1lWX5Yll08Zy
	 P+ge1jQOCqrKLBbwYpeia+WcSumS7M7Gk4wA6wSl1eeuWBl2HRN1YebwhGV1Ui0e6F+TQ
	 V13qKdz81YohZKtUnXGLO05AKgmfiOQLhFuaWcY4bAbtxQxsJ9hYpxUef4sKPEY73kPEY
	 sEFERiGVYdE+Y8dzUS3mrU0T7DbMuMfT6C1qMWaxeCFlZQJpAgxan4eWUkd27Kh5qbauJ
	 bGjvJNzDncLmD1GWOWBMweaOhBUbvizh0aq61Qja+8t7V/pYz8vp4/VB4tVdsbExqyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fflbsSgD;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7C060A2602;
	Mon, 14 Dec 2026 11:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7C060A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=fflbsSgD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=BI3c3pFcmHzPE2eeuarLi9p6N+M2U+IXlG77dB1HebM=; b=fflbsSgDyV0k1QgGO7e1eDScVL
	g4wLr4lLKdj8uQoYTUPhbUeM480o8CaGoy5j/1hJ39FzjTJbCvVsvUGImrfuv98P3iCvtnKe6EM3n
	wMYNvcF7fn87UdlWdqISJqnt8Cgp0t+CHxVHRp8EUDpHfXwyisbQyTc89aTrK7/LRHC1lEDoAs6T3
	t6DBRR5pwPsHUYzQyAaIq9RB82HiLgLQgER/V7PvuX/bC6cOrYiUV+5wd+wjhILjhWZjYQPdvJ+Dt
	itbKhstLxsbfzHXm7UWpYFcgd21YIZtjihICrAPl8Qpcuca78H11oz1Bx8QXbwnPm4FtU0pxYhuJf
	7srV40MQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd47O-00000004aU3-04FD;
	Mon, 14 Dec 2026 11:21:22 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id E3CF0300454; Mon, 14 Dec 2026 12:21:20 +0100 (CET)
Date: Mon, 14 Dec 2026 12:21:20 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Will Deacon <will@kernel.org>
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
Message-ID: <20261214112120.GQ2668804@noisy.programming.kicks-ass.net>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <ax_M3Ienu9ewumSO@willie-the-truck>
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
In-Reply-To: <ax_M3Ienu9ewumSO@willie-the-truck>

On Mon, Dec 14, 2026 at 11:02:52AM +0000, Will Deacon wrote:
> On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.
> 
> Sounds like an objtool problem to me... Can it handle compiler-generated
> literal pools? What about kcfi hashes?
> 
> Which tools apart from objtool get "confused"? What actually goes wrong?

So objtool does a linear disassemble of the entire section; it expects
everything to be a valid instruction.

How do things like objdump and friends know what is an instruction and
what is data on arm64? Are they 'guided' by the symbol table, or is
there extra magic?

Gemini seems to suggest AArgh64 ELF has "$x" and "$d"
STB_LOCAL,STT_NOTYPE symbols denoting start of eXecutable and Data
regions. So we'd need to honour those symbols while iterating the
section I suppose and toggle between X/D state.
