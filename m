Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669250;
	b=mbiN8HQnli+S9s7vWiIg8/Lm6leFuPY65bxWe2UEexl6qmj1bdtDpMpQoJm5tbgONqSp
	 Rx8I4ugReHbUXZ0iXn6UalbG00Z7EC1sCbB+QwevmNoFv3EWHoehCy8Ef+ZhRAnn2dl2R
	 ADBWYcW6q6xTlgrnXhf3g4Q9RqhAoua/cx7XDCZky8m9Po7bPpK1O/6/e1K2U/4iEr8xi
	 Ted0y8bOmYVE92vn0hBuh9avUcmogV7p4iGSreRrswvNfYGDwUEsKqhSXI472X0uPtP1C
	 tVJkYcTZqqd1VrtXHoE5rv/xqBfWdW+F+/8FXcYtQk683gxfQQCMxW1u7N2ZQ8fh54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669250;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	b=uKZWJIDhETjJieIbdjt9/RZRfjru8MsVskK7v4RtwYwO25tLmZ0b0eGRKtFbdigwjcKF
	 +/4IlJvzgzhxjj/QaRVsTq4zPKDmBfBHhDZTd7zCcX5orVOAh98hzrV78na0T79dhLf+K
	 EezNjEM4YW3EeyFOVUfsjUlNxMGhFj1n2kWEI060HK3pYKMNIm5wHncaZFmtcXjcHyJTJ
	 CwnJak4P3D8MtpYv5goM9cNugLT71pKduJz/KbMpWti7Hp072oeXn2SROXQqtb9bq1YK/
	 IFS5JaH0SiFstiGKPTC1ih8lWypt7b2nZklcV182DOxUBFMFD6NVVtmgWnI9Wyz+j0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A885606A334
	for <live-patching@vger.kernel.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g09wD2dr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25E21F00A1D
	for <live-patching@vger.kernel.org>; Mon,  7 Dec 2026 18:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669249;
	bh=cFyZ7tahYf9EiwJb8eKt4atd7ZyZbruIbTnuk9Z2ONA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g09wD2drTYhTqcFGvBzUuBEw91dUt2VjyKHWLY6qBJNPo7JMWa3tBntFQLrhDUKml
	 OK9PZWNkMro4JGD6JB40PW0c9gZznXUGSWafiQVIJXaTjkQIRkEkHJc9RmmeHJ/2lt
	 2wFyOKDqM9LOtV3e0a8CpqzonkY8nvWBbldXH+zM2MmOwOmFYLoJNIGth6oL1egu+6
	 rCMLHVMng+JYRVDNWzSlaEf8lq6L89oI53iO71gfqjYHgJ1A7IXXX2Oe9xgP+Sgdin
	 ibVeoK5Xj5e5+0u+mqNjQCZhYOOV1AMg5v9tBhV5Ik4MR9VYItOmnG/qPTVDNN6oTe
	 oFLrkIGFIJ8Zg==
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-91c847584b8so1756466d6.0
        for <live-patching@vger.kernel.org>; Mon, 07 Dec 2026 10:47:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHn4gph3Hn4WuUFA1u5NvMrXq1E4mRi6Gj/BsNSqBKFxSXILmgP5la7iiZ5YOfBP0HNXm+XXNWzkjrqNu6R@vger.kernel.org
X-Gm-Message-State: AB4q+uHt782tXB22Cs0z4NT3ILMPIMReA3vP2wjVDFEiejS4pY3f1WxI
	XDyl7psBsiIhCIeOlc60lJs33qLh1yBlV3UYe9jxnSZC9sES9V+TVosmOWWs/D26CQXM5zWK+O9
	PPWS+P4h4Cm9a0KfdYbImDeu8Y7E1kgc=
X-Received: by 2002:a05:6214:21a4:b0:921:7c22:8187 with SMTP id
 6a1803df08f44-923b47b1b40mr6443296d6.2.1796669248978; Mon, 07 Dec 2026
 10:47:28 -0800 (PST)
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
 <20261202121150.15e37fc8@gandalf.local.home> <undine-1796261589185057774-8ff3144da289638c@undined.local>
 <CAPhsuW44j91FSAmn99PD947Fh4EtpG3x0bH65jtxpd4aETMc8A@mail.gmail.com>
 <undine-1796351292985256604-4bff1b4983af2813@undined.local>
 <CAPhsuW5koAvvdkf7PYhos1FD3skOXUX0UMM4yeMBqwy+myWsKw@mail.gmail.com> <undine-1796398914565982910-3410a3bada702b0f@undined.local>
In-Reply-To: <undine-1796398914565982910-3410a3bada702b0f@undined.local>
From: Song Liu <song@kernel.org>
Date: Mon, 7 Dec 2026 10:47:16 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
X-Gm-Features: Aa3M54oezBwpJIIr_hWUgj-vKbff3FolV4PwI8-1ds9UTOFT_h4tW64dyEBCyHU
Message-ID: <CAPhsuW6HLXijy2kkfmVeQwzfJ8KLc9h+VJ=TnqgEndMHiUmEQg@mail.gmail.com>
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>, linux-kernel@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org, 
	bpf@vger.kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 7:42=E2=80=AFAM Masami Hiramatsu (Google)
<mhiramat@kernel.org> wrote:
>
> On Thu, 3 Dec 2026 20:44:17 -0800, Song Liu <song@kernel.org> wrote:
> > Hi Masami,
> >
> > On Thu, Dec 3, 2026 at 6:28=E2=80=AFPM Masami Hiramatsu (Google)
> > <mhiramat@kernel.org> wrote:
> [...]
> > > On the other hand, if notrace is removed from inline macro without st=
atic
> > > verification, an un-inlined "inline" helper called from notrace or
> > > ftrace pre-recursion paths has no such safeguard. That is why I belie=
ve
> > > we need compile-time validation (similar to noinstr checks) before
> > > changing inline globally.
> >
> > However, it appears that we are using "inline" as "notrace", which
> > seems wrong. IIUC, recursion avoidance is the requirement for the
> > tracing subsystem, but "inline means notrace" applies to the whole
> > kernel.
> >
> > Shall we review all the "inline" uses in the tracing subsystem, and
> > add "notrace" to functions that cannot be traced. Then, we can
> > remove notrace from "inline". Would this work? AFAICT, we may
> > or may not need a static analysis tool for this.
>
> Yes, I think that approach should work. In any case, I believe it would
> be better to introduce a post-build tool that performs static analysis.
> Steve, what do you think?

Thanks Masami!

To ensure we are on the same page, the next step would be:

1. Thoroughly review all instances of "inline" in the tracing subsystem.
   Add necessary "notrace" to functions that should not be traced.
2. Move notrace from "inline" to "__always_inline". This is just like the
   set does now.

Did I missing anything?

Steven,

Does this plan look good to you?

Thanks,
Song
