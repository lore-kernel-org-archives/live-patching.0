Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234408;
	b=um/5ngmTnO1nKcmayCxr3WD3pTijSlYamsC4YynJgjkJmT0Ds1NfH0BcVkFZE3YFDK4S
	 Az73gvWkiiFPTSWSldexBiAATTfkB751PpdudyXNQDT8N6dEBKRDWGejxiY6y+bBpT11V
	 EBzBle8S0nGaaojG4GcyVk7FlLU22WSTVdwCUZ+RIXp3T7x9UxEYk+WB/wWSbKzwsTlJv
	 9N3m5ixzLD2nAqpy7Pi5i3hmI1EXlP2n4phY95T9iTOci3LpO1gIp7T52tvK2gBiuwS6Q
	 yNa4EfVwoTiR6I2tTbaFAmYMWO0usqwypmW5TqyZ2JDsdpGBo3bkJ0QBMQl8TTxS5Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234408;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UmN6wwWNEwBlroMJ+xbMbt2c2u7tRhexGp6X6WIiHFg=;
	b=sDDGLfeFnsOY//u644APVOrMWkhPi4V5Gq3GB0qJXb37Vx6Ka+KT7SLdl4xAy6Vj2Rj1
	 YUz5Q3zbiH2eR9o6+ZKnr5+nJMyuJy5jaf0IgpjSJnd5o07BG4kbyvhdPqipZeni/f2e6
	 u9xpX3cRKetgsQ5NwjdSeNjD/WNa671z7SMN6mRc0bwgr78Z9EeHIYTl1QhqcPMFr0ZJm
	 z1OcpRh/eEHkxlLu2hHXZH8MttP8ytCc0zjpBuAHrTNUhk7LStxTVKy+ZuCZYPy/pBzq/
	 CygesbVyq/zo4Wnn1SFNsq5M3qVI3rIWmwaY34yVUqr++7JvTcfQsYu9Hgs/m0za5/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I00pf9tT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F6F606A327
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I00pf9tT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00F741F01563;
	Mon, 14 Dec 2026 07:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234407;
	bh=UmN6wwWNEwBlroMJ+xbMbt2c2u7tRhexGp6X6WIiHFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I00pf9tTB3cIAVg9Nrqmsypl391oUdhFlJ4xwQnPv70b3nYEN9nhKOr3bY7/fYnRS
	 IMOBuYRs0DcAmacukFaBcapWMYpYzaPee7vB1LiUFxZTBWga9lM7GbXZK1wZfTWMJg
	 0mFaFcZMK9lI549M2mxMskj6ce42eiF775cGbtqDaNjmss3cGXfQD0Ml0gN60ObCCh
	 GCXRnNoXTGV/z4rqgQqM3RakALS3OgzTTUDdmXDrj6/lBU4pc7PH41XUtWkxj1d5zP
	 J+huLhtsH1EgZbRB1eZZBtigIsagieTiT1TbZsqE3UlwTHtRtpPeirIQSxsfD2YFCg
	 CVTUNyl2PFbwQ==
Message-ID: <sashiko-outbox-268020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 11/22] kbuild: Only run objtool if there is at least
 one command
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org
Cc: live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>, "Joe
 Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>, "Catalin
 Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
In-Reply-To: <eda9e547b876abe260cc16638e22987b0ccf5bb1.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <eda9e547b876abe260cc16638e22987b0ccf5bb1.1797232818.git.jpoimboe@kernel.org>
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
Date: Mon, 14 Dec 2026 07:46:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kbuild: objtool-cmds-y +=3D OBJTOOL_ARGS breaks option-only and
  glob args
- [Low] objtool: stale objtool-args-$(CONFIG_*) reference in
  klp-test-design.txt
--

commit 4410c99b6aed016f1fb8dad02f9f28cd12d0046d
Author: Josh Poimboeuf <jpoimboe@kernel.org>

kbuild: Only run objtool if there is at least one command

This commit splits objtool-args-y into objtool-cmds-y and objtool-opts-y
and gates objtool execution on objtool-cmds-y being non-empty.

> diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
> index 19e96b30a122f..4b00769f6c4a6 100644
> --- a/scripts/Makefile.lib
> +++ b/scripts/Makefile.lib
> @@ -186,30 +186,34 @@ ifdef CONFIG_OBJTOOL

[ ... ]

> +objtool-cmds-$(CONFIG_HAVE_UACCESS_VALIDATION)		+=3D --uaccess
> +objtool-cmds-y						+=3D $(OBJTOOL_ARGS)

[Severity: Medium]
Does adding $(OBJTOOL_ARGS) to objtool-cmds-y break option-only and glob
OBJTOOL_ARGS?

tools/objtool/builtin-check.c:cmd_parse_options() already reads OBJTOOL_ARGS
from the environment without shell expansion, and objtool.txt documents
option-only usage like OBJTOOL_ARGS=3D"--verbose".

Because objtool-enabled tests $(objtool-cmds-y) without $(strip ...),
option-only or whitespace-only values enable objtool on CONFIG_OBJTOOL=3Dy
builds with no Kconfig commands (such as arm64 with CONFIG_KLP_BUILD=3Dy),
causing opts_valid() to fail with "At least one action required".

Expanding $(OBJTOOL_ARGS) unquoted in cmd_objtool also parses the options
twice, subjects glob patterns like OBJTOOL_ARGS=3D"-d *" to shell expansion,
and records debug flags in .cmd files so toggling them forces rebuilds.

Additionally, scripts/Makefile.vmlinux_o clears objtool-cmds-y when
delay-objtool is not y, dropping $(OBJTOOL_ARGS) for vmlinux.o, and adding
$(OBJTOOL_ARGS) here is not mentioned in the commit message.

> +
> +# objtool options
>  ifdef CONFIG_CALL_PADDING
> -objtool-args-$(CONFIG_CFI)				+=3D --cfi
> -objtool-args-$(CONFIG_FINEIBT)				+=3D --fineibt
> +objtool-opts-$(CONFIG_CFI)				+=3D --cfi
> +objtool-opts-$(CONFIG_FINEIBT)				+=3D --fineibt
>  endif

[Severity: Low]
Should tools/objtool/Documentation/klp-test-design.txt also be updated?
It still references the objtool-args-$(CONFIG_*) lines in
scripts/Makefile.lib, which are replaced by objtool-cmds-$(CONFIG_*) and
objtool-opts-$(CONFIG_*).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797232818.gi=
t.jpoimboe@kernel.org?part=3D11
