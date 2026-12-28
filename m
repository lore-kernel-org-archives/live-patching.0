Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463219;
	b=TbiZtdjIxUzYLYWbBZ0R+nWHHS6gYHsM+CRVhBHrE4QE2c5WllMlkpx1C9QGYZy/5FB6
	 Lw0FRxLkyJjr16rW7FQ7Sq9vvfNMApWOa3ScOzmie3r/hv+OrEjkkjCHhpFqOBbxOOKii
	 oOrS4CsQPNv9dIaSbD8LgAguUbjfkbwdlGazhmiGl7pqa+Gz6UeBhusa4wNwKen65mQgz
	 smxse/bQOInbIWTABH9N5+pom/KgL39H8f8KTGrV/lRzuK+NueJxfZ8Z7EvPi8T8cJGUc
	 rz/PNqA3w9GeepXV6ZCPry/z/NKtXrjqF5vzdx6NP267MmGj9zRGamV6mWsvA/DvaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463219;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wf660jjuk3WhGR8i6yOUPm084nx2o4hcWgErpfSddmk=;
	b=D5JsGgQisYYCC6lgLGq/RhlLKJAVutp0wZ6ljdLUfXGxBE7JUrD/kg6g2eA1bilpKLSM
	 oxrXTcm0ts0t9HTbbK/pmI0JXZ21X4fPovKegHfZ1pqyJgmNHrOvhjiFc7KGkmV6T9j67
	 yh5FDjj8aQqoy9G46+1vg8IyGqlzA4GLxolKzu/0jbXJUtp53qO0DveWGgsWAFVIKRWyT
	 QG709DapfnjV5UczAmEX4QrZw0XiTa/1rgUKLJY3sQN1Q4DCwR10Suwvhv6aRmN/AxTf1
	 r5+i4WcXFe8k73DDOTZF+gcn0pfD3DBoUXKVXvWClfaCH0XgZyQqPSMpfi9E0OpkO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4nv3ybA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC3F606A68A
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 13:06:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4nv3ybA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0374C1F000DA;
	Mon, 28 Dec 2026 13:06:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463219;
	bh=wf660jjuk3WhGR8i6yOUPm084nx2o4hcWgErpfSddmk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S4nv3ybAKUSv7OmLMMqcsu6fg3ETBfXvT1fjW8scy7XaAjr5oT+ZX6x/Z+qlZLKg4
	 u/u7qG7v8gQjRwZ0smGfBG8pV83VXqUBhzP9hOTu7acbF7UzL9LY9Lhs8kGV57E7eH
	 eY7WBFJb7mi2ISrZfNMc2X0xBL6RqMzSweqi62kKcsjgYnMNgyYSMUjdXQQiqyzCGR
	 zGrH1QP0nyUDumSqJdi/sGTWfrxAdqN5E6KK5ztI8napYFeWfca6I+c4xCjocGLoKX
	 u+JQ2q43CSx82Vk5APW0ZCOtpUkWJoVOFvkrN3DbuAkGmuyXwKVsAiPCxaco2mUpP0
	 z+8UOdP5eq2tg==
Message-ID: <sashiko-outbox-290422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 9/9] objtool/klp: Add test for PFE relocations
 without a target
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, jpoimboe@kernel.org, puranjay@kernel.org
Cc: peterz@infradead.org, joe.lawrence@redhat.com, song@kernel.org, mbenes@kernel.org, guodongtai@kylinos.cn, live-patching@vger.kernel.org
In-Reply-To: <20261228125043.92863-10-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
 <20261228125043.92863-10-dongtai.guo@linux.dev>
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
Date: Mon, 28 Dec 2026 13:06:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool/klp: test-pfe-no-target.sh fails on GCC without
  SHF_LINK_ORDER
--

commit e30d8a0ad592df6537bd59cdf774c7ee62a502fd
Author: George Guo <guodongtai@kylinos.cn>

objtool/klp: Add test for PFE relocations without a target

This commit adds an arm64 objtool klp diff test and fixture covering
hand-written __patchable_function_entries relocations with R_NONE or a null
symbol, including a mixed section with a valid entry after R_NONE.

> diff --git a/tools/objtool/tests/arm64/fixtures/pfe_no_target.c b/tools/o=
bjtool/tests/arm64/fixtures/pfe_no_target.c
> new file mode 100644
> index 0000000000000..a6abef2673475
> --- /dev/null
> +++ b/tools/objtool/tests/arm64/fixtures/pfe_no_target.c
> @@ -0,0 +1,61 @@

[ ... ]

> +asm(
> +	".pushsection __patchable_function_entries, \"aw\", %progbits\n"
> +	"	.balign 8\n"
> +	"	.reloc ., " RELOC "\n"
> +	"	.quad 0\n"
> +#if defined(MIXED) && defined(PATCHED)
> +	"	.reloc ., R_AARCH64_ABS64, added - 8\n"
> +	"	.quad 0\n"
> +#endif
> +	".popsection\n");

[Severity: Low]
Can this hand-written __patchable_function_entries section merge with
compiler-emitted entries on older GCC toolchains?

GCC only emits per-function SHF_LINK_ORDER ("awo") PFE sections starting
with GCC 10.1 and binutils 2.35+.  On GCC 8.1-9.x (within the minimum
versions in Documentation/process/changes.rst), the compiler emits plain
"aw" PFE sections for target() and added().

Because this .pushsection also uses plain "aw" without a unique section ID,
GNU as merges those compiler entries into it.  check() in
test-pfe-no-target.sh then fails first_pfe_section() on every subtest, and
NONE_NULL_SYM and NONE_DEFINED_SYM no longer get an all-R_NONE section.

Giving the section a unique ID where supported, or calling probe_skip() when
the toolchain merges PFE sections, would avoid hard failures on those
toolchains.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125043.9286=
3-1-dongtai.guo@linux.dev?part=3D9
