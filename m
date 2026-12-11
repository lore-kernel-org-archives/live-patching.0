Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007420;
	b=v1pknejjhSSvdV1cjTQUrce7XD2MvQOajil5vkAuCLzY8W8bNiRFNI41UL7jbgvggRPm
	 3NIP8lD0fIIAWvsNDxeADJqzVX3kO7NrntJ6rwIX5obDE7QjL31GbpRRSsBCAoeasgY3J
	 Qx4E9CaX5rGMy61Jekx48IGoXlq/0QnMqa0atRTVK/8fhrnfhNAh5MoFaRpobQl2JZ1/V
	 YTPDP4pOfZ8JVDvzbGkY2U8O/as7CUn3vLxAtgZXc4JdgjIaMPeok/xLknU640rp9g9Cy
	 c0eQS9vUr9JUi/G6damGn2bnN/f5wVZIFSWsS5tG/iIJHU8SYQX2jUf+MfdtDRR/Tgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
	b=MSwE4PQcs0CqizJbSz+IRejJaWeRf292CvSnJV/q6UftKXSD6uV+QM6Y834alwaxPgAc
	 DB3UuiKrrG1eoFkUeAEWDkutpv2vw87Enf7vc/kj0yGRMUydvNT1NcJ0h8THdUKBjsdRW
	 dbBNY6ZyzxBS2SsKbyp8tPPKh2bCq823fwpqWNL/4fXsgvR1zkEVCjxozCbZSDLLpFzGE
	 SvXpC9aRyn223jaVPzJIoNWIbPbj+Xk9tT4D/LzOSykmkfECH4BSOUnki5vdql9D4WEn9
	 Ap4AgdnWKFtsRSfZS2m0Y+hADEeevHXgmJUh0M0gvwyuolq9yWAxc42NjCQBx5EzM4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMVDanAc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EB0606A334
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 16:43:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EB0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dMVDanAc
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db8985419so1187035d50.1
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 08:43:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797007418; cv=none;
        d=google.com; s=arc-20260327;
        b=OCbjh02+4t3EAxfOMVsCdfarLYjM2GIO+XzQOiXss2TpUQAolqXDMgDtclb7ro0oMG
         3KlRfQpdvRPW0KUYXY807WvzOMEEmzShyJMsNRjnml8VHhY7Y1yqb/ldgs4CyTsxJfhc
         OaENXNL40tKkyFmb5E9xINu9k1sbzhbPXgpjKCfdZzo/kbmjd0ulEvOgRh298v2xW8d/
         cRgKkRNNqU+n0z2hwHUtpMOl+9dqGrB5JhnKHniPB55OQxGxRjpzObI4b/j4T4GzjQO/
         VSVbls6r1q3j0mg8F4vthWVegXbtEoLCjScVmWy3dlpDeawrV/3xvj3gmUc4MsuAu4LP
         ms8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        fh=naiD91kAaHm8sqDLMz6cg93Xnwq5soav82iYc2YhwL0=;
        b=ccpC+XO3IUg9DYU3DV3XAXNgKnb/QDgKPwj4o+I75u77CSyTuDb9K0742ADlLj/ONS
         irKp4W0ePyZ0dMgLhdA3nl1jKx9j4GuPCvfafW0dCrwi3dt8VlYlVX+f6UKfLQF8IPjB
         Meb/bIE9CDPGjTd4SdnX8c8eoCoK6WK5aqwnplW4/yvjS88UzrK0Z6D8zO5RHhr96vNT
         xrmo0S6Bwyce5wZaLRrats7aWfjjuGXfEaLRlIY40HHXgQtIukBpuFXxs/z11lmG+/ct
         qgHiIHz71Lv6c/XkRjdIrvT91Oy/dRzS58MugCXp1z9u1akrxTHk0ShIOQEFhDm1ljfw
         Z+6Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007418; x=1797612218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        b=dMVDanAc1OkZ/GoNBlM1nHzGy3++ONCjN13UIg/r5As5iEKx0k57rZH6sEAwJq1ePX
         6c15MPxy/ye1VXgVqSa9PUaxVS32UUZFk2Bs0BdWSlgAYjUu011gsmzPmXhXtruflEwW
         Id7vDrnRQod/4GOA5HLOaAePUzg/uMimOfngWQCzrnMUwq35H+4pe9SqrQXe6ihoYnNJ
         bbTq+7JCOttI+5BTwlKylOaxPf7Jj9KTJ+3w3e4NXx4imxzktYL0XOdm05WKtQprcKii
         9KQHchW/FnZ5Rg+9LseXy/8/9pytpFjd//FQVUihGa16QJ8adpwAm+qpRpE8rVL+9Dy9
         4O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007418; x=1797612218;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08OlMKabNRJI6yhnogtcHmfSh9fsm0l3ghS7FKYjqsc=;
        b=BceUFFyn2GDKzLi4pipP7J938XSLtw3aaCwGAd3UQDpAj3vTB7tPGXUrJtlg6xzZ4k
         FXK7cVy48YgJ4V0QEEHqLHaBZcOwAjZXc+7Fg5l0M0v6bB/SzV36l+LlYvyjrllqXQaG
         kxk/XnvAtFVat9WmUylbD/DQYISPXt+Hxa63A4d+4Gaimi/jpwLavUIixFIKd/KkVCoN
         yNM9G8P9ynI3/Lomq6Ew8GidOIuiWnI1r3vJgXJElhUJZaMv0Za0rNjRWqJcwzIJ+bde
         afhAnohX7wWXWEFVJDXb6tpeVLO9zvkCNTaODLnA8sLlG/9VAcYx1FE4EZj8B16OBZhI
         NlsA==
