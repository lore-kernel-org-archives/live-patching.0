Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234349;
	b=HAekpI1xnf6VLzYwoWmvaQyzJtYaKg4Aa+D7yaNtJSxd3PsHP3aE9Qi1FLM/OqYNAtR1
	 NZpanQnBlJl0mY+xUZ6X4RoORlVSiS8zW27hyFeCNF/GHvXaT07xuU4s8mqsPs87Y+p2V
	 8m3voT2P6EfZqUSq/tdeoS7Pvylwthv9QU1pnbUlKsFo+2T/VmFu/dgEckFTX4HSEaK11
	 W/WK4js6dnObyfkIr4daAe6hZfNer7Zn0ykZAK4ucy5nGV8Jefkb8oY9bWBswNLp4cHqm
	 RX9DIgEEt+G3+yI9Pp+91XWow0mIUWEsL+Ia19SIVs0Ans7SSzWKO9dsYkYXgDxYNtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234349;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lWW9rlvJnNc6w9ufyYxsRYdliZK7Sv/k99vtcARaxno=;
	b=jMuHxau8cMFKvwS5Kr7m3iID1lXN+rBIHqvKR5o159Z+UbZa1mpLTqaKOgQ/R2doQHqe
	 wtLZS+AfG71CgHLV3CqSe/FcC1oGl1l0oVFYYIgzyyDsKBAb9T6zVlty8ZV0jkVd2iiMf
	 e/bKT4OstLcLDrjdo8ukQ5mlj8iEzx8CLV8ktFacDKV4O9jXs3ZwDLgUyJOOx/IhbibHf
	 vDum6/YTa6edVmvIPf+lBwf1/YPFz44DPkgYZy2+AhN7nXBkc1QJnbaOeJ0O45olMXFMo
	 M5nnH6aXk/sPfpz9nzZ4jv6areQmYFU6tLmUAe6F4JLnk3YipCAOItee6dwn8rwjZyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZFmFZks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A930A606A31D
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 07:45:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZFmFZks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 976C51F00936;
	Mon, 14 Dec 2026 07:45:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797234349;
	bh=lWW9rlvJnNc6w9ufyYxsRYdliZK7Sv/k99vtcARaxno=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YZFmFZksQi8/pFXXiVWsolExe/TvZG1e26RfP2QZq3gpMAwCY3AvOHzrpxJZSbLK1
	 VWaYJgGx+96tVyUW+q3EuAjhsE8GPC7pE6J46jNi9H73UkGBFLHa1GNlRJkri5QcOV
	 2FnY1OJ4UJWGHfGy9TE3H81sGHRvm4c7II6iSfi3mO+DSDvZJFUjqRicNPFCX2fR8L
	 YvE44jN6bQIYAZsBKflYmOkq4R1unbqKcauhsQ2P8p6ll9N/qsF7EwOn8xXTMk+mRS
	 2B2GHTB+NzzjNZoHmlNhSokAyJ86BDDykg68IDXaTifxv6I92G22CMLeE+KCx7obeN
	 T4zo6WYmnzuiQ==
Message-ID: <sashiko-outbox-268016@kernel.org>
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
In-Reply-To: <20261214072826._gEB2XLAFwCn3lXgFg7jEyMy3UE9Gevnqfk_9OJpmno@z>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <20261214072826._gEB2XLAFwCn3lXgFg7jEyMy3UE9Gevnqfk_9OJpmno@z>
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
Date: Mon, 14 Dec 2026 07:45:48 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] kbuild: adding OBJTOOL_ARGS to objtool-cmds-y breaks
  option-only builds
- [Low] objtool: stale objtool-args-$(CONFIG_*) reference in
  klp-test-design.txt
--

commit 039d5999f3fc89e5e5f12f41499c54d77aedd74f
Author: Josh Poimboeuf <jpoimboe@kernel.org>

kbuild: Only run objtool if there is at least one command

This commit splits objtool-args-y into objtool-cmds-y and objtool-opts-y
so that objtool is only invoked when at least one command is enabled.

