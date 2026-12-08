Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746660;
	b=iHcNlEoYdDpPoG7IuRA5IY9dINkCOWDMvNBXnf8orEdX4j1+g2yiGjVtxWNJdyVadiGg
	 rX3Qvh+2DRNjdrMqFHtInnzg1muakSCCKr7SUmBc6btq3KbyahAF+yeCQU603CkMeDiYn
	 /ntdXeMGUqEoRAxGBVJbngadgRaR+l4yYIckIaOoNiUaRaIijHjDd4nUJg4xTQ4RFNy6l
	 frOTKvJu4voc7SXVgsJRpD2/XUJHdsV/DofRXyOkr3RizBJqhkCyTwHJGPZmFEKJ2tPz7
	 aqnoNrwZTqZNPjYDM9POxo4uNpleohGxqiAWlouyJY9OlIgm+soXZEM3zKIZORKxB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
	b=SVHfE8T9H0Bv8AmBVrgBIR6aVuNmBhFTGAaTOwPEG0cjtBXH2Ff4XsOu/P0Bl2ntsSFF
	 mdEnRK2K/2J5pXF3kJ1l8o/R3pNVPEz7AjkMfA7Q056O+OkubUjraBsBvRO5AHOIGlwd4
	 t/eTYAS+XtPcnUkhxL1UyvUwvffxjF/jwGouKppYo734A3z/KMq0WyDc0qWX/PbZyTAyu
	 6nBK2EyC7kI2VPGWVU5k/9jucZYQ5NjNb9nb7yP0v8BJGIdSDMV6WTcSFbXOEpx7KbEbo
	 x73zZ/t0fCruyyuICU7X5274a/gzVa6WLgTdC6lspDF8TpVmKfXWoDR7eYvxJ5DGatA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADA2606A330
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 16:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADA2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DhFqqSOA
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso42660015e9.1
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 08:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796746658; x=1797351458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=DhFqqSOA33d4FBaJaP7B406ey91KDnusERRvHapfO10o8/8K/os65/ddfj0ETVjhu2
         e4Pv70lPJeSWcyEU7rlcgrc6BKmPXeEMNThcr2W5s8S/rRhTE3DiHRresFi4oP3J3O14
         DAyOinfPRNM58Mlsg+gC6giwHeJ13Trn0ewxsxhyZbmHTCJHaKDA7zR4rT0khCA2Op6i
         /5wV56RWy+o8jtxGIBKt1mS435S2OauxdmuHgJXwzvAbp0FtlQ6dM0L+tHVo0xjGvhBJ
         P5IL0kk4RJgR1gFct8fNP2Ln9W5u00KGtV6noI4Wl4/bx0rt+D0EFKH3NCFq1Z4JMEiV
         BWQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746658; x=1797351458;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngjOHwwaBgJJeHFdKcm0GfVHy5W5mEi0w45olOBlBuc=;
        b=e3VjyC/OgMhitYgpBvJzxAZk/bVNzarIR2FjM08QoBR0eDr9srT4Q2pfz34KA3mFpE
         mOuTQB0dOwsfO6udjpI5vjm3UE7KDL9yOw7Df92qW2Xf4P1EwH5Ffurhv2TrN3hw4tTm
         35teHMena7suSGPkDbWk4OK6Eyo0i2rm4nuLiLvV9q3J8/hsU/8dM0mx3WijnH2y5mwu
         ChwxAmBvXCOo+LbZjFurPrexFFf1DD8VCQ4c+RDEQR8Spe4QbiglBUPM7gA0FS+ebpgS
         Bx+iylJPnSbArS2+zrG8PIZo3K/7ypwr5jjyqx10KONVIDXq+EepW1H+J+b5JyVWNGcg
         1C+Q==
X-Forwarded-Encrypted: i=1; AL+hErFYf2Z9hC1g4H6xunwElfHVYOyFDJNtM7tFfTGpYUPLhUJP4hqHIMcmK058rppaLFaznMnhjOj0OhqZrA+M@vger.kernel.org
X-Gm-Message-State: APuU4Z/th+fVolpXkyNcjDCADZ3eVjf6vqRWfOfBe+NQYpC7bYkq3k/C
	oK0g2RbA9W4rdUNtFpQXApMtV5IX6yz7/bLVU2/Rhb2n9jwqDumfrA5dWh0d8ucAZUE=
