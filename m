Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796722946;
	b=uk/wDfN/NW5iCth21zw3y65c4YS3uL7ju1bn6N5bDWpP4zeNWc5DEmdpYxXpsfyZSoGa
	 N0u5mHCrt9QJaeqJCngojKbvAWOHQhTkdwOslsDObGgqVjGudNpi+Ln12hkEBJGVFC8wP
	 Tac0dIUBHaKPCbxyDus+O+gP9QPZip9QnaL2rucC49V6VFTPaF9rDsCeV1Oo5S78uvTmu
	 kXBvPjh5erUvBg8zrJ/FIaBSRLwebF+56GQyWO3WsWCvtDsoZYad2hqrr5mCjgh3+zLC2
	 PjX/4L52dMeH0RamPz5iVqx4Lr0h/4lz9x5jhBpsZgNE0VrXvZgkSxlGJ0rEu95nSDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796722946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gwPow888uTn/SOoSpQeJx/6zYsttUUH711arXA2jB4o=;
	b=wp93GVZBORo/ITaWdW0X+/wZBGMC3YMott/N1fYmmFVTFHetFneimj1IaxLUBKVoPbSR
	 L0GtPDKVHc02hcdUEKnrnst5E1NNV+D0j9Lh9qaUT6UWQYNv2XqHoIuC+P/PFHWNPQEYi
	 Qrn6Atol38pKigIdkFVXiKWUQWnxkZl+YtcwS/kIXLFR3sNqyWlvuE6PgvJaUhe+9iyKl
	 m+H8Q2t8bKxkf28WNYbUsKDzQl2YvbxbQ6den1V7NdGIMj7J1XO2RmRTpDYSpWr+RQzTs
	 T4EBjXeQ5tkI9Rn+Pw6GyrDRU/HjKmWdIAAs5QmfCUBhGOeX7pkXWPy+FBKsrClkWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O5A6vNAv;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 698A1606A31D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 09:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 698A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=O5A6vNAv
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so37763715e9.2
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 01:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796722944; x=1797327744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gwPow888uTn/SOoSpQeJx/6zYsttUUH711arXA2jB4o=;
        b=O5A6vNAvv6VcLw5k6uJtKqFgTaie3wVtY6FpiR+4ysSulVgSu0jIw5q/bQlBor2wc9
         Oa2lUUEKDOKow/1+2PCUAirA/gopFLME3N2pfvtoes1rOo7xDJdSSKbbSrGXtwgND/7g
         Ng6VeOpPTHanB4OTb1G7JyzZdWQEoF97sNTym/yLUM+sLy0HyFk4RMpxvQD7yaKBmfDt
         wc4UDHHkTfbREGkeLi+Fa2KlaftaQjCS51PsS3LDKeWf8B9BWRpejc+icQpmiQU13wPT
         pWWv3jdqk2vTXQ5XNg+VF+A2ILGhhwmESu3gxpzHh2ZDWgizZtYJgogIvooDsjNhlRjV
         SiNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796722944; x=1797327744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gwPow888uTn/SOoSpQeJx/6zYsttUUH711arXA2jB4o=;
        b=ItFL7QUebXiqz+WkMvLF61b0+JBxgx4YbV6/GLzIqcyV7FsrRiSS740vF+n2dgt6cN
         kND3vRKekqPY7vjwNp1m0oKlQcSBg+Huw6VE62wRidC/1gwrLwkImaXSO5hf485dYMm0
         nov3j8dRRypSearreOb80EXL4+4czWjYumrDaho2E+WCBdrMgZyg+eerJoBYar6V2IHN
         I/B77RXhvb4Cbw5nkLxU8IMK8t7m6uQK4NdENKVPp0BUUDNFE60AJjkXhWphMThiAIiL
         p3xjMJWptxPS6ntl82cyx5g17/XLjgAtCz9YFmTINqMb8tZn6seJCtIOLXOyI6dM8/IA
         jn9g==
X-Forwarded-Encrypted: i=1; AL+hErF4GtMnXjsVdKevwErEXB5T8siB4JUOr+ggDQv+WwmdqaIin+jvZNl7l1wawGPEAAdceWc9pXP4AtVZ0eim@vger.kernel.org
X-Gm-Message-State: APuU4Z8pR4FAXEiU1dS+4+JHi2rscTz6d5nxdQcq/u6L7jA1LpdA3Gxe
	OWy3xq6Z8L/o+59BecW67toucg3WAyyDsNq3nM6X41ubYHjQiUzAyKf0ATxyruXKRlc=
