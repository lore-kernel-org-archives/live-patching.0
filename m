Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345882;
	b=3EwvMOkLDRofBSNibFrvOYuJmyK5fSxUPQ9LevSdBDS+tw/vAsEoDLpOQnVSmYjjYK1k
	 x/y3L4lvL907YJM6vGopMRHyd795XBy+JMyMFN7wfoHz4+rtFEopUJaH6p6vgS72vbv3B
	 lu1J5Fj13MCQjJmrJY4DgxjlZupzW66Zrw2xBHDLSF4I7eEE6NrxIMzH5JvMBrOclkdrD
	 aNd5QD2PjfUMFPRM9oL5Bed+ilZQmTpYKLnW+ytR/iuRB2E4CZrQzkMFd1pp4CgXz9BQy
	 cVGd1Wh3Fa7tuZZxSk4wvAN6q1qKLWMDFqJupg2vaWRqkmRyCfU6ouAOAczwb4qcSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6vQNpW4pVeUGdUUclsmKvuzxKaWn2WYfS0pQQ73LVW0=;
	b=q+S96E3p0tScascf4BaT1g2vcrDs9rAhtGfpt5GiJv++CYLfkKTCBv8Ebd1GI0DctSxF
	 WxgJFvz0Njy8lsFYI0F577lLUncwoK6drEbXmEFODPbwlCrz9Yi1OvtXcjHknzAQGrpTR
	 caVRIWmV9COEUV7uK3jOQ7TOZe1ktD3yULkxnRL6Qy2T0kdKZYkbI0i8VQwAODanoS82N
	 puOBx6p4yLnCjEc9fEzSrMlP5YmiULS3te7Y5OnyPkrsT6DscDs0Pfsln06yIUkUSpf4q
	 rjQbPuufKq8uJsKJwdakRFZ+YhcrehmZO9rovN4rImRdKYC8xaztGtgFaSKinY1ZFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2SIIBDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79B54606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:44:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n2SIIBDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B10C1F01564;
	Tue, 15 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345882;
	bh=6vQNpW4pVeUGdUUclsmKvuzxKaWn2WYfS0pQQ73LVW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n2SIIBDb2IYimm85eJ8Mv79GjUV3RFX7eG82T+z2kJ+o5Eycy4MsxYDAvOzk22jrA
	 nAZhEW7k3TsRIAVNRnEKiTx1lv/MXCMMssrhiAZfkbvrGfVzBJ7RkcD1qJ+TJti5o/
	 cMbPp2i1Vn0i4+r5xC2QLxlSPWVKUkWSXk7IrCLPtM87D3AZ0M+4d0GGf0NDGB7vxT
	 DKgatOHFd8ef63JtbAR4gp5EOtTOR2dWjAfzgEumRaHA2rnNWDmWY6SJxgmnpAxaul
	 IH0x97+Fvq4sDNNxtpzy5WCFfd3ceUnCcjB03yGBhls2tEComVmHUn/pXzivx4uwh7
	 YS3BYFkZB/BVA==
Message-ID: <sashiko-outbox-270859@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 19/19] objtool/klp: Adapt the klp test fixtures for
 LoongArch
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-20-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-20-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:44:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: CC-specific KLP_TEST_ARCH_CFLAGS breaks THIN_CC
  override
--

commit 9f92591f6fef4f337221dba807f52f8a1a9635d7
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Adapt the klp test fixtures for LoongArch

This commit switches the key operand modifier in jump_label.c and
static_call.c to "%0" on LoongArch and passes KLP_TEST_ARCH_CFLAGS to the
compiler invocations in the ThinLTO test scripts.

> diff --git a/tools/objtool/tests/generic/test-thinlto-ambiguity.sh b/tool=
s/objtool/tests/generic/test-thinlto-ambiguity.sh
> index 73740c804d54f..4c0eed7ac9a5f 100755
> --- a/tools/objtool/tests/generic/test-thinlto-ambiguity.sh
> +++ b/tools/objtool/tests/generic/test-thinlto-ambiguity.sh
> @@ -38,7 +38,8 @@ build_thinlto()		# $1 output object, $2 extra flags
>  {
>  	local t
>  	for t in "" -DTU_B -DTU_C; do
> -		$THIN_CC -flto=3Dthin -O2 -ffunction-sections -fdata-sections $FTRACE_=
CFLAGS \
> +		$THIN_CC -flto=3Dthin -O2 -ffunction-sections -fdata-sections \
> +			$FTRACE_CFLAGS $KLP_TEST_ARCH_CFLAGS \
>  			$2 $t -c "$FIXTURES_DIR/thinlto_ambiguity.c" \
>  			-o "$workdir/tu$t.o" 2>/dev/null || return 1
>  	done

[Severity: Low]
Can passing KLP_TEST_ARCH_CFLAGS to THIN_CC break when THIN_CC is
overridden to a different Clang major version than CC?

On LoongArch, build_data_model_plugin() in tools/objtool/tests/lib.sh
builds plugin.so for CC's LLVM major version and adds -fpass-plugin to
KLP_TEST_ARCH_CFLAGS.  find_thinlto_toolchain() probes THIN_CC without
KLP_TEST_ARCH_CFLAGS, so an incompatible THIN_CC passes the probe.

When build_thinlto() then passes KLP_TEST_ARCH_CFLAGS here and in
test-thinlto-local.sh, THIN_CC fails to load CC's plugin and both tests
skip instead of falling back to CC.  Probing with KLP_TEST_ARCH_CFLAGS in
find_thinlto_toolchain() would avoid the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D19
