Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740724;
	b=AmMdOFrSk8b8UIpYY5zxYGtomW6t2vOzDUIBlr8UZNoRZq/9JoEYVnJwmpPqHSOdQxf3
	 p+mT93kEVIeuUcZnjW/6fXhCpZZz73uFUoMK7tNEPbgOgBmK1fHERS4KYNrzKq5lj3AM0
	 f2EL7+H6o0rBMPrQ5VSd4IDAMXVpySEF+jwY0ESbnaTgltFFQ62FihPxGpYezByCWE0Px
	 vXNGXggj76LRm0Z8FDlvwvLtBZeJ2W8hULgpCknwGXawqnm2GbBy8pjkg50KQEH3pgSv/
	 z783QwxnUh+JYnXjK29eM7+OFHHzTiYqWTz8IRx3PVzHrHEsx5fXgOGj596IDIUZn4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=bcOfi3NTWdHcMVisDY1FEIbVbyLobgd5X68OTTG3ke0=;
	b=oodgtz10U1alqddRs9jbhS088K+VZMpymsaLzUCBZU8rBLP5w8jwQ2rbKqOjCyUm2DKO
	 TkBKjtMC9uUWwH+c6kVIllpe4zaxvO251/aTpW1bpvhEVcpxpVuC4oH0nckVMBryrY4g8
	 /0hab2kuDA68DGMdg/89cwwS1uY6gtBwoueDxoaCv+bSI8PQRbrUCFyEJ5AGOpSvB+5qF
	 8KqyN03ZzbDgfeh3fxvGP2WKEqrS7RYscPvFYEtq6Bg3m4Bq0zQy8ahL84sm484xMpLJE
	 S2TGtMW+oT+SF7iaNZCdDBJV8m5NuO105LRm8SueMLaxUNz5mPS8KQhW+mKCUdFbc4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LtJ2S7dA;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC00606A32D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 14:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC00606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=LtJ2S7dA
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a9be758734so3760420f8f.1
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 06:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796740722; x=1797345522; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bcOfi3NTWdHcMVisDY1FEIbVbyLobgd5X68OTTG3ke0=;
        b=LtJ2S7dAhRWl1JIf7eoH+p7OcBYjaKTujLrCkNQCPi3wigLm5qC6u8r/Ku9VfHVeTS
         xFqkWZljcjuOXMVAVawSlznZcfHdv2/1byzaGOonNsaJE1lDZwnLXyjPuup2WP7JNUmy
         37Xk26ZdyhFc7Jqlg05yWeh/ERE0SD1A+O25TFP//lyMXI68zhVdpJwNuAgtN0BBjato
         ewdBRR3WUUZLTnfqEjqqBURlV5dq6Zu1ZHxmEinPlr44KmDTO/Ob/OSd+R1U4kuOFUiG
         F5qpEIxbodjN0ZYtJSDTHcBuKkoDFZsb0xPuQwT0R1iCvp4L5v0UJAC8JzxIgKZv9nW7
         HAWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740722; x=1797345522;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bcOfi3NTWdHcMVisDY1FEIbVbyLobgd5X68OTTG3ke0=;
        b=r4LtD2qY4g+UvMTRgIVpZrKSgBHAeu3NaN971KpBw4Wp6kw4kkLRPTLg10tEO2aVoF
         9GWOay+2pIOlX9Az7gXFROGsU4MLYe1IEpMKUuNu2z4dzdtcRMOJR/wyRqDl9NWJCdo8
         DLj6gnsPV2gR0yZZZpmXqFisjIeuQjOISUMV7PYbGNPR+V+ytr+TWB74wSAJv2kWXOUe
         Cogizov0sVlUMvL4+IVKrXRnLykq8IO5ma+pZq12bZZQx5ipfWRJ/qoVS1rH+YVwnHz1
         LxYe/HcrMgchJQwsNyBUGFVKqx7sIQTznsfKkLSVRkBzL3wSIufP17zS4IcQUYKszbbQ
         U4+g==
X-Forwarded-Encrypted: i=1; AL+hErFjcvQ/PAtfKE+cduUhjpHyQupN+KQw2cA6BAsuZP/DDrXtqzt3H+eSySiKEsXXjhuBLrVyink1gfM4+Xch@vger.kernel.org
X-Gm-Message-State: AB4q+uFpAwymTqQ4hcGXYHeoUEo1Qw7c7NBqB0QIRUasteL+SDGYb1VZ
	7S3S9PdA0M5CJPA1b/lKq2V87P3UGLlN4nyPFQDnSuAzBy4/ezCk4/YT0Qf6k+m4bis=
X-Gm-Gg: AZFdTZeuPnHqLAQtY+eFJa8MR9xo4xOEIW3gOK26yEwBdoi7Otr/u/PizTqpRruow5F
	cSMUfSnANlZ/iFBYN9h3m28r+g334QGlPKqVCUCsRSvQXNNp84t23Koki6rqJTcar0yYekk2nhk
	eSleaVFBXVomxqQyuxM2v/eayuk832pZzITXqm5ZWPW5kbL00X3LYI33r5tYmRws6uvfuAXUibf
	+6PKPZ8kqBih5zBEfVYUUQkWD9UtudHD9E8JnXFGNucu4nfOPvoloqhLZIWKKekEcZ9ZaF13r0x
	mI0WrePm4nYhBvACW1wNNOtRVUWH9rhfS+Pmq0rK/feQCJb0yLHtqnVdyu1vBSbeUfBnYScFmBh
	RWv/zkmPXj5Qs62h0d6Ntar5nT8imKvNVDUndHHbI6pSYAIzM5DaxfwFfaiOAlbLqry6CZrHEH7
	4WiRetvZI91NMaTN2EIlX9dadenBhzuawr9arPyJlGeD0P1jD+I31bIfgZreZejN1zuGkyK5xyp
	URbsEcXz5OsV6zABdCUqRYW4/dLRJZJp5/UEwkndVM+NFWt75dR16lt2kbmrXgctwzlOldKqTOz
	36q88SWQdnYWW87nxMIHnAay2Yj6CA==