X-Gm-Gg: AZFdTZdDNvEZn5ychh1YEF/v3vPjAf0RVulznD4maqceEhl65eDAmKiRbBNTy+R+gmn
	Xldacx1yjGc0lGtV/0YxXu52IxorhkOSZP9APK0LUwKLpz8ZMiau4giGBXJRjQSuK8hqt2Jbz54
	kg7pGZv+ODQ1l6zEumXscimeiLAyP28cunWlHQxO03btOzCIR2Lix7KBtdPnGD4ucabDCRodIda
	/P5ijf9FjEGjwCNr35L+RU1wAR+GhyIakfHGtzOje7Gnh5FIAGaGlZ1YpHb4hCg8/ruB3m7qNuT
	GaQ7H6TyH+AiRWYiWxgb/VF0AFP2XTvX6mDyQ8A/69OH1eAbxtU0KrzELL7S0otVnzUIExH9F/v
	Ti769gqJ6jWrD2Tlo/N3nHGbVc61HiJtzALuONvD4KGngUV4BCKC+X12S6WA8U6kRWICVPE2V9c
	x5bqqCwYigwSLRJ7i037m3WLDfolZKeI9r5BuB4fDwPvZ1G3Sr13e2Hx9jiFyZJ5DqMlmQTDKiO
	/BdNavTHG5i8giucsVAbn3IR94wr6Cmdn2gmoIZdP5E/74YKaSSbiEuNBAPCVnHiesPKzRNEAWd
	QNOIH+l4aF5FZlzF36ZqGea6rUId2Q==
X-Received: by 2002:a05:600c:4703:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bbeb8c031bmr291692375e9.23.1796722943700;
        Tue, 08 Dec 2026 01:42:23 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06be8ae7sm56570175e9.9.2026.12.08.01.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:42:23 -0800 (PST)
Date: Tue, 8 Dec 2026 10:42:20 +0100
From: Petr Mladek <pmladek@suse.com>
To: Yafang Shao <laoar.shao@gmail.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com,
	song@kernel.org, live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] livepatch: Avoid blocking tasklist_lock too long
Message-ID: <axfQ_IkoyYU8FPwa@pathway.suse.cz>
References: <20261123024119.16154-1-laoar.shao@gmail.com>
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
In-Reply-To: <20261123024119.16154-1-laoar.shao@gmail.com>

On Mon 2026-11-23 10:41:19, Yafang Shao wrote:
> Problem
> =======
> 
> As more and more patches accumulate in the cumulative livepatch, we see an
> increasing number of latency spikes from latency-sensitive services during
> livepatch upgrades. The most recent case is the redis data_server [0].
> 
> With some tracing added to the userspace redis code and a hard trace in the
> kernel, we finally tracked the root cause down to tasklist_lock contention
> during livepatch transition.
> 
> When redis flushes data, it clones a new task, which takes the write side
> of tasklist_lock. If a livepatch upgrade is in progress at the same time,
> tasklist_lock is held for the whole transition. Below is the trace we
> captured while reproducing the issue:
> 
> === [2026-11-15 15:18:06] tid=1635309 comm=data_server  WRITE wait=79372 us
> 
>         queued_write_lock_slowpath+276
>         queued_write_lock_slowpath+276
>         _raw_write_lock_irq+69
>         copy_process+3474
>         kernel_clone+157
>         __do_sys_clone+102
>         __x64_sys_clone+37
>         do_syscall_64+56
>         entry_SYSCALL_64_after_hwframe+100
> 
> === [2026-11-15 15:18:06] klp scan held tasklist_lock(read) ~ 96864 us (comm=insmod)
> 
>         klp_enable_patch.cold+247
>         init_module+477
>         do_one_initcall+70
>         do_init_module+82
>         load_module+2526
>         __do_sys_finit_module+200
>         __x64_sys_finit_module+24
>         do_syscall_64+56
>         entry_SYSCALL_64_after_hwframe+100

IMHO, the above backtraces and times are not that interesting.

> === [2026-11-15 15:18:08] klp scan held tasklist_lock(read) ~ 3504145 us (comm=kworker/8:2)
> 
>         klp_transition_work_fn+36
>         process_one_work+492
>         worker_thread+83
>         kthread+235
>         ret_from_fork+31

