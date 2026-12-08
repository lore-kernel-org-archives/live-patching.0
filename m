Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726707;
	b=WP4E9wWs1fG+y7MnJAWHL6K99Tkc9B5rKJoopdEL7P62G7xUL2mJ4UjQRFvUMz5o76XC
	 KPxuSt7r06nKJ55Ko2FNHuEzeKXnk26bnSyt+HXsRedTjQ5ZfxKgclkt7GBpv3/Q/u6Hk
	 ZH+ggyywp51kWfUFPGqX45YudmRuTDVUuyoYCX3WsObU8N2ST8g3LuNu7QBsUQ4Scl/MB
	 3L04kPq5b2C8wtZWfTor9PbDj0cZ+xq3wyYotOlPQSBGuGSKVQRKrY1Jv44yWG7dCbQio
	 5v/EK7cDkyOEAUi+DbTegzabI9MnLQclED58EtFzMIpYiLeE2Zd/GzLROWA7OuLHsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
	b=2d2im6j6tWgykwwk/nTH+vQhBBWKbeVY8NXoVU2LpNko7jGHjb7cuJ5n8UHLNdJNtfgM
	 sUwo6QEQblagndkrQC7Ql9oTvZHDo052171bGSPkH/94Odb0Rh9fxYS8cEqLbVNQvTf8Y
	 E0ulmLSlQuU2vcaHC+n6UncRObINg0AiJ9xndJhjWaE3xX2vRLe646aN3+ELrR5j/wEjZ
	 J4kbeak/RtJzMTlP4YQ6V8R4R9XivGrLoOvjFh6DOKznUY6poIcMU+jwWJ4YnJ4fyG86W
	 uojThqvnmW2nPZS4FFg7Gq8MMogdrl14O2FlvsXVIH+a9eePKmoeoKb0BxmJFFcYowA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I5X8RYyH;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC6D606A32D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 10:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EC6D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=I5X8RYyH
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3680138f8f.1
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 02:45:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796726705; x=1797331505; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
        b=I5X8RYyHDLMPJ1/QiYu7NJTrMI2f8cmU9P3VEhNFM61EG1VhcyTjIeZmJE3xHX7aS7
         d1mnXfdvVeB9rR98V5wXaGulrABZS36v9IYRoqti05xJIeqjhceg++rQczQ89u32NKGi
         xgPXA/fFfPW5OaQZuJSPpsaSt9NVUgfk9ZDxUVr3dGuurRlYEFqBnXQmekUcFvbPiUrw
         HC8uQK1e380IQByDfl+aGOgbjsX3WLV05pGKjRztIWQYWv9yzhttlZZYGsr+IsI6O6l4
         CQgnIEgfQxG+pAozZ/9RtT1CLXjbis9KUFr/oCXqc+kQAAy2JqOiRbbx8GLdp3Xlb+wu
         mmEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726705; x=1797331505;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HcTCNtmhfDRxbxZDZ4/fuiiNAcnj6utxWQaK+pbPgaY=;
        b=TR6hizkQuiR3iim9s/3OJwdhJDZZBCTD2pFeDBRq13bS5Y71/KIyxQj8l3pIAMpkiI
         nNRRNvdrrjawqE+GL4Gz0H7tfPv5lSvnBZiAebNN1BsJOplWChQv9pX7owAEFY8TPSIM
         0aLed/dx4EL9l0EYe17Xe/qbImHh9muk5LV4+EDl59xcYVY/mmLLmYyiMErf3FddpZD7
         JFZp0Fl63N/VmclWtQL2WVoaqZHLyRS0SUOvP4Ld+Qq9OemwRGZTo2CAg0BKqyEGQrs8
         GFb+R/27Hw01Yy2RWvP20O80a31Denw10nNUaxQmREjlPAnEYdXqz2t2uwsrqlONB17Z
         ezGA==
