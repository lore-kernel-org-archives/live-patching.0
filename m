Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277450;
	b=wKfPDcGVxCymeIQk4Cp7YKVNU0IyRAVMNUpUV/kdUx68TDXOqqf4YywI05FYM2D0bgLl
	 bYD5D4ayyTJ0avg6OELp7LwpX/j4608RmGgxfLUBb6GgyQ05Sw2AwMBXiZWPOzqBK1wSC
	 gr2x5EPHUHJcNfzKpsa9TMxiWdFj/b0weO6mPyWKiT044wcZg1DmiNbTc1GCusZkkb/FP
	 WEqmZkGHPilV3W7e/SsrcQIKibn2aWAnqqgmGsJdWObg34svxpSfSN+Zl+BovPn+yx3eS
	 6DcdMGIwhJAkNucy6RmtsLBR18XzJe7nV9X7FoKC6WJLxvUBW+iA8BZzGAe1dJM1JkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277450;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IyfMbehwvy1JWHjUFYE5W8jarlBmzEucWyreZGspluM=;
	b=Zz3HXUb8MYKiQ+NakP26737bMGfbpjw7Id5wpiCHrv09bVfbzKXgl4frPkOoyKY3VLnT
	 JDqQ7RDhL8UtfwlqEy1fvB9uDev6EygHXprvJyJhPC8NjOl5/UmERLMOoPR7n6Gu5M3VP
	 E2MUGdLaKYqXs/SrvRogeEGz88DWqY52d165WcWwtdObFxKXRI1/l44GQ44S6Fn5uBJYt
	 z903u+5XxJVtcZp4fSIhNBMoCQYQZ4JNVqDQsDSxi8ic+9nqkOBpouFHCcBNOoq3w79N7
	 q9AKdR6uNpR3EkmC8yAEKOopMhx2dugMFlSlQKMUt826QnsiBNGm0ktdqI+LvSZxZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHiuMEJH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9FB606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 19:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gHiuMEJH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6FFD1F00936;
	Mon, 14 Dec 2026 19:44:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277450;
	bh=IyfMbehwvy1JWHjUFYE5W8jarlBmzEucWyreZGspluM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gHiuMEJHl5Z/A+W4sIOp0SSQd3eeH2la1rIV+tKpWQGV2C5j4FUkp4Q6pCBj1WG9p
	 H8HsQe97Xu2OKyMGsxILNsT67QMYOIeGazVEUKxbRv4PH1huFU5kRNVCaXMPot2MYf
	 nsBaxwVLDKFMvw/iB9GEEJk0wjDV+i1OdYpuGptw06HreMV9Q5D0F0hqX3YUqKXQzy
	 k9xj3xy/Z0V/4XYu9xJnFCc5ijJTAesSWvOn0o9nUBu1VRd1nd3iBlTUCSiehip5kj
	 e9YyzaSwToDBeEZWZEc5qfKJftOenS5KsunZLchtxNkFas6lElHHktNjIMhLtjyWMx
	 5LENDHo3XpzYQ==
Message-ID: <sashiko-outbox-269373@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] objtool/klp: Add test for ThinLTO-promoted .cold
 subfunctions
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Song Liu" <song@kernel.org>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nick Desaulniers" <ndesaulniers@google.com>, "Bill
 Wendling" <morbo@google.com>, "Justin Stitt" <justinstitt@google.com>, live-patching@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261214193703.143922-3-kas@kernel.org>
References: <20261214193703.143922-1-kas@kernel.org>
 <20261214193703.143922-3-kas@kernel.org>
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
Date: Mon, 14 Dec 2026 19:44:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/tests: build_thinlto() hardcodes renamed lld plugin
  option
--

commit 5dfe9a8926b8347cbb2a3ae7cedfed89b8ce89f0
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

objtool/klp: Add test for ThinLTO-promoted .cold subfunctions

This commit adds a test verifying that a ThinLTO-promoted function split
into hot and .cold parts correlates across differing translation unit
hashes and is not cloned.

> diff --git a/tools/objtool/tests/generic/test-thinlto-cold.sh b/tools/obj=
tool/tests/generic/test-thinlto-cold.sh
> new file mode 100755
> index 0000000000000..0560c37de2375
> --- /dev/null
> +++ b/tools/objtool/tests/generic/test-thinlto-cold.sh
> @@ -0,0 +1,83 @@

[ ... ]

> +build_thinlto()		# $1 output object, $2 extra flags
> +{
> +	local t
> +	for t in "" -DTU_B; do
> +		$THIN_CC -flto=3Dthin -O2 -ffunction-sections -fdata-sections $FTRACE_=
CFLAGS \
> +			-gline-tables-only -fsplit-machine-functions \
> +			-fprofile-sample-use=3D"$workdir/sample.prof" -fprofile-sample-accura=
te \
> +			$2 $t -c "$FIXTURES_DIR/thinlto_cold.c" \
> +			-o "$workdir/tu$t.o" 2>/dev/null || return 1
> +	done
> +	"$THIN_LD" -r --lto-sample-profile=3D"$workdir/sample.prof" \
> +		-plugin-opt=3D-split-machine-functions \
> +		"$workdir/tu.o" "$workdir/tu-DTU_B.o" -o "$1" 2>/dev/null || return 1
> +	record_mcount "$1"
> +}

[Severity: Low]
Will hardcoding -plugin-opt=3D-split-machine-functions cause this test to
silently skip on newer LLVM/lld toolchains?

Upstream LLVM renamed that plugin option to -function-splitting=3Dall, so
newer ld.lld versions reject -plugin-opt=3D-split-machine-functions and
build_thinlto() fails into probe_skip.

Commit 2b358510d5cc ("kbuild: AutoFDO: Update split machine function
argument for upstream rename") updated scripts/Makefile.autofdo to probe
-plugin-opt=3D-function-splitting=3Dall with a fallback to the old flag.
Doing the same here would keep the test running on newer toolchains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214193703.1439=
22-1-kas@kernel.org?part=3D2