> diff --git a/scripts/Makefile.lib b/scripts/Makefile.lib
> index 19e96b30a122f..4b00769f6c4a6 100644
> --- a/scripts/Makefile.lib
> +++ b/scripts/Makefile.lib
> @@ -186,30 +186,34 @@ ifdef CONFIG_OBJTOOL
> =20
>  objtool :=3D $(objtree)/tools/objtool/objtool
> =20
> -objtool-args-$(CONFIG_HAVE_JUMP_LABEL_HACK)		+=3D --hacks=3Djump_label
> -objtool-args-$(CONFIG_HAVE_NOINSTR_HACK)		+=3D --hacks=3Dnoinstr
> -objtool-args-$(CONFIG_MITIGATION_CALL_DEPTH_TRACKING)	+=3D --hacks=3Dsky=
lake
> -objtool-args-$(CONFIG_X86_KERNEL_IBT)			+=3D --ibt
> -objtool-args-$(CONFIG_CALL_PADDING)			+=3D --prefix=3D$(CONFIG_FUNCTION_=
PADDING_BYTES)
> +# objtool commands
> +objtool-cmds-$(CONFIG_HAVE_JUMP_LABEL_HACK)		+=3D --hacks=3Djump_label
> +objtool-cmds-$(CONFIG_HAVE_NOINSTR_HACK)		+=3D --hacks=3Dnoinstr
> +objtool-cmds-$(CONFIG_MITIGATION_CALL_DEPTH_TRACKING)	+=3D --hacks=3Dsky=
lake
> +objtool-cmds-$(CONFIG_X86_KERNEL_IBT)			+=3D --ibt
> +objtool-cmds-$(CONFIG_CALL_PADDING)			+=3D --prefix=3D$(CONFIG_FUNCTION_=
PADDING_BYTES)
> +objtool-cmds-$(CONFIG_FTRACE_MCOUNT_USE_OBJTOOL)	+=3D --mcount
> +objtool-cmds-$(CONFIG_UNWINDER_ORC)			+=3D --orc
> +objtool-cmds-$(CONFIG_MITIGATION_RETPOLINE)		+=3D --retpoline
> +objtool-cmds-$(CONFIG_MITIGATION_RETHUNK)		+=3D --rethunk
> +objtool-cmds-$(CONFIG_MITIGATION_SLS)			+=3D --sls
> +objtool-cmds-$(CONFIG_STACK_VALIDATION)			+=3D --stackval
> +objtool-cmds-$(CONFIG_HAVE_STATIC_CALL_INLINE)		+=3D --static-call
> +objtool-cmds-$(CONFIG_HAVE_UACCESS_VALIDATION)		+=3D --uaccess
> +objtool-cmds-y						+=3D $(OBJTOOL_ARGS)

[Severity: Medium]
Can appending $(OBJTOOL_ARGS) to objtool-cmds-y break builds when
OBJTOOL_ARGS only sets options?

On configs with no Kconfig objtool commands enabled, setting a documented
option like OBJTOOL_ARGS=3D"--verbose" makes objtool-cmds-y non-empty and
enables objtool without an action, causing opts_valid() in
tools/objtool/builtin-check.c to abort with "At least one action required".

Expanding $(OBJTOOL_ARGS) unquoted in cmd_objtool also exposes patterns
like --disas * to shell globbing, while cmd_parse_options() still reads
getenv("OBJTOOL_ARGS") without quote stripping, so environment values are
parsed twice and quoting them breaks the getenv() parse.

In addition, scripts/Makefile.vmlinux_o clears objtool-cmds-y when
delay-objtool is not y, making OBJTOOL_ARGS inconsistent on vmlinux.o
between delay-objtool modes, and the commit message does not mention any
OBJTOOL_ARGS behavior change.

[ ... ]

> -objtool-args-$(or $(CONFIG_GCOV_KERNEL),$(CONFIG_KCOV))	+=3D --no-unreac=
hable
> -objtool-args-$(CONFIG_OBJTOOL_WERROR)			+=3D --werror
> -
> -objtool-args =3D $(objtool-args-y)					\
> +objtool-opts-$(or $(CONFIG_GCOV_KERNEL),$(CONFIG_KCOV))	+=3D --no-unreac=
hable
> +objtool-opts-$(CONFIG_OBJTOOL_WERROR)			+=3D --werror
> +
> +objtool-args =3D $(objtool-cmds-y) $(objtool-opts-y)			\

[Severity: Low]
Should tools/objtool/Documentation/klp-test-design.txt also be updated?
It still refers to the objtool-args-$(CONFIG_*) lines in
scripts/Makefile.lib, which are replaced here by objtool-cmds-$(CONFIG_*)
and objtool-opts-$(CONFIG_*).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214072816.XbWx=
uiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z?part=3D11
