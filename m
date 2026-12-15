Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345736;
	b=FRP+yiytkYTTHp/mroQBMSkdmBKdlqqPzLGXMrEu2otEwenI8FJGDrkNJt9I5Gxt6Stv
	 cOqdiShT8X7jPieZMiKZvvEalU7+eZ5u1o0gxDOAXK5vUU3JUT0GZ13IyL+7qKtBHjiFp
	 0Dd+xTXzLt83XPn0nWf/VRt0pgg6/XE2V4FV3Jbf159kSs5xfcesQdwVGk5sqyBNz21pK
	 C4ve1FGMdzHh8wi74z59nYQ+HVaYiF6ADhubiDfhip9Du3wgQcDVpjujOpVcLeymBTYcI
	 fsXcEaDgj8jZeAcMHlnCZbQFtHXJdqk+l8TYGrWwrSF4KJuMWWHw6hAR8pAdoeMMWjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345736;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=InCYqZGjFOnNOFPP2kHecepG778M16XovFj+z6eVkrU=;
	b=AMs/4e/AcsmqsEOfQ2BgqoyPBYTrAHXNRL6OT8rCvQrJhUMHo44kOdFEepIKrlNoVHU9
	 IJCleKjtlb7bS0oAw4ASIY6YkRJrn9M6TSR6/7l8vR3FA3I+le1e7aGu2bx1pwiIMCeF+
	 cZRQEFClbZTeNNtIk8FQY03ETnVkjJYHwtUHBstEgB6Wu69O837wbUM1hjJXMEqloCVQM
	 75SEh8m6lnwKugWje2IU4h7NwY7sTY6xu18JKFeSGGrot2WELK0qO824rAfmDpCc3+L84
	 SY9N0mcViDXDYM/goe4gAiRpHcedXuORDFlOP7msC9SQZIPgpR1K7G6UFyWLQi9SP8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ce5TfDeP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340CC606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ce5TfDeP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16C821F01565;
	Tue, 15 Dec 2026 14:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345736;
	bh=InCYqZGjFOnNOFPP2kHecepG778M16XovFj+z6eVkrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ce5TfDePjoSRcm/VhBcNz031EAGZKNZMNtAeAqwlV+GSLSnHPFHULXfXbq5AiVXO4
	 K/CYzV4PHOGZKAZ2tWKK4qqNzSo5keHBxjCM/sytME46UTFp7D/XPWojT0vXudR3hh
	 Q3GFh/Ue60R9h9k5pNtSB2kZq/2a2Lq7vPLCiWMMH3c9Wk5XnDNxp/nGL0pJLAEsFY
	 qoCAXNMOj2rVBqJWDX0XkEtF8FvVQSphD0aDCUooOwtGzI16mukTlFgI7smpKgeFqt
	 EerbUZlFHAII0klBTVyogW+aB1HzI5cbEuGo5WP7Vjjknk6ZLYg/+7qXGFl7hiWAXO
	 u0/aGlS6ZHpGQ==
Message-ID: <sashiko-outbox-270851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 17/19] LoongArch: Select
 FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-18-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-18-dongtai.guo@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 14:42:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] LoongArch: missing Fixes trailer for commit 4733f09d8807
--

commit d28f9cf1d6c965a56e568e7896165a8fdf6bc8bf
Author: George Guo <guodongtai@kylinos.cn>

> LoongArch: Select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY
>
> arch/loongarch/Makefile uses -fpatchable-function-entry=3D2 when
> CONFIG_DYNAMIC_FTRACE is set, but nothing selects
> FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY, so kbuild falls back to
> FTRACE_MCOUNT_USE_RECORDMCOUNT and runs recordmcount on every object.
> The pass is useless here: there are no _mcount calls to find, and the
> real ftrace sites come from the __patchable_function_entries section
> anyway.
>
> It is not just wasted time.  recordmcount needs a non-weak symbol in
> each text section, to use as the base of the __mcount_loc relocations
> it writes (see find_secsym_ndx()).  GAS emits a section symbol for
> every section, so GCC objects always have one.  Clang's integrated
> assembler drops unreferenced section symbols, so a clang object must
> use the function's own symbol -- but find_secsym_ndx() skips weak
> symbols.  So with -ffunction-sections (which klp-build uses), a __weak
> function like sched_clock is alone in its section with no usable
> symbol, and recordmcount fails:
>
>   Cannot find symbol for section 5: .text.sched_clock.
>   kernel/sched/build_utility.o: failed
>
> Select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY like arm64 and riscv
> do, which disables the recordmcount pass altogether.
>
> Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
> Suggested-by: Joe Lawrence <joe.lawrence@redhat.com>
> Signed-off-by: George Guo <guodongtai@kylinos.cn>

[Severity: Low]
This looks like a bug fix for LoongArch dynamic ftrace support, which
enabled -fpatchable-function-entry=3D2 without selecting
FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY.  Should this include:

Fixes: 4733f09d8807 ("LoongArch/ftrace: Add dynamic function tracer support=
")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D17
