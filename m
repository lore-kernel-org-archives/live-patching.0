Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345356;
	b=wcAvGDGv1FEvbwB9ObHHGMzxINciK5D1hPOLlnixo9DkqZJ78DvRv4HrTVFUEXac0Qsy
	 oN5Y/Z1XSo5WqTqUHtbxyNtqn/QbCayamC3z2n15aikvFxkS62cSiE57hqWUXadWflXo0
	 UV/bYdjhrHdHAtkxJFmJ7r9FzBrs3jhL7piEsgxBkn2Pmj7AEp3hr7IXT1L/Xp7Z1GdaI
	 7EYzw8IMmn/wqKzUmtkaGcuY7MkPco0ghZpvE/UO+QQ9sZFGquCS9S+w4kUYr0hCYb1fc
	 WEDl1rSG3FlNYNPPbS/zwd4RCKC0BBz4BmdAULSazuhbShGIbJOjTBBXDwf6u1yKCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m0UmVa5jvTUeDhKPNukGYse/glGd53/k2SbBEvf3IDk=;
	b=A0gzvh9ec+Fftssj1dU/j3Bb9NqYOvuwkAYHqQI/rzWdKKF/aGtkE17yXQDqbHWCjeal
	 kNbbeK6Tgwg36jmXok5dLT9/7Soh2jZPEp/+HayPL9W2YlsIKxS4QmIbB179oo4ys7KN7
	 A5dAnFFd2/c1IGE80cnjzlTYIGovIqfHT96UUGbyO4mKt5wb/w90QaMj1NiPEaojxNqai
	 Bvu9ZRHkDul/CRJ2RfJQ/rS6Es5w2qCltisQW7Jslca9M9lizj1wz9V0me/X3RdTPbW0V
	 y565xOinlF2ZYFRcIZvakNU6XyM3Etg2CDIBE/Qp0Zq9lXNJWXnQna59Lja3CmR29lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEuwMiy+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B41606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bEuwMiy+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775661F00936;
	Tue, 15 Dec 2026 14:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797345356;
	bh=m0UmVa5jvTUeDhKPNukGYse/glGd53/k2SbBEvf3IDk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bEuwMiy+fhf3JAVpnRNu81mtHhvxr/jeAEWzdWp2HtU3cjo5D+QS4ms6gAu5d8NTa
	 3ujPHUIJhuQf53nscF1An9Xy9gXHBs0oWXG/el6cooKYF7bmv1VBhltmc0Iob97ltB
	 OUZFaHb0A7jVQQ/qPbalKq4QGBGMmn9kGnAEIgIA1MM23IHF6adMknP8YXktJQNpUf
	 EAXhYzTWJxWrlou1QsLZuUNr9m22yxhMq+7oTueCSl/xNM5RTE9XHqtpDrpVvcf1NO
	 KXxxewV0ESMGlWJFItW2iI/TKF+44TtdJjEr1I+Wepgr+ghqhuWhPFLs8Y8k0iaSMr
	 weezfzQbiC//w==
Message-ID: <sashiko-outbox-270833@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/19] objtool/LoongArch: Enable inline alternative
 cloning for KLP
Reply-To: sashiko-reviews@lists.linux.dev
To: "George Guo" <dongtai.guo@linux.dev>, chenhuacai@kernel.org, jpoimboe@kernel.org, peterz@infradead.org, jikos@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: kernel@xen0n.name, puranjay@kernel.org, rostedt@goodmis.org, ardb@kernel.org, nathan@kernel.org, nick.desaulniers+lkml@gmail.com, yangtiezhu@loongson.cn, jiaxun.yang@flygoat.com, wangrui@loongson.cn, liukexin@kylinos.cn, guodongtai@kylinos.cn, xry111@xry111.site, wangyuli@aosc.io, live-patching@vger.kernel.org
In-Reply-To: <20261215141916.16384-10-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
 <20261215141916.16384-10-dongtai.guo@linux.dev>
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
Date: Tue, 15 Dec 2026 14:35:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] objtool/klp: clone_inline_alternatives() breaks on LoongArch
  .L* local labels
--

commit d825b956fdd2ac87272c87ddfdba429bf01f6eaf
Author: George Guo <guodongtai@kylinos.cn>

objtool/LoongArch: Enable inline alternative cloning for KLP

This commit defines ARCH_HAS_INLINE_ALTS for LoongArch so that
clone_inline_alternatives() clones inline alternative replacement blocks
emitted into .subsection 1 after a patched function.

Link: https://lore.kernel.org/all/ak7QBSm3mmDlB-4u@redhat.com

> diff --git a/tools/objtool/arch/loongarch/include/arch/elf.h b/tools/objt=
ool/arch/loongarch/include/arch/elf.h
> index f3df4d02fd850..a1b7a4deab4bc 100644
> --- a/tools/objtool/arch/loongarch/include/arch/elf.h
> +++ b/tools/objtool/arch/loongarch/include/arch/elf.h
> @@ -58,6 +58,7 @@
>  #define R_TEXT32		R_LARCH_32_PCREL
>  #define R_TEXT64		R_LARCH_32_PCREL
> =20
> +#define ARCH_HAS_INLINE_ALTS	1
>  #define ARCH_HAS_PAIRED_RELOCS	1
>  #define ARCH_HAS_KLP_GOT_RELOCS	1
> =20

[Severity: Medium]
Will clone_inline_alternatives() break early on LoongArch .L* local labels
before reaching the fake symbol for the replacement block?

tools/objtool/klp-diff.c:clone_inline_alternatives() {
	...
	sec_for_each_sym_continue(patched_sym->sec, next) {
		if (next->offset < (patched_sym->offset + patched_sym->len) ||
		    is_mapping_sym(next))
			continue;
		if (!next->fake)
			break;
	...
}

On LoongArch, .L* local labels at the replacement offset are loaded by
read_symbols() before create_fake_symbols() inserts the fake symbol at the
same offset.  Since equal offsets sort right in the interval tree, the .L*
label precedes the fake symbol, and is_mapping_sym() only skips '$' symbols.

clone_inline_alternatives() then breaks on the .L* label without cloning the
replacement or setting next->unalign =3D 1.  clone_special_sections() later
clones it at a shifted offset, causing recompute_jump() in
arch/loongarch/kernel/alternative.c to patch wrong targets or hit BUG_ON.

Skipping is_local_label(next) alongside is_mapping_sym(next) in
clone_inline_alternatives() would avoid stopping at those labels.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215141916.1638=
4-1-dongtai.guo@linux.dev?part=3D9
