Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796836015;
	b=nap6YJ/7gOLZgGfRjQKoRtxCMOl+dowzZ0mEB0ge0EjC8G9kT/54ervz2GFP8ccZj89J
	 fPJEugSZbwLLApUjSYj8Sk7bRfJ2zjI0M4mXWHXfRtQVlbRAXopSb7rBB/eb4iVux8/lf
	 8bHqMv5EhTWJ35pYt5QjTU05ICDU9WGUEAGgxSEVSztVBU5/zS5pHyvbIpNQzd07449mD
	 TrNz/zcgVqS6nnIEMZ3+k1MLDsmuf/E9KUxDPRtOEHcsMA/4bC36ZXO094RtTGK6jRM79
	 ebyW2QzaU0AIyU59INzygVxrImL9XjAWhPDg0Ms+oDYMh+gqMIUY/BoMJppj97cs77A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836015;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	b=dKz7nq7Bo1RZsPnkzjhQOdGJVgz0ZYNcK9vtlU5VNYr37Awdg4ZwPaI7R/ixUzg1dNtT
	 tspSpsg2k7ZSYNN++BtkoAscRLCzwFW1P7jk8rF4QvmQiqo+bg/SJD9Bh85nDSqHnbHgz
	 3nHhldlBU5Fwur8miZbQGVJXbJPstAcp1jd2eVB5mw5v0LKI/lu6MeLcijq7yp4B5Tscm
	 mSP2Jyi30UHTG0TfvFZbMgD/3iAHYSwJ3smzkS4kniIfqkGeQNMZRGmLrSq5LJ/XM9GbP
	 H7dTUYxaU7g+3qqr4H6hQwH04jiKc4fqVKX6xGGiBkjxRIuIvw/2e7/bJ/ci7gv1jiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002CB606A336
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=etqh72dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A62B41F00A10
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 17:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796836014;
	bh=shxCa2CPNR//3z/GL2J8nngIyZmYuJPzojOLDBkDnxI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=etqh72drTLBfEx9LEzXfnJZnjdIUpOhBWydrpj+ck9Gi4hAR6ojO1kNIwoXdBtNxn
	 axzVrN3Pe888LN55TmuShZD2gX5jUL0fT9Db9LkUhLHnIEgtaVVROoBGQuvQhY2bgb
	 v/6yNmkJKIKqNe1OUPw/IhLDJdSmfGEtq/5NsG9f5zDFjL485Y9RL0uKi3S8QIj8ep
	 0Rd8PIYkMyZNAIoGkwXm0kHXxTRuyeNEyViRa3LNG+zuiLOR1E+FDt0tN9Zt7L24dW
	 gyChAjovOIsmqAC8yD9Gui47QvUFmn2IInez/CVsxkRP5cpVHE1l7u3fpkTH00nmkj
	 ObpNl1RVhuGlQ==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-945e6d9ceeaso121022085a.0
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 09:06:54 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEdFj81Ks86GUt3agMQH7nT7KbBR5bhUU9gbfx49zxfhL24a1xMBw6Iaidb44D5pyDd/xgM2kX7F5w8VhL0@vger.kernel.org
X-Gm-Message-State: APuU4Z+zfRe0j6EIt5cIU3y+lPKmwiqPhjxWncywDFjmuIWkzKbDr+vm
	qt2xMzZ5nbBQc5g0Mf+7OMTMstWGMNRATNSpt8kQ1alBx97h9mtYzzMkvZpwJJXrdGXVsjZbcm6
	Rs2rfmQy7Wbjqi9KLBqwmYdrAc6EVH0E=
X-Received: by 2002:a05:620a:284b:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94ac2f9586amr605144385a.70.1796836013929; Wed, 09 Dec 2026
 09:06:53 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-12-song@kernel.org>
 <20261209112810.023c2c0c@gandalf.local.home>
In-Reply-To: <20261209112810.023c2c0c@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Wed, 9 Dec 2026 09:06:42 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
X-Gm-Features: Aa3M54q4OFxjuNsQ_W1fANhtDq7hLp7xsd2kErPIO4MoGYuoeUNAQRHo_YEXuaU
Message-ID: <CAPhsuW6mEv7G6Hwb8iPHT3to9hVmAqgFp_RoGsGDOqk15c4F2Q@mail.gmail.com>
Subject: Re: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:28=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
[...]
> >
> >  #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)        =
       \
> >       __DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(=
data_proto)) \
> > -     static inline void __do_trace_##name(proto)                     \
> > +     static inline void notrace __do_trace_##name(proto)             \
>
> I actually do not think this is needed.
>
> There's really nothing wrong if this gets function traced. If the user
> doesn't want it, they can simply add it to the set_ftrace_notrace filter.

We can drop this patch in the next revision, or when we apply this version.

Thanks,
Song
