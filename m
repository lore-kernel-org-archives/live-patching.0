Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164074;
	b=Wz7XM8xAhyOG3YZJbDesAglkQ8zYhkG/i6WGaoNos+ZTmpB1NMfAO/daTgsGWh2QDrEB
	 Jvu2ngDrY9O+bOBvaH1rReAMCOZfp5AcNLnkdcHvjc9lYXcNxN97+9qV+X5tfiY2WliTY
	 KLZpNUNtXDomOnJQYC/aWkhybVAc3hLz5WD74nB2Mulo9Dx5te/04LdsyLuv9STxyQnzw
	 ETbusKFVH09obkdvDJh2pVG3nnOTpB7ZUz8BvnThhBAPu0qsWqRFr3OJ3XM00vm9y9Wq8
	 NewzW8U4oW7ApjCbWaLjNfGYDqCn8LWe3cp1raHC8u124l3qBJBi1602ANzREiTFj2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	b=ipMeN89cJME7SUCLKlaIc9Mms71Im/fmbYw7WICiLGwRhJs+c3xBDazZUkyS5C+LI1Ud
	 5zm6zEijk8S9IVpEK+nepolYXGvOzj6rpbheF+IgmgBaj+eVTpAJl9EoiRHmBw6i/fhSG
	 6CJuob7Jlr2VjpBTSgihql8APdBta1v0ldORjX/JCQTKvvZWwqBndlS53P++3Dbw95KpB
	 pgdrrOtZOz3vBdsOjdMMcDvFBdI1eiF+XIUQYxY0vMJWj3qPvj9icQf1QCTYplQlOGPj4
	 Qv2BbMAXMDP3o3dl1XLJZ5cVP+FQnKpyg9Gzy2V0GDza/ocCbFIz7twxdndpS2Q9KYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7DF3606A32C
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7DF3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10441221f8f.0
        for <live-patching@vger.kernel.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=W7ateiUw/FUsAdT4l8ZZDCo6yXOsUnbWw9sScsflcQXdy1sXI0letnYUT7YeUybec1
         Qis0kb6FLlE/+GAWEycv0ioDDrXdFY0UpG3LElk6bwC7910ksLvreHaubkJ/4WGte4Td
         Odj197C/Hpt3p0bbl1hkHwmizw53c9YAhaWlBfexxrbc+mCN0TimiVQC6XYxNW6c3T3m
         KFpRUSOmZPrGnMDl2hieKFxPRMsYIoDxSB3xRqAF+afmdAoyDx6aw1XYCWsra//o+154
         Oy0x559mw4xf/2Ywll3B6MnRmdW274rFzZN4jTfEZOiQyQngkcRbTRB3yD7NGRgjcaUq
         8Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=AQhgE5NUjKkMb0GDV+UpWtZTK+U9Oyywdz+OaklHkuIlfX7BLVZGjN4M03D3HHQPAv
         nuqxKf2NAtEf6HBi86xTjhA0tSyujNY1WDlRaIHkxLlVdIsCxk12YcwYcskkJD6xYAvh
         gdD3qGr9OrZVOlMjMXKWHyBZe2kDWx0Sezg5IiNyiga38PwhhDdcPnCOPkdT0P2k+XSH
         TyiUjaPGpsPNlaSr9h7gRwgLwYdnVXarV9J8CVQf8k5E+dle4/iXbSAX4KPy8lbYe3JN
         OfvWW4Oq90+0DRR3HXsKsEe6iGEf1GJYCoLVkpMBGex/bMv7GK3myo0iSdouJF6wtQ7f
         Vbcw==
X-Forwarded-Encrypted: i=1; AL+hErGiCEqHWEKvKi1XUyxuwR3tUGQHWDGNXPLlzJcD24DEIOEh/M/uzqkim4sMjuqpEWgEcRzjZuCX7Ie6PY6z@vger.kernel.org
X-Gm-Message-State: APuU4Z9GmOGMIG5uQNTKo5K9ql901KNg2iwG4QLZiyWHPJN6TS1wjwRh
	a2q3AjxgcJfwB4DI0WT3MrhGIhXpP7eI+6OjbHaVckSMirjzdCslRgCQ
X-Gm-Gg: AZFdTZcRRAHUzK9jaIuzMwnPoh8o6YlxiGoqC/tyP6oJpKyq9qFlvnTVhTilOzSgHe/
	+g8LXRi8iirsPWUT/ziHlRB62f+xo63SVQKrU2b6txOSMOfAsZjr0R0vlQHpc5xEZYOksx4yT5K
	beTSJDjdgoBJIkc9PycE14hF2jLznaFaMCSKllI0CRcYkyruOHdoY+l2gTZoaa5Ip4jopi767Db
	rQBH4+vmgiSrteh3HgAnHLYJOfUbFg+RovKZOJf9+31hSKdUxhyy4V3ao1covaGscS/kMdACW+M
	8gUfjTbQqEdn6WN2Z25VwVM/0f386MGh+9JVSUwv7wRhQ2fMAKfevYltAO8S3WuGN63837i+uAZ
	qZBaBX27llXnBvuSP06hxN7vjgzv+uVg+1cST9HLQN3q1u9coOFEucoxG5DlFQZlSaHedKbjlky
	M657DwXKd+ui3pE27LJiJDdF/Km/uEH0h6hOWaMdpRyIaiKErW7Brqeq2g3BUBBrziTcFaoQnu/
	X9RVxZXQ0zLI87sP0UfpMXxs9ZAMUF07uKy37ByBvYUeWD3KvDOleacp4OQhTX4s6A4AFyYVYhO
	cS7SfB28zYLXYs+qFOs1/hmIv3A8g8Q7+szKNJ/yGkHNGJOzeqg/CU/9+kgMPGNF
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe

