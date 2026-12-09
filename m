Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821080;
	b=eIJYcoyhhjk9Rr/KPDOAGirD5oEQF6wcI0/u+YvPmCDmgzgHd9qpMiT2Xfh+ZmcIv0aY
	 fjWfAKzhusqzOnU3ZTyBEX/VOMIxv7asDW4rjbURaNx4yFZRkjGorJvFXsIT42r5Xwwy1
	 X9sb7/6Q+5mR5PDiXZATRysJQ3UdDamKp4aMkjcsMUohZ4o+OEDGm5P6tQQSZHqkOu114
	 /9nLQfDtYl0avYG6pwkQj/UFb4cLGKOs5jq5/bhKK4x+XTPD8IhLi3FuEI0ZgqbXXpLzm
	 IYSVBVpYeSVK4QC/98sbPRFeE6LDdViP6w+l0i8ohCG/8PcAiGL+3SD1FaGkvQTGCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
	b=rICvFbCNChZDFJb1/5kAeLPt/2N79bgC5yK3Cocu3V5/JVcO8dXQ0VKZrWaiRFWZvHAm
	 HXpGopCGGcTuZJa/wgPv45Q16TAXfxexPgmkE/2qrBcMkRQOAHQyAyi2GrvS1aUapQbTG
	 88WqfvkGjJQIfQIugork1PrZp29g8ez5iqAi0IeytaCGF+wd6rMWSM+sNKEHikyROcB+O
	 aJxoFfx8/NpfxgKOhxQdNvxZRX6YPIUgmqxqaR5yosaK69BWeKdQOKBYoRFzeAoXico8w
	 WeB79IUMg7yaCSZEZ4SWV+D0grx1F/Mjs6/jd3V7pbwy8TZAjHCqdcE+W4LVuhTyM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B7A606A32F
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 12:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B7A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gTsHSLLZ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so6155215e9.3
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 04:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796821079; x=1797425879; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=gTsHSLLZ29hU/o43iNqLQRgXQa3icH0eQnFhSJOZPMxPjvfCBoccJJur3hjQBhFb/h
         NwEJqjj212JARy6bAHCAZvwDJwg60qWKzJf2Yf2XtSgng+iDyzMuRb3qeCd1Fr+YHS86
         U2ttHLkUMETAc344FnVwDsOsbkxEWdWNAe/UPlyBGd6xYcoJuixQJFvJ1UOi9JAJ83GX
         oosq7TCULOa65B7pDTBECynT2C5f1BmK3h9G9K5CSl3ad4npjr3fqSQub7aCatZ4NeB+
         7MLRYrrpgnpGQrKWYt+IAyEloxnL5YHs0KQe92xMZbgNYZAumb2fd5YV+gFXSUVfaUII
         PxpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821079; x=1797425879;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MaxTP2Tv6ItS6Z4YG57PNphk7z7O3PuIm5BtfGf7Hk=;
        b=sHwC7ZEYJUy+gwp7Ac678Yk5IWzp57mZZxSW2VNPDRLHeSKqBSycQgibtK0zNfGWlv
         mtzpvc2BZvqgPnZUHG2t/55lHEjty5SvI1L4Xp547Yc1VzS6ctkd91SPr1u/1H8y1Qaa
         PDs7Iw/DBPt7J2VlNVlGDXGZZo8qPFI3TD1TcexmdtL8XnhGrqVVeWV1SK4okkW1wavb
         5S8ZC0A63rzykeGheKoqELOr/0iY3ykBGQ7tBVgDXmz0Se2+F/kMrsiMkLZtxGjRE7yd
         fbZ8OCMvPeVOnvi/n0x7uVfso+i9rq7Lq5y9t0//xFY2C4s/Mbggcv5Xuqy8my0/Wlw+
         DraA==
