Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007465;
	b=dZEIKmSesbbqlR3gupP16FSZrzS3y40xu/if8xqfTIs5vWreGvX+yDOVLBKG35J6RXx2
	 1dxz6sogqw7xxTQRrMjj74ZwTI5kiSQ+khnxuumJb5n91EV+sP1fG3fXU7Ols5i9EH6Rd
	 X9/BabYK+ugprG2Mv35RHER1BCIxVMUKyxPuViX2h/gEwpnezOBCJTkpj79lXzGxzgDTO
	 PsiLsQ0CquH7wuvg7bqhgLQ1gDSW0r8LbclmapHw7i9+zNyYCWAYYDiHTA++Avh6cl9ug
	 fzbcOaUfKbk6V4TE6ojEWBKV5RzzdGXJTTRZD4UF0rdRAQ7eqqYHPaXSqc27iUpRSzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
	b=0Ot/n3HUjAZAQ0wxinaUovANEKfn9WYXMSoMiQEeq0HC9sxb/Zy0ahZsMy9qvmXa4g+P
	 h7Q7mcZK33C7fqgfJj9a0XGwoJrUYuGgj7VQwsVnidSojg7p/WUBT9jGDbi4xIMWLvYAv
	 bxjwv5VcTu49V50AT6DFYCGK3SOxH0yTUmwxIJRtHMYgzqLea/dHBZN3vw6l0A/AWoKri
	 vzf29aAuednLOobxTwE7mJUWRN9yb61EcN4ak8DqeICUS2+qz6IBXstzqSYHGM/ZJSDH8
	 oIB/aajwV/BsNEgEqX96XEXV/52Ai5+n7yECP6i0pkIYE7qUYgM8rRbiFrabyLab6Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4yEGlmf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD69606A325
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 16:44:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD69606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l4yEGlmf
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-67be4f2f4d4so1398489d50.2
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 08:44:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007463; cv=none;
        d=google.com; s=arc-20260327;
        b=If+NLyj5SHjuzYmDnllkuBt37Gb+/3U0QJ4RxxRR3d6Qx3ljU2GsSAcZsTSi5xGFiC
         T7Ifs3wK4GRZy4cXT/PFYXTfpEzwwfhdEKsbAyLZVo7YUtRM+Z8YjrLVmvhYa5n/mOc8
         lCTK/UfQZmEHB9PWbdWTMzP0dXofeeHNzmiXediOKsPm11BwArXe/FqV1LRx4eb7/qXw
         WJnQl/o/qgbWKppfdPKTOVImPpdPmrxnFWOQ/r6qXbgo2Q/LsWPLqW5JrQoIjMGNvwbb
         cbqaVtYK5y2zpX8GbrWRw+xjjcTsQafLi/LXraNysp4/J0oJ+lq1Lw/4Bf/4iax9d3yl
         Deng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        fh=e/3E/9i113E6kYXJZxQKeAY5Kul8IwJCOTKy1Nn605k=;
        b=QA/ZUdRluS0Bi4W67ALrsdOt/nYv1hMk8Ozc1ch9mue8u484LRbT06RMTXb5fE9J8b
         1/jIHbQkObaFq7ROxB2bRzQsUEWA79CaLFFpQzYZGCOSW0YldVWh+X5ykk1nGAL/MMu0
         PXaSeqkR2QyAAX8g8sBDMJLUyXZveY98Aq+lwl/yw5MqpPDBDsd17gkJb6o2bWL2D0jX
         J8ILSx8rnnItUEudKMmBEDETv8Q3nTQ3ZmOYwUXGdJJVlx0sTf+sssIuWGU3NdxRJTEr
         nIkYGMe+Wq3Bsrmw7O1Fv2cdwpAqIk0Zweh6tqNQ5JAiPw+loYiarGD1QWRxqzq8kHyP
         eiFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007463; x=1797612263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        b=l4yEGlmfmCHnYmxhGE2zGpuFO56k2UxRAXpeZ2HgC7r/pKwZr5X1MCCNWUe23BV00v
         eK3WTVjazWDQMwXY3BwI04hVSZdSN63hC7DoRnhsH9O6Eemq5EVYyo4/+NVQH7h/EYtg
         AmcgLF3o0kJ5vkV1TAqV6gyoVIExB7i+8wFnx7LZoI9sQKANvgYadWNT0cYfX1X7VOO0
         ysxwqqYE1VLXxaUqGOkajcp/wxy1I/Wndk1YkyfU2gjSc6j2PVTqOeMO86mWsTwduXC/
         YYJwUkwgW3ouV1Y6N1UgONWLqTFPHPwpj5Qb546hFYjCPoInB3pMen/2UIhYHceq0bWf
         rbDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007463; x=1797612263;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A57U3Xzb6gg74ExLuPIDDMXsMIH0HSF8355K6qmfEIM=;
        b=meOR+ucuJOY+zMYSsSzaxYptN7JJNEpvS4M5ax4rcaUV0xAQzcXmOvMfvfQtgt1U2S
         KhxJ7+6GBVobGsqEvv5fmzSmY8FwRvBhVOAjkPxF2DuXLcqgyLbBrfSoXf9m9jQhklRb
         3c06a30yhCCWIAGCp6znyCeOsVufKrPs38HCSJ2CCzaxcWG3aSEQM2oEmzXXlr9s19+w
         gL2qrZzJdVQ/fDLH0vKrYKrlELtzFXskAVvG6iIsoNGW+6CmMVvdrtHY7zsxxxn25R5a
         bZoBvZMCgb61bv5FRl6O4YovebVs//aogNtI/uNce3fQE7mNx6FSkQGJkfdC2QtCr3hb
         exMQ==
