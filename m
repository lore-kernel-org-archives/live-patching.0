Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005552;
	b=4E34DtbspJLlkVSJKJ1SipnC4Tnpx2g5AUapCVyPxLDTqKKn58rpt7u3GGAZjioF8Tj2
	 npUhZtNq81a5uAr6zob2vuj+hsjZpstUsHk8mrVd1l6eYfkdgfR4FaFHeXuCqm9AOQV70
	 jlBA5bdnLBBL63dgxg/WOUkFpHz75waBFt+Osmu7TvYWNNXwHlc3Qhl+BX0lo9GJDT8Nl
	 MICV9GqIEQ6aPRbRZfaByGrQuOyUOeRb5YDVPl8HN4fIFpIQDBQU6jJMDwFboo+9CK18o
	 EbnpUx7xvBdqmp1oLaNGnPF3pB8MvaE0/jy59Ii2fSsuxExp9fpvd8IJmDXqYH90CKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=H2jPEq1mn93qwDrFAX3FI1tFBlcvQcE+Sh+yiRfjZYA=;
	b=qOMQf8WlnbRlg+g7fJpiLGkFlPC95croMkHbsS8xzXxHo9giXO2IcyzDa6NS0OWNO35r
	 ylKyC4qr4CMhF9cymI2IUU7bygWKvDNCpKzRZHkqKULt4oI0MC9fUeDPPdV0jHGh7V7v4
	 n21kzqnKqrQMM5HDwgtoW32/g/7Tc2f0fWpj5oOWJb8FwhGrI2e7eqWiRqmRWZpu6Yf30
	 Lxl5aa9fZhkM3OR8CbDM1UREPHGR2cNQ7LM9080v0F3gAg+ODe7aqjhQF/c9D3PY2IxvE
	 8Xzhlwsv/lk0mnprElvSQiLXBi7Rpak8iVvpYhpIYdxaoBQCMG1/HIgBGMrRjjpVUug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDlmpTA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C75B8606A31A
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 16:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDlmpTA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FDD31F01563;
	Fri, 11 Dec 2026 16:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005552;
	bh=H2jPEq1mn93qwDrFAX3FI1tFBlcvQcE+Sh+yiRfjZYA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hDlmpTA8COQp5Q/5xSqAGHege+/Mfn8kjtnJd1aWMd70LKMApWSPApI4a6t0AbsH1
	 AfEj3upzvWeY40u+eGrDvIZ6MWyQW/e1NwViINgbmyNHphq7ZRW7Z07HntU/HFxzxu
	 Bmp1/kvZfTvD18KAZ5LBU1YydT6RA85EhvfMB1+pYNL3FnHd1IyFf+4JgeHsefGHBa
	 68SoMTccEQOKtRXeRJ61f5eu93dzva88x6mtK7lDIMSQJMS0qG0LbWggC+msvlhJfc
	 trqPqTL/ebrP7yxVmSVctnfPKo+0M22dF6rQdw2UiG09A+16+nYNWgaHPKA42H5bMM
	 oHLa3bIMHShWQ==
Message-ID: <sashiko-outbox-263926@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yafang Shao" <laoar.shao@gmail.com>, jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, song@kernel.org
Cc: live-patching@vger.kernel.org
In-Reply-To: <20261211155923.77140-3-laoar.shao@gmail.com>
References: <20261211155923.77140-1-laoar.shao@gmail.com>
 <20261211155923.77140-3-laoar.shao@gmail.com>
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
Date: Fri, 11 Dec 2026 16:12:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] livepatch: use preempt_disable_nested() in klp_copy_process()
--

commit 0f6ab71b478473e1a1ce7f5e8b2a9b3ab8bb983d
Author: Yafang Shao <laoar.shao@gmail.com>

livepatch: Avoid blocking tasklist_lock too long during transition

This commit splits task iteration in klp_try_complete_transition() into an
RCU read-side pass followed by a tasklist_lock pass when all tasks appear
switched, and disables preemption in klp_try_switch_task() and
klp_copy_process() accordingly.

Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.c=
om/ [0]
Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/=
 [2]

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 77ae96304682b..943a6b3ce4b4c 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c

[ ... ]

> @@ -692,17 +715,30 @@ void klp_copy_process(struct task_struct *child)
>  	 * the thread flag was copied in setup_thread_stack earlier. Bring
>  	 * the task flag up to date with the parent here.
>  	 *
> -	 * The operation is serialized against all klp_*_transition()
> -	 * operations by the tasklist_lock. The only exceptions are
> -	 * klp_update_patch_state(current) and __klp_sched_try_switch(), but we
> -	 * cannot race with them because we are current.
> +	 * Note that a _running_ task can get migrated only by itself.
> +	 * It can be migrated by another context only under "rq" lock.
> +	 * So that the disabled preemption is enough to see consistent
> +	 * values here. And no extra memory barriers are needed.
> +	 *
> +	 * Disabling preemption explicitly is only needed on CONFIG_PREEMPT_RT:
> +	 * there tasklist_lock is a sleeping lock, so write_lock_irq() doesn't
> +	 * disables preemption. Without it we could be preempted between the two
> +	 * reads below and the RCU pass could switch us, tearing the
> +	 * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> +	 * tasklist_lock already disables preemption, so this is a no-op.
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
> =20
>  	child->patch_state =3D current->patch_state;
> +	preempt_enable();
>  }

[Severity: Low]
Should this use preempt_disable_nested() and preempt_enable_nested()
instead?

On !CONFIG_PREEMPT_RT kernels with CONFIG_PREEMPT_COUNT enabled,
preempt_disable() and preempt_enable() are not no-ops; they manipulate
preempt_count on every fork and clone while holding
write_lock_irq(&tasklist_lock).  Using preempt_disable_nested() and
preempt_enable_nested() matches the comment, avoids that overhead on
!CONFIG_PREEMPT_RT, and keeps the lockdep_assert_preemption_disabled()
check.

Also, on CONFIG_PREEMPT_RT, the comment that klp_copy_process() cannot
race with __klp_sched_try_switch() because we are current only holds
because preemption is disabled around the two reads, since preemption
between them would enter __schedule() in current's context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211155923.7714=
0-1-laoar.shao@gmail.com?part=3D2
