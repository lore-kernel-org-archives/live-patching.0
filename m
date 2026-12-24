Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079724;
	b=uPl9iRUEceFn5Sb3GTuKEuQ/3HlMJYRwMbSLzTs94VZTzFoqu3bTB21q75wdyIbSjWn5
	 7aETOd2+BBk+Y4XJ49sH5UANADv3GTeDRIco9NQ0KVl0PcStr81EWvuL1N9WkxqVUlnTt
	 N1s2QD39lxXRFK8XKqVZcvENY9M7Q++0EyWoveqAPTl1FRZ7H2XCgRp0W5sSRrYOZyx89
	 IQQ7skIzhWEILRSh7oTqVljX7kZn5Kxclg2KuS4UOssNKgUpRhi4+qeFxXR8nudhwCZ1J
	 czAiA1MlwOeBV8cQX7o9vKAppWHim2TDfs+osbbmWpG42EJoRR1ctqZdlArE16nBSeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079724;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=o0dZ7Hzj2WTDPMq/o7gvM8Q8OirHVOd4SmeLq95JTsA=;
	b=NQgF6JIRD+/+xI/LdahfufMai2dgLlzU/HObJOapNvkECZ6ldL+tUrWTHoo2wSEXO4Y8
	 vAQutE1xO+PEzTQvvOJynaROedepfg71s/TNkPECZTRlTMTF7j3VHKGRrHbtcczh18v6Y
	 SFpVKa0pU3p5XEvyx0hDul6+ghlYzPmOzE8YNKxF/48WMdLbBgaitTJp0SFUuECofhpbw
	 SrlBMyG0Hc/FperbIQCFaMK+XGW8OgQYBmXD5SOpB/J4USopQwZ1o5kQkb83n/s3tOr14
	 pMoRYKw3H5eOpvC0QBZFHeo8qY94kXmm1JqKvChpDoxGTVh28BBBiOpsYRh5xuKOq+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVveVk+t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA5A606A31A
	for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 02:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVveVk+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9630A1F000D9;
	Thu, 24 Dec 2026 02:35:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079723;
	bh=o0dZ7Hzj2WTDPMq/o7gvM8Q8OirHVOd4SmeLq95JTsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eVveVk+tu7KeJLDpMvL294f5/fv8Yk1JpvtfFIlYLWm6Ic1w6zBttczE+Cl9WXpUQ
	 dHMbE7KOmHg0GQPKN4NmwPEkV4Cnah/dMdlrKnzP9T9wTqDbvXKB+45MB9sAo9gxOP
	 YSTyJQE3zZaLD0Kex0mDAgWL1HdsxWLfu6UasuFQVUvhXb+FZdq04oh+Ap5Ajab2HY
	 ZQ03hvO77Ly4CmaJ84OgAFPtHORgevDXyPQ63syYZYVJN4xoMxEd/356/Xi0gaN1pf
	 aI5x3sO9SIDuCElzw1+kiJoOJhSfO0fiDm5y6Vl3V/vTJAL/4iQVAyiYf/KV1Qvv4n
	 CGNAzOPV5eRiA==
Message-ID: <sashiko-outbox-286771@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>, jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: live-patching@vger.kernel.org
In-Reply-To: <20261224021759.37443-3-laoar.shao@gmail.com>
References: <20261224021759.37443-1-laoar.shao@gmail.com>
 <20261224021759.37443-3-laoar.shao@gmail.com>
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
Date: Thu, 24 Dec 2026 02:35:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] livepatch: unbroken rcu_read_lock() in
  klp_try_complete_transition()
--

commit 0beadf582ffc2d5fc47bee8df58243f356eb8eb6
Author: Yafang Shao <laoar.shao@gmail.com>

livepatch: Avoid blocking tasklist_lock too long during transition

This commit splits the task iteration in klp_try_complete_transition() into
an initial pass under rcu_read_lock() followed by a second pass under
tasklist_lock if the first pass succeeds, and adds preempt_disable_nested()
around copying the parent's patch state in klp_copy_process().

Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.c=
om/ [0]
Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/=
 [2]

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 3d33ad01321c9..c36c68e9c704d 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -455,12 +455,34 @@ void klp_try_complete_transition(void)
>  	 *
>  	 * Usually this will transition most (or all) of the tasks on a system
>  	 * unless the patch includes changes to a very common function.
> +	 *
> +	 * To avoid holding the tasklist_lock for too long, we iterate over the
> +	 * tasks in two passes. In the first pass, we use the lightweight RCU
> +	 * read lock to iterate through most tasks. This pass will cover the
> +	 * majority of tasks, except for some newly forked tasks which may be
> +	 * added into the tasklist concurrently. In the second pass, we acquire
> +	 * the tasklist_lock to handle the tasks missed in the first pass.
>  	 */
> -	read_lock(&tasklist_lock);
> -	for_each_process_thread(g, task)
> +
> +	/* First pass: Iterate over tasks using the lightweight RCU read lock. =
*/
> +	rcu_read_lock();
> +	for_each_process_thread(g, task) {
>  		if (!klp_try_switch_task(task))
>  			complete =3D false;
> -	read_unlock(&tasklist_lock);
> +	}
> +	rcu_read_unlock();

[Severity: Medium]
Can holding rcu_read_lock() unbroken across the entire task scan cause RCU
callbacks from concurrent fork/exit traffic to pile up?

Now that tasklist_lock is no longer held during the first pass,
copy_process() and release_task() run freely on other CPUs while this
multi-second scan blocks RCU grace periods system-wide.

On each exit, release_task() immediately refunds RLIMIT_NPROC, cgroup
pids.max, and the PID slot, while deferring task_struct, signal_struct, cre=
d,
and pid freeing via call_rcu() in put_task_struct_rcu_user() and free_pid().

A high-rate fork/exit workload can therefore accumulate unreclaimable slab
memory in RCU callback queues, bypassing process limits and risking memory
pressure or premature memcg OOM until the pass finishes.

Since the first pass is already best-effort before the second pass under
tasklist_lock, could it periodically drop rcu_read_lock() and call
cond_resched(), similar to rcu_lock_break() in kernel/hung_task.c?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224021759.3744=
3-1-laoar.shao@gmail.com?part=3D2
