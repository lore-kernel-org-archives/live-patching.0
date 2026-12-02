Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252207;
	b=S7EKh29vTufqNejlpXciKobS0psFbrZpiTXtx8ekMs4CxxuyOOHvJtVWdvK5aXmdPlst
	 T1KJJc0DM58/2LV5gsziU05mYP7VXeEjgh5JaJK8f3U3WmQxYod5MjS1wwszDJNL1cvaW
	 evwUEN92dO9SobaUfzoYRAZuMF1D6OOq5vtR7VJSjdQkpryLePOT/B/y8ur0BLKyz/ptb
	 I8we8hmwPgcuw4PRH3BSMNNOeZsDmKz2VvAnsJWs/vCQ11JH02sYroEjGxQgxc0ZBDtG6
	 gz2dTMrd2uGWxez7OotuXcOjR+ecW/uf/CT5+zv82LWJ6tVVOBJq4Glfl2BgcJs39RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
	b=2e7u868w3HYjDw3IwP/a+GdR8ymHD+zrPTBdcihmBQWtlj4jIeacZPYLBipG8y3nBrvC
	 8ykMbWPbNdXYfXcJLEI0bqMGM4hyoaDt8iw2A7bgw/igJ7IW/+BMhzGKFwV5xOZsKoYJr
	 BsvO+1tIAVHkxRLMc7wpqVNQjbOLl/5wHtuzX3AtB1xwAPfCxeEjSfLJRFXYGvemI6S0p
	 3Ndimd1cdHn6v7b9xE9fXMPV1aoVjLaCjGye2q+1fcbVHxoqmwi8Feb6e9AdgIh6TqO+a
	 qSEdd2e9zA8vHwmZo//lapcPrbq8bghaTFKoqyrheGQSNsKgqNJzDL9mRSJ53xAbEjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0ww57Nc;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1559606A322
	for <live-patching@vger.kernel.org>; Wed,  2 Dec 2026 22:56:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1559606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0ww57Nc
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso12197686f8f.2
        for <live-patching@vger.kernel.org>; Wed, 02 Dec 2026 14:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796252205; x=1796857005; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=G0ww57NcRPCRWn44jsI5UmoP8pc37ahqKF//0plP3VV0e2pXCZs0l2WVN5fCEnuLPa
         B9Ql8W1FiVmDOzKzRoBHe0k1lny0ywVuTLXxviFIQwOAXyCIs96r/xPOQzIZRluvsVQS
         HsLYjvekCLxcgZ3i+uXaE/3xd9d6vLiKBCOswj9Vo5qI8wxCIjNfgWghkHSDYdgBdG+f
         BOe3Do7SiJQzvFBHBAe2gKNl1t7CXe2LO6mVL0m9FS5DR2Rvw2ZzNxeAqu164zzKj5ck
         4gUQtGeknON/5Pzh1+5MWzai9niwpd0LLGWBEFThQVPsEgRJCTh0emSoZTmJHLN1wOEj
         RXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796252205; x=1796857005;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqFw/jpaAGCbrUlW4e7a02H7PDS1BunsFWOVhQmEhes=;
        b=r152Zh5Ol2+lIxOm2CIBTfn9JOi3yY+A1pMUXRRH5ZOotP8y85RnO7nbCu++QdWZHg
         ia/k7LOoUdLyaC7CpoahRFfWw0bMI5eimT1uf5gEFszPD3UD2rVap1YzbLTe3VLygomA
         OTaohfGDWM3KoAA8p5LX/cN5nAlgIk7mK2qNW8Al7VoZqsIQrEXuH9EQ6Y8Kc/PWCbP+
         G+flQ0trelHxEkry6/V6Hg+pXh4RPodYmT81dr6gGVZifdAyCoAOOjKdTKKk6sZD3+kU
         5O9uHMQj5FhRuIojMtWq4sjP+Js3T+KTjlZDhH1u/IC2YZJNv1ppBTfjpckuFe7twREN
         P7Kg==
X-Forwarded-Encrypted: i=1; AL+hErHrAIH7F8ZyB6xEYPfsvJFYVmcnlaWoX70M1wb6ZbVp46son8YthIq2raGep5z/+KWaDWeDVwZNh9mH4PSM@vger.kernel.org
X-Gm-Message-State: APuU4Z9Vu9cGIhsfehGmZnMmZO39ZZP1cMJhjraC6YZ5Dv0b1ubf7khT
	Y7CSrt+N/xTBzFcx3YSBAJctmOdsKQjRac+WxSJ5T4UsHmNK3l5Fwoeo
