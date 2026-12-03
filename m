Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263927;
	b=F25blHBMThDf1Fse6dNlcP144u8VJPR6qVeAXrWrslgRfV+ULvqadxjijuUewz42XqTM
	 GcMERW13oJoc4kXSnl/6HA5jTw5uCuo9jqofKXNctFCRvQWkbMpjqV3h6aeWhlo5FiUsp
	 XqkS7L/Zgad15Z0zNEXNNljL5NnBOfSaki97FmALjd8sha2RN9gCDUMYm0yaUiJYuBL2A
	 erGYVWGsRKuJdsoEd+HMt+y+w5thNrEtbSclx2rJZPDEzVAuA3O2FMw17Gkn/v/ZmO097
	 uovE6LwA+OjuBf0IQ8rWk/C0iW4mnnlK1QL4Sb/a5q+bY3KmQHnVuTBTGyy83Lk2a0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qRhiDGkVAlaqWqYIh8vDbPvJqv/IEUR7G8305GAIs8c=;
	b=VLmxIglgJxwXPJ6BkK6jTzYQqGGFJMeWh58p0+vpqhNuw7IekGwlD8Kqrl2+6yQH1Ve3
	 49gKbIIXwiHACOWIM2cMEcuE5gPvdlvhtoW6BVypyLsdd6bz6LdS+gwq0k/whuZOYPmqn
	 E3DaPEA1y7tUUf7W56sRJ/o4MLvcDHeQcDwzpUQz7Qwc+eMifSjy39g2CEsgNNTGrxypI
	 YapYDcjRBdMJy/+LBudRTYNTZN8ASYBRnAmvDpJoMFnMVpSkHOLd6B7jKZhyVbZjZ6HtL
	 IYTjb2hkf1VE3ercVG45mwZHWvHwOCIKAb8sqGH9eheUUTEFKfsFU99mmQ9Bn44rG/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iydnPxRk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D819606A330
	for <live-patching@vger.kernel.org>; Thu,  3 Dec 2026 02:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D819606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iydnPxRk
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-9906870a9baso6622595241.0
        for <live-patching@vger.kernel.org>; Wed, 02 Dec 2026 18:12:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796263925; cv=none;
        d=google.com; s=arc-20260327;
        b=BtbL18dXKQmNo2kbhs3diwyil648ZSvqrWH3RLXBGMAkJY3PpVf+puyO50fgNw1V4i
         DmHyKHnaFOa5iertMhvHW50Re7kpO3jjWPyzzyKNlwZGgd/M3G7Tm5t6Zfl41i0bLVaV
         H3N+UwsXihPu64H+rof8fG6f4eySO4utfefy8e6eT0KjSX/5kkpN+lJvTADF3r3qQo4v
         a8b8PRIAgKMWIcV10Fzx7U1Ukkl5onq56iz2lZn/zR94EBvruWzgk4mZazSl5jWXs3S5
         YOL++DyNFQJEDAGrCJpEKQoWMVRuLDAvOu4L2tfeOSuv0dmWCv17DmjzeisIzb1iM0+M
         W7MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qRhiDGkVAlaqWqYIh8vDbPvJqv/IEUR7G8305GAIs8c=;
        fh=Pxlhrfjgr4D7uY2rdKq5MNIF07WzvFznvST38Gwp4ZE=;
        b=TODK/WxlPN7636XavI+msYDfA5QuXy+KvXR28dQ3d/7Q8t1r9YmNSAP1NiT4dh9rki
         oQWxuEcveDwLFzC8ZjHkotZsOFdwthmuAN54JZdB1yc4WmkxX3SgJc5Dl6AKPL6phDOK
         cujOUA4l8mveJh3t0IpB3hrY740NXf5dHzP53iMCANiXuVdSHZzC547Elgk8/wcQ6umC
         5kadtPdSt4b51IDsto6bpzUCujAuRnghggoWximL5RrLOqWyquyZLYB5DaWCuHgkFGOE
         6w4XxPo3YD6gGDA7lggzdqF1GxHNov5KoquQrzEg0L6LRvA1YQOPuZn6HQU0edvY/MiF
         nD4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796263925; x=1796868725; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qRhiDGkVAlaqWqYIh8vDbPvJqv/IEUR7G8305GAIs8c=;
        b=iydnPxRk5P69yiA2DzWjVQUm3m7rvM3tgU/kNft5eQT9VZL12BrDpqryxJPwB5gewf
         NdL2I9wNO5bD3a+9pwfyINoBuDtuSMkI5Va0S7ro1OTC6d4IAcB3o81dLSs1NbEn5utL
         E/hfNFzFMlaM8XIc2kTVfgkryerpGTX/v/VaYIFUwSpAe++cVTpwpVtFCXEFZv3wMPuP
         26KkOdUmlYTBBC6q3ml9+ZhV7C2mE/6N776BY31IhchsWNGvpPcoOfA2pIb2wtpSdmwf
         h/rTVP0/gCM+QWtLw6nS7Iivr6vndrZ05SH6CV3p/WMTj0qE4svAv4D36Y2zjxK+I1rO
         BAIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796263925; x=1796868725;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qRhiDGkVAlaqWqYIh8vDbPvJqv/IEUR7G8305GAIs8c=;
        b=fagviwBTb6MUmY1elEx/jXE8o6lRFh2YEw5I4K11fGFvKdLWnOVjK8wc+ZOa6kWG4Y
         aNyUk4Mt0FnDGmD6ucshmDTuB+gWXqaPo2u4kNQwLTqgs9+pBeaiTjG9D83JUriHUD2D
         UgVsazaw69mgIYmhfE1DNvTkRcB4+qCNCel8MQDNQ7rXLPYQKZsKyqfe0J4OpLtEoOs2
         fsy1rblEH9P2UpKpbW7X4TpQ6al1bKhskOlOMeH1mraNMLGRUW58itFk1Sk7K95+SVRD
         1keezUgCAoHRqC3ISNIf7f7aMSrjJYAGoOk1axmoaTLp64Vr/dZpCaw4oPSic9ZoIhQw
         1g2A==
