Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233931;
	b=LPWiufmGNONb4STMs2Ops1nzeYhn0i+dCzEF9+2S32FKkgT0jTo5erlN+wCzwzK0yjOi
	 2mxjvx3bekhR+XKbtcV8W1ISX1ucdiOzk8AJZlMbROr4Z5m+qNwIxWrW0/K8s9v5gt4Jt
	 kOgfZDonbNChDW98ATgdU2zdWDk6zXOtPu4rQw68KDC1t5XhMlnbCESzB/CAByyiCYaN7
	 NMfu5UyaEfzQydvHV+47THuY0MAxcuvQsBvouAoI+WI0PmQbsw7SiGikaX/9CrcUCZKov
	 bOFTXNxeMYtLplDcVQJStWKgmrf57VwSJC+dgl23C6/eZqqDr0vt4WWxfd+RYTCwVYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233931;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QEmaedLPrFjaNJmr0XxUU4HV+3xfKINHHan2ORk/jqs=;
	b=h8p8GexBEkeYex7wxIcsGgbDKrGdccmMLs0pgX+FF72hWFH3IRi38mY3tQxzD/d7/nkG
	 gSMCJK0+pY+xTl/jRQPDkCym9KT6lDouh/IoM+m4C/BKI85+F2s9i6aqwA+M8iuSfoSou
	 z4pBA267SHcxh5V9qG0DQOiyrTxgHvRTWBDM+B+v1wTGOfdbm4Q3P9rIIYm2xvekpchVd
	 D9WEYHdHzYh1hpgg6PdmdEQHg56ETAAfZ2zayt6vbxPxjhwVE2MZHd8dEUIn7L5FAkdTQ
	 85nqTIbm6WkvEzfvkK+8KvsZ1uxttkGiNZOP9N5WQbWffDPxL7LKi27y6Qwf85/2cEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm43gYZZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11478606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:38:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vm43gYZZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 526AC1F01563;
	Mon, 14 Dec 2026 07:38:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233930;
	bh=QEmaedLPrFjaNJmr0XxUU4HV+3xfKINHHan2ORk/jqs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vm43gYZZH0UVap0N6bNuIvshSk7taZ4qZyxqjfHjNCrBz9QGo1yN9WxHU8X1Olgbs
	 MonfphIw1Hk2PCV94t0JYwgjSnxzgsWhYAasjtmAiUgI3kOaVlam+X8QWkayyLRuxg
	 v+cczjaycT6GOX7nu20hCsVE9OmUyVawVfE0ToiitfXYakbL4HP+B5t5qZByaxdgZg
	 E0kE3nTXTqkWnLbWQ9wmyq9S0qYUrvJZ5Bh/GIuolvg5M+0MgJmQ4ZLbPaqeugHVwE
	 dj0kTQxvmK5lyaVpXkaSvQL69uKn3p+Y05gVGriTIENXYAhGIyJNl9Oxc6c0VyUvT3
	 VomuzmktZ2DHg==
Message-ID: <sashiko-outbox-268002@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 12/22] objtool: Ignore jumps to the end of the
 function for checksum runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <13c1a2d39f18c4b6a6e8d57f0487ba282a61eccf.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <13c1a2d39f18c4b6a6e8d57f0487ba282a61eccf.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:38:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool: add_jump_destinations() skips unresolved jumps on
  noinstr/unret runs
--

commit ad5097fb913c65416f8cceabfc7a06c3373fc711
Author: Josh Poimboeuf <jpoimboe@kernel.org>

objtool: Ignore jumps to the end of the function for checksum runs

This commit moves validate_branch_enabled() earlier in tools/objtool/check.c
and updates add_jump_destinations() to ignore unresolved jumps to the end
of a function whenever validate_branch_enabled() is false.

> diff --git a/tools/objtool/check.c b/tools/objtool/check.c
> index 931c5c412f15d..8658fbae04b36 100644
> --- a/tools/objtool/check.c
> +++ b/tools/objtool/check.c
> @@ -38,6 +38,22 @@ struct disas_context *objtool_disas_ctx;
> =20
>  size_t sym_name_max_len;
> =20
> +static bool validate_branch_enabled(void)
> +{
> +	return opts.stackval	||
> +	       opts.orc		||
> +	       opts.uaccess;
> +}
> +

[ ... ]

> @@ -1598,8 +1614,12 @@ static int add_jump_destinations(struct objtool_fi=
le *file)
>  			/*
>  			 * GCOV/KCOV dead code can jump to the end of
>  			 * the function/section.
> +			 *
> +			 * Clang on arm64 also does this sometimes for
> +			 * undefined behavior.
>  			 */
> -			if (file->ignore_unreachables && func &&
> +			if ((!validate_branch_enabled() || file->ignore_unreachables) &&
> +			    func &&
>  			    dest_sec =3D=3D insn->sec &&
>  			    dest_off =3D=3D func->offset + func->len)
>  				continue;

[Severity: Medium]
Does gating this skip on !validate_branch_enabled() instead of opts.checksum
also silence unresolved end-of-function jumps during --noinstr and --unret
runs?

validate_branch_enabled() only checks opts.stackval, opts.orc, and
opts.uaccess.  When scripts/Makefile.vmlinux_o runs objtool on vmlinux.o
with --link --noinstr (and --unret), validate_branch_enabled() is false, yet
check() still runs validate_noinstr_sections() and validate_unrets().

Leaving insn->jump_dest NULL causes validate_noinstr_sections() ->
validate_branch() -> validate_insn() to silently skip the unresolved jump
instead of failing decode.  In validate_unret(), it downgrades the error to
an "unresolved jump target after linking?!?" warning.

Should this check opts.checksum directly so --noinstr and --unret passes
still reject unresolved jumps?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D12
