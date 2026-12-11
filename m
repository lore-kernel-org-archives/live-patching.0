Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005436;
	b=mUssqM5yr4M7TKa6CtG+bkF8nFoNFewtilhWiHVINcCMp52UpgSvXUJNAzNeNaaOwNyz
	 ZO9jwajAhs48F+j3Qq2THVUw1vHwt1LAnR4tHFd/ly6vkHtVlFUsQY9cBuULeA5QGEDyq
	 H7dgYjNCb940M17Z0s51DGh91niAuigo/DtPpk1VjwQJGU19BTWlKphdH4Tz5WVHYtd39
	 aucHUsPg15NYNUpoS4XvIphEkbkK/QsxD6Lj5T4Wv9jj0QabrDiyg4JOVmxAEtVHh17Zc
	 gWHofvA/KdY1qYfDNKZmlt9LMtAv6BNfoCsv54xbdItY/yrRg0SpCPHizl7yPY3UPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005436;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gCFDYTyNT61jNw3Z+xLbNDqBBohRvJbRW6rQIy6NOPo=;
	b=kXAv9cZ1qKKMJtVxz2NMoKpTiMuinoaqHEXFJ2Ly12WTU7Oo7mGxBLOn3KHtIbHQngdj
	 F9gIc2dMMVzDDmqEUcZwBGic9aMpQdxzdMadLdGC9kcbMH0rd7NbirbU9xazML1lUyK+f
	 ezj6B8ZBc15TkT/58Pwa+Dsj5enb0e96LYjQT+V5wUmf9VVgystiZ54GxqzjcPuzs5bE2
	 u9aFfXXAlnCP84pQ/dxDax1PM8SIjWwVNbqBMMss9Tojf2IpGvtlbwKJzK3eixgfFJMjX
	 4MSYC0S7vkhfGneb2X5j/NK9V03mjiNDxJrkmbp4i6weXwA0d4mylpANpd11tKHXMGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJvWa4KW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42718606A31A
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 16:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dJvWa4KW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D45F1F01563;
	Fri, 11 Dec 2026 16:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005435;
	bh=gCFDYTyNT61jNw3Z+xLbNDqBBohRvJbRW6rQIy6NOPo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dJvWa4KWt8ZOOT/StW4b4mlOWfAb/DP/FmVVI7BOUoLHyPeHDYt4+SUgDRgwWgtSo
	 NqbOr3aXwg+ODnSFIooJ39j4ZT0Cza84gqfvXygWSfRWzl1gxGCkx375vvU8u37RrG
	 zKmsLW1/9UhSLq131jAmD4RKny+4oGLl3Adr5I7v4i6f+t//AjAzNZDV7JxBsfoUMI
	 96jJhZhFKF6ltCQotxphcWV+az3FhWR0TPH02fB6/+9iv4eEQ5bJUbovwGHP9ozQJR
	 mJ/L6EJQTGVwyK07gaBxmAZxjgvzFtSsWkkOYHVyhN+Lr+GF/rGlLanfMPoBk5ZoQO
	 EGJyVDdzkj/WQ==
Message-ID: <sashiko-outbox-263918@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] livepatch: Disable preemption when checking
 current's stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>, jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: live-patching@vger.kernel.org
In-Reply-To: <20261211155923.77140-2-laoar.shao@gmail.com>
References: <20261211155923.77140-1-laoar.shao@gmail.com>
 <20261211155923.77140-2-laoar.shao@gmail.com>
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
Date: Fri, 11 Dec 2026 16:10:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] livepatch: wrong Fixes tag and reversed commit order in commit
  message
- [Low] livepatch: inaccurate comment and commit message on
  klp_sched_try_switch()
--

commit faac7518c715b44e8a981783c587f81a72db0ea9
Author: Yafang Shao <laoar.shao@gmail.com>

