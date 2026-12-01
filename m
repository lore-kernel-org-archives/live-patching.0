Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118807;
	b=lT/I03f0q3s+HqCWCy+MkUpFJgcB4y5hpn43LDPuNbOyWpeHeHEmt6M7jlNjdpVo2/MR
	 R3vVyW1+T+vKo+YzgNTW6hFvJhBDfqLf1a9mbEbA/CFaVETk1euutT6+ULXJMBJnx3PIS
	 v40b91v6s8dM52W3/qF0RQE8t4EjxiSWpohC6sBGr3UXKHjVIaqOUQgSZTJQiMKcWErhN
	 vSx6Qyr1l9rDy1utX9mkE9PydF8n0nkKsx658Slr2yCSsjwS5wgteW7YrXihhOtzZQRG2
	 fzm5D2KdIWePUmhY6oJhHsK8Mk1UKQYV4mbtdkAQKni0Scr8qblKQl+okWzCReAmRtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
	b=r3FPla8wZAQ5ZR//Tg7gmevqWPpFR7A85cjhG2UhM67alM3emXkkiJ5j7RCMXVCNjO72
	 0iE2GlOBu2f0XrGuRgGNVEaRe3gcf4a0SxEyxz2kAgnWGmD9uBR9ZZykUwJX0PFW43/mb
	 cuaHo3knCLq185oJwvq2S2VQ2W5GHVwfllg68q/iAYiaVP2UAAjGNgsKNnPLGIz9rYYRM
	 9dEV020ttFlfllUPH3kYOIWptVGRGSJAl/Yw+wuWBKiJJNoq8DzG1bKsxvM+E3aRVhndo
	 2OyXSfNvxexXAtxA/P/XyeekUtm4JFeAxZrKlzaPZfHn4YoAR9ZDli6HUYxJGe/nxhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UIV3lPvl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E885606A33C
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 09:53:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E885606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=UIV3lPvl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so97785495e9.0
        for <live-patching@vger.kernel.org>; Tue, 01 Dec 2026 01:53:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796118805; x=1796723605; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
        b=UIV3lPvl0aKh2UcVwOkqxrGoBV/3wjJ5wvmWL5Srfp4nnvVec3OP+6QHyexpRVJ7nP
         4ub45obHcMg6M5i6+Tfk8eX9fSPNzKps3QrQ4fz2HbywgllIq+iEZCGmisG1B/JSiC1R
         NP4SE+bjKr/0L3xFSPwlopph2M8n6OcM3lxzCYPyJPWBjqDi96VAiXcRSP2zh+u/qCcf
         g4N+w143KUnJjZZziIBYeYLwf7stwyKDLe8oFi4cBUpmNHW5ExzwzxSmpw/IcHpKTidz
         58Ldc91RGeZnlq29FaDKN938PHJ4oi5CTnqiuuOBocqH2gxiJhds76+7thmBoEVxZGgs
         DBPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118805; x=1796723605;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F3+h61AdUFZJ7Yyq3GhIjIMt0A7mkRcQVbb/tB4f1zs=;
        b=PlwR+hNEa0CxgOFMiVYM+5WBIKIk0XzAAs4lRPew2ukroZ3/UrK1iQT9Uc4lEDtdHZ
         a4ON6K/3ocezOa+EbvEOiKNvW8q+5Jm2cbUGWCAII6AeKNhMmyJuT3GoO4IQhGraxBTP
         xi+yv3/vULVlEKnoFngYIAJpjANiVIoCtFyxF/pF2M5S8tAWkrc89mNvpSQTbaOXhUFE
         0CegBB0wb8+qmgzYoO3l0i8hoVv3/Vntp1uKCqvysgpGzjwAc6RNo1F3WXO2XKjc8jNA
         gwjsfDyWMDqBpCLF+kGUaL8bbSRkluscpudXiK1zKv1LPUcpMSA+2+TGMW/VOPKCNRfA
         UoKw==
X-Forwarded-Encrypted: i=1; AL+hErFMrbdgXiZiY3/x/4iwQEoviIJ5Y6SHm/Dm7WN2KRCsBeff6/GsQ22pyx1gBc0y4EnT1mSyAM5hI5vL2Gnb@vger.kernel.org
X-Gm-Message-State: APuU4Z9o9zZ9kEsmu4NFJz7ZILJutHxZrwt0QxbAlXX0p3ng4TQFyBKg
	VIXervrdaZKgUN0OIv0p2g2pmStSFjQj133WM5AnhaWLvjQUZkZTJtUKHVnvpiJb7Rw=
X-Gm-Gg: AZFdTZdTSZ7Fq6VHVBEO82R40A+cch6nLCNPzRywP0FvwAL2OKUcOfwb3grC+taaSnW
	GcJoM0wmUvs97jJiiYsvWK+NtixgfqYMkw6mg2UfOjppT72FMSEYjNtOgYsBpSHqNARSjs4ruoX
	NsCVNAkkSWGzgkKVU8OiTkWzQTZqtPrREyTiJG+hb2TnRIDpTYde8KruH94LThlUy6xnbFfjD9q
	YSKYWw5x0c3K57qpkT8apNTPuP8hYIUrTntTso+Ovsszsy63Zefz3HuR30Xpd0DoMmFW0IQEd2+
	chkpvdA4NdDKmVUERPWbCVD/N2jAkh84ucbibm6dAHuI3l4VHHRWfDu0KLiRwPaJrOrnJ3GX9aZ
	VFDSym1dE8YYFgNhqAmmaBkbKi5DUPn1HHY9dCpe7S5RPt9HMFR3mqg968pTqEh2mSjddVoEXoN
	YXo63kMIMJABhJuJhEG1foOJaa8709n2ONoOtWd8pbYFvU/Xt8Ku86pbiqyU7K65aK4r1RP1jJY
	uU9bqd4KBMco3Up236fzg4yCDCwxVOyODWu/RBQZtBqPO8X9iywL8lqMOtbBhjf+mqtpi+b/Y1c
	fGIrhjk7ygc2EuHNTSbpQHRnq6ZWa6o=
X-Received: by 2002:a05:600c:8b76:b0:4bb:b796:66f8 with SMTP id 5b1f17b1804b1-4bbb7966874mr237708305e9.21.1796118805513;
        Tue, 01 Dec 2026 01:53:25 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb85399d52sm937572625e9.6.2026.12.01.01.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:53:25 -0800 (PST)
Date: Tue, 1 Dec 2026 10:53:23 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com,
	song@kernel.org, live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] livepatch: clear internal flags at init
Message-ID: <aw6ZE0nLOqIszNfg@pathway.suse.cz>
References: <20261123024000.15130-1-laoar.shao@gmail.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123024000.15130-1-laoar.shao@gmail.com>

On Mon 2026-11-23 10:40:00, Yafang Shao wrote:
> func->nop and obj->dynamic are internal flags. However, a patch module can
> set them in its static initializer and nothing validates that. The release
> path uses them to decide whether kfree() has to be called, so with such a
> patch the kernel ends up calling kfree() on memory it does not own.
> 
> Explicitly clear these flags during init to avoid that.
> 
> Suggested-by: Miroslav Benes <mbenes@suse.cz>
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

JFYI, the patch has been committed into livepatching.git,
branch for-7.5/trivial.

Best Regards,
Petr
