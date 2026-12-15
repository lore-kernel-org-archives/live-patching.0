Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345913;
	b=cN+qUG0nNIHsqScnB80ZkbgDs2ECtWadd7MHaU6UdDRU7eMrqhEnzAddPJHzlDiTaZ2F
	 Yf4SrcE0EPj1MGUHxJi6peCxBFNAKYIUeOlgG33e8tLk6x80wVh1W42/vBXstB/WzorkF
	 P6zY/yIxfcjEfey/lURKQ1GGuCINhgd2N7OoJfR4yKrN8PZcq3DhLsNHmOgQoaFuXYhG2
	 JFSON/EFsJXANsOfBF74+64xFd2iYpPcNfQKwiacaNKXebv4GHYyW0ZR4BpIyskZleOJk
	 FcAuQ4uOHp8K62gU+rfPPckDOMv41OXjeuuZvn0SuZdP3AtVLrfPpKvyYZbt8/UDhXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345913;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5pIGtlbHQFc4uI6zw5xAdZhijYDuYm8lgHtFQnil6i4=;
	b=zacN72ohfJqtzUTisi2I1hvnKRoGBHTjuRGpUZB+0G3MWkSvTraWoer5b/9zqOwqedHh
	 QTOU7hIFGZorKmYnU3FN4EPiiHsgd+jisowtzsokioBtKdMBO8nL8MOPQsDq2RXqxyVqh
	 8sjw7jHsZq/Oc7UDoQKfWvSBRuXndywQHU3JPHm4y1ik0uPQNoGw2Jxr7cTo/PjBF+Iag
	 d3IOfH9TjUA/Lp7nGR4GKeg0+Q0bvDkTAMv43DAU59dMNLixQ8YTIfbNr4Yh1IL5myUqx
	 VN55ukZvvrCJllynfWCNeYZa4iLyJna/LFg2d2YI7nDOkSuvBYB4qzsQXpaqGZmsENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZwlqfMb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7775606A321
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:45:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZwlqfMb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D31D1F01564;
	Tue, 15 Dec 2026 14:45:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345913;
	bh=5pIGtlbHQFc4uI6zw5xAdZhijYDuYm8lgHtFQnil6i4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KZwlqfMbJfvC7OdM6FXOGc3M9ao8b5RJvWxB5eSve6HncE04euZ/16q6smvFghqCJ
	 yAm+gjS61LrzQEsGfrtihhxk05L3hmvAO1i4b1ue2JQqk18GLFhMdDoKzFgYXMpkBH
	 F7uPaxz+6u1S4Xzh6pqFmuPPLjw9nfs8xKfcgtGd5k6Ty+QRha4tR9S5HKc5vP03Og
	 EbZvRlQ107892WV9aGezr8ji9nSRmgW16t1xoYCSxzvfhXr6ITYKR1Df1VcBGfoRjG
	 ZYGdZTqy2/4EniOSuRV4ugVriegzbNXHqH6G4vhXcF6Ah6QFBvFhHh3/ayUth4XukL
	 fCI8wKX2XFncQ==
Message-ID: <sashiko-outbox-270861@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 18/19] objtool/klp: Match LoongArch test fixtures to
 the kernel build
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-19-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-19-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:45:11 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] objtool/klp: klp_preflight() builds plugin before validating
  cc_arch vs arch
- [Low] objtool/klp: standalone tests exiting before setup() leak
  KLP_TEST_PLUGIN_DIR
- [Low] objtool/klp: unquoted plugin cflags split or glob TMPDIR paths
  in lib.sh
- [Low] objtool/klp: build_data_model_plugin() mishandles wrapper
  prefixes in CC
--

commit 770723fc93a09191a76fa35593bff020980e0e19
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Match LoongArch test fixtures to the kernel build

This commit adds LoongArch support to the objtool klp test harness by
probing the LoongArch compiler and assembler flags, building klp-build's
data-model compiler plugin in preflight, and enabling ftrace flags for
LoongArch test fixtures.

> diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
> index d07eb07d15611..1fe4edaff79ff 100644
> --- a/tools/objtool/tests/lib.sh
> +++ b/tools/objtool/tests/lib.sh
> @@ -35,13 +35,98 @@ OBJCOPY=3D"${OBJCOPY:-${CROSS_COMPILE}objcopy}"

[ ... ]