> livepatch: Disable preemption when checking current's stack
>
> klp_check_stack() must be called with the preemption disabled
> because it stores the unwound stack into a percpu buffer.
>
> On PREEMPT_RT, If the current task gets preempted in the middle of the
> check, __schedule() might try to switch it also via klp_sched_try_switch(=
).
> The nested klp_check_stack() would then use the same percpu buffer:
>
> CPU0:
>
> klp_try_complete_transition()
>   klp_try_switch_task()
>     klp_check_and_switch_task()
>        klp_check_stack()
>          *entries =3D this_cpu_ptr(klp_stack_entries);
>          stack_trace_save_tsk_reliable(entries)
>
>    Interrupt
>
>         __schedule()
>           do_sched()
>             klp_sched_try_switch()
>               __klp_sched_try_switch()
>                 klp_check_and_switch_task()
>                  klp_check_stack()
>                    *entries =3D this_cpu_ptr(klp_stack_entries);
>                    stack_trace_save_tsk_reliable(entries)
>
> The nested stack_trace_save_tsk_reliable() would store another stack
> into the same klp_stack_entries[] array. It would break the result
> of the outer call.
>
> The problem is fixed by disabling the preemption around the check
> of the current task in klp_try_switch_task(). preempt_disable_nested()
> is used because it is a NOP with a lockdep assertion on !PREEMPT_RT
> and it really disables the preemption on PREEMPT_RT. The lockdep
> assert in klp_check_stack() is kept so that it still guards the
> contract that all callers must have the preemption disabled.
>
> The direct check of the current task was added by the commit
> 383439d3d400 ("livepatch: Skip task_call_func() for current task").
> It was safe with the original static buffer. The percpu
> requirement was introduced later by the commit e92606fa172f
> ("livepatch: Convert stack entries array to percpu"). Hence the
> Fixes tag below targets the latter commit.
>
> Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@kerne=
l.org/
> Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu")
> Co-developed-by: Petr Mladek <pmladek@suse.com>
> Signed-off-by: Petr Mladek <pmladek@suse.com>
> Signed-off-by: Yafang Shao <laoar.shao@gmail.com>

[Severity: Low]
Should the Fixes tag target commit 383439d3d400 ("livepatch: Skip
task_call_func() for current task") instead?

In git history, commit e92606fa172f ("livepatch: Convert stack entries
array to percpu") is the parent of 383439d3d400, not the other way
around.  At e92606fa172f, klp_try_switch_task() still called
task_call_func() for current, which disables preemption via pi_lock.

Commit 383439d3d400 introduced the if (task =3D=3D current) bypass on top
of the percpu klp_stack_entries buffer, so both the Fixes tag and the
paragraph above it appear inverted.

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index ef70ff582da18..77ae96304682b 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struct =
*task)
>  	 * functions.  If all goes well, switch the task to the target patch
>  	 * state.
>  	 */
> -	if (task =3D=3D current)
> +	if (task =3D=3D current) {
> +		/*
> +		 * Make sure that the preemption is disabled even with
> +		 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping
> +		 * lock. Otherwise, __schedule() might try to switch
> +		 * the current task also in klp_sched_try_switch().
> +		 * The nested klp_check_stack() would corrupt
> +		 * the klp_stack_entries[] array for this outer call.
> +		 */
> +		preempt_disable_nested();
>  		ret =3D klp_check_and_switch_task(current, &old_name);
> -	else
> +		preempt_enable_nested();
> +	} else {
>  		ret =3D task_call_func(task, klp_check_and_switch_task, &old_name);
> +	}

[Severity: Low]
Can __schedule() actually switch the preempted current task via
klp_sched_try_switch()?

klp_sched_try_switch() only calls __klp_sched_try_switch() when
READ_ONCE(curr->__state) & TASK_FREEZABLE is set.  When current is
preempted inside klp_check_stack(), its state is TASK_RUNNING, so
__schedule() will not switch current itself.

Disabling preemption is still needed on PREEMPT_RT because
klp_check_stack() asserts preemption is disabled, and another task
scheduled onto the same CPU can later enter __schedule() in a
TASK_FREEZABLE state and overwrite klp_stack_entries[].

The commit message has the same description and also includes a
nonexistent do_sched() frame between __schedule() and
klp_sched_try_switch().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211155923.7714=
0-1-laoar.shao@gmail.com?part=3D1
