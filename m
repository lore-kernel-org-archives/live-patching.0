Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796725366;
	b=2A7n8UyAFF4aCiRKiGJXrcAUxxxb4FlBdovnBE2VbhPS9cKOZA2sXOxt9FZ+QCLRfTdw
	 flGxyFZEMM+7OEsbz7aWbUF6vOXJfPsVAFr2tB8jWCn1RbeJ7GwhiWZhuQ74jwp5RUSaf
	 LLRb1J3BYFgeGbIf1e5flFNQjf79wUNONPhawJncAbLDSJpcNfrJwOKcw0n2SX7HYiMnP
	 v+gpD2Z3mZWnNLiXtushkYV+cltmJM4R7P3EthE2N2Yht9dCOWwf28o+GOheVcv5oEJrY
	 wB4ss++Lav1AknBV8+TTn9WAy2Z89O3WYwDvhR8ufY+GPea4o/SpffBtDxBMOpMrRzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=RIT+p//B4H4ORq9HkUZF314TW4J/Z30DoTx0EaJyfX8=;
	b=aZtA13PmLhIuSrJS0NULFO3OXShwd9wzHO2pkLIefiMS9wYh8Hi1O5u1BStscLZM1JaG
	 5EVVDasCSHeVlXhlXzGOHHCeLEz2olwltR8Z6eO5gah77Wl7KYkP4diRF4VF0RiUJxJIs
	 hpl9n8IKqfdEr3xSsSxoTPB+4BE95torwZpifGjTv5dAv2WUS5dAMsPhOdlPg8EHv1lF3
	 KS2pzAeIWReelp+R3MGI3VtW4+/O80il2ubGO+qb4NHMW8K7Jc3hv25Xbdn8aBciP7pRr
	 9SWvdPTm7/zsuG0DsBxkf6ba4HOFDHZgcwtLt8r49TUETQ1iSG2sSwSxRYKTNfDgasQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lE/BV7n2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA42606A31D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 10:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CA42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lE/BV7n2
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso5530617a12.3
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 02:22:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796725364; cv=none;
        d=google.com; s=arc-20260327;
        b=eCK+TXMzBBj4UXZjObCOby7aRnlQPKzFRKgL7KVzJu35Y7jgUXPnGkdCvuyAj+C9sm
         DmIX8AbvD7JCqgJBxsHPll0b7ffiUl+RBOU3EGufSqz3GLS9g9s5IhuK6CEM/gyQBhOa
         vREzguzQPAlFGZEMC3SS+5MFTVHu4okN9tqt3VNQaAzSKyYBxPNQbjfcDTV90OYl7KhV
         88InQ6PlJu5qRuPZku3uuK4Mgqef5LImKr97ImwiECO+62gScP5wGxsLVY0Fnx0Jw7+4
         ZhqvA9u0lg6CqqiK38Mu/+bxjDs9+jR8Jz6+bV6XI1m297rmSSIYOGScbWzyewLtOH2R
         qrMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RIT+p//B4H4ORq9HkUZF314TW4J/Z30DoTx0EaJyfX8=;
        fh=PZk9SnxpNyA+rNnN7iyQGd+C3hROKC7fR+YPL5aw2Pc=;
        b=sPwy0NJp4Pg9EJ9xcCjfTVnJRqJbutM54T+3YPLx+h27l3wKWEHapRWC22ruUwGCGg
         yZpnyOCNSfTifAsIlJy+etXTpXPpQlLFPNonGC2kW87Lsrm4lFoYFCmbZWq0yoqHowXg
         15PXBQapsItXsIHicIHuLjTeny5ZHxrK6XglXqCTJqjsJzKaTaEK8zDB6JcdHBcmWAwu
         9SmnA3fYUEXkQZBtrxjlI3TPixtcjSb9+Dp3R8VlBbzAc5G2EerJ94arqJGPXilbBvH5
         M9qp8bogGJ39VWZBt2AK2cqyiSVZ5Xxg9C9xdl0sO1dGz+b305TXvzPe6uGslmXGBmmW
         jsWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725364; x=1797330164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RIT+p//B4H4ORq9HkUZF314TW4J/Z30DoTx0EaJyfX8=;
        b=lE/BV7n2UaLSFhSoUwksI+NwF1Ldc/oVA78dyfk6UWstcjUh01RGyWqdd9ecaU+5Tv
         wCt0Jmht7NSQqKQ6RLuPiS1eBvpWTcENwCggoY+eVWmHNvfafI/OvZrZtbycBB3X2Ych
         2I0klyOUgKxeGdLGhG8cx7eZIBs/CLy9SC3oNWe7bVZTw2g+piczctwxVEmAEUswnuOB
         egrncD9kNwwUKJ1vhI9gXZ5gEex5Oo0eWAPVd8hvMssP2NgzT1ZmnYRak1GPmPTRs1Sk
         vEiFJ1mbFN/FXASOx0oImQGAoe8MlUExoeCTg58KTr+qApxZp/ocfsmGkTZV/gYFXnj2
         qilg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725364; x=1797330164;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RIT+p//B4H4ORq9HkUZF314TW4J/Z30DoTx0EaJyfX8=;
        b=OWJPMno0IrHDkjHz362G3cl/iPN7g/3T4rVFbqJXflm6+zdKgjjCfJbk/mGfE2bocD
         e+DmOGUWIF5zekn61Wy/pJPPYs/3WCBGEh7URT1905rg65RcBjNRuuO5SBVB1hAmfI+R
         s+9cRwhQ3LNz+IoQe5KAcFfD3RjHKu9vTmZG83ESUqKNVa1KOD38pT6h6oFWT6wral4B
         BYdWEQVg/vOSatecE2BTpwrnNImOPBc989quZd1OMI/etcKiJVNMJz15kSN9S/ESuATi
         eV8IawnIOXhgGBuHqvzC7ohe4alK0L6lGLKh7+ABSZLmX/d1YeQQPtSNHPakw951VRql
         cUxg==