This part should be enough to show the problem. It shows that the
tasklist_lock gets blocked for 3.5s.

> 
>   crash> p klp_signals_cnt
>   klp_signals_cnt = $1 = 1
> 
> The latency budget of our redis workload is 50 ms, while the clone() call
> observed during the livepatch transition took ~79 ms.


> Environment used for the reproduction
> ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> 
>   server: 256C AMD EPYC server
>   tasks: 1000~2000
>   number of patched functions: around 80
> 
> Solution
> ========
> 
> The redis application can work around this issue by removing the clone()
> from its data flush path, but I believe we should improve this in the
> kernel if we can.

Use the imperative mood, please. It should be enough to make a
statement that blocking tasklist_lock for 3.5s is bad.

> In 2025, we discussed completely replacing tasklist_lock with RCU [1], but
> Petr pointed out that it is far more complicated than we expected [2], so
> we ended up abandoning that idea.
>
> We still have a more lightweight way to partially replace this heavy
> tasklist_lock with RCU, as Josh suggested [3]:
> 
>   : Maybe klp_try_complete_transition() could iterate the tasks in two
>   : passes?  The first pass would use rcu_read_lock().  Then if all tasks
>   : appear to be patched, try again with tasklist_lock.

Please, describe why it is not enough to replace tasklist_lock with
RCU in an imperative language. And that it is solved by the two
phasses.

It is great to add links to the older discussion. But the basic
facts should be mentioned/summarized in the commit message.

> This patch implements that suggestion.
> 
> Verification
> ============
> 
> I verified this solution on my test server:

Imperative style: The solution has been verified on:

>   server: 64C AMD virtual server
>   tasks: ~2000 processes with ~8000 threads, ~30 running
>   number of patched functions: 200
> 
> - Before this patch
>   the maximum clone() latency during the livepatch transition exceeded
>   500 ms.
> 
> - After this patch
>   the maximum clone() latency during the livepatch transition is below
>   20 ms, which is within the range expected by the redis side.
> 
> Link: https://github.com/redis/redis [0]
> Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.com/ [1]
> Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [2]
> Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/ [3]
> Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -681,17 +707,25 @@ void klp_copy_process(struct task_struct *child)
>  	 * the thread flag was copied in setup_thread_stack earlier. Bring
>  	 * the task flag up to date with the parent here.
>  	 *

I would add here something like:

<proposal>
	 * Note that a _running_ task can get migrated only by itself.
	 * It can be migrated by another context only under "rq" lock.
	 * So that the disabled preemption is enough to see consistent
	 * values here. And no extra memory barriers are needed.
</proposal>

See below why.

> -	 * The operation is serialized against all klp_*_transition()
> -	 * operations by the tasklist_lock. The only exceptions are
> -	 * klp_update_patch_state(current) and __klp_sched_try_switch(), but we
> -	 * cannot race with them because we are current.
> +	 * Disabling preemption explicitly is only needed on CONFIG_PREEMPT_RT:
> +	 * there tasklist_lock is a sleeping lock, so write_lock_irq() doesn't
> +	 * disables preemption. Without it we could be preempted between the two
> +	 * reads below and the RCU pass could switch us, tearing the
> +	 * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> +	 * tasklist_lock already disables preemption, so this is a no-op.

My first reaction was that this did not make much sense. The disabled
preemption is not enough to serialize a code against rcu_read_lock
in general.

I had to consult this with Gemini ;-)

Of course, I missed the basic premise. The task can be migrated by
another context only when it is not running... It was not mentioned
anywhere in this patch and the touched code.

Also I was curious whether we might need some memory barriers here.
Then I realized that they are provided by the "rq" lock.

This is why I suggest to add the comment above.

> +	 *
> +	 * The only other updaters are klp_update_patch_state(current) and
> +	 * __klp_sched_try_switch(), but we cannot race with them because we
> +	 * are current.
>  	 */
> +	preempt_disable();
>  	if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
>  		set_tsk_thread_flag(child, TIF_PATCH_PENDING);
>  	else
>  		clear_tsk_thread_flag(child, TIF_PATCH_PENDING);
>  
>  	child->patch_state = current->patch_state;
> +	preempt_enable();
>  }

Best Regards,
Petr
