Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797278212;
	b=jeZYLHBcJqBYEKEQKKt+WYH32t3JeV9ImBEH/Hq8X3YhM4n1aH56KWKJW0FNib+yJfkl
	 JCV6BzeJgaajN1CUvTw9Nl+ihn/6i57aZkWqYr9Wj4l3yDGMF8vZDaV8TBz4yhBYhqTRQ
	 RSPIsTIrk1rimdXULGzQr70mJ48pZvX8La8RNWUbKqwao/dcn59THGEdo9bwmGO+yjjQ4
	 dXhFcfS6DAdk9HwKTK9S5xJV58HVsY8pWSp/ttDQv22jhg8tL1Y1TB8LSpoae3Locs3JG
	 ePP/IfMIxADfXfc9OuO856Kx3oBh/uPD0YRYaGNPHjlv4DG8r9YixagVTrg++8ez/qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
	b=bQE000ne0vZySj7cwE6bI4zgRHJu9ZbLetrysPrxOqYbauwJTMt7etJBO/K3uu42sz0n
	 Rzo/DnkI9+L1dY2XYmTbB5jthnJwDNlaMWtRY8jR6tM+PVd2Z+qmtlUzzbJRei0HAqsF5
	 lBO1u24xvrOoA5KMN+DOxGi7GNEwM/CKduRSj290qh+wqzfPl9MuZi8i/R6Pq/Jf9s6Rg
	 LgDJadYyjET8yjK1Q9IDz8Y0PH67evgyK3jb9TqfoEysJ6dUmLNqu/q/RVVcsuSt7UDdk
	 iUIQ8COg1h/nasbQyutHpvM5ofqiIi5EPdgbKg1N2oAUdwKrZOp6/GKiI1CFQaYLdzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoLqMGoS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C54E606A331
	for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 19:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C54E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aoLqMGoS
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2797949f8f.2
        for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 11:56:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278210; cv=none;
        d=google.com; s=arc-20260327;
        b=B1CvxOu9oS/tIB1aUj1x+XE4ohcc2s9EI6c/uE5kgcAjKXGB+jYHRWUpNJO7se7A+F
         qRplAA5ZVHPzl3TVuegDVt73/sDhY4AT8ea+HjnvdN4CE40qS/l/eTv3ibVDHetLekCK
         8UzTjfkBnwoCbJ7CUcG9O4DoyC7zUgEN32fw8P4mXJ2nItzi6FUDT0oTozVEXHSuFMwW
         J6Ytd4234WbjN8Cdgzp4Ssa43cVTuNkDVjlH//pcagTp9jL3+OkwoWoi4rfgcxCeNoi3
         zd8ss/5SdfWj+Lx8tYg2CCnb5KYfwubraKukdkKF6Z2u87W+cTlGprzzeMRr8QG2HMvP
         tG8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        fh=2Hnvn9zybKFBEII1PcTLW3L7ht+1DsXXmonZMFIYmm0=;
        b=p3s6RloL+Urnq5/+w4hzeXujVm2RTg7XzKL4Vtbyr1OqXLn3KjbyBcrM6YKG9Y5GNv
         xKQMkEKeMjpZF4zatxOcu8horX5n5CRgh+vkQUyCEbNRwMjy0K0TPfBFEVaN0o6368P4
         D3tbj8rL9PtPvoWzMCimgahfLrIs2dum5qyEEKPa1Y3leYVy7TADOHzav/uUMhiMlDW6
         eggmeDMJNm2uxA5xJavi0dECSZ19vGlVMmExIHZmDoPXoAF0rwDBliM0LQtGPaWjlTSQ
         tSqB/qlkndOpxmpHGylrm2AAQo4TL7BNsJPSpQbas80menAWtsD29kIpic8VbOmXft1r
         XPGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797278210; x=1797883010; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=aoLqMGoSuLyHHjSMHISXwaRj3fE0DqOh4DiX52OD5QUFHZIWU9qPRm+uBD0xl5zSL9
         M2ViTpnUW4+BlBzrJCCCp05wg5iS0mNTgMoaFyVQKSbXhdTSUSsEilFn4yAKYxsUJbPb
         NoCHVU0xrxd0Y7FZ8SZu43pDnKC7tCjU5sWADjC/tkZ+dA+O2j+43p9rrmQ5+vpfu4Je
         qNfyR9PIehdrSLALMf19b55zIzyazJN5nBqtVqEfJMnH2saVY2aub784HtncMBv4r6ej
         n6WCeILkMZOBBUnWKXduY5zSuG6zkz2bi86ecvYw77e2j/mva5w7DCmIPpthjZReDEF2
         wUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278210; x=1797883010;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qipcRdvYTxYXtZqvfE9kGlKoBbnCoy35AwTsm7yfTBY=;
        b=hVgYRPZfgS/nCxK2yB82ojX4wT9Tz1C7WGtijF77ohM8p7h8+wKWIl1Ltu9RQIv7uZ
         llqy3QSX3Bii3U0w9CbWoXJvjsk/tZ+5wfs4x85YwCWdDFKZ7l+H12OX2e4460cU9tZ2
         5Qw1NPA1LXL43uNjVJ4FOWisPTVT8mVmpDYjlkOvZ9vcir9vuyG6U9Gu25h7MLqCaIOr
         yVf7wKIbWl9V5mE3/c1TDkc6uEpVxPFk+jhx/h3WgE461KQJKDJH9Rkwv6RRG587dSfb
         wiIwblaZx6TPMdMcYcA+BWDRfczsSOY1MAw+Kb7UqcLQaDDbK6Ul4XSJDn558CGeMhSu
         ONlw==
