Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345866;
	b=YsMWTOh1NkuRTwxqve7DchkJXs+1HJOsnRRep7w5Oy8KaXML1YGFdZWUp1DaULULuLNn
	 Iho9vDeqfizGLF21S6hU1dXyePlQILaM6siVRlqoKtmzpv3CSVbbq3SmfS3X9dglSp/RJ
	 ujV6peg2M+kudhdyeX8vXCCuV9xkxHKCvyJQUTqLzaNLJei0kX0sBIHqtC9U5fZmYaJqL
	 LQ+X8ZyTI/3osLzHvuQwTGxzCTZPx+MZlOdNtEOVcP878XbqkRc8GlOvgqBoGJJ1saOu/
	 bwMoxpv8CfKAvvpQWW8+yFmM0ujLjLSLh13VlbWKasfHGO5pnT+nKa30FqMOyQN913A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345866;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cbVEIsTZfO9GQPh10WpyYMzEFNe70mSJ3j7TIxEGbzo=;
	b=JUZPF2xz5NVgkTZrCUY/LxgJqfNb7Lu0ByxLHk7vuOf0V370B2STvaQNeuDYots9z6j8
	 9Z+q3N5EGiKKWGc2Xip3iMOEB4U0iFfcIurMd4OhkAULQD0omwm5d9jyKeeJiCb37Nvt+
	 YjpGGDjISz1k6dd5LtcxTIdU5NatfsW9URE4GVZuvqQQvW7BaaaL/IGryVa53Bgu4YzME
	 DGUhgosqqMvP/xjHN4AgRMfsuT7DpLIzcDjcs8SZ+DzQNihQzj96Sq6LLXaH3Q2gWmvSo
	 0bDZL+NpdQy601XEqWLNFTWPUpH6Zqi2mQ9ZHsBkNumvqV/N4hXiQTTxha7nTUshs5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ies6XpPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33ECF606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:44:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ies6XpPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8F01F00936;
	Tue, 15 Dec 2026 14:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345865;
	bh=cbVEIsTZfO9GQPh10WpyYMzEFNe70mSJ3j7TIxEGbzo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ies6XpPNtuKaw4tskbenflq5vPaGGjm+PBhayyZvYswaeaJwx4JLDclbM4yzcGotO
	 VUQ07yZbPEzCufIUlD3BfMrlOJTUmKVhef7RjDuKmehSSPRuqTwqWxHRsgjmkUF9Vm
	 vtCSl3BcOgM5VkxEavqUy20SBNAIdcKVtaMprFv2K/Kb1CqoPVk8xJuj+Ja4eIkv8s
	 HnRvxlbcfpeWKl6fQpm2nuGO3W/Q6LVi9aPEROl+8Qqy5voPIN28YKbxg9rB2AIV+a
	 euI1DSH/jU8MvPe7+Juqa+nUxxgfqh4pOe/YK/5wXnuILyPM8LYmRC1SHbXbFC+sAQ
	 BuP7agA++MpSA==
Message-ID: <sashiko-outbox-270858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 13/19] livepatch/klp-build: Use extreme code model
 for LoongArch static data
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-14-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-14-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:44:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] livepatch/klp-build: CONFIG_LTO_CLANG bypasses LoongArch data
  model plugin
- [Medium] livepatch/klp-build: build_data_model_plugin() ignores CC and
  make overrides
--

commit 6099b7759e5dcaaa28e52cfdd3dd50868edf00a8
Author: George Guo <guodongtai@kylinos.cn>

livepatch/klp-build: Use extreme code model for LoongArch static data

This patch adds GCC and LLVM compiler plugins for LoongArch64 that apply the
extreme/large code model to file-local static data variables, and updates
klp-build to build and pass the appropriate plugin via KCFLAGS during both
the original and patched kernel builds.

> diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
> index f7f0cb57b551f..fafbf2b67d43c 100755
> --- a/scripts/livepatch/klp-build
> +++ b/scripts/livepatch/klp-build

