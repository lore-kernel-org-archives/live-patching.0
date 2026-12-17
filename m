Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478944;
	b=Q/5/k/kQFz20DeH1I+uPJblZpIXAxj5haYzj/iV8P7sTK09MG0aOoavnVXZPanS7ST5+
	 0o1ftlSJeM3b/bSJ03sz63J1sGpapjjongDzN1MAb0IL13XHb4MW2fR+5e7X0EFAni/G4
	 81r+4tc+sij81RVHuyZ6zA7fZtNvFdcW15m1xZRweixZk/BggxSJJsjC7kXhDgDuuvfgc
	 y+YH7pkiSi1isjPTHsuHTCVlTTHdyAiI4gtkKr0nbMfSNUOg8HKq9u8jhwnZtCvw7roK8
	 S3m9BMhq3kWZgQxhRo5Lp3fubZsnrszIrAfG0nG0od6a/KfJShWVh5o2a8/651XQOEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478944;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jnFuL8XmOfexwrtOo2pXXiaiU8CO0aql2dNCGRdQ5NI=;
	b=IZMBPn5KTI1mP4H4iNmrrJTl0pExMkmbwr2/l46uCPZzIbgbp8jBZE8Y3XGsKjIcsGeI
	 RoLeV3KH1hF3pPxUGxqyIespDLkhD4FTKA/xPBvkoHDdLMF9mVR1n0LKEzbE1njcnwBnQ
	 3ZHPKjMQ5DAERRATHxr1TVQSn1aIPoqy9iLVI+/cPZBUBCvWTe3Ph2QCvwJMirkKB4yfJ
	 SLEOZE/xW9nA3p+0pQzrRsWgH16ir0HNz7tZZpX9qM43fb/JFGVBJaKGRcr36piyf8Cu/
	 hHfVEp4Q07WxucjR2BgTcKvaawK6x6X5ursGUj9/3Q05yYXaw3RdHGbzxT7BpDMYl4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgyN0hJa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F0A606A324;
	Thu, 17 Dec 2026 03:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bgyN0hJa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A253D1F01565;
	Thu, 17 Dec 2026 03:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478943;
	bh=jnFuL8XmOfexwrtOo2pXXiaiU8CO0aql2dNCGRdQ5NI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bgyN0hJaVciU4e1FSVz+v1/kbNJM30RBW9DtJYZOvqoytaXE+GqQ2grMTfL3IDvEA
	 LS7FOu7+dV6N/0B48x+cQYbZqUY0LEcDTgFJ+vfuU/VINrsaN7mt7JpKnjZVJuJ8ts
	 DUjPYEvwSssXatOMARfM+scRpB4VYr+sHI3kVSwMtMTnMfTAOIzxYrE4q4/gcpr79u
	 6eQ0JlZi3clpucC6kmd2TiobjT8Yxo1KyP5p+QRGfDXr+x8KDHD+urR/dlILmxnBUD
	 DLi6urMj0szB68HdZYhvBLWf0/rN1/oWX1CCaUY524HWRSmjAFf5dPy4wq/wB3rHz+
	 JFO7JOHGlWj4A==
Message-ID: <sashiko-outbox-274416@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/5] sched, livepatch: Fix transition stall for
 CPU-bound tasks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dylan Hatch" <dylanbhatch@google.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Song
 Liu" <song@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Shuah
 Khan" <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Thomas Gleixner" <tglx@kernel.org>, "Clark
 Williams" <clrkwllms@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Jiri Kosina" <jikos@kernel.org>, "Ian Rogers" <irogers@google.com>, live-patching@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261217032833.1541166-4-dylanbhatch@google.com>
References: <20261217032833.1541166-1-dylanbhatch@google.com>
 <20261217032833.1541166-4-dylanbhatch@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 03:42:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] livepatch: non-preemptible stack unwinds in __schedule()
  during transitions
--

commit d63c188aeb64d29a5061aac55b4ee86e7abcebf2
Author: Dylan Hatch <dylanbhatch@google.com>

sched, livepatch: Fix transition stall for CPU-bound tasks

This commit removes the TASK_FREEZABLE check from klp_sched_try_switch(),
restricting it to SM_NONE and SM_PREEMPT schedules when TIF_PATCH_PENDING
is set, and calls resched_cpu() in klp_send_signals() to force running
tasks through __schedule().

> diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_sc=
hed.h
> index 065c185f27638..2ab45b090e3f0 100644
> --- a/include/linux/livepatch_sched.h
> +++ b/include/linux/livepatch_sched.h
> @@ -11,15 +11,18 @@ void __klp_sched_try_switch(void);
> =20
>  DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
> =20
> -static __always_inline void klp_sched_try_switch(struct task_struct *cur=
r)
> +static __always_inline void klp_sched_try_switch(struct task_struct *cur=
r,
> +						 bool try_switch)
>  {
>  	if (static_branch_unlikely(&klp_sched_try_switch_key) &&
> -	    READ_ONCE(curr->__state) & TASK_FREEZABLE)
> +	    try_switch &&
> +	    unlikely(test_tsk_thread_flag(curr, TIF_PATCH_PENDING)))
>  		__klp_sched_try_switch();
>  }

[ ... ]

> diff --git a/kernel/sched/core.c b/kernel/sched/core.c
> index 514c4b5290244..58582bfe7201c 100644
> --- a/kernel/sched/core.c
> +++ b/kernel/sched/core.c
> @@ -7269,7 +7269,8 @@ static void __sched notrace __schedule(int sched_mo=
de)
> =20
>  	schedule_debug(prev, preempt);
> =20
> -	klp_sched_try_switch(prev);
> +	klp_sched_try_switch(prev,
> +			     sched_mode =3D=3D SM_NONE || sched_mode =3D=3D SM_PREEMPT);
> =20
>  	local_irq_disable();
>  	rcu_note_context_switch(preempt);

[Severity: Medium]
Can running klp_sched_try_switch() on every SM_NONE and SM_PREEMPT entry to
__schedule() inflate preemption latency for RT tasks and burn CPU on
repeated failed unwinds during a livepatch transition?

Because __klp_sched_try_switch() runs non-preemptibly before
pick_next_task(), an RT or SCHED_DEADLINE task preempting an unmigrated
task waits for a full stack unwind and an O(F * |klp_ops|) scan via
klp_find_ops() before it can run.

When klp_check_stack() fails, TIF_PATCH_PENDING stays set with no backoff,
so an unswitchable task repeats the unwind and klp_ops scan on every
schedule.  On arm64, s390, powerpc, and x86 with CONFIG_FRAME_POINTER,
every preempt_schedule_irq() repeats a failing unwind on the exception fram=
e.

In __exit_to_user_mode_loop(), _TIF_NEED_RESCHED calls schedule() before
_TIF_PATCH_PENDING calls klp_update_patch_state(), forcing rescheduled user
tasks returning to userspace through a full stack unwind and klp_ops scan
right before they would switch in O(1).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217032833.1541=
166-1-dylanbhatch@google.com?part=3D3
