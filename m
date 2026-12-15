Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797301455;
	b=wXFmnzqe9g1MEu4/uLzoFfHAM00TqQmsmBasQGemhIys7Db8nqOcshkZUdB1CRAqs+r8
	 S29yoOmKjxaJB+4tUzWfZSP0oot6KgSBo/IvxTfAV2NJdhGl3bqjAvA1xrUjdQUozoIku
	 PSAQ9DXIINUGryDng12Sd3JdHH9lykjOxeSHOLQBQL3AKC2fyJs5WrdimyYsGe0h4MchL
	 a+/GaVU1QC7MvheznmfLb5pjU6aXL7m1w6RecVAYaCIDxS/JhUl2a5eFD5PG8iI4lstaQ
	 nKBOIym29GBrcTMgxUCCcn6mr+Wb+SEStrzMlw4lEeTsNLhAs2KvftpDgnJmaVJxHXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
	b=ylItkEuI7FOksmcULZkY0b2LMwJCeWt+u0Icwc3sTrjREatsf3Q+r1RH0tyV8FoVPF6v
	 A7PRqLJW/OLTYVKAAn9XGH20MOtZp2kGOiX12j9TtDoa4p7cHc91Yh1zgfDzmYHSf97SF
	 68oxami29QslpgAZ2AWlgVLI/S3nvt+ohGvE7IDZ9uzpJ2d6uw66TmHTtEJg40X7A4VYx
	 MbjcrXCqUVc0IlbwUbcXJ1gMBms4wvW7bnTivFTHIkhTIkTqxchLuvc8cWIlVeioVAcPd
	 rtN/Q4ELa/o7/Ue/gQS6aowtjAaLkH/tuKSHqkFvt6X7vzimstOnMt5Et5bqfGQR9Sw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiuLesN3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D3E606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 02:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D3E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tiuLesN3
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68048ac7992so329293d50.1
        for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 18:24:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797301454; cv=none;
        d=google.com; s=arc-20260327;
        b=SWQOKLvMx2sIDLqLbTx9Zqpc6PRK4LTO1V6Yqk2S3ien/LD6Ppuc/Vx2MwHpE8bsg4
         sinUnEfZJ1x4NskNXjwFn6ubz+pZVlte0RhGcUxIKPzKpvjFv/QzpIFhb4Aa7osqIAKw
         CtnmoVfb2ZUozusXZjKFVixCKejyRFh+yh4ImlRPvNRhYjdNdZc1mQLt2O8vT02DIvUn
         2oUY+O3xavDq1WNEgLUABxBmbD27QSOX2g1wxWiq6KC2CMdk20CUD+ki66maDNF/nTHU
         0stNG2p+RPe6ODAjAX5aWiM5qEPQ6L2/X2CyPzqQZQ7YrLoaZU+N2u4rGYXdhulT7CrF
         1wag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        fh=TMsV6jjcbuulo1PyXfTcr5fb15q5kmy6/W4HoYiROyI=;
        b=p9BJHZ2Vai1zfFPhAmsYgjU5j0QFLJuvjRnTqov7DMixqSnFvDFX9Twr730RLL3QyZ
         4cOedaIqXC3fCBKm85AAdvwFosLIejFZ/ZPgiEefiNQotpwv/vnU8gf7oTTsyaOJvFWc
         E6qXH5tIVoib1dbaYhWNaZ6FK3toTJbqWrckSlnYKuUojtctIUusCU/4wgH3FEZR0cUY
         PIoulpob93OCWLHHegq9Igc3Pj+zWSkJlOzDvq7eXOeg6AVubt0qWK07UhgB5dA5xELs
         8BmUVhkIUCWB7kxJTW2D5qtrASqqUM/HOJdLTKJVdQxHVCeBpwUmQy6N5XSk6jwqjjse
         NU9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797301454; x=1797906254; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=tiuLesN3D6RGcHpMRlqWrU0HQas8kAQsIJKNBdJoMyV8MeLbKBPs7GtSNIXkrMzKAD
         eXep1x7LxH3+TfsiYrtn13DxS2KfVVmEYfhRIQa3i5XTwM41JCJvO5xDOEalzZnlopQG
         GRSZ6imxWQyloo2pB5H2AvF5Y6x7Z2W0MyuH8Q53E3xcRK5K4btOwt/tFNp2rXv9esG0
         JnfxHRxV82vLWXFuxbJUkKB0VxBFxH2ojVel1gjD+D9xywDbiq2d4BNTSt4fq5I+rk+p
         oATvN49e2suTtzZVNrMto2OmH3QKduAh7GQOdsiO+ijBfu6qPbz3vSAiEEwSk02+Ca3p
         8UwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797301454; x=1797906254;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V42L3K4HUcxa9n869X49joZIeJqoe+wCE7LkyviOhE0=;
        b=hULtUOOpZvhcrvKLLN0zcJciXYNV+maSVerFM14h5vYpOEh9+RG6X21ib2NkSnuzda
         0FgKQ1Bmx0uAij7xcXDR0baRdQt0s32fa7eoy8N2OV0ldsTShMxlMipjQY00E1k0M+Ua
         iwrnaZR/WONe+13Mv0eDM6A+xrq0zt2LKOLCydMgvZDAGOvqmprfJZAORUGIoMTQgZr3
         48MJ7KXPmWjYeWD6GYKnr5BhZFDK13HgDlAYgZxnE72y5wJ1OtHSMetTLH9h0WU/PncL
         MtGMKPUF5LgO4t3FZaYgcqBtuKBQYF/2Id2sAT6083Zw6tA5IwkVFo/uHhGH7tndTuuF
         4F/w==