X-Forwarded-Encrypted: i=1; AL+hErFxppjW8308C2dC8n8o/CeY6ZE4rMImvRF9HGCZ0RgoB/mo6kqR4LXzDEi39e7zBGk6TxM0labABtebMNAo@vger.kernel.org
X-Gm-Message-State: AB4q+uF+jeU4t/gtuberobv6ix2A1H0gUvjhKmVrnib97WLSKq6h342j
	K+5r4iBOv4YObv8DKhBjhO696Zf86M8DswBBbvTP3nwSrGsLLLj5IfFnYz+/V6vZOaubbSFGYgv
	NTuXQBFTNHQgSUyae5r0LP7MKn3HM0s4=
X-Gm-Gg: AZFdTZfJ1h5/aKgYZWKxd3i81N+OQfYgFy8dNIDLujGCWX2489PYKjvwUYKl5ql07M3
	tbNZ4ti6JLfDwQnr9IByB0pBYH1WIGLRwtr2DXytIvbG66gsv3tCSsLerekpKvoDslLETMmwOyV
	ywbs0yAZiAvxfaD+9P1STIGbWjAjhRR8XgGwEG1t9JSot/5wSe6QBTfnCm+A23Z/p1/mkK+yIKp
	J8VMKspxUnEEVbd6cmX2LxS/0601vPbb05gB2Xkqr5Ku1RgiOm9eHK7vs0GLJ1n4f6LS4aDtBUW
	RPSfLPekt2zJPSgzo4htzgXIndNLlmEDRChsCkc0psL6sVhgSSAZ3fS2zSl3m8JC2qgy+AtVOKg
	7x1duqNrCzwieSb8EhSKz9K0f2w6loY8AZMFE+3oKUs2gNeUTAQyuS5VErOAIRJ54LbxFDbalPP
	U3xvw5QdVaZzSx
X-Received: by 2002:a05:690e:134a:b0:680:57fb:60b2 with SMTP id
 956f58d0204a3-68057fb648dmr873267d50.76.1797007418418; Fri, 11 Dec 2026
 08:43:38 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211155923.77140-1-laoar.shao@gmail.com> <20261211155923.77140-2-laoar.shao@gmail.com>
 <sashiko-outbox-263918@kernel.org>