X-Gm-Message-State: AB4q+uGH+VMR7Bn2HsZ9AeIlOr1rCiL4nXBLUopTAUz2qQ26/G5xQFCb
	V4fkr/3Bp+xozbwE6grW+vZuW1NMRCPzqIvs44GGyycHeTq4UsmaoB0WSAWEeJBr+iTZm+UEqAU
	Ai9cWjv616c5vSsNRBmqdjRRGdJNTyQA=
X-Gm-Gg: AZFdTZeajVg3j+F5x/ECFNuBITIPoIt/FwONshLmpZEmIkgMIQQBV6RtAo5ZKZwJzir
	dcR9f1kxZLS6ITTBJM/Kx6wt1DPBE9b90JXSNFSFVBw6N9GANlwlbVa/aZdjRJ6dL3YkBGkxzpW
	NJO8yCsAUGpYq7DeQOoQV3wDli49RTeP1EQptP74xGsG4FGTitKZKoY5LvE2sE9khwWOw1K6GrX
	mGBCiR9/O6+MfImifJ5RI+uI31LynCNt/pK97JjtTpHqbUZaiy2qWZblj6K7tefZRwMCcige4px
	xyD7Up76Pq9zwxbVAKcN2QBptvvcvEFYSA5QB0WL67x5nefs5cxQGOXePA3s7nRxdlI3brdYYBG
	ObwxhfvqzmFacHdDA48b0gRORQJdWAgCNWY974i13mzTojxY1nPaL
X-Received: by 2002:a05:6402:1f11:b0:6bc:9242:fa72 with SMTP id
 4fb4d7f45d1cf-6bcc13568d3mr7575410a12.27.1796725364197; Tue, 08 Dec 2026
 02:22:44 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261022171637.3298443-1-puranjay@kernel.org> <20261022171637.3298443-2-puranjay@kernel.org>
 <20261126111625.2523320-1-luolongjuna@gmail.com> <axCjaFZA-HVsX2jK@jpoimboe>
In-Reply-To: <axCjaFZA-HVsX2jK@jpoimboe>
From: Puranjay Mohan <puranjay12@gmail.com>
Date: Tue, 8 Dec 2026 10:22:32 +0000
X-Gm-Features: Aa3M54oSjFSXe9_9Np28Acc9ZsPnV_Vjp-oMrrxYBTAjnPTrRcvUHI6x7ptlNkI
Message-ID: <CANk7y0hrfeVTSa46JKGEuGV_fziE9GBgyLy7W=7bSiwLm3mbiA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] objtool/klp: Build test fixtures with ftrace
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Song Liu <song@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Longjun Luo <luolongjuna@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 11:02=E2=80=AFPM Josh Poimboeuf <jpoimboe@kernel.org=
> wrote:
>
> On Thu, Nov 26, 2026 at 07:16:10PM +0800, Longjun Luo wrote:
> > When I rebased my patches onto tip/objtool/core (b99a5337da3c), I ran
> > the test suite on x86-64 with Debian GCC 12.2.0.
> >
> > This GCC defaults to PIE. I got the same 35 failures with and without
> > my patches. For example, test-abs-and-addressable reported
> > "target: no ftrace call site, can't patch". With -fno-pie, 49 tests
> > passed and 4 were skipped.
>
> Purunjay, are you able to take a look?

Sorry for the delay, I was on PTO. Will look into this today.

Thanks,
Puranjay
