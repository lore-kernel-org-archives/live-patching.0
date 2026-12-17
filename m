Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467215;
	b=1yaOQsDZKBUa4pWvDPt8GxsA7DY/CU9JKULYORMTUFjYCki2UhvZYH/CkMYDuW5PV7OF
	 1xT8EHIKY/KDCg/n/uqWQtpvsynziUZtfRRXk/+GR41WxDneZh4ilkFpKPHQf7V6MfOTR
	 J7YCKJlkgo6CcWFO7C4lY4MMpoQp7PWekUBreK0yIFFc6AQET/L5vCLmvzr53xpvmmxov
	 lvKPSnue6y8GI82wVQ9d21iOIXL+tsPfkowc+ei0N0Joooll4FzgpLe4E7NvFf8Q0w2G6
	 EHLRzHptmNV3Smh/UNUJgTNzFwYftt4pMwz4pu0n7cYUrPHMRnnMMf3+5RJuZtyAA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467215;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0HqfFyPWP51aGaeMRP+/7gWW1tmgGIVnO6lJBLaW8vc=;
	b=h5xmRaQIUtiPGncY4BdlM+iSiARbCCHRZtZWuc4RLEDExqrbk+iuKPB0ZpCxHMz1slJW
	 k8mRBvODcdPeZ3K69zgGKPpPcLEYKBGVts+70GTl8szuPh5vuMADNRCShgM5vRz+uBTes
	 NUO+5ZsZwceMVsSkXt+aAAejRHu2c7O9GAKOdJQKKSug0cweBf7WsNs8uWX3m1U1pcw+J
	 IWklGxfpwQI8H8iQl3VLCU4yDhB/b4xPouu4MZ7/mvFhwpW/szZn9XU48SQWqdDca+srE
	 OYoyz5aU47JeBBkln+JcpPqivLdbg+YMEyWsGPUIZ+rMKnEKT3liHfy3kFmvY+M8J0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCvCxwlV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D22606A31D;
	Thu, 17 Dec 2026 00:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DCvCxwlV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE8C1F01566;
	Thu, 17 Dec 2026 00:26:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467214;
	bh=0HqfFyPWP51aGaeMRP+/7gWW1tmgGIVnO6lJBLaW8vc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DCvCxwlVT7GGLv2Q7JIgyRiRQMjUC0wa/ryxcVmiirKc0aYmJN4BGDNTRpa8M3VLO
	 Upks6B0SK6CYsYYBp0I0B0isy3bfZtRgSQGCarqag72f9jPumBWffsHqCHkkpUt0LJ
	 fFk2JHlMk3WaLnUMdMm06WzYMGY9eB1N5gEtYsCIIJ8zUzZ5zCnGHp5yMvvtZOzOhF
	 y1L/fkzeqspxvMJkar56waQoK2Ll3SF7HzxELZN1s83TmULXKmoDZbghqG0ySvmaub
	 NT8YVV0it8swraNKK88MZ9m8ASFZJxe0vAEhJc2OKO8e8V6jlb6GIsGItX9n0TdWrd
	 ThaPPbV36uXtg==
Date: Wed, 16 Dec 2026 16:26:51 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Will Deacon <will@kernel.org>, x86@kernel.org, 
	linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Song Liu <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Message-ID: <ayHmnm3AneidaUuo@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck>
 <ayBktu4oEAfNciYw@jpoimboe>
 <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>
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
In-Reply-To: <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>

On Tue, Dec 15, 2026 at 08:29:52AM +0100, Ard Biesheuvel wrote:
> 
> On Mon, 14 Dec 2026, at 22:53, Josh Poimboeuf wrote:
> > On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
> >> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
> >> > This is basically just a rebase of v4.  I hope to merge this set soon if
> >> > there are no objections.
> >> 
> >> No, that's not how this works. Lack of objections just means nobody has
> >> had a chance to look at this, or they don't care enough to review it
> >> ahead of everything else.
> >> 
> >> The most likely reviewer for this would be Ard, but you didn't even cc
> >> him.
> >> 
> >> The arm64 stuff needs to be reviewed before it gets merged, at which
> >> point it will go via the arm64 tree.
> >
> > Ok, I'll split the series up and post the arm64 stuff separately as a
> > prereq, copying Ard.
> >
> 
> Since we seem to have reliable mapping symbols and a fixed instruction
> length, could we omit decode_file() on arm64, and just go over the $x
> regions 4 bytes at a time, and look for branch opcodes specifically?
> I don't think klp needs more from objtool than that, right?

klp also needs to be able to read special sections like alternatives and
such.

> Having to add annotations to the code and restrict what we can do in
> assembler just to keep decode_file() happy is something I'd prefer
> to avoid introducing on arm64 if we can.

Hm, yeah, so I think we can replace patch 3
(ANNOTATE_INTRA_FUNCTION_CALL) with a generic tweak in objtool, as klp
shouldn't need to care about control flow.

The ANNOTATE_DATA_SPECIAL annotations (patch 7) might also not
technically be needed, if we were to instead hard code the special
section offsets/sizes in objtool.  That's less robust, but also less
intrusive to arm64 kernel assembly.  I'll look into that.

Beyond those, at the bare minimum I believe we at least need patches 4
and 8, any objections to those two?

  https://lore.kernel.org/edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org
  https://lore.kernel.org/6d230fab226e2f47e8227006eaa6d145a822b041.1797232818.git.jpoimboe@kernel.org


-- 
Josh