X-Gm-Gg: AZFdTZfb0FKkRoaywqHma2WWJzbhj2Mm0oOR2VsPxk2vqbnTmxCGnF5pKaRni0LV8M4
	QLLl49ZNfhM1wpLtig19bAzK8dktFidw/npqheysW8PH1L9ViDj4MBaf0+5vqZGyRJWbc9IEJFe
	E3e53mNFHkUEBjSjIz9nZCgu6F+u7Gnph5Vt4RydzTCUKBwvaWCsxoyua9//uCsLQEnSWdRCfBI
	ovkUHYdlDsavwqyBaxpkzaNVjhZCOkIyB9a/kEYfyMh1+vXgB+Se/NZgMU3XPfLXpBEN1m0PoIV
	PxwXyoL1A+lnIBEc+QCs2wh7J6L1Bnk46Pd9TthIrU/w5VootiZjY7pcNJ3OQiprwhJTTVWo3uS
	4jOwNH+5zD7y2ejvD/p7mHYXgNci3GDSOFORmDZ7CfP35i2J8OyT4Y8LMV09UrFW/1keLtzJ4Ib
	DJ1DtWI6Wm2pJhvGWdnnAEt2JcPPcX2ZKAaj3t5J/ML3mNUxFNUJFX9wKEGD+A7S53G/Epj+lnX
	bNp7U5uaI4ElzSHobjRI1UBm6TX71cbVLsz6CDoxS6OKBPJ9Iq+VOwO0xIJMc+emc8YCobnjzwT
	gOCfs1es3MFJ6O8d1fFe/B2ZX0dIVqq9iU1h0z9bZ8ilooqBJeV0nu+dov/Wkg+z
X-Received: by 2002:a05:600c:3b29:b0:4bb:ac6c:de67 with SMTP id 5b1f17b1804b1-4bbeb895630mr302313435e9.14.1796746657693;
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a54sm19326f8f.11.2026.12.08.08.17.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:17:37 -0800 (PST)
Message-ID: <229d361a-9c67-4f8b-a07f-e59267532554@suse.com>
Date: Tue, 8 Dec 2026 17:17:36 +0100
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
Subject: Re: [PATCH v3 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-2-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-2-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> Both modpost and find_kallsyms_symbol() reject empty symbol names.
> Handle them in the shared helper to avoid duplicating this check.
> 
> This also lets is_core_symbol() reject empty names referenced by a
> nonzero st_name. The reserved ELF null symbol at index 0 is preserved
> before calling the helper.
> 
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
> ---
>  include/linux/module_symbol.h | 6 ++++--
>  kernel/module/kallsyms.c      | 7 +------
>  scripts/mod/modpost.h         | 2 +-
>  3 files changed, 6 insertions(+), 9 deletions(-)
> 
> diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> index 698d3db2b37e..b93ef616a3f1 100644
> --- a/include/linux/module_symbol.h
> +++ b/include/linux/module_symbol.h
> @@ -8,11 +8,13 @@ enum ksym_flags {
>  };
>  
>  /*
> - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
> - * not useful for the kernel, for example, they should not appear in kallsyms.
> + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> + * These symbols are not useful for the kernel and should not appear in kallsyms.
>   */
>  static inline bool is_ignored_kernel_symbol(const char *str)
>  {
> +	if (!str[0])
> +		return true;
>  	if (str[0] == '.' && str[1] == 'L')
>  		return true;
>  	if (str[0] == 'L' && str[1] == '0')
> [...]
> diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
> index 666beca685e4..eb01108702be 100644
> --- a/scripts/mod/modpost.h
> +++ b/scripts/mod/modpost.h
> @@ -196,7 +196,7 @@ static inline bool is_valid_name(struct elf_info *elf, Elf_Sym *sym)
>  {
>  	const char *name = elf->strtab + sym->st_name;
>  
> -	if (!name || !strlen(name))
> +	if (!name)
>  		return false;
>  	return !is_ignored_kernel_symbol(name);
>  }

The NULL check could be moved into is_ignored_kernel_symbol() as well,
but either way, this looks ok to me.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Thanks,
Petr