In-Reply-To: <sashiko-outbox-263918@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Sat, 12 Dec 2026 00:43:01 +0800
X-Gm-Features: Aa3M54q887UoTNytuI5AM3CFYTvyZN5gDTKYunEt24GORCf5OaGv8drdVNd2c50
Message-ID: <CALOAHbCmdoR5vKo99CeNu1WTdbKZ1hkLidLLb=mjk6Tak_Zc7w@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] livepatch: Disable preemption when checking
 current's stack
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:10=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] livepatch: wrong Fixes tag and reversed commit order in commit
>   message
> - [Low] livepatch: inaccurate comment and commit message on
>   klp_sched_try_switch()
> --
>
> commit faac7518c715b44e8a981783c587f81a72db0ea9
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> > livepatch: Disable preemption when checking current's stack
> >
> > klp_check_stack() must be called with the preemption disabled
> > because it stores the unwound stack into a percpu buffer.
> >
> > On PREEMPT_RT, If the current task gets preempted in the middle of the
> > check, __schedule() might try to switch it also via klp_sched_try_switc=
h().
> > The nested klp_check_stack() would then use the same percpu buffer:
> >
> > CPU0:
> >
> > klp_try_complete_transition()
> >   klp_try_switch_task()
> >     klp_check_and_switch_task()
> >        klp_check_stack()
> >          *entries =3D this_cpu_ptr(klp_stack_entries);
> >          stack_trace_save_tsk_reliable(entries)
> >
> >    Interrupt
> >
> >         __schedule()
> >           do_sched()
> >             klp_sched_try_switch()
> >               __klp_sched_try_switch()
> >                 klp_check_and_switch_task()
> >                  klp_check_stack()
> >                    *entries =3D this_cpu_ptr(klp_stack_entries);
> >                    stack_trace_save_tsk_reliable(entries)
> >
> > The nested stack_trace_save_tsk_reliable() would store another stack
> > into the same klp_stack_entries[] array. It would break the result
> > of the outer call.
> >
> > The problem is fixed by disabling the preemption around the check
> > of the current task in klp_try_switch_task(). preempt_disable_nested()
> > is used because it is a NOP with a lockdep assertion on !PREEMPT_RT
> > and it really disables the preemption on PREEMPT_RT. The lockdep
> > assert in klp_check_stack() is kept so that it still guards the
> > contract that all callers must have the preemption disabled.
> >
> > The direct check of the current task was added by the commit
> > 383439d3d400 ("livepatch: Skip task_call_func() for current task").
> > It was safe with the original static buffer. The percpu
> > requirement was introduced later by the commit e92606fa172f
> > ("livepatch: Convert stack entries array to percpu"). Hence the
> > Fixes tag below targets the latter commit.
> >
> > Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@ker=
nel.org/
> > Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu"=
)
> > Co-developed-by: Petr Mladek <pmladek@suse.com>
> > Signed-off-by: Petr Mladek <pmladek@suse.com>
> > Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
>
> [Severity: Low]
> Should the Fixes tag target commit 383439d3d400 ("livepatch: Skip
> task_call_func() for current task") instead?
>
> In git history, commit e92606fa172f ("livepatch: Convert stack entries
> array to percpu") is the parent of 383439d3d400, not the other way
> around.  At e92606fa172f, klp_try_switch_task() still called
> task_call_func() for current, which disables preemption via pi_lock.
>
> Commit 383439d3d400 introduced the if (task =3D=3D current) bypass on top
> of the percpu klp_stack_entries buffer, so both the Fixes tag and the
> paragraph above it appear inverted.

Ah, I was misled by the commit date of these two patches.
I will update it.

>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index ef70ff582da18..77ae96304682b 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struc=
t *task)
> >        * functions.  If all goes well, switch the task to the target pa=
tch
> >        * state.
> >        */
> > -     if (task =3D=3D current)
> > +     if (task =3D=3D current) {
> > +             /*
> > +              * Make sure that the preemption is disabled even with
> > +              * PREEMPT_RT where read_lock(&tasklist_lock) is a sleepi=
ng
> > +              * lock. Otherwise, __schedule() might try to switch
> > +              * the current task also in klp_sched_try_switch().
> > +              * The nested klp_check_stack() would corrupt
> > +              * the klp_stack_entries[] array for this outer call.
> > +              */
> > +             preempt_disable_nested();
> >               ret =3D klp_check_and_switch_task(current, &old_name);
> > -     else
> > +             preempt_enable_nested();
> > +     } else {
> >               ret =3D task_call_func(task, klp_check_and_switch_task, &=
old_name);
> > +     }
>
> [Severity: Low]
> Can __schedule() actually switch the preempted current task via
> klp_sched_try_switch()?
>
> klp_sched_try_switch() only calls __klp_sched_try_switch() when
> READ_ONCE(curr->__state) & TASK_FREEZABLE is set.  When current is
> preempted inside klp_check_stack(), its state is TASK_RUNNING, so
> __schedule() will not switch current itself.
>
> Disabling preemption is still needed on PREEMPT_RT because
> klp_check_stack() asserts preemption is disabled, and another task
> scheduled onto the same CPU can later enter __schedule() in a
> TASK_FREEZABLE state and overwrite klp_stack_entries[].
>
> The commit message has the same description and also includes a
> nonexistent do_sched() frame between __schedule() and
> klp_sched_try_switch().

Makes sense to me.
Petr, if that works for you, I'll change it back to preempt_disable()
and preempt_enable().

--=20
Regards
Yafang