X-Forwarded-Encrypted: i=1; AL+hErEGyS8dseKQbpLf4By8Yr3Ot63a+zdOnOGJl5SW/6YLnFBC0Vsv0DgeM1iKyRVW2phQzyux4U0pP0SsL7Y9@vger.kernel.org
X-Gm-Message-State: APuU4Z85mcAvaQf6/rFXi0Ngc3jPvoQCW412l2CoLqpk1GnHzv2WSFRF
	JwgTWN0BgkWQpBQzwno8Rmtjz1QUftURM7dv3PiedBThccvzhqLgJm42YLjPFNz3FDQinU1rBoG
	uI7bw9c2BWN7IfSc2XNvAVwYIBgZeY/+90pS1/Dn9
X-Gm-Gg: AZFdTZdFQxpEz7PRMQYWk6Nn/BzZlngt6WOXHq37TksZcJrqezphzbAyUS1IaPI4Pwp
	7evymiutwabXaWrzrXBg3IJ/+cnx59aShMXTdB2TVuqx3JT9/FnxFP174CfUkCDfRvnt9wQyvke
	IoG247f4ZrChnDJa9iG95DOKzzDNwS7MaVcFfkGmmYrDFUiWNg4/IYO0dPPNo4oBOhbe1q9OXdP
	BKjHtrWJzs1M+kFzbjg5mUdcEMklT3JFAmb0XFSQ2IdXfvWftmGSIxDur4wek8SrsBd+T+t6vjN
	BQkdH4JYuQ4g5Y/SaPeZRxv/LJewz3UlFlZCVpx/IT+556RJcvj5A2ufTpOIYaqUonb5GCI7U/t
	Gbp14qCPr3UhwJWsug9AKju3CNe5TCRvCqes1uKH1wfCLUBClNcLhLfuVzaRQONtruboajXemcb
	dvsNmzoPFYyY1TULoGTmApT5LxNzvCmeT/RwAFCnVh3o8tFe84DBHxhmAJlUmd4f0jxn9qHhgFl
	raYYBKpZPxM9YuhLv+EevN+765sxLsUkOu+FOs6grc+2qOGhodBYartyL17ths=
