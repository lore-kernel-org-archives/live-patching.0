Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796280119;
	b=30eBXwySBc1SOh7zU5heUtHSYp+1KOx5ssNLYk9oTNWm8y99bzUg88yQ00U9ETQTWu0V
	 MGlezUWRJ0iGDWwNDnj0jQvl65/z9TDy7mIdDkLhcPl1R+ULAoSIaAr/sB4TUSIfQkhSW
	 5aDuCUVeGGBN2f/7MdbSU28HM0rMPIiQyVhvS5tJSd9MGUD6Tz8hszUBoL+2ta4yYOdjT
	 r9fWSs3x0yVxps6yeZ/Mmk5iqgowEzomrHorao5HaJMcEUio/KKC6iqelMziuI8n1xSPE
	 fCq9rtNCsKMLL6YvYAmhYNJguIOyUb7id6n2GIPTnMkzaamYKSAH1Qi/TltsJWCDhKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796280119;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	b=hyU9zmvYdZ48RuhSsENx0AdGtgqIayRlj56utsTreNjC78Ju8CYDaS2r0kPBPBCUv7sf
	 MPFxw3CkIu7nV9AyUHBIf32rNFgtLhKmEifYHVaWIpNqSAEs10Oc+d9Iu+UJTOw72s7zN
	 MOumZMoVqXHqH4PMKBaKM5peFPjZky7Zl4179G0HdNbL5uls0NiE8CB+8YB6WX2SLTVuU
	 1X2Fia4YoFazxOm/VdE0UpvtVBgPcu0lr2UuHY7hocZHP6jdL9UnN/V3HwPRQKNY3PR5y
	 AWAP9QaaBhUsi2D5gBpDYkra8QWMq6wkeIHFLohUkBRyZh/gktIJaqmQa4sk0MTn1WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D914E606A332
	for <live-patching@vger.kernel.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzGo0tey
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A09BE1F008A0
	for <live-patching@vger.kernel.org>; Thu,  3 Dec 2026 06:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796280119;
	bh=Gc9K21NLGpNHpQvg8ghxEr0IMIK29YcPJ2MyIRcSlj4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzGo0teykz4qz+AkljG7mg091pTO72xOwCqYZGW2cQohUkp5MU86DHr4jLLZnJm6f
	 tnSJsYp4s1pSQbFLysABHqqPq6wNXeT26L4uPTBoqB6ObaPyncRW1LwVf2S4NYXFYK
	 BSv/uOsF3nihZ8+j/WNpRhRiPgbXNnb7Q73zlB7jWPQ+3TPwVki8rTP79FtlLmhhUU
	 YXYJymVcT4wCHYmi2xuGyuGjIrSCT8sn7KZsZ7c2+alKkMoC34f3jujjU1wN3g9P/5
	 xw/9wt9DBVfk18c4t0BfueD13mj0CBETYvHRGNYTtsH1JSusaEWWsyBgfmJtiai1mt
	 nZI4iFkan0Bkw==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94965745d92so1363361185a.2
        for <live-patching@vger.kernel.org>; Wed, 02 Dec 2026 22:41:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFZ/hK7naPaGSdly3breT7QDNqIXOwNgD9Qq+bR9Jg29NhrRZ4/+0JEA0Dahbako5BJNTLixgHv+fjrmpEJ@vger.kernel.org
X-Gm-Message-State: APuU4Z+vX6T96zrNh9DRcK04m+ytFK8/LsGP7YUykPn3oGNjmMTcgzEE
	GQ0aheLpC/9MWHtQiUVZum8wm5Ev8aqYJtopH58FvHcwuhJ/zkiUx1BYbRrbnsR0UrwJUhUV1am
	a5DMrb5kdlin9W8ok+nSup1NBt2OIldE=
X-Received: by 2002:a05:620a:72c6:20b0:949:bbc8:4965 with SMTP id
 af79cd13be357-949bbc851b7mr5448041485a.60.1796280118513; Wed, 02 Dec 2026
 22:41:58 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <undine-1796219381766788557-2cd50063816d16a4@undined.local>
 <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com> <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <20261202225643.0004cfb1@pumpkin>
From: Song Liu <song@kernel.org>
Date: Wed, 2 Dec 2026 22:41:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
X-Gm-Features: Aa3M54qw8-Bp7v8ylApu1SOGFbXPrqcjRkX3pylXqS_2-pWG_dmnqxr70LRv-Jo
Message-ID: <CAPhsuW4xRuQBwV6vJB3NJ9j16nkzzAQUhCc_YPVWF9GGgmD=VQ@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: David Laight <david.laight.linux@gmail.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, rostedt@goodmis.org, mark.rutland@arm.com, 
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org, 
	paulmck@kernel.org, catalin.marinas@arm.com, will@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, 
	chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, 
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, 
	ojeda@kernel.org, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi David,

On Wed, Dec 2, 2026 at 3:56=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 11:12:09 -0800
> Song Liu <song@kernel.org> wrote:
[...]
> > To clarify, the motivation is not to trace functions marked with
> > "inline". We observed the issue when we want to livepatch a
> > function marked with "inline". If the function is actually inlined
> > by the compiler, we will livepatch the callers of it, which works
> > as-is. However, if the compiler decides not to inline this function,
> > we need extra work for the livepatch (basically apply a bunch of
> > s/inline/__always_inline/). This is not too difficult or too much
> > work. However, I still don't think "inline" means "if not inlined,
> > still not traceable/livepatchable".
>
> Well, the compiler can inline some (but not all) calls to a static
> function and also inline calls to a non-static function.
> So unless you force everything either noinline or always_inline
> you'll always get multiple copies.
> Not to mention the 'constprop' alternatives it can generate when one
> argument is constant.

Yes, it is possible that a function can be inlined at some call sites,
but not at other callsites. This is very confusing for tracing. But
this is not an issue for livepatch at all. The binary diff algorithm,
used by kpatch-build and klp-build, can easily figure out which
functions need patching. For example, we have func_a called by
func_b and func_c, and it is inlined in func_b, but not in func_c.
When we livepatch func_a, the algorithm knows we need to
patch both func_a and func_b.

With current code, if func_a is NOT marked as "inline", this
livepatch works fine.  However, if func_a is marked as "inline",
the not inlined version func_a is not ftraceable, and thus not
livepatch-able. This is the issue we want to address in this set.

IOW, with current code, the following livepatch works:

static int func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

But the following livepatch does NOT work:

static int inline func_a() { ... } /* we livepatch func_a */
int func_b() { func_a(); } /* inlined by compiler */
int func_c() { func_a(); } /* NOT inlined by compiler */

The compiler makes the same inlining decisions for both
cases, but the "inline" annotation makes out of line func_a
not livepatch-able, because "inline" includes "notrace" at
the moment.

Does this make sense?

Thanks,
Song