X-Received: by 2002:a05:6000:3c9:b0:4b7:8178:f7ea with SMTP id ffacd0b85a97d-4d1eb030b9emr30075254f8f.51.1796740721982;
        Tue, 08 Dec 2026 06:38:41 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d16e29b89dsm34661607f8f.8.2026.12.08.06.38.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:38:41 -0800 (PST)
Date: Tue, 8 Dec 2026 15:38:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com,
	song@kernel.org, live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org, sashiko-bot <sashiko-bot@kernel.org>
Subject: Re: [PATCH v3 1/2] livepatch: Protect the per-CPU stack buffer in
 klp_check_stack()
Message-ID: <axgWb1np_g7Mj-kB@pathway.suse.cz>
References: <20261126072829.97792-1-laoar.shao@gmail.com>
 <20261126072829.97792-2-laoar.shao@gmail.com>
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
In-Reply-To: <20261126072829.97792-2-laoar.shao@gmail.com>

On Thu 2026-11-26 15:28:28, Yafang Shao wrote:
> klp_check_stack() stores the unwound stack into a per-CPU buffer and
> requires preemption to be disabled. It currently relies on the caller for
> that. However, on PREEMPT_RT even read_lock(&tasklist_lock) is a sleeping
> lock. Therefore, we must disable preempt explicitly in klp_check_stack().

> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -253,17 +253,27 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
>   */
>  static int klp_check_stack(struct task_struct *task, const char **oldname)
>  {
> -	unsigned long *entries = this_cpu_ptr(klp_stack_entries);
> +	unsigned long *entries;
>  	struct klp_object *obj;
>  	struct klp_func *func;
> -	int ret, nr_entries;
> +	int nr_entries;
> +	int ret = 0;
>  
> -	/* Protect 'klp_stack_entries' */
> -	lockdep_assert_preemption_disabled();
> +	/*
> +	 * The unwound stack is stored in a per-CPU buffer, so preemption
> +	 * must be disabled.  Do not rely on the callers for that: on
> +	 * PREEMPT_RT even read_lock(&tasklist_lock) is a sleeping lock.
> +	 * When called via task_call_func(), this is nested inside its
> +	 * raw spinlock and is a no-op.
> +	 */
> +	preempt_disable();

First, I thought that the read_lock() might be safe even on RT
because rt_read_lock() disables migration:

void __sched rt_read_lock(rwlock_t *rwlock) __acquires(RCU)
{
[...]
	migrate_disable();
}

But it is not really about the CPU migration. It is rather about a
nested call:

CPU0:

klp_try_complete_transition()
  klp_try_switch_task()
    klp_check_and_switch_task()
       klp_check_stack()
	 *entries = this_cpu_ptr(klp_stack_entries);
	 stack_trace_save_tsk_reliable(entries)

   Interrupt

	__schedule()
	  do_sched()
            klp_sched_try_switch() 
              __klp_sched_try_switch()
                klp_check_and_switch_task()
                 klp_check_stack()
	           *entries = this_cpu_ptr(klp_stack_entries);
	           stack_trace_save_tsk_reliable(entries)

BANG: The nested stack_trace_save_tsk_reliable() is storing another
      stack into the same klp_stack_entries array.

      => It will break it for the outer call.

Result:

Either we really have to disable preemption to prevent the nested
call. Or we need to prevent the nesting another way.

The easiest solution seems to be to disable the preemption.
But I would use preempt_disable_nested() which was created exactly for
this purpose. The advantage is that it is really a NOP on
non-PREEMPT_RT kernel.

Also we should make the reason clear, for example:

	/*
	 * Make sure that the preemption is disabled even with
	 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping lock.
	 * Otherwise, __schedule() might try to switch the current task
	 * in klp_sched_try_switch(). The nested klp_check_stack() would
	 * mess the klp_stack_entries[] array for the outer call.
	 */
	 preempt_disable_nested();

But wait! Is it actually about read_lock(&tasklist_lock)?

This would regress with the next patch which would try to check the
tasks under rcu_read_lock(). We will rely there on task_call_func()
which disables interrupts. But it is not used for the "current" task.


So, I would keep lockdep_assert_preemption_disabled() as is here.
Instead, I would disable the preemption in klp_try_switch_task()
when "current" task is checked. Something like:

--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -323,10 +324,21 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
+	if (task == current) {
+		/*
+		 * Make sure that the preemption is disabled even with
+		 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping
+		 * lock. Otherwise, __schedule() might try to switch
+		 * the current task also in klp_sched_try_switch().
+		 * The nested klp_check_stack() would corrupt
+		 * the klp_stack_entries[] array for this outer call.
+		 */
+		preempt_disable_nested();
 		ret = klp_check_and_switch_task(current, &old_name);
-	else
+		preempt_enable_nested();
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */


The above variant is for this preliminary patch.

The next patch would need to replace preempt_disable_nested() with
preempt_disable() because it will be needed when called under
rcu_read_lock() with PREEMPT_RCU even without PREEMPT_RT.

Ufff. Does it make sense, please?

Best Regards,
Petr