X-Forwarded-Encrypted: i=1; AL+hErGLNRJrllCIUKTHOXczRPeMxoQyW+3LTxHPQv2DgkifTq9wg9jphu5j1m2fxWkvFJ4KF1eG3OD9sUsfDtf7@vger.kernel.org
X-Gm-Message-State: APuU4Z8+Td6lNyZNNqZfK4RupKV7M7VcCMjnyInRaU7FAHBeG+79hZ8r
	ryPDKjGjOv+3nzk+pAeG2W3B4nFN+5YBBAMNX2knxS6GCxuAWMjIa4lKvjMK6bpNlSc=
X-Gm-Gg: AZFdTZd04aO/5/jhMr6ppHGra3bPCKFDH69cA9NbE1i3YkRAARliIa5G2bcR8v3LKsb
	AyiMUoYrwxFZ5I7+E8GUljoCTdi8VrpNO7YxP9wnS7JzNrXEe8pzi7CF2U4Y2VuWvdrlZhKFO3P
	/htsIDy/U1n/RCTIb/ZHqTz8nD01RuA3k3uZ/+U8IvdPmzptCpj5r+8+ZICTHVU5ExMJAxoiLqB
	u9IQBe9sN6La4CJny1k+oIYxrTGogfIUvTnVdtCemqi/dwhekqGoRvrZ5r9vGT2nqRKYrJJ3uJn
	oucCjomUd1h4uTyv4xLeC/InO4Co9h+w91yJmZf4BpF8JA02YT041ZJJlXHPEmi26FTxJjRbbUz
	yikc2hWFGkk0azjv87RWIwnw1v+g9mgLbSX8LXRBChYOBlPr7B+7N1zzPu1bhsMBB4C24MB3xRT
	rMwNRfzeps8VXsUQ2vf5AFqmdxtdvaRJpmqHl6le8on2s508563naadpXSVjcUQ3UyGN6fSbxfi
	SKHzZxZ0IHadjlqlfFjQzwWZGe2oy+XL8LjVRtuYJw2cQbskT2KAp00SPqCNWJN7nlkTOBwvnWn
	nb+rx1URHkusKbZ45LeZoVh4OsG/phuUEEhXxzmI2ooIJPRMw6pyW/omWvmLUF+F
X-Received: by 2002:a05:600c:5486:b0:4ac:86c9:b09c with SMTP id 5b1f17b1804b1-4bc0ed1114bmr51259495e9.13.1796821078893;
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad090sm30572995e9.14.2026.12.09.04.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:57:58 -0800 (PST)
Message-ID: <4b57dfed-5e53-48ab-9416-879664d6fa37@suse.com>
Date: Wed, 9 Dec 2026 13:57:57 +0100
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] module/kallsyms: enable indexed text lookup for
 livepatch modules
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-4-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-4-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> is_core_symbol() returns early for livepatch modules, preventing their
> core text symbols from entering the sorted index. Address lookup
> therefore falls back to a linear scan.
> 
> Allow eligible core text symbols to be indexed while preserving all
> livepatch symbols, so core text address lookups can use binary search.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  kernel/module/kallsyms.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 4e7a1c5a3b8b..8f8ac540ab5f 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -82,17 +82,18 @@ static unsigned int is_core_symbol(struct module *mod,
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
> +	bool is_lp = is_livepatch_module(mod);
>  
> -	if (symnum == 0 || is_livepatch_module(mod))
> +	if (symnum == 0)
>  		return 1;
>  
>  	if (src->st_shndx == SHN_UNDEF ||
>  	    src->st_shndx >= info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return 0;
> +		return is_lp;
>  
>  	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
> -		return 0;
> +		return is_lp;
>  
>  #ifdef CONFIG_KALLSYMS_ALL
>  	if (src->st_shndx == info->index.pcpu)
> @@ -106,7 +107,7 @@ static unsigned int is_core_symbol(struct module *mod,
>  	    || !(sec->sh_flags & SHF_EXECINSTR)
>  #endif
>  	    || mod_mem_type_is_init(type))
> -		return 0;
> +		return is_lp;
>  
>  	return 1 << (type == MOD_TEXT);
>  }

Looks ok to me. If is_core_symbol() is updated to return an enum as I'm
proposing on patch 2, the variable can be changed to something like:

	enum symbol_class lp_or_ignored =
		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;

-- 
Thanks,
Petr