X-Received: by 2002:a05:600c:3f0f:b0:4bd:8835:d13e with SMTP id
 5b1f17b1804b1-4bd8835d255mr39712795e9.15.1797278209171; Mon, 14 Dec 2026
 11:56:49 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214193703.143922-1-kas@kernel.org> <20261214193703.143922-2-kas@kernel.org>
In-Reply-To: <20261214193703.143922-2-kas@kernel.org>
From: Nick Desaulniers <ndesaulniers@google.com>
Date: Mon, 14 Dec 2026 11:56:37 -0800
X-Gm-Features: Aa3M54rTNb4n9FqpypZ0QfHD8ygeCgC5FQ_eF5xp30XAzH0ev3XGyF3F8hIN06s
Message-ID: <CAKwvOdnjOJwdMn1x392u_-k+khRumQP4k9r-TUzOTqpBbkFFxA@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
To: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	Yabin Cui <yabinc@google.com>, Rong Xu <xur@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:37=E2=80=AFAM Kiryl Shutsemau (Meta) <kas@kernel=
.org> wrote:
>
> Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks

Oh, hey, we have a patch out for fixing that.
https://github.com/llvm/llvm-project/pull/237893
Please help review that; then we update this patch to have a version
check for fixed versions of clang and link to that PR from a git
trailer.


> them, but only after demangle_name(), which skips anything that is not a
> function or object.  When ThinLTO promotes a split function, its cold
> subfunction foo.llvm.<hash>.cold therefore keeps the hash in its
> demangled name.
>
> That hash changes with any change to the translation unit.  The parent's
> checksum covers the demangled name of its cold subfunction, so every
> promoted function in the unit that has one is reported as changed.  The
> cold subfunction fails to correlate and shows up as a new function.  The
> livepatch carries functions the patch never touched, and if any of them
> is notrace, klp diff rejects the patch.
>
> On a ThinLTO kernel, a one-hunk change to __filemap_get_folio_mpol()
> pulled in folio_wait_bit_common() and do_read_cache_folio() this way.
> folio_wait_bit_common() is inline, hence notrace, so the patch could not
> be applied.
>
> Mark cold subfunctions as functions before demangling them.
>
> Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()=
")
> Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
> ---
>  tools/objtool/elf.c | 30 +++++++++++++++++-------------
>  1 file changed, 17 insertions(+), 13 deletions(-)
>
> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index a791f4ea6ec1..9bbdcd87d6d1 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -538,6 +538,23 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>                 entry =3D &sym->sec->symbol_list;
>         list_add(&sym->list, entry);
>
> +       if (strstarts(sym->name, ".klp.sym"))
> +               sym->klp =3D 1;
> +
> +       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> +               sym->cold =3D 1;
> +
> +               /*
> +                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> +                * breaks several objtool assumptions.  Fake it.
> +                *
> +                * Do this before demangling: demangle_name() only handle=
s
> +                * functions and objects, so an STT_NOTYPE foo.llvm.<hash=
>.cold
> +                * would keep its TU-specific hash in the demangled name.
> +                */
> +               sym->type =3D STT_FUNC;
> +       }
> +
>         sym->demangled_name =3D demangle_name(sym);
>         if (!sym->demangled_name)
>                 return -1;
> @@ -553,19 +570,6 @@ static int elf_add_symbol(struct elf *elf, struct sy=
mbol *sym)
>              strstarts(sym->name, "__pi___cfi_")))
>                 sym->prefix =3D 1;
>
> -       if (strstarts(sym->name, ".klp.sym"))
> -               sym->klp =3D 1;
> -
> -       if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) =
{
> -               sym->cold =3D 1;
> -
> -               /*
> -                * Clang doesn't mark cold subfunctions as STT_FUNC, whic=
h
> -                * breaks several objtool assumptions.  Fake it.
> -                */
> -               sym->type =3D STT_FUNC;
> -       }
> -
>         sym->pfunc =3D sym->cfunc =3D sym;
>
>         return 0;
> --
> 2.54.0
>


--=20
Thanks,
~Nick Desaulniers