X-Gm-Gg: AZFdTZfbCLzj++Wm5ZrkH1vjhXWdK5EjTTcs/Dl2uR1z2NuTBPyIhZCRGu3LM4Xtagj
	PUGywxJchOmRqCL1O4XCjgoX4gQe1PYLtUIXlOBuE8yFnYOnsO30frQDesRWpnjBMMvF340ak24
	6Kk92Fe5XiKIBLO+D/KBelkS6pg0RK3QDXatk8hrREK500bkMO8oiZcyfk0XkdoED4zNW58x2HY
	Yg17jeDTGUYRT1JccBeYg36V3odf9gzjJU0hziMgG/O9vNPlk6+o155Qwl/IKuNuPmfnNQTOtwY
	u7NAEvInitcvp2rkIy8wMlt0Jvf7MHHil1ctibNYEjVR2/VXGbIgdW6ip9c7iyYXBJ4iku/6c69
	vNBFADW1HBowqyKvbP0VzoZP6jxHldOx6MjSj32Cf0dYHprucBo+jn4zNVngr+cWrFJC5CcprlG
	fcG4ja3TjW2yRA+RmaaCpRGcl4wb2WBAuLTYJBsgTpzjAC4RnFTw+nMZjnWQJNOdv9kgPlGn193
	M+vzLccvyyL+qkwiJUNfglW0iNALXBv8xdKYRpMH/Zh9iaohHmXp8lRt9UH3OtYJEH0JVXZpg8D
	LL34VHwkd6oD5Uon7jshdte9LMPh7yrNkLRK9pkPG5HtUkFDNmtH3uaoV/lovQGxOKMYz+3cz34
	Wh1/rK55E1g==
X-Received: by 2002:a05:6000:428a:b0:4a9:dcdb:2e11 with SMTP id ffacd0b85a97d-4abb8406ea4mr84829745f8f.41.1796252205424;
        Wed, 02 Dec 2026 14:56:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf6804sm79902710f8f.10.2026.12.02.14.56.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:56:44 -0800 (PST)
Date: Wed, 2 Dec 2026 22:56:43 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261202225643.0004cfb1@pumpkin>
In-Reply-To: <CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
References: <20261201042201.3199928-1-song@kernel.org>
	<undine-1796219381766788557-2cd50063816d16a4@undined.local>
	<CAPhsuW6t--5o3e46-Jmmmhzo_nWQZBozXmiLjQOmvmO8ZYWFQQ@mail.gmail.com>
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

On Wed, 2 Dec 2026 11:12:09 -0800
Song Liu <song@kernel.org> wrote:

> Hi Masami,
>=20
> Thanks for your review!
>=20
> On Wed, Dec 2, 2026 at 6:49=E2=80=AFAM Masami Hiramatsu (Google)
> <mhiramat@kernel.org> wrote:
> [...]
> >
> > In my view, ftrace operates on the following assumption: it is always
> > safe to call a standard `static inline` helper function from within a
> > function marked `notrace` (or from within the ftrace recursion-
> > protection path in code compiled for instrumentation). =20
>=20
> Hmm.. Do we really have the protection today? For example, on x86,
> __switch_to is marked with __notrace_funcgraph. But __switch_to
> calls switch_to_extra, which calls __switch_to_xtra, and __switch_to_xtra
> is actually traceable.  Is this a problem?
>=20
> > If the `notrace` designation were removed from an inline function, that
> > function - should it be generated as standalone code rather than being
> > inlined - would become subject to tracing. This could trigger recursion
> > within ftrace or fgraph. If this occurs before the recursion-protection
> > flag is set, it could even lead to infinite recursion.
> >
> > In v3, there are still some problems here:
> >
> > - Patch 12 marks tracing_gen_ctx() and tracing_gen_ctx_flags() notrace,
> >   but arch_local_save_flags() and arch_irqs_disabled_flags() that they
> >   call remain plain static inline on arm, csky, loongarch, mips, and
> >   parisc.
> > - trace_test_and_set_recursion() reads current_thread_info() before
> >   setting current->trace_recursion, yet current_thread_info() in
> >   arch/microblaze/include/asm/thread_info.h is still plain static inlin=
e.
> > - Patch 14 marks is_kernel_text() notrace for core_kernel_text() (called
> >   by the MIPS function graph tracer), but in_gate_area_no_mm() that it
> >   calls remains plain static inline.
> >
> > More importantly, there is a structural maintainability problem.
> > It is impossible to know in advance whether a `static inline` helper
> > function will actually be inlined or generated as standalone code.
> > Unlike `noinstr` on x86, there is no compile-time check tool
> > (such as objtool) detecting - across different architectures -
> > calls from a function marked `notrace` to a function that is
> > traceable. =20
>=20
> To clarify, the motivation is not to trace functions marked with
> "inline". We observed the issue when we want to livepatch a
> function marked with "inline". If the function is actually inlined
> by the compiler, we will livepatch the callers of it, which works
> as-is. However, if the compiler decides not to inline this function,
> we need extra work for the livepatch (basically apply a bunch of
> s/inline/__always_inline/). This is not too difficult or too much
> work. However, I still don't think "inline" means "if not inlined,
> still not traceable/livepatchable".

Well, the compiler can inline some (but not all) calls to a static
function and also inline calls to a non-static function.
So unless you force everything either noinline or always_inline
you'll always get multiple copies.
Not to mention the 'constprop' alternatives it can generate when one
argument is constant.

David

>=20
> Thanks,
> Song
>=20