X-Forwarded-Encrypted: i=1; AL+hErEdvZL+iMCwtZ/KV6A/fsT/DiWF7lM9nxOdEgty90mQxmwTFl0DP0AKNMSmCnYgUYVwWJbaAfj/w4NsWcVE@vger.kernel.org
X-Gm-Message-State: AB4q+uFoioXqBvhl4xI40jTdHqeLrpaiRsgPN/oPFZMQlZKcC4R+MmJC
	d4UOfSEVbjljlv64SDiVnGaRue249iBEkMeXh6jBLxkaPvWLNJirzttp0N5ph3+r+/bhPioyEgC
	4871mkv/xsQ0kwGlgFqLgl0pcRCq88CM=
X-Gm-Gg: AZFdTZfhgBXUuN8QFod2PrkfR1lhWWZwr7ZMHyKkrrLGiAXqsmDea0Cy+0EDxJlAoog
	UoxMcOIpZaICFMZRvp5q4q51whY/v88adNel4L0v81n4P5IK9iz+3My9y3CY8bMSDK4LN6lI97G
	E+M69ku8ceHdpHU20I7Ir0ps1u7UKQommwgmGd/506fSiBEJMhPUrQh1fDcXmkDU31epcFq8IpK
	53K2JhowmMGMQowCtzAJE0hYsZdt9bS3jbLRKBrV6rCXkNzYWaJJKx6qhQMraYdwq8z0iVc+C4D
	S0gnFCAPZPoXNX83shix0GVlJjYFWDbEC4mZc73tx1SqTUP6oHBIMOl2lKbYBG+0J4tXLqWruGu
	auJ8E/o13GSF+7DLzSNgVkSfDv7bJnsqD2UBeR0BDIcz+PNhfjUeFSJCuY8ldg/1rZ34=
X-Received: by 2002:a05:690e:4004:b0:67d:c50e:566d with SMTP id
 956f58d0204a3-6804ffff8f6mr1580412d50.19.1797007463232; Fri, 11 Dec 2026
 08:44:23 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211155923.77140-1-laoar.shao@gmail.com> <20261211155923.77140-3-laoar.shao@gmail.com>
 <sashiko-outbox-263926@kernel.org>
