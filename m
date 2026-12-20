Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782682;
	b=2pXmpFqEaWVtj520QnHLWXaya1M0TkyF/q+aWcdIjVrqV1/TVWqOCWWE7KBECBTaG6JD
	 QqPNFBpjj9MARB+jt/vcv2TaruS7Afwq9/LUIreXFta/JN42mHQDbRWD9mJauAX5Xt+lT
	 iUBpueN173yNNlZe5jW0YAq23N8WXrkUldZZD4svgK3bjPiB6bxCasC8jGMSFwqloo6Ol
	 pmxK6reoV3OFeaxSTQT84r9RjfKH2IgDcuSXbP0H9MuDwO7Oa86ZZlLxhsPpYwE9H8xs9
	 IYJViwmM6lsvAkvgWxBKyubp/K+xJ4C0XLRFYpmuRvB/jWw0XIiVvLOdExRVXpcd7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782682;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dalZQ0zV3MH1QNQrLjWt3IOa2p9ONMNep9NE09SB1oQ=;
	b=sashRk42YK4k0309sX9hk2huUGTlFtFo9rDCnLSBxHtAcyYKhwnGsVep2QFiOOGln5WS
	 aerpV6v9OxGeQ7eGzQVAzu49BH11DaHImRKfg42FFtCDZ/8eJI+XF1W7rPLHomjCq1s6Q
	 BYlNDU5TuFNzcD1IUaKA29rW0d0SZZq2MXPff5fa7TN9hOIJwFL0j3tc6fwwrDaUtog2f
	 /L032qeZvSju/W8wutJ2SAYKk9xoPjaZdqwokzbihw/FlPaDsWtOKM+jezs+jslUovolY
	 x40P/lA4baK6Vs7JKeXq28d+SOjk7L06PfCdsLop+YOkQU+XHOQ4L+jmhueinllYm/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGgY83d9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 233E9606A31A
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 16:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nGgY83d9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 845F61F000D9;
	Sun, 20 Dec 2026 16:04:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797782681;
	bh=dalZQ0zV3MH1QNQrLjWt3IOa2p9ONMNep9NE09SB1oQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nGgY83d9Ks3zwysJ803ZjdnYpXRZQ+HtK1h4RAWknAo004I7U/Fp7HB9ctXyRC47y
	 OVVhgop6a2CgElfW7JcpivyUhJ+8PkBhlH2P7/uG4bsqwWO4DGH1xd1ZiZe/4nrFbS
	 hoo2dnUke+K8HdsrEaiAytYvdZIUyIF0DqOkdWq62v3YkBp1zzTWqH4VWkELiA9CrK
	 LF0ZeebF4oUOBi0b0CTNH66TVh0rXY26NPpXimj3RuKP8kt8aYV8YFETlwt0UvkDGH
	 37ItOnNWHn5GGJRnSZ8Z1CqrEwpvmc9Kt7j2dZoI7jmIEGwim+Rr7t+2Ku26jDPlTf
	 U3CfMOal6DHTQ==
Message-ID: <sashiko-outbox-280506@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 4/5] objtool/klp: Add test for mixed arm64 BTI
 offsets
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, mbenes@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261220155739.400833-5-dongtai.guo@linux.dev>
References: <20261220155739.400833-1-dongtai.guo@linux.dev>
 <20261220155739.400833-5-dongtai.guo@linux.dev>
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
Date: Sun, 20 Dec 2026 16:04:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: test-pfe-mixed-bti.sh omits addend sign in output
  PFE check
--

commit a33d25eed3f479939a3b15c696818360f9624eba
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Add test for mixed arm64 BTI offsets

This commit adds an arm64 objtool klp diff test checking that a global
caller with BTI C (+4 PFE offset) and a static helper without it (+0 PFE
offset) are both accepted and keep their own PFE relocation offsets in the
output.

> diff --git a/tools/objtool/tests/arm64/test-pfe-mixed-bti.sh b/tools/objt=
ool/tests/arm64/test-pfe-mixed-bti.sh
> new file mode 100755
> index 0000000000000..8698ebdee70bc
> --- /dev/null
> +++ b/tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
> @@ -0,0 +1,37 @@

[ ... ]

> +for entry in "caller 4" "helper 0"; do
> +	section_relocs __patchable_function_entries |
> +		awk -v e=3D"$entry" '$5 " " $7 =3D=3D e' | grep -q . ||
> +		fail "expected a PFE relocation to ${entry/ / + }"
> +done

[Severity: Low]
Should this awk check also match field $6 (the addend sign), as the input
relocation check earlier in the script does?

readelf prints the symbol, sign, and magnitude in $5, $6, and $7.  Because
arm64 PFE relocations use signed addends, a regression emitting "caller - 4"
would still match '$5 " " $7 =3D=3D "caller 4"' and pass silently.  Matching
"caller + 4" and "helper + 0" against '$5 " " $6 " " $7 =3D=3D e' avoids th=
is.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220155739.4008=
33-1-dongtai.guo@linux.dev?part=3D4