X-Forwarded-Encrypted: i=1; AL+hErG46KAQKt6nGEW4GipuF+/7mM/RU8+iKCHTcZKnAT90jW98WU0ebNPEQh6IQL6C0n7a/glYd0f+Xp9FVPGx@vger.kernel.org
X-Gm-Message-State: APuU4Z8nZ/DFRLB/ryzU2H1t4ZnWTWQjVfE5xZI4rDfH87PoPi71p/zQ
	u44vQ5lxO/zOxtxC+tEY+r+3Hh9aWchGc2M+Qq+dlqVijm9xfS9duSUHF0HMw5hT2x/3NvRSNTQ
	ZR2AVh0ms5P1USK9eLX7/y1mnZNaSjGF3Zktea0ea
X-Gm-Gg: AZFdTZcBHTVN2rpR7W+IBfiShLfNh4ZHufpRnOCIcELp9DFnYdBjBMKaxuKEajWTsWB
	gz7ZVx95+tbvlCnCFhe6pNqE0fkwgoZxtZnZ756xbb4sMOtyA5T3OeuEo2WpkDen1Zc6Ehu8vpr
	/JDmchEgSVLjb8HiDS+p3CVj4j8ACnHZYHbS8RMhD5NdO47k4iQC+jULS2j5qJwBxeEBA5d3BEs
	Wtx5lfEpMP6nEFS14GXGh0Y/3IRBsontcN8xmZp9/Gb68s2xwevC6+fJzGDSOdLBdIagO4MP4pE
	NhS8D/YHTY22tQzmlWGV69lSZJUkKyzxAdRm6999hZyZmgaT4aITgW5GM6xbbDdWIGty8NcLepx
	HOmoUXUX3P+bCTd2wBhAqwSzB5os6u/Mpp8s4
X-Received: by 2002:a05:6102:41a9:b0:7c7:f976:ea9c with SMTP id
 ada2fe7eead31-7d7393aff31mr28747642137.13.1796263924369; Wed, 02 Dec 2026
 18:12:04 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125041900.3243569-1-dylanbhatch@google.com>
 <20261126142919.GG49833@noisy.programming.kicks-ass.net> <20261126144151.GC83911@noisy.programming.kicks-ass.net>
In-Reply-To: <20261126144151.GC83911@noisy.programming.kicks-ass.net>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Wed, 2 Dec 2026 18:11:52 -0800
X-Gm-Features: Aa3M54o4VWLhAUqB2r7dQyT4ic8E9vwJD8ntdgB0B0Q-CGr8DOn4JLy12ZwIiH8
Message-ID: <CADBMgpzT3M-i3Gw0HW+qCvGLMJ7x58KMfVegnj7sGhOohR9YDA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] sched, livepatch: Fix transition stall for
 CPU-bound tasks
To: Peter Zijlstra <peterz@infradead.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Shuah Khan <shuah@kernel.org>, 
	Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, live-patching@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Peter,