X-Forwarded-Encrypted: i=1; AL+hErEj0Q6ss99jCnFbmLhmq5rkv+UO02r/79RLCZSAlwmpA9Xp8udMqEXKqKx52nsEFUUztjXIZrOuE1VzHJYR@vger.kernel.org
X-Gm-Message-State: AB4q+uGQduhlY1YyF4XuqZetIHow7Tj5295Vjc1iIf36C1U+HY/y2TBO
	IGYfSO7EFGGPqdXwCsxxuOeU8IgodJOsjBcvDIeUpOviyNckalPoxQkV8fPlIE1bNBNndWOMrWi
	JVKWxSsQ=
X-Gm-Gg: AZFdTZcN4b2Kp5UR9vm+hX1Yy0ZJ0M/J8q9e1+vg/HeCyZdwoYFSUTh+bau4cO9btkF
	NqLiO3Sctyc/DxBwNcR8OEAw0/ResGQ5mEUleOmgEAhQs+2tRk514VDTKM/VbjWVZuwgsdvMhRO
	X+9h+h9hgKbCTL0PKnORzGXC+IBpkhr00fFZsRjo3ni/z6tXNM/JLFmBICwje0xqMxlJ7YsnuKX
	Al2HfVvFFCMYSysmLoSSOz1RWe4FS6boyTPzCuVwGdt+xJfEK1LZv/1As93Z+E/BtbAGhCwhRQ6
	eJgzP+JU6GEOl0yCHBfRKC2iIp2YBIclTVnny3b9c3/NhcsUHCkP3xGw/HE9v12QmZ05SCDSUgK
	WQeyRXde+BozT9IU547Ult+JB4Ch84G21OJ8rmvk1Ogwf23EGPfmTnE+ms6rC1uHqXrKUPqcz+W
	OM6ZFr0vIUmy8EJnLmikU9lEEJK5FAWUffLVY2BdPN3poj1rxx0qnexDhn270kKje6Vgx0BpOgw
	n8SOrF/eYoHM+Ok7GB7iJ0FpV7L3XkzgNdZauNTxMmB0pEuEzI00pTtJKAP8dYMQcPr6Q8MzBaS
	MwKmsj5jF/7Z9+dbIowslDLjw/OuPA==
X-Received: by 2002:a05:6000:2c09:b0:4a5:4367:dc84 with SMTP id ffacd0b85a97d-4d1e8cc360dmr27883034f8f.18.1796726705527;
        Tue, 08 Dec 2026 02:45:05 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e1a59a3sm31053129f8f.7.2026.12.08.02.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:45:04 -0800 (PST)
Date: Tue, 8 Dec 2026 11:45:03 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: sashiko-reviews@lists.linux.dev, jpoimboe@kernel.org, mbenes@suse.cz,
	joe.lawrence@redhat.com, song@kernel.org,
	live-patching@vger.kernel.org
Subject: Re: [PATCH v2] livepatch: Avoid blocking tasklist_lock too long
Message-ID: <axffrxl62sQ6I4cA@pathway.suse.cz>
References: <20261123024119.16154-1-laoar.shao@gmail.com>
 <sashiko-outbox-228569@kernel.org>
 <CALOAHbBQytiNG1+JQi0kDGRtkXzQR0Lua-DyeB1xq86HNBGASA@mail.gmail.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CALOAHbBQytiNG1+JQi0kDGRtkXzQR0Lua-DyeB1xq86HNBGASA@mail.gmail.com>

