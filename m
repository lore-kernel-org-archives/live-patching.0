Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336152;
	b=WotZZ2suA41FwIUBnRjSP4tzzV4f8mHRO6xtWjicD7aZGqWcMgX6hEO59oL8BsltEEkL
	 vHFoq6jvpzBfhmGoYis34WWfc7xfZwXzy355GgXUBrVm1Qqnpr/RP+vOOYCJ+N6NkB49C
	 X6kB6Y1kNQunXH039TWKl3yKl01EDuVehkay8DNf2aAfYcICcIc4QOqAPb7zGYnl18wSK
	 xui6SlCh4W9XKAYUhSoagkqsPkVetkXrLKvT9FGIaIoYkCga3Kv6sE5Z1u7hq3MnwJjY+
	 ZNLR0lRix71h0z9kbAuudTQyj9I2DGdNZRwO9xVC+o81ZD/xf1KYSr+kPZ48DdVa5/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
	b=Nq0suBiRL+Bw6cQmXG3j3slqePiCslJjh0EHlFbL76bOg1vppij1MUisXZdr7KPtr8Ms
	 TEXe7VXzw9K1yD1NQdoDHVSa/N/vexsG+VSfFA8bQlcwJ3djuh9WJ5ztQt6VaFMVXTmm0
	 jBmKcpGVtcVi7ddhYY09fkmfSwLQgdwQIGMDXqeNI7rsQ/1Yx752jdp/vTnwHLgpmcMRw
	 /KVpc/LgEvaA8zY55wgbJoQSuEhbqq/XTsVhx8N6R7L0b+dSg/7q9oRFo7q1PLpctFIJ6
	 86TCCBTT1uShhP2dS8UyKpvKRBe0kK0LuxtIFuovYaxbByvWYrwmaDSFY4zGGg/HAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTcs0zai;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5CD606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTcs0zai
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6617445e9.3
        for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 04:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336151; x=1797940951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=lTcs0zaiEepYEkY8bwUhzk4oOowqAV8zazqkaumwA2+FSMOT5NEOae2CJu9SWynlFR
         Ph2ez87Tc/5mVAZBG7yrWQWFoPDdrKHiJEKz/nFGA6M+1PJcnUDv3eL0puE1ZHqwZ2Dy
         DwNo/lzGRgvXWrstsCeb/3l1ZuaAftXupsP1wZfYr35OQ/jXVbtZ0+n9UMuuE8NQewc6
         C2JvFVm/anWnhgNct+hTERZf+vxr2fC3LIPeFFrkON7kq6dFwHqDwAdI/bxyt35IrSww
         c0tCLplk/3ftlW5N25XKDinqJM2x70LNDWs+1A9wzHyaWLcOpuCcRpFFU047w1aX12ll
         t2OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336151; x=1797940951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=CJmMHfZ5IyCWQ4DseQL/P7r+lHVvSV1nH+zIhSltMPLGmTHAranBCBRC92/cjS7Tpb
         6zGfwDC05wU4q9ffvHOS1veeNRgcFN2PNDHf92LI/tuPMMxQchUOL5aN3opzxTCC5v5B
         Wy7gi550bFksW1ndN04Ik8pu1Whr6YOa1cLtHeYADgOd9BWe39RpYq4NZ9Ycg43Kc2+h
         suvNg48k08Oag8tzW95MjhiJ/t4xIs6WKjccKgJoBIo5hu7+ZcbB1K6OpKBlEjYIDJ2Y
         m8QYW9YeNpSZLfUQgnVP40orNi1JDdaAEpEIDuoov7iDm4ev+g8RgWvYgDXE2AdYd4BP
         o4qQ==
X-Forwarded-Encrypted: i=1; AL+hErE3kmDp2L9zGhAlEfnACinsgFtCby7NqXYw5/JT+wC+90hqdTDtrog/OBt/115sJm05ibZqhd3f4XOJd1Ed@vger.kernel.org
X-Gm-Message-State: AB4q+uGIMK8Tu/38Lz9+ysupwqn5W02pIJhiOPPRhcOnK00WvkRo7V4Z
	1crQ+144g1YHBwaTSIbth85gCbwgYo0h237WcuOyfLt9DlG7WSXeLn7q
X-Gm-Gg: AZFdTZeXAqr9j3LCbKt4ia8yh0lMfAwQW0xwzS5TMtiwGSNry/rG5/VUGgj3BeQPpuI
	Vsq0NDXk3Cr7wA1cV452hwaCOlSRwNdqxob+gCtCeAqe43suwr29N0BuHQ5rautaxqniypZp6IA
	NwEEe3ys/Yqnid9zdUg24pT/96dlFTLRpYQsdQa3x+Px8YR+cSLuaGKP7UMXoCn34VpLIxzanDA
	LLmhUmTum20Sz5A+Tb9LcTjI3gg1bL+oyOiD12KQBRcKiFEyfn8EIHmP2Vj+qkkRnazmSQwteUb
	5QErCtQO5wkzeA7JAJTMUJr5H9BWuy58asVb7VXx/BnOQwDuacLCj37Y/HkxCK2QUi6EeAWJeRO
	WMvkFu91ZVIPpk73bfbe1PoRyjI4TUqmuA0mr1Ex+w6eCcxWBkewgurm4Fseh/Mmg9nFPHLyUuM
	EtTbTU+8ngf3/6QPKznmBeDJHkaYQuT95PMzYlqsZcxFbNqHGPIW6i1zpjJEWzkkXNDfToIJMj8
	nMo0jrfDsLmy0W7IZ4HhGXC3Hi4cVpie9lJ4LVJC/F7v2jGeq6WWLewTj10YATnYtuR3pfDZtV0
	droOedLHtP3ZPeik4AOStDbhA6SmApeKcYcMWxL4u3LaBz6PnP4=
X-Received: by 2002:a05:600c:5254:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd8c1cec66mr34537355e9.7.1797336150457;
        Tue, 15 Dec 2026 04:02:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm67333165e9.0.2026.12.15.04.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:02:29 -0800 (PST)
Date: Tue, 15 Dec 2026 12:02:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Will Deacon <will@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, Peter Zijlstra
 <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, Song Liu
 <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>,
 Petr Mladek <pmladek@suse.com>, ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261215120228.0184dd91@pumpkin>
In-Reply-To: <ax_M3Ienu9ewumSO@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
	<3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
	<ax_M3Ienu9ewumSO@willie-the-truck>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 11:02:52 +0000
Will Deacon <will@kernel.org> wrote:

> On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.  
> 
> Sounds like an objtool problem to me... Can it handle compiler-generated
> literal pools? What about kcfi hashes?
> 
> Which tools apart from objtool get "confused"? What actually goes wrong?

I remember a note in one of the Intel docs from the mid/late 1990s
that said it was a bad idea to interleave data in code because it might
get speculatively executed and that instructions like ATAN couldn't be
aborted so the cpu stalled until it completed.
(They can be aborted now, but I suspect even the slow decode path can
cause grief.)

They've known about the cpu executing past unconditional jumps for
a long time.

David
 
> 
> > 
> > Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> > ---
> >  lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
> >  1 file changed, 12 insertions(+), 6 deletions(-)  
> 
> Worth noting that this perl script is inherited from openssl, so it
> would be nice to avoid changing if it possible.
> 
> Will
> 