On Thu, Nov 26, 2026 at 6:41=E2=80=AFAM Peter Zijlstra <peterz@infradead.or=
g> wrote:
>
> On Thu, Nov 26, 2026 at 03:29:19PM +0100, Peter Zijlstra wrote:
> > On Wed, Nov 25, 2026 at 04:18:58AM +0000, Dylan Hatch wrote:
> > > Commit 676e8cf70cb0 ("sched,livepatch: Untangle cond_resched() and
> > > live-patching") moved klp_sched_try_switch() from _cond_resched() int=
o
> > > __schedule() and gated it on READ_ONCE(curr->__state) & TASK_FREEZABL=
E.
> > > This causes livepatch transitions to stall when CPU-bound kthreads,
> > > PF_USER_WORKER threads (such as vhost-<pid>), or user tasks in long
> > > kernel loops spin with cond_resched():
> > >
> > > 1. Even when __schedule() is entered via preemption or an unfreezable
> > >    sleep (such as PF_NOFREEZE kthreads or PF_USER_WORKER threads
> > >    sleeping in TASK_INTERRUPTIBLE), curr->__state does not have
> > >    TASK_FREEZABLE set, so klp_sched_try_switch() skips the task.
> > > 2. A sole runnable task spinning in the kernel never gets
> > >    TIF_NEED_RESCHED set during sched_tick(). In klp_send_signals(),
> > >    wake_up_state(task, TASK_INTERRUPTIBLE) is a no-op for a
> > >    TASK_RUNNING task, and set_notify_signal() sets TIF_NOTIFY_SIGNAL
> > >    without TIF_NEED_RESCHED, so the resulting reschedule IPI returns =
to
> > >    kernel mode without entering __schedule().
> > >
> > > Patch 1 fixes both issues by dropping the TASK_FREEZABLE check from
> > > klp_sched_try_switch() (relying on stack_trace_save_tsk_reliable() in
> > > klp_check_stack()) and kicking still-running unmigrated tasks via
> > > resched_cpu() in klp_send_signals() (as well as waking interruptibly
> > > sleeping PF_USER_WORKER tasks).
> >
> > So I didn't get a reply on my v1 comment, and I still have the same
> > quesiton; how isn't any of this a problem for the freezer?

Sorry about that, I was too hasty in preparing v2 and missed your comment.

> >
> > The intent was to make sure that a patch problem is a freezer problem
> > and we fix both together.
> >
> > Both cases above would also delay freezing, no?
> >
> > It seems I have overlooked try_to_freezer() /
> > kthread_freezable_should_stop(). Those should also do the patching
> > thing. And then its a matter of adding either of those to whatever loop=
s
> > you think are lacking.

I think the freezer and livepatch needs/behavior don't align in a
couple of ways:

 - PF_NOFREEZE kthreads are skipped by the freezer, but still must be
livepatched. With your suggested freezer-based patch, the selftest in
patch 2 still fails.

 - A kthread holding a lock cannot be frozen (can't call
try_to_freeze()), but it can still be livepatched. Since the livepatch
consistency model enforces only that the patched functions aren't
being executed, this seems like an unnecessary restriction.

>
> Perhaps something like so?

I think this patch is useful as a complement to the existing patch 1.
Since it switches freezable kthreads without an IRQ pt_regs frame, it
may aleviate the unwind issue on non-ORC arches. Would it make sense
to incorporate this (in addition to the klp_send_signals() logic) in a
v3?

>
> ---
> diff --git a/include/linux/freezer.h b/include/linux/freezer.h
> index 0a8c6c4d1a82..479e35b4f2cf 100644
> --- a/include/linux/freezer.h
> +++ b/include/linux/freezer.h
> @@ -9,6 +9,7 @@
>  #include <linux/wait.h>
>  #include <linux/atomic.h>
>  #include <linux/jump_label.h>
> +#include <linux/livepatch_sched.h>
>
>  #ifdef CONFIG_FREEZER
>  DECLARE_STATIC_KEY_FALSE(freezer_active);
> @@ -56,6 +57,7 @@ extern void thaw_process(struct task_struct *p);
>  static inline bool try_to_freeze(void)
>  {
>         might_sleep();
> +       klp_try_to_freeze();
>         if (likely(!freezing(current)))
>                 return false;
>         if (!(current->flags & PF_NOFREEZE))
> @@ -87,7 +89,11 @@ static inline void thaw_processes(void) {}
>  static inline void thaw_kernel_threads(void) {}
>  static inline void thaw_process(struct task_struct *p) {}
>
> -static inline bool try_to_freeze(void) { return false; }
> +static inline bool try_to_freeze(void)
> +{
> +       klp_try_to_freeze();
> +       return false;
> +}
>
>  static inline void set_freezable(void) {}
>
> diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_sc=
hed.h
> index 065c185f2763..8b9acffa3b64 100644
> --- a/include/linux/livepatch_sched.h
> +++ b/include/linux/livepatch_sched.h
> @@ -18,8 +18,18 @@ static __always_inline void klp_sched_try_switch(struc=
t task_struct *curr)
>                 __klp_sched_try_switch();
>  }
>
> +static __always_inline void klp_try_to_freeze(void)
> +{
> +       if (static_branch_unlikely(&klp_sched_try_switch_key) &&
> +           !(current->flags & PF_NOFREEZE)) {
> +               guard(preempt)();
> +               __klp_sched_try_switch();
> +       }
> +}
> +
>  #else /* !CONFIG_LIVEPATCH */
>  static inline void klp_sched_try_switch(struct task_struct *curr) {}
> +static inline void klp_try_to_freeze(void) {}
>  #endif /* CONFIG_LIVEPATCH */
>
>  #endif /* _LINUX_LIVEPATCH_SCHED_H_ */
> diff --git a/kernel/kthread.c b/kernel/kthread.c
> index fdb8fb07f40b..87a13421da7a 100644
> --- a/kernel/kthread.c
> +++ b/kernel/kthread.c
> @@ -198,6 +198,8 @@ bool kthread_freezable_should_stop(bool *was_frozen)
>
>         might_sleep();
>
> +       klp_try_to_freeze();
> +
>         if (unlikely(freezing(current)))
>                 frozen =3D __refrigerator(true);
>

Thanks,
Dylan