[ ... ]

> +build_data_model_plugin() {
> +	local src so
> +
> +	if [[ "${CONFIG_CC_IS_CLANG:-}" =3D=3D "y" ]]; then
> +		local clangxx=3D"${LLVM_PREFIX}clang++${LLVM_SUFFIX}"
> +		local llvmconfig=3D"${LLVM_PREFIX}llvm-config${LLVM_SUFFIX}"
> +		local llvm_ver

[ ... ]

> +	else
> +		local cc=3D"${CROSS_COMPILE:-}gcc"
> +		local hostcxx=3D"${HOSTCXX:-g++}"
> +		local plugin_dir
> +
> +		src=3D"$SCRIPT_DIR/loongarch_model_extreme_plugin.c"
> +		so=3D"$TMP_DIR/loongarch_model_extreme_plugin.so"
> +
> +		if [[ ! -f "$so" || "$src" -nt "$so" ]]; then
> +			plugin_dir=3D"$("$cc" -print-file-name=3Dplugin)"

[Severity: Medium]
Does build_data_model_plugin() pick the wrong compiler when CC is set
explicitly or toolchain variables are passed after "--"?

Both branches read only environment variables (LLVM, CROSS_COMPILE, HOSTCXX)
and ignore overrides passed via "-- MAKE_OPTIONS".  The GCC branch also
hardcodes "${CROSS_COMPILE:-}gcc" instead of honoring CC (unlike
scripts/gcc-plugins/Makefile, which queries $(CC) -print-file-name=3Dplugin)
and misses CROSS_COMPILE auto-detection from arch/loongarch/Makefile.

When a build sets a versioned CC, passes toolchain variables after "--", or
cross-builds with ARCH=3Dloongarch without exporting CROSS_COMPILE, the plu=
gin
either fails tool lookup or is compiled against the wrong compiler's headers
and fails plugin_default_version_check() when Kbuild loads it.

Also, unlike the Clang branch, invoking "$cc" -print-file-name=3Dplugin wit=
hout
a "command -v" check aborts in trap_err rather than printing a clear die()
diagnostic if the compiler binary is missing.

[ ... ]

> diff --git a/scripts/livepatch/loongarch_model_extreme_pass.cpp b/scripts=
/livepatch/loongarch_model_extreme_pass.cpp
> new file mode 100644
> index 0000000000000..6cd3a7f7c9c63
> --- /dev/null
> +++ b/scripts/livepatch/loongarch_model_extreme_pass.cpp

[ ... ]

> +		for (GlobalVariable &GV : M.globals()) {
> +			// file-local, defined-here data (C static -> internal linkage)
> +			if (!GV.hasInternalLinkage() || GV.isDeclaration())
> +				continue;
> +			// don't override an explicit code model (e.g. percpu)
> +			if (GV.getCodeModel().has_value())
> +				continue;
> +			GV.setCodeModel(CodeModel::Large);
> +			Changed =3D true;
> +		}

[Severity: Medium]
Does skipping non-internal GlobalVariables here break LoongArch builds with
CONFIG_LTO_CLANG enabled?

Neither Kconfig nor validate_config() rejects CONFIG_LTO_CLANG on
LoongArch64.  With CONFIG_LTO_CLANG, the top-level Makefile adds
-fvisibility=3Dhidden to KBUILD_CFLAGS, which marks same-unit non-static
globals as dso_local even under -fPIC and -fno-direct-access-external-data.

Because LoongArchModelExtreme::run() skips !GV.hasInternalLinkage(), those
globals bypass both GOT indirection and CodeModel::Large (and LTO link-time
internalization runs without this pass plugin).  The backend then emits
32-bit PC-relative direct loads or stores that klp_check_pcala_group() in
tools/objtool/arch/loongarch/decode.c rejects, failing objtool klp diff.

Should this either handle hidden/dso_local globals (and LTO linking) or
reject CONFIG_LTO_CLANG on LoongArch in validate_config()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D13
