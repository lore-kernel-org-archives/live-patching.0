Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123092;
	b=swJhJ8oMtHEJl09HRL6cHjaa5+8SUOBJ4APgVv60oTpJWshT9Kdfln9e9RijXBJX5f3A
	 j1G3ZkXbEBFEwae/iv3B8nth9uZNJKMM13pOgz+x9EvU292ipVu6G+mx7KhISuGzGewgL
	 fMsJqhf531MLqJ1z/TOsz9+6SU8eAmuP5T0nmVrH/hkZFmSY5bfMh9VjXwcgEHnYZ0nm6
	 2vbQoSC3D596zK5A4VzpY62lFVcgEHLcfbpuIvmC2f5YjxLG4mWf5a8zHGpSV9kaZsJMv
	 5YKe6PTZ+EaJs1oo2XlyMCXExUe/c99XrTDmBEXvnkQkldKgtmUUMFKlXleWr9FjDOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
	b=tNphYJbVMuR+HoLGhLt0ZMP8wK8/+65d2EOyyzRP3NKBRV1P9fNBMmFG2h+DKseTcnG1
	 IPqtSQxiOyl4FnEvZmj7NoTj3amXcAVBBKZdW11xmLqiWJGTe5LM24ZqzfZ6FgDYsA+SH
	 qqUzsqIACoZEWqAJApxz+AXocoezKuJVUS/Vr6HPtMfZAOgVCxXWNjz0oej7ovRSW8rkL
	 KF09ubG3oCRr3PiqrBGBBuNafP0PDhVAG2gPql2S+Pr3/k01GphZWSfar6QjmyV5dZcxS
	 3Ji7mOG7sJJa6hYGdssZ+sv2Ymkk7MyxsoOKBfTKAIdOu/vrGi3FRZu08e/BOzFBV1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AC3606A32A
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 11:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7AC3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OYVgZp4c
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c154a41f8aso961183e87.2
        for <live-patching@vger.kernel.org>; Tue, 01 Dec 2026 03:04:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796123090; cv=none;
        d=google.com; s=arc-20260327;
        b=dNUjcI7HuWr9RwEDaIv0HdPvGmmpltxaxHhlLQSKgb7YcARJ1PoDytD3sqDhlLF4JY
         9Fz88A6eUy2swsUmZwwICX+8XHRQvb8tgK7l0tWW0oigN2Bm7ytptgbIkIq8mr+pKqbZ
         etUh1fsAkvNTelOB8SkXDYyQe0AXt7WgOO9Jp3l4cie65cdSUVM4YrbQd5cgH1luWwV9
         uFgDOrVfWWHvKordWK+25JlaiJzBaSo6zc5LIh9LGdjg8htC8WOXEGxrFXxlfKUvKNLX
         VL9fL7hXGaDqG0ZvRiW5vnAy392kkOa5erWyV2XIjZCYSKMggKpesDqSerGiRr7ZkDmr
         nVrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        fh=Kt9i9/KDWkBC7YsUsfW7P8cOr7kHc3M03Ub01nI5OWk=;
        b=DUh5PynaJrqRNO0qQuX10tCGfNSzbsrMlVDnGamTvF3CdY63ozqbcom1izntJoEm0l
         Pprfrzd2mqvubc9JIu5lGeMgUfXTjpbtwa0bt3Ct2pOYfHS6Wm7AXdlFZ4jtI0tmuThV
         by7ZS0rroPvlewW3CkDlMJRFvFpbTkEiUaMMhbLRU0/Vg0vAIMaBXfajYAs11qTKNuLE
         ZTeZnuK8psNNTiUOYWOiYDgGK1A04Fl0mm74cxXmpcaI1xpnmWkM1TMN1tVkoOqtqDEQ
         AQDGjAAfS03wrV92NHICXbNn7S6YNhxIkzkPYVw6+zQcq8B2sdvHyLucCqbFA4gFx6HD
         L0Pw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123090; x=1796727890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=OYVgZp4cuJ4ig8Uo6+UxEM+q/kS5nxFKioaaFBIVtLJ+ne6hLYV9AULi6L0hZlQ8Bf
         3nPExeXQ1BXO14rCRPy4eiQuFrrvbjKvtBgw0Xwx5mbw4+9Mtygi/AXtV6s0ERs4upCH
         Gi9vwmM6AmMUk9Q49lGTXhUB/NH6X5eoUDoJLKopKOL0JRD/evA/XswJMk5cjOHvGeWR
         2DoD5TPVbxlBrY9T9KJNfwVTlaUHyp/cn4ewmndU7+++SchWJCe55lv33dh7We5BX8pg
         KT83/lMZV93TZwA3KerSC7s/IgYTyNdj1UJIj7fgxAT2F+POgcX8J3CzP+4zAjC4UkOV
         KTIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123090; x=1796727890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwOhsBNNkbBcGI2eUOxS4qjg2dhhOP5D2xs7WepUNzI=;
        b=hMgewrjpBQ1xNzHgOrQdyyn3afaL6rGZ+b7B9ukFzYs2AOFx6mc0Y+xah8QBHiTO9Z
         OZ42RiVhIrMOGXb+csygoFFTN4HeKo4txxszUmxCrR0q9k+QEd20zDKcX4D9ySet+2H8
         Xmj2+4wR2rOO2a3SXFBryrUu93tqIouOpDel8Qd/+QN6k3juDvdz36s49eNkpLIrLRcm
         Ul1P8E9Vv8PITUjy17Lmx9mJ9vU6ir6YhQCDR6fWcK819KbiboKnw2Ulem+DwrHrizss
         OqMgysOxF82gd4v3WtoGxSxdQoZg/vhTctfxrSYML1jwuWnxUBeE71T0tXvZl2SOYFYy
         D07w==