X-Forwarded-Encrypted: i=1; AL+hErFubJXADBqiD4RTdpZ0Rzu6F5BE5oP+eWBG8hStPM+yEQIpp5xX+Igai65OLcICmcyh6J/inZRkKeUsGAOr@vger.kernel.org
X-Gm-Message-State: AB4q+uGcUv7KvXPBSgdZrRl1s7LzYt4YnjMeU4fLhqVQ82vS/5Yt5WGr
	c+sMbTitqVprW96KBP4wVQjrzyCHF0lmx1j55ubHjgELIBvRdI+BicsNMvylp42v6+O/1FZFQzM
	WxrhMz/Y1uLnI1EAne/TjGg/FVWQlKydYMfQWjp4=
X-Gm-Gg: AZFdTZfk9dbohYIT2RbUeRn2vZPzhkJA4VKArPib+ns54MewI0mE461+ZaVyuCBy+zr
	H1i4h4lTJc82ynoWZWoXAYLjY4q4izFtnvfJtPF89VwzfbXEE+KXOZoqObBEDJ2tQ0jWAFEljxx
	2pf0pbpDC62uSFzknO6DPUouOrN0d1C53kCrJv7U77knvByFd9+EMVddQrdNNJfVeAVVI8PrbKs
	h7X5dx73VYZY6DbHy8TnPoAt35JC0UD5ZiBqw/ANJGVyjCZlgKk+mKoISMWVXX08Sx9oNjW61MZ
	x3SUOQ0hL+vyeWjZo46/gHstugedhMBq7gXMtUuEtoS2SG7MH69cOvI4ZiRSOSjBRfEw8cd7GRb
	j7T3Lg4TqzZUv0lDjObV7r/+4FeaCRyshRpHSfQ==
X-Received: by 2002:a05:690e:1383:b0:67d:b8a9:2575 with SMTP id
 956f58d0204a3-68067dc6783mr2595257d50.30.1797301454290; Mon, 14 Dec 2026
 18:24:14 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126105325.2521938-1-luolongjuna@gmail.com>
In-Reply-To: <20261126105325.2521938-1-luolongjuna@gmail.com>
From: Longjun Luo <luolongjuna@gmail.com>
Date: Tue, 15 Dec 2026 10:24:02 +0800
X-Gm-Features: Aa3M54qVcY5dQI1gK-dAqVDaTOxqC6w3mipipTgLAnAolo8KAI0odqipIE4HlMo
Message-ID: <CAKL4jwVsRsuCM4wQ-wWvAaMu5xzAjmgfitDTaxTQLGNK2=iQFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] objtool/klp: Fix the offset and length used to read
 SHF_STRINGS data
To: jpoimboe@kernel.org, peterz@infradead.org
Cc: mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org, 
	puranjay@kernel.org, nathan@kernel.org, ndesaulniers@google.com, 
	morbo@google.com, justinstitt@google.com, live-patching@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Gentle ping on this series.