In-Reply-To: <sashiko-outbox-263926@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Sat, 12 Dec 2026 00:43:46 +0800
X-Gm-Features: Aa3M54qPdwvCq127yE4bM8l0H3_yF0DBRYRmgE_3xjEuEIdgX1c5yky7Ll4z_P0
Message-ID: <CALOAHbAPuEgnKUKn2uD3Ac=P0_i+FQMHxUfX3WHTL8MwG_2a7w@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:12=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] livepatch: use preempt_disable_nested() in klp_copy_process()
> --
>
> commit 0f6ab71b478473e1a1ce7f5e8b2a9b3ab8bb983d
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> livepatch: Avoid blocking tasklist_lock too long during transition
>
> This commit splits task iteration in klp_try_complete_transition() into a=
n
> RCU read-side pass followed by a tasklist_lock pass when all tasks appear
> switched, and disables preemption in klp_try_switch_task() and
> klp_copy_process() accordingly.
>
> Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail=
.com/ [0]
> Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
> Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimbo=
e/ [2]
>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index 77ae96304682b..943a6b3ce4b4c 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
>
> [ ... ]
>
> > @@ -692,17 +715,30 @@ void klp_copy_process(struct task_struct *child)
> >        * the thread flag was copied in setup_thread_stack earlier. Brin=
g
> >        * the task flag up to date with the parent here.
> >        *
> > -      * The operation is serialized against all klp_*_transition()
> > -      * operations by the tasklist_lock. The only exceptions are
> > -      * klp_update_patch_state(current) and __klp_sched_try_switch(), =
but we
> > -      * cannot race with them because we are current.
> > +      * Note that a _running_ task can get migrated only by itself.
> > +      * It can be migrated by another context only under "rq" lock.
> > +      * So that the disabled preemption is enough to see consistent
> > +      * values here. And no extra memory barriers are needed.
> > +      *
> > +      * Disabling preemption explicitly is only needed on CONFIG_PREEM=
PT_RT:
> > +      * there tasklist_lock is a sleeping lock, so write_lock_irq() do=
esn't
> > +      * disables preemption. Without it we could be preempted between =
the two
> > +      * reads below and the RCU pass could switch us, tearing the
> > +      * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> > +      * tasklist_lock already disables preemption, so this is a no-op.
> > +      *
> > +      * The only other updaters are klp_update_patch_state(current) an=
d
> > +      * __klp_sched_try_switch(), but we cannot race with them because=
 we
> > +      * are current.
> >        */
> > +     preempt_disable();
> >       if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
> >               set_tsk_thread_flag(child, TIF_PATCH_PENDING);
> >       else
> >               clear_tsk_thread_flag(child, TIF_PATCH_PENDING);
> >
> >       child->patch_state =3D current->patch_state;
> > +     preempt_enable();
> >  }
>
> [Severity: Low]
> Should this use preempt_disable_nested() and preempt_enable_nested()
> instead?
>
> On !CONFIG_PREEMPT_RT kernels with CONFIG_PREEMPT_COUNT enabled,
> preempt_disable() and preempt_enable() are not no-ops; they manipulate
> preempt_count on every fork and clone while holding
> write_lock_irq(&tasklist_lock).  Using preempt_disable_nested() and
> preempt_enable_nested() matches the comment, avoids that overhead on
> !CONFIG_PREEMPT_RT, and keeps the lockdep_assert_preemption_disabled()
> check.
>
> Also, on CONFIG_PREEMPT_RT, the comment that klp_copy_process() cannot
> race with __klp_sched_try_switch() because we are current only holds
> because preemption is disabled around the two reads, since preemption
> between them would enter __schedule() in current's context.

makes sense.
will update it.

--=20
Regards
Yafang