On Mon 2026-11-23 11:56:13, Yafang Shao wrote:
> On Mon, Nov 23, 2026 at 10:52 AM <sashiko-bot@kernel.org> wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue to consider:
> > - [Medium] livepatch: broken current handling in
> >   klp_try_complete_transition()
> > --
> >
> > commit 9627aa0e09bd9a194e83552843dfca92987dfda2
> > Author: Yafang Shao <laoar.shao@gmail.com>
> >
> > livepatch: Avoid blocking tasklist_lock too long
> >
> > This commit splits the task iteration in klp_try_complete_transition() into
> > a first pass under rcu_read_lock() and a conditional second pass under
> > tasklist_lock to reduce tasklist_lock hold times during livepatch
> > transitions.
> >
> > Link: https://github.com/redis/redis [0]
> > Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.com/ [1]
> > Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [2]
> > Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/ [3]
> >
> > > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> > > index ef70ff582da18..e5df13fa6fbde 100644
> > > --- a/kernel/livepatch/transition.c
> > > +++ b/kernel/livepatch/transition.c
> > > @@ -444,12 +444,38 @@ void klp_try_complete_transition(void)
> > >        *
> > >        * Usually this will transition most (or all) of the tasks on a system
> > >        * unless the patch includes changes to a very common function.
> > > +      *
> > > +      * To avoid holding the tasklist_lock for too long, we iterate over the
> > > +      * tasks in two passes. In the first pass, we use the lightweight RCU
> > > +      * read lock to iterate through most tasks. This pass will cover the
> > > +      * majority of tasks, except for some newly forked tasks which may be
> > > +      * added into the tasklist concurrently. In the second pass, we acquire
> > > +      * the tasklist_lock to handle the tasks missed in the first pass.
> > >        */
> > > -     read_lock(&tasklist_lock);
> > > -     for_each_process_thread(g, task)
> > > +
> > > +     /* First pass: Iterate over tasks using the lightweight RCU read lock. */
> > > +     rcu_read_lock();
> > > +     for_each_process_thread(g, task) {
> > > +             /* klp_check_stack() requires preemption to be disabled */
> > > +             if (task == current)
> > > +                     continue;
> > > +
> > >               if (!klp_try_switch_task(task))
> > >                       complete = false;
> > > -     read_unlock(&tasklist_lock);
> > > +     }
> > > +     rcu_read_unlock();
> > > +
> > > +     /*
> > > +      * If the first pass succeeded, grab the more heavyweight tasklist lock
> > > +      * to check current and any newly forked tasks.
> > > +      */
> > > +     if (complete) {
> > > +             read_lock(&tasklist_lock);
> > > +             for_each_process_thread(g, task)
> > > +                     if (!klp_try_switch_task(task))
> > > +                             complete = false;
> > > +             read_unlock(&tasklist_lock);
> > > +     }
> >
> > [Severity: Medium]
> > Does deferring current to the second pass still call klp_check_stack() with
> > preemption enabled on CONFIG_PREEMPT_RT?
> >
> > As the new comment in klp_copy_process() notes, tasklist_lock is a sleeping
> > lock on CONFIG_PREEMPT_RT, so read_lock(&tasklist_lock) does not disable
> > preemption.  When task == current, klp_try_switch_task() calls
> > klp_check_and_switch_task() directly instead of going through
> > task_call_func(), so klp_check_stack() triggers
> > lockdep_assert_preemption_disabled() and leaves the per-CPU klp_stack_entries
> > array unprotected if current is preempted by a task that runs
> > __klp_sched_try_switch().
> >
> > Skipping current in the first pass also leaves current unswitched whenever
> > any other task fails to switch (complete == false), and forces an
> > unnecessary second pass under tasklist_lock when current itself cannot
> > switch.  Disabling preemption around klp_check_and_switch_task(current, ...)
> > in klp_try_switch_task() would avoid both issues and allow current to be
> > handled in the RCU pass.
> 
> Makes sense.
> Seems this is a pre-existing issue.

I agree.

Well, I wonder if it could break anything when the current task get
scheduled while checking its own stack.

IMHO, the only weird thing is that it might get migrated during the
schedule by __klp_sched_try_switch() so that it will became
running again already migrated. But this should not break anything.

So, the only problem might a lockdep warning. Maybe, we should do
something like:

	if (task != current)
		lockdep_assert_preemption_disabled();

But there might be more similar lockdep checks in the called code.

A simple workaround might be to just disable preemption around
checking stack of the current task:

	if (task == current)
		preempt_disable();

	if (!klp_try_switch_task(task))
		complete = false;

	if (task == current)
		preempt_enable();

We could do this in the 1st stage under rcu_read_lock(). And we could
skip the current task in the 2nd stage. It does not make sense to
check "current" twice from the same context.

Best Regards,
Petr
