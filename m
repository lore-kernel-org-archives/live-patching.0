Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396734;
	b=5TU1iUuaVie8c5q/OuiYBr6xAv/mg4dJ58owIu12XUbqj0QmVDNpovIE1+y9BOOSVouD
	 FNCGFHFNCXCH1OGkG/++MtxCh5El2WU3KqyoPWphwMFIbPEhMWO4QGuoHhsHWIuKQfkTC
	 phHzvy2hsZBaRs3Rg+zDxqFw3sQfg7VFIfpaqBUALgznhcD/dj5QXH5Qn8yGAotgYKm9x
	 wa1FUU0POvnN8oiRVT/3drRpFL0PEomHxXE5d+ZWWhXKJmcypTioCokZfYP/yjVLS44w8
	 fvPjadOMxwALc//iEOtYmvD5TzzwekjGUlHFnaZoY0GeJCEiO8Ja+eaMDEuvZzusHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r/8BodfhmcbgJJ2w1EhYFcENIoQqUYCYjzasjDJPHM4=;
	b=e+eqpN5ZoCH93zpF9nOMAxMxhNkevpu6ilW+WmcmcRno2fdmXDh0meSzzUTjhXf/JLQ6
	 lgZknQmbShoT+7f2imFPSlAvWQlu8yZs6+rRTly8bODr/611seFomH74cI2dmG/2Do985
	 O9yaGbPUuAz+hwJaPIt+0GNscCQhXeTEPtJPjV+ILQe2KvrtJPCDdlyA6LFXTZ6b+8zJ4
	 xvWFxeW6zIhPAMC8812aOQvKszBLT80UWHj5mWB3jKvKb4O+5pxEnaKgyPmB4rM7LYj0k
	 BZP4aKIH1NxMp0hFngHTFNthZfftMKMQUkpraf7KMrT8a7mNYZVMYUQfZmf21oIhtUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9ceaPK+;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEAC606A322
	for <live-patching@vger.kernel.org>; Fri,  4 Dec 2026 15:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEAC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L9ceaPK+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so6122975e9.1
        for <live-patching@vger.kernel.org>; Fri, 04 Dec 2026 07:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796396733; x=1797001533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r/8BodfhmcbgJJ2w1EhYFcENIoQqUYCYjzasjDJPHM4=;
        b=L9ceaPK+9P3/eCDh1jFupBojriTrw152q27ZqWaPGbbhAHYAVxTHN3CgVOS6hd5izG
         mAjOWB7h03DWaA1V96Ht2hnC4nlDBrvr95kybIx7J0XGWoii5GpBU4xcxejF/4VyVuh4
         GMIBMeSl9UoyPSuvMdfVT+n+y0anBiIrY+CMg0yD+wtQzUPft9XQFlxDOI49Qzw+iG7j
         nNFyhbkrziLaYUElBJFJCHbeTATMI5bUivMCCvn65xaEC5c+v7J5XwTMXpFtiVyDS54x
         ZU80OVQ6epc+liHKvVDfHgTr4rgRy0yuKWfxcpxdPP0wLl+FRWpMjMnjaXGMRFfLjw3J
         MHig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796396733; x=1797001533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r/8BodfhmcbgJJ2w1EhYFcENIoQqUYCYjzasjDJPHM4=;
        b=dSKhh7YvcyHvcyErNbyMcRRcv8NOniUcYUHHtOzanGAUbEr3cNzouHaDJ1NkToDMAZ
         jUvooLALflUnl0J4gVBWdZvgZS4c6aRmiHNRtVQcUSz38MoEpVtmb2uv+VYnAj8AAfJJ
         dpyhx8SKli0qmdfwIcimVh/GXa/4pwRZ1RFFlLxTzrjxs7fVvZz3b41CnVqxOioom4Rx
         MZTfzkKgRARMgIl3oVJUVTrzmFHb5PKVjnBMlnepnDzMzaxSxwcQWk302Wx7IQweXEN0
         L/dMhZJ5MYg00BgRu/1pxwqgQ+SRA66cPIRyHQpAhIbnfOyjwLmf1KzYZIg5In3QJS07
         p/Vg==