X-Forwarded-Encrypted: i=1; AL+hErGwOZvddHkMzj4qFKCQJqXlP2ilIFoizI2LiiSYJSXUU4lV/DoTUDLo+6zzEj3sfI51JRq3TnBXrWKAto0U@vger.kernel.org
X-Gm-Message-State: APuU4Z9vjMK9KZ1cE7ccj04DSDMEkl/tYD0GGxeJrvrEdBiuZbkEJfKT
	H6SQQKcAs44UUN4Ih1u8gtxgMqNe7RdIByxMZRFwVYIT+Xh5wJBrYtlGk89pdvIDBbZm2WlFf9S
	fLdCed0Jeim+47BhRRUqyNFEydsw0o8w=
X-Gm-Gg: AZFdTZcJhwCoT30VtlhfMCipqfCNOZiZasiBUTF+4379dL753xouADXuUiieTYHvxEk
	ihP2N9Advu1vtNal39MRD5PsEdXt2K7ce2OpMG71+Ef+X/Fv8+LSAn8F+Wp3jIvZU2b0tLHXuMR
	pzmdSC5ZRsC3gMr0zX3fzAqvzFtnCEVyC4v8XIrOAstJZVDmR0pbOFUunqfrYASlVuH1fkDq0Kd
	YtlmdX8A4bZGWPC4GEgVroA8DN7RPJCgj/TRyWrA6TmRZAVlVB4+Go1olT0KOgRiSDhH+VIdHLi
	CSFna0JRHK4Hm1rBhcOnMu+WqJA3ZeY0MB52wF3Vs1XD66cUZZ/xo/1okTL8G3xUmnrjLAMddKJ
	5L7+lIGZM4ZL3NcGb/L8NMhzdqJlZK3J/Jh4wOQM5J+Bpe2MupLR8/L4SIjr7+jjEtRsnd6lYXu
	eXHeAGyiFBZs92rBLNHJTT+YR8sr+BAH6Sq1YgrV0nf+z1xzDVJCkJsxFwlKydzfekZvzjU1lGh
	YoPG3siaoEenwl/WYQ5Klcj9u+Rx3ucGHktcmp5J6uZDpIpjpxMP8FFMSlZL2Giy+LUzkJK
X-Received: by 2002:a05:6512:318d:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c1bc78eb99mr14314954e87.3.1796123089349; Tue, 01 Dec 2026
 03:04:49 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201042201.3199928-1-song@kernel.org> <20261201042201.3199928-23-song@kernel.org>
In-Reply-To: <20261201042201.3199928-23-song@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 12:04:38 +0100
X-Gm-Features: Aa3M54p7tteeQlmj0a3cSz_K8javV2rt3HujXKL8GOv6GvzWiTCBXxm-Y2L0tzg
Message-ID: <CANiq72=aHwWOMrve4AOH4Xef_fRbozuSxr+i6cpukX32ia7ahw@mail.gmail.com>
Subject: Re: [PATCH v3 22/22] compiler_types: Move notrace from inline to __always_inline
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org, 
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com, 
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 5:29=E2=80=AFAM Song Liu <song@kernel.org> wrote:
>
> -#define __always_inline                 inline __attribute__((__always_i=
nline__))
> +#define __always_inline                 inline __attribute__((__always_i=
nline__)) notrace

The LLMs point out that this would break, and yeah: this header is
supposed to stand on its own (please see the comment at the top of the
file), so if this would need to do something else (like moving
`__always_inline` out of the file, like `__preserve_most` which also
uses `notrace`).

Thanks!

Cheers,
Miguel
