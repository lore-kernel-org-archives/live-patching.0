Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335371;
	b=aBBQXx8M85ifxOHPPhsx7KVcwlR9iUOFvlXXi6kfBMCbDd6X5t5xUFuLtM8ya+/pEy7Z
	 Do2Skkb7r4ipHgEK7hm5pBUHevvOopYTiPWdkDUyhe6pTNaaXn48+xyhIcMBs0lvER1G0
	 32Ao/vWZsJv1sklvKOB7rox0VxkKWsgSHgRVGnu6NlA7DRUCiBq8ujpsuLmytwt/+jcdW
	 jIuI2Y4N0OYUCu6yiDXI50a9SdM2w2pSgUE3i/hOTVgKTT3wiHdHu+3Gt5FjxLNvTvuHA
	 KVxDyBJ27XZjWL08CI++RcV3gQ+7zVIo4hS0A+2HPuQU4tszy6JXAALA4Zx9vR0hdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+LxZsPXHJzegVM8bdvUbmV3Av1aDEo0p8WbnVHlkHB0=;
	b=N/JLZ/u877rXXteD12J5MY33y/1YhQRnCsR+buCC/JSwUSCvyu3SE6tKU2IoJimHPUc/
	 id8y6k8v0vAzS5iKJ+Vw8MWtcz+ytFfjX9jvFMAQl0xsLpGSYoLjztkbLvcHaMLjDlER6
	 Yb+KU11OpGTIS0sNpZCTQ8SWp1bYhwAG2OwJoyXMHjxDF2oZurki09IYwGQ0CLFCk8JbH
	 5TZX3ih0TviW8Y0uxt/qx+/fODpsnEpcdT2RfzrHDLGzpKZxkjSRGMfEYS74s1UZBTF17
	 oVBHzWjsDK0AZd8oFFErEIYEMCBVbanH/RGJTqjjjuW0l9mg3e+J8sUC6++eU2dJjdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i7R6/KbL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A51E606A329
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 11:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i7R6/KbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7961F01567;
	Tue, 15 Dec 2026 11:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797335371;
	bh=+LxZsPXHJzegVM8bdvUbmV3Av1aDEo0p8WbnVHlkHB0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i7R6/KbLwm6cSMegQR6a3vaBLB33pCUbHy26S43QAtNxV0gcejukxsT2pdCiurOSZ
	 KugfSuGhweYYhkgNolwurULS1ZdGW8/AGT1Gjo+bs9yXB++86gOsP8d87arx023fZE
	 Z/HN609ggbwRgBoIttx65VagDt8AID4gEOLrEQfGQK+UVlEQ3MY1kLVBEtumAv59VI
	 WauTksZXkv2eslt0QNTLC7DiAzn0/Sbvrb2QDF+KdDRcxea8F1I0JlFQSl6drHUE6E
	 rf+2yc8ufiMvxjXyFPX5fv8s64olBQygrMNEq0xwJEo5GtVruS+NhUzQE1RJkkNLHK
	 6p8BHByInSMWg==
Message-ID: <sashiko-outbox-270522@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/6] objtool/klp: Add test for the address of a function
 with a sealed ENDBR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fima Shevrin" <efim.shevrin@virtuozzo.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>
Cc: "Song Liu" <song@kernel.org>, "Petr Mladek" <pmladek@suse.com>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Konstantin Khorenko" <khorenko@virtuozzo.com>, live-patching@vger.kernel.org
In-Reply-To: <20261215113937.976071-5-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
 <20261215113937.976071-5-efim.shevrin@virtuozzo.com>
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
Date: Tue, 15 Dec 2026 11:49:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] objtool/klp: unescaped parentheses in assert_diff_log() regex
- [Low] objtool/klp: declared_skip() used instead of probe_skip() for
  cc_supports()
--

commit 3b4287939790751b2d9498efb39192cbe9d01109
Author: Fima Shevrin <efim.shevrin@virtuozzo.com>

objtool/klp: Add test for the address of a function with a sealed ENDBR

This commit adds an objtool klp diff test checking that taking the address
of an unchanged function with a sealed ENDBR is rejected, while taking the
address of an unchanged function that keeps its ENDBR is accepted.

> diff --git a/tools/objtool/tests/x86/test-ibt-func-addr.sh b/tools/objtoo=
l/tests/x86/test-ibt-func-addr.sh
> new file mode 100755
> index 0000000000000..285fccaca094a
> --- /dev/null
> +++ b/tools/objtool/tests/x86/test-ibt-func-addr.sh
> @@ -0,0 +1,43 @@

[ ... ]

> +check()
> +{
> +	local expect=3D"$1"; shift
> +
> +	setup
> +	cc_supports -fcf-protection=3Dbranch ||
> +		declared_skip "compiler has no -fcf-protection=3Dbranch"

[Severity: Low]
Should this use probe_skip instead of declared_skip?  run-tests.sh counts
declared_skip under static-skip for permanent exclusions like gcc_only,
whereas missing compiler flag support from cc_supports is counted under
probe-skip (as in test-kcfi.sh).

[ ... ]

> +# quiet() is not changed and its ENDBR is sealed.
> +check 255 -DPATCH_QUIET
> +assert_diff_log "can't take the address of quiet()"

[Severity: Low]
Should the parentheses in quiet() be escaped as quiet\(\)?

assert_diff_log() runs grep -qE, where unescaped () is an empty extended
regex group rather than literal parentheses.  BSD and strict POSIX grep
reject empty () and fail the test, while GNU grep matches the empty
string instead of the literal () emitted by clone_reloc_klp().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215113937.9760=
71-1-efim.shevrin@virtuozzo.com?part=3D4