X-Gm-Message-State: APuU4Z+eOksYo/z/ym+LVkdmfXdUZvVeEpcQbZDiQLjN2fPWTosVZuJY
	bxl/6hfO1LxgXrdxtHDyCyaUA4aFyJwHc6CLBjVkY1GWzZb3QBWb65MikRQlHa9+PQk=
X-Gm-Gg: AZFdTZcufkKws1fnc5LfXgVPYmL+nMk4rBMMf+Z83kE+PrBlUFkMIL5NZHeaDOooZTN
	hln9DdjxW0AzjfODsgLBdANeD99q1WeMvpsrjadGidAgwv1XlRWRfNPL2N68XpByPV933D6cWj6
	DHbRBeA22AfkfAdgZIYxS1Gv+wXPmg1dJMCAOeTLUlBzBrIxSv5b8ufjILbjBkBWuwjI6SEM8S6
	jGQJqX+KpyDfQsLiVGUVtv/bmznfZ9kzA+SpBpvGi2b8TziBmE5cZsISz10ZLN+53zBTYhKNbHw
	LxdFspD4lFE3CJjUzwZX+fiYvyAGh48DOeUUTGIv00YqIaTHtn88K9C8+vO8DZU+pq9IuBN/LCx
	TD+tAVytYQh9ufDjTfTxiM7E7IijtjtnfdEU+iLnSjrS39q8mqirXqO4E8ngobP/paJXrpB7mMU
	sWv6vXyI8CGTHRQFzIrjVcEaNOLDwtYferlVtWowdM8UTqgnc7USszHXcuiUH3/sAOLDCdgVqwY
	4MomTeeqy+IkSInI4jXrHRDl+W1nRtEuFhofTiJKB0DjPShrEV+F2tMXkiZ4qtTR7HvIB3of2ZX
	Xo1i755HaPh+nW8cZ8Bf5m/8FlFD3wYlIrh6vo+vv1eOul1KJTHW8S3dkJedPS6Xz4TaGkw/kEq
	mr1dwz552hLOB1p2BFP9RUlYh7o7VpziU1MdyHI75ii3sHqSrEH6+ng==
X-Received: by 2002:a05:600c:4f0b:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bbeb90f5demr46776585e9.31.1796396732213;
        Fri, 04 Dec 2026 07:05:32 -0800 (PST)
Received: from Developer ([216.234.217.101])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm260216435e9.11.2026.12.04.07.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:05:29 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: gyokhan@amazon.de
Cc: live-patching@vger.kernel.org,
	simonlie@amazon.de,
	eachkas@amazon.de
Subject: Re: [Discussion] Live Patch Loading Tools after kpatch-era
Date: Fri,  4 Dec 2026 17:05:21 +0200
Message-ID: <20261204150521.1107-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
In-Reply-To: <FR2P281MB15112A4E297475DACACD624EBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
References: <FR2P281MB1511A43A76F1C7766EAFB15FBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM> <FR2P281MB1511F160B0BC503BC5ED7C3BBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM> <FR2P281MB15112A4E297475DACACD624EBE4A2@FR2P281MB1511.DEUP281.PROD.OUTLOOK.COM>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 11:29:59AM +0000, Gyokhan Kochmarla wrote:
> If so, what's the recommended way to load livepatches, handle stalled
> transitions and/or persist the module load behavior across reboots?

Hi Gyokhan,

On stalled transitions, the kernel retries the transition about once a
second and signals the remaining tasks after every 15 failed attempts.
When that does not help, the next step is to find which tasks hold it
up and where they sleep. The kernel prints that only with dynamic debug
on for kernel/livepatch/transition.c.

I work on klp-watch, a read-only tool that does this part:
https://github.com/kazuru-chidumbwe/klp-watch

It reports whether a transition finished and, when one stalls, which
tasks block it and where they sleep. It reads sysfs, the patch_state
files and the task stacks, with an optional eBPF agent for the steps
sysfs does not show. It never loads, forces or reverses a patch, so it
can sit next to whichever loader ends up recommended.

Thank you,
Seke Kazuru
