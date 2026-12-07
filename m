Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649240;
	b=HOQYvq9midt//ycrPl0FoqHaZgq+Spj9fGEfTtcMBIKe9a9BDZ/36yk+z7ol/5Yf7gsH
	 vL5X1FdboJAocpuiUcz31MYZDs2ejLWeuvgC5p4YEsBPSzfz+KdjmfKeyfm9lK7GNwkSH
	 PfwInXVV71nAHRcrG3cSaOaCauNcddFwpdNqdWaJSP8gAilkpDj+KO09EestaUhRllBMz
	 MDEgIcdyWJCya2NEMPoVPkIyc73u0Ee5acPxR7Naz1Lcwpvf/MO527oab2ssBNq8z5qZv
	 4Glj+RX09i5PcQpALVd1LD3gn8zeYsWgdKa35yncZneH6+y5DTVA2aBU2HC5an//UZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
	b=J3qtlTn+vIsC9o6A2+MhACbJEyeKHCGcM52LAqTw/qbTdVqIpJgO51SBzk5bdsCRBJbE
	 j+kokm9MVwKdUjHbWDhjfhWgHsDz+whRQTLQgVh50eLlhqkfNLYxmN96Kp9vhx6il0FG7
	 vc2dvE6IG9afxxXoHbAXgsdcWkn6AVwSGjpfV8pUJQVdFZG1FF5ROV9E/xE1zZkETVqPc
	 SPwyatXFsm1vHpAA1PJXHZSi9Olq/K0FWhxctzk8eU6spdPehH57FxGMloIKd0iwyIOTi
	 GCNfWLOn8GT1s10b3++ABHgLPFks7/d5H8wTvpc+QguFki8hI7NfUMEWirXXDWaeYBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f3MRGcTk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940D8606A31F
	for <live-patching@vger.kernel.org>; Mon,  7 Dec 2026 13:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940D8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f3MRGcTk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2772496f8f.3
        for <live-patching@vger.kernel.org>; Mon, 07 Dec 2026 05:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796649238; x=1797254038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
        b=f3MRGcTkDEJWj+hxYwZzD3LieUzeawR2sAyZz5tAg9plwIqoFZ9s955ltJ4++IBYzs
         +ytQWK7VtE56tGbLot/uhWSoJmSZ/7WdGDJaxA+yyNgoUY1PmGu04lOuQvq1keaHaYUM
         Y4x53IuNYd1SXbuOUPdq1KT1UXpgi+3Jyt+bta2g9qASpvu374YZEwBAhQMCG6WEQzMX
         VaZWlbeMHkscH/iW2NwdJp3hyggsKNBEVz32MG2UZXnrFQNRg6Rlj8HMAaroRzzGlJg0
         tujl3wgeNCkpzML69v4Wcho2LK0kamoeovTlJKmLLK1vL9Avf2flRNvR5MisVUX/Rm+v
         0uoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796649238; x=1797254038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aShVDij7jBC1WXyjzS0/BEI2COGG2nYSIgUJz75nn44=;
        b=VMMMMusK2hJafDWjRmPlmkOQYz1B2yEbT2AYuLktUZHSnpMStiCwq/659Iuecf/TiF
         K2ntrQHn8M6L2B65dVbHuTL5ia8U6ljiimNyD0WtlR+ePLTtoIsP1DeYvwkID2+0lW3Q
         uwHuQ48172+PaJEx6h+WtU0zNwCQzfud/ImXDIdPMi6fK0KEg/P5vKhdjmOHvHzEjTJP
         X++oFq52exLZ06nGCSj7E0M4tqE2ykM8U8bKfPL4cFtG4jH5fRZ7nly7oejUhy65iqkd
         UoGtv+DtMcNj8Sy0oSsYfb0mKn/hhKwuhBOqcjfcdkWsjiNPp2VOyVLLI4tzcQ4MQx61
         GbiQ==
X-Forwarded-Encrypted: i=1; AL+hErHwj8JafPGyZTAZTd16k35xlOEtY45wKWlcpAYCzV0PJ93cHKjYXgt0yYOPCUfNnIMPrJqUfKhG2V4EtVCw@vger.kernel.org
X-Gm-Message-State: AB4q+uEcogfzebN2VwACuu/4aLz4Uwfpsto0s14NtjXAEuwkGFlT7pMj
	rJUJs+AP7V39wkHgkmzF/bkhlrax5319OiuUYuji0+USxngSWUtJfxtk/AImuk9X/U8=
X-Gm-Gg: AZFdTZfUjZbTOJaeOWQq/PHiNhpXGUEmavoR/pVQAGLmCyOZO4m5ax8bPHg2/uZv9D9
	1Co8u0/37oM3zBKfnEkNwDWXJK0NcslG8/xA5U0rdZ8X0zuoQbnaJ31uFROC1g8mO5l67XePIWI
	sCDBZyL4Yk/O3j6DU325uTJkBy/ZsAMzj9wkwk4lajJXpWpJyyWRpaTZWXCHP/BTFXKnyiNr8xI
	RRs7Z9i6iFPpKPcxMYTmoVxfue/C76tlOMdAd0d/X2U4h2AXZ3RIGhotF1MiyuNCJapSwq4FWA5
	sSpwySVlIsp54jwe4rrCCufIB2L5OAQyaO1rTtGaNqZYAgcwEqvMiWb5vgqsX4K3sfQglWi8vxV
	5L8Yz++JMC2vHSbBKTHQDSr2cqktaZZYs06L3zouIwTblCeSxxDcJPn0nPq/6TU/5zq0FLcW8SI
	7CawHvktQPcDEPw/KQ/J+P5/z1iz3JEyv1qma5Y558lBQf+pROSIBEnP341sxdFOVdgSXFsE5QQ
	fbBIao7ZN3U7jMyT1FFs2h33q7HrqRB2pGCPAUd5ZvbLEvhZEJDjUvDS/mUsHUbmryqbLw4+pq5
	AvF+YP3Sf/nU7gDAB3v4nYw627u4YQ==
X-Received: by 2002:adf:e012:0:10b0:4a2:dae8:ca5f with SMTP id ffacd0b85a97d-4d1eb4f8bd6mr15488714f8f.36.1796649238014;
        Mon, 07 Dec 2026 05:13:58 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm24573310f8f.11.2026.12.07.05.13.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:13:57 -0800 (PST)
Date: Mon, 7 Dec 2026 14:13:55 +0100
From: Petr Mladek <pmladek@suse.com>
To: Miroslav Benes <mbenes@suse.cz>
Cc: jpoimboe@kernel.org, joe.lawrence@redhat.com, song@kernel.org,
	live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] livepatch: Use my kernel.org address
Message-ID: <axaxEz7Tjr4zFlYJ@pathway.suse.cz>
References: <20261202094558.113031-1-mbenes@suse.cz>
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
In-Reply-To: <20261202094558.113031-1-mbenes@suse.cz>

On Wed 2026-12-02 10:45:58, Miroslav Benes wrote:
> Switch to kernel.org address in MAINTAINERS to be more flexible with the
> email setup. Also update .mailmap accordingly.
> 
> Signed-off-by: Miroslav Benes <mbenes@suse.cz>

JFYI, the patch has been committed into livepatching.git,
branch for-7.5/trivial.

Best Regards,
Petr