> +	if $CC --version 2>/dev/null | head -1 | grep -q clang; then
> +		# Find clang++ and llvm-config next to $CC, the way LLVM=3D
> +		# names them: /path/to/bin/clang or clang-22.
> +		cc=3D"${CC%% *}"
> +		name=3D"${cc##*/}"
> +		case "$cc" in */*) prefix=3D"${cc%/*}/" ;; esac
> +		case "$name" in clang-*) suffix=3D"-${name#clang-}" ;; esac
> +		clangxx=3D"${prefix}clang++$suffix"
> +		llvmconfig=3D"${prefix}llvm-config$suffix"

[Severity: Low]
Can this fail to find the matching clang++ and llvm-config when CC starts
with a compiler wrapper such as ccache?

When CC is something like "ccache clang-22 --target=3Dloongarch64-linux-gnu=
",
$CC --version matches clang, but cc=3D"${CC%% *}" extracts ccache instead of
the clang binary.  That drops the clang directory prefix and version suffix,
causing preflight to look for unversioned clang++ and llvm-config and bail
with a missing tool or LLVM version mismatch error.

[ ... ]

> +	echo 'int probe(void) { return 0; }' > "$dir/probe.c"
> +	$CC $KLP_TEST_PLUGIN_CFLAGS -c "$dir/probe.c" -o "$dir/probe.o" \
> +		2>"$dir/build.log" ||

[Severity: Low]
Will unquoted $KLP_TEST_PLUGIN_CFLAGS break when TMPDIR contains whitespace
or glob metacharacters?

KLP_TEST_PLUGIN_DIR is created under TMPDIR, so expanding
$KLP_TEST_PLUGIN_CFLAGS without quotes here word-splits or globs the plugin
path.  klp_preflight() also appends it into KLP_TEST_ARCH_CFLAGS, which
build_one() expands unquoted on every fixture compile.

Exporting KLP_TEST_PLUGIN_CFLAGS separately and quoting it when passed to
$CC would avoid both word splitting and globbing.

[ ... ]

> @@ -109,21 +195,53 @@ klp_preflight()

[ ... ]

> +	if [ "$arch" =3D loongarch ]; then
> +		KLP_TEST_PLUGIN_DIR=3D"$(mktemp -d "${TMPDIR:-/tmp}/klp-plugin.XXXXXXX=
X")" ||
> +			bail "mktemp failed"
> +		KLP_TEST_PLUGIN_OWNER=3D$$
> +		build_data_model_plugin "$KLP_TEST_PLUGIN_DIR"
> +		KLP_TEST_ARCH_CFLAGS=3D"$KLP_TEST_ARCH_CFLAGS $KLP_TEST_PLUGIN_CFLAGS"
> +		plugin=3D"${KLP_TEST_PLUGIN_CFLAGS%%=3D*}"
> +	fi

[Severity: Low]
Does running a standalone test that exits before setup() leak
KLP_TEST_PLUGIN_DIR?

For a standalone test, remove_plugin_dir() is only wired up once setup()
installs its EXIT trap.  Generic tests such as test-cold-function.sh call
gcc_only before setup(), so running one directly on LoongArch with Clang
exits via declared_skip() and leaves the plugin directory behind in TMPDIR.

Installing trap remove_plugin_dir EXIT right after creating
KLP_TEST_PLUGIN_DIR and setting KLP_TEST_PLUGIN_OWNER would cover early
exits, with setup() later replacing it with cleanup exit.

> +
>  	[ -z "$cc_arch" ] || [ "$cc_arch" =3D "$arch" ] ||
>  		bail "ARCH says $arch but '$CC' builds $cc_arch objects;" \
>  		     "the $arch tests would run against the wrong architecture"

[Severity: Low]
Should this cc_arch versus arch check run before probing LoongArch flags and
building the compiler plugin?

When ARCH=3Dloongarch is paired with a non-LoongArch CC and matching OBJTOO=
L,
missing plugin headers cause build_data_model_plugin() to bail with a
misleading LoongArch plugin error instead of reporting the mismatch.

If plugin headers are present, build_data_model_plugin() succeeds on the
trivial probe.c and this bail then exits without removing
KLP_TEST_PLUGIN_DIR, since no EXIT trap is installed yet.  Moving this check
ahead of the LoongArch block (and removing $tmp on bail) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D18
