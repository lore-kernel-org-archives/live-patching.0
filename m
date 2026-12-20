Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782693;
	b=owPqhWKs9kGQ2f7e2yvxl8fnA8FfoUyZYpJJn5TOCNUtK1YU3O9twAaaxXuuRNH85EtD
	 LcVJN0oam8UXtsCrQnSE6iBkevsuR/czrYXA1fjvXNC7m+EmR0uN6oIbiJrcuXkbbUEpM
	 ReBFSG6b9sFW4Z6muH2+U99Nzm6UPWThlpBL7fx5C9HMjig8eXcdOapB9+tGr/iufuUPl
	 IWuKH+SeKHrFBBCyTiTnnWdM0MbPiD+adMi2q+QMQLBUkYN2oCS50w68kkuPQmMSMh6Ar
	 dl4xIthK0dJVvETEvdvJYpyKI/HrZbfpOeYQhxc2il9OKnn3+PkwMI0Nbhmio3MspMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782693;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8Mk9H8cuzZGPofQVibVbKMzorY3hz65LacQte3qn+mU=;
	b=DWrV9rYl78+JXV8bjLG6QInZ8WVWukxgIPR1SwsKHivsAdBqCl7/kruv8sWpJHfZ2zwH
	 6T+hNul6WsBU+q3oguNhZeqGznXZa+jjuq5iQw+ae+vlN/MmibZu5XKaM2aULMdF9vTr5
	 XtC8U5HDhPHY46fcCkHQUuvTUjhfQQSobr2zDSm0249g/g90vdwBJld0JpCN9qMsN8upX
	 qC8Po/YZX+ieogf7JRyiEqXPLHZdgcOGXOeEVqswtC/U8/6RZz11WZSY8Z0736/+bcTtt
	 zUqHvw1A4XEmYqFThRHA4Bv31i0Gfp0r2aG2dcR6IWZD9EYhXqVx7FhZFEZ3uH9+JdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNUFyPc9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C35606A31A
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 16:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oNUFyPc9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626421F000DA;
	Sun, 20 Dec 2026 16:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782692;
	bh=8Mk9H8cuzZGPofQVibVbKMzorY3hz65LacQte3qn+mU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oNUFyPc91q8YQ10qaCOiH0orhSut+vDclCnSexAnOnSm3K2dtw7Mkm9upwwNJQBNY
	 xszBtIigCwllAFAIx3nuAcpePfPVcsFzXdxWPCGdjQJ9dgBepmk/XhvgfK3q42qWgw
	 N5BTcPRwFHujr2e8dNvXqVfR9bZ7VH69X233PrkGQgQtAC/SiUKtxI7Yw3T3LEtqA7
	 IsGSP/YS1Ye8g9Rh7Igfto4e1Fj55iuijEragFiTgQK7BrPgCZbZOxQIgDtygKlkl2
	 HoqIE4Tct+ZGR49BPsNa2r+7n/S8Ftrnqua5yhqzzOCMJ3vVO9ucvfW24cSQNElAgK
	 dFtVmkuXVmjiw==
Message-ID: <sashiko-outbox-280508@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/5] objtool/klp: Build arm64 test fixtures with
 ftrace
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, mbenes@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261220155739.400833-4-dongtai.guo@linux.dev>
References: <20261220155739.400833-1-dongtai.guo@linux.dev>
 <20261220155739.400833-4-dongtai.guo@linux.dev>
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
Date: Sun, 20 Dec 2026 16:04:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: arm64 FTRACE_CFLAGS ignores THIN_CC override in
  ThinLTO tests
--

commit b0429ac1e5300b306fe813bd982adf3e18471b0e
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Build arm64 test fixtures with ftrace

This commit sets FTRACE_CFLAGS to -fpatchable-function-entry=3D2 on arm64 in
tools/objtool/tests/lib.sh unless $CC already specifies a
-fpatchable-function-entry option, so that arm64 klp test fixtures are built
with ftrace call sites.

> diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
> index d07eb07d15611..0c704ac5a8a53 100644
> --- a/tools/objtool/tests/lib.sh
> +++ b/tools/objtool/tests/lib.sh
> @@ -172,6 +172,13 @@ if [ "$KLP_TEST_ARCH" =3D x86 ]; then
>  	FTRACE_CFLAGS=3D"-pg -mfentry"
>  	[ "$KLP_TEST_MCOUNT" =3D cc ] &&
>  		FTRACE_CFLAGS=3D"$FTRACE_CFLAGS -mrecord-mcount -mnop-mcount"
> +elif [ "$KLP_TEST_ARCH" =3D arm64 ]; then
> +	# The layout without CALL_OPS.  Leave it alone if $CC already picks
> +	# one, e.g. -fpatchable-function-entry=3D4,2 for CALL_OPS.
> +	case "$CC" in
> +	*-fpatchable-function-entry=3D*)	;;
> +	*)	FTRACE_CFLAGS=3D"-fpatchable-function-entry=3D2" ;;
> +	esac
>  fi
>  FIXTURE_CFLAGS=3D"$FIXTURE_CFLAGS $FTRACE_CFLAGS"

[Severity: Low]
Does computing FTRACE_CFLAGS only from CC break arm64 ThinLTO tests when
THIN_CC is overridden?

find_thinlto_toolchain() allows setting THIN_CC independently of CC, and
build_thinlto() in test-thinlto-ambiguity.sh and test-thinlto-local.sh
compiles with $THIN_CC followed by $FTRACE_CFLAGS.

If CC carries -fpatchable-function-entry=3D4,2 while THIN_CC does not,
FTRACE_CFLAGS stays empty and the ThinLTO fixtures get no ftrace call sites,
causing klp diff to fail.

Conversely, if only THIN_CC sets -fpatchable-function-entry=3D4,2, appending
FTRACE_CFLAGS silently overrides it back to -fpatchable-function-entry=3D2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220155739.4008=
33-1-dongtai.guo@linux.dev?part=3D3
