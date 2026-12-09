Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819124;
	b=Z508emQiUotv6HKlTfnxpG4AHODq4FOVO/E3UTJRDcn4Pwr6xNjbwpfZXcFLA3UuufYr
	 BslOdGP4bugk4tKIvf8ID3hLz87HokeG1I4ROhKaCih+sPeJLDq8roIj+6CQiwKfm4LoX
	 QggQnyQMaEj6kEvkeGrpTfAjNhMS4lAbNRnErWQpE1p92NDEC9IoBFEMWmN+oTFf5FmSW
	 K9dRLsfS2RFJoBNhHvFCHUHYrKcWLWta/Rbp9BF/Cid2PHi5ywzDJltTzoUGxiChGUjaB
	 AoUpTK/xRw/VQobFj69xYlHYveewd81bmLATGwqgEHiRxJ1pTItR5IUkrpbhX9U/Gkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
	b=1Vdw/L2bJuIfmOWU4mzSAu8gTvqv4N5e2W95VNraYMZRR+yBg04bE4ruVc7MUl2E+okC
	 tUzH0wyyUApSeeVgicK2MMPGaDR0TmpWVz3hnjfPTvwBRLOSAGOWoVXvroLi5rmMkm8l1
	 L9hJvGsMl/l3n7k5OdfwtvJk6M1/7uuzK8KISlBFX4f5olmpqgp73nkniYdfoQE2xaeVs
	 TIzTYW4Ib9NTGFpZ5+I+SHDuuLYzgRnJTer9AaIxaF3uieOa8VT6AUJo0aZRuaZ8gaXyM
	 Zd/YrKYuf1C8sN+WWcwA/3gATGtAogFM9VIRI1SGRYXoPnbAJf6Ew54lE2i5daxRI2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPSK9Rv2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26FBC606A32F
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 12:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26FBC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPSK9Rv2
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67990a45e02so904859d50.3
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 04:25:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819123; cv=none;
        d=google.com; s=arc-20260327;
        b=N0+O5bhDiPV+/J1u45X2ts3i8flgTqoCBIiYDJ/dC7v29eRKMGqrbarwZ3X6KE3Kln
         7seDBzHaZ3NBMCBK5dQmZ0UztK8mBIRncgctNTJ0xg0lgnk1/BvPJuQM6ddU8a5igdCp
         xCpRCZ70KUnDPvV+trlMfeEXMX9TPrvgjcVAnmiFOUYjv3HSyOjMDRVk4MXUwufR9n7e
         907Li3Ls3LZfb6N5P0oTPxRMtfPPhDd5ZZ8EuDtCaEKg2gAtPBZX6P5dUZdJP3hHVYWK
         siH7aQFH7BB4qhzv2iMVBJZoeyjhYsNk8OQMa6d+Er3tCXnHFWWVif8hceWMowDWrNQt
         iF/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        fh=ZSI8wJHBQ6H4Pbi3gKY25pAvL/g2moOcUpxxPxvowYM=;
        b=TgT6Xz1DDQ2dQJz0VPLkvVs91mvJoPBAujCK/MHxQhD7//45yUZ8+05gPqoQHQjfaH
         LrRr5c6IYAoaOdLEO87JB8OPxPf8CI43vM3/1y1NHFc87PIT6laOTN0FQSyQ/sXXMvnC
         MtayGm+TwcKiRfNWJwci68aXSzIFMmmCrfaK+HdqQrirm0hBkg83klRrxUKZ/K2taFMB
         nq4TdXgVKJ81kvsqr5F0bvqMXQnQLTr44qhyJv42fmH7mQ5gDEUT5GL1mn90ULBI3Xaz
         q+uIw/BDTtWXZrnQJEK0E+U3QG6CHCau5wcn7/wRiIgc8kBfdSd9WR87rJbSI308msG0
         1njA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819123; x=1797423923; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        b=EPSK9Rv2bt7tkaFobM+EKAAP5ksUCOKZNO8sdx+5BKVNOB5OxXJwAOo/FLJ4Vd7zmQ
         d8GPYr51vY0oiFyCYtG6P8Z4RtjWZFkjfsEUzFZO/+hgZTD6u3LtCLOeNpx/ezxSj6XF
         rqqYSRah8o/0IpcIMZLBFt1Du/YlhGjlDfcx/P+nuh+9Mf51gDjN7NuWmA7eBmKLd0m+
         ZV+67TKbG/lCx8MnrY/ESLHYcKt4jornSD/jNt5ActfZ9n8AQcFGBtzxe1CkjE23SCV/
         +BLZ8Fa0zeHVHIxmHhVP5wCVMPha0wI9mEjhzXF4RojDIJmBejvTtb/KCDXzhq1xr2MR
         k0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819123; x=1797423923;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y/xjHi8F8lPb2/HzDm/5IXppKpxrUonqTmmeM39Wpxk=;
        b=y281r72aRLCWwOSwP9+8h56aus+lLeBfF4ZdyC1vLmtHJh913MdVBNShXnTiFjRoRp
         xDmJS7ztPlEzJ4uXlDYdC+3pN0A5O5PL/8j0HxajOJa08EyG6OLdKD6ekbQsxZdqIe8T
         7nVt/NlGPand4U4isSzNr8uDsXVDTZj5IXmbA79UriGVW81vHIV361BstzRIGG6FMoQq
         67UcAkwQ8x9B2yEf/Kv+pKgEVih1FzxG2Huvfmds4/Nlrp2j29GrDXIvc0UQdkkm5CiW
         452M9uPCLSU0r9gTQUhHUY3xwSZVkExgvRjFjGmshk2tMMoqdAvb/dEWIMkHyx52g1O4
         04Kw==
X-Forwarded-Encrypted: i=1; AL+hErEkkFYLBHy1Sks6YURotD7UJfxd5NRimr9wF8M278WfrDUmAsigtCo3O9pLKyh88YpZUwjclmUeuBWv20fg@vger.kernel.org
X-Gm-Message-State: APuU4Z8NsrXdof5OKvPAw5NHSVcmrKjCb2w82+wnxNvPuHf/MkkhXVxx
	ZAX+fPnqQ7j9p6kPM+DjTrV24icaJjpNh7UVevUBOZE17nsQkHmYsoSjkFErB1JxLbWZ9+3QkEc
	SIFl3u87ZzBXWPX2JGiz9yP8OPdcUBjs=
X-Gm-Gg: AZFdTZf7RSwwg7OnETUeX1ChSqRd/Aj/hCaisHKE2OAZfWyWUU1oe8wWhlptKbZLDDh
	06GRxQA2ic3PIMfDhMDh/uibKGp9fpkfky51vu29Xocm8TuXWOd/lzHdHFAGu+jnYTMerOZWDPL
	wTqmGuEDTbAOhVmVPzM4XHhY4SBw85sXyttWQKCUm7ZFfvR/2h7rjS+QKQbQsnOnpiV3pN1JxOT
	zNJni/aEUbD/u1Wj1lsg1vQbhtCHmGxTK7i23gsm7KT5d3ny5GTuURB0y8vrWA9FvWqLCBAGCBs
	YwKaEZsp+QFvlw9sp7eICENN6ZkyFSkrZRUapwArd1cm1vqKOGqAe0rL/Wvv6nA5JANrNnlMLCu
	r6I801/H2bnQbzQWJ3u+8SS4kRYXtFVx29L97M0JYfMsT4juHRV2CO851gadamg3BmY4ETbvWb7
	zSYi0VJHBRqGq+
X-Received: by 2002:a05:690e:12c5:b0:67e:cb3b:7d70 with SMTP id
 956f58d0204a3-6802d7603demr1248235d50.0.1796819123083; Wed, 09 Dec 2026
 04:25:23 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126072829.97792-1-laoar.shao@gmail.com> <20261126072829.97792-2-laoar.shao@gmail.com>
 <axgWb1np_g7Mj-kB@pathway.suse.cz>
In-Reply-To: <axgWb1np_g7Mj-kB@pathway.suse.cz>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Wed, 9 Dec 2026 20:24:47 +0800
X-Gm-Features: Aa3M54pRTDGmwuhvByPor49VB70IGuQWEEwWfgriaQUMIMs4JMJDptsQSB1N6tE
Message-ID: <CALOAHbB=cC6YFgzMmCP-+Gj+97J6mw=Hb_QGhfAG0BVNEDW-qQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] livepatch: Protect the per-CPU stack buffer in klp_check_stack()
To: Petr Mladek <pmladek@suse.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com, 
	song@kernel.org, live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-bot <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 10:38=E2=80=AFPM Petr Mladek <pmladek@suse.com> wrot=
e:
>
> On Thu 2026-11-26 15:28:28, Yafang Shao wrote:
> > klp_check_stack() stores the unwound stack into a per-CPU buffer and
> > requires preemption to be disabled. It currently relies on the caller f=
or
> > that. However, on PREEMPT_RT even read_lock(&tasklist_lock) is a sleepi=
ng
> > lock. Therefore, we must disable preempt explicitly in klp_check_stack(=
).
>
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -253,17 +253,27 @@ static int klp_check_stack_func(struct klp_func *=
func, unsigned long *entries,
> >   */
> >  static int klp_check_stack(struct task_struct *task, const char **oldn=
ame)
> >  {
> > -     unsigned long *entries =3D this_cpu_ptr(klp_stack_entries);
> > +     unsigned long *entries;
> >       struct klp_object *obj;
> >       struct klp_func *func;
> > -     int ret, nr_entries;
> > +     int nr_entries;
> > +     int ret =3D 0;
> >
> > -     /* Protect 'klp_stack_entries' */
> > -     lockdep_assert_preemption_disabled();
> > +     /*
> > +      * The unwound stack is stored in a per-CPU buffer, so preemption
> > +      * must be disabled.  Do not rely on the callers for that: on
> > +      * PREEMPT_RT even read_lock(&tasklist_lock) is a sleeping lock.
> > +      * When called via task_call_func(), this is nested inside its
> > +      * raw spinlock and is a no-op.
> > +      */
> > +     preempt_disable();
>
> First, I thought that the read_lock() might be safe even on RT
> because rt_read_lock() disables migration:
>
> void __sched rt_read_lock(rwlock_t *rwlock) __acquires(RCU)
> {
> [...]
>         migrate_disable();
> }
>
> But it is not really about the CPU migration. It is rather about a
> nested call:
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
> BANG: The nested stack_trace_save_tsk_reliable() is storing another
>       stack into the same klp_stack_entries array.
>
>       =3D> It will break it for the outer call.
>
> Result:
>
> Either we really have to disable preemption to prevent the nested
> call. Or we need to prevent the nesting another way.
>
> The easiest solution seems to be to disable the preemption.
> But I would use preempt_disable_nested() which was created exactly for
> this purpose. The advantage is that it is really a NOP on
> non-PREEMPT_RT kernel.
>
> Also we should make the reason clear, for example:
>
>         /*
>          * Make sure that the preemption is disabled even with
>          * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping lock.
>          * Otherwise, __schedule() might try to switch the current task
>          * in klp_sched_try_switch(). The nested klp_check_stack() would
>          * mess the klp_stack_entries[] array for the outer call.
>          */
>          preempt_disable_nested();
>
> But wait! Is it actually about read_lock(&tasklist_lock)?
>
> This would regress with the next patch which would try to check the
> tasks under rcu_read_lock(). We will rely there on task_call_func()
> which disables interrupts. But it is not used for the "current" task.
>
>
> So, I would keep lockdep_assert_preemption_disabled() as is here.
> Instead, I would disable the preemption in klp_try_switch_task()
> when "current" task is checked. Something like:
>
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -323,10 +324,21 @@ static bool klp_try_switch_task(struct task_struct =
*task)
>          * functions.  If all goes well, switch the task to the target pa=
tch
>          * state.
>          */
> -       if (task =3D=3D current)
> +       if (task =3D=3D current) {
> +               /*
> +                * Make sure that the preemption is disabled even with
> +                * PREEMPT_RT where read_lock(&tasklist_lock) is a sleepi=
ng
> +                * lock. Otherwise, __schedule() might try to switch
> +                * the current task also in klp_sched_try_switch().
> +                * The nested klp_check_stack() would corrupt
> +                * the klp_stack_entries[] array for this outer call.
> +                */
> +               preempt_disable_nested();
>                 ret =3D klp_check_and_switch_task(current, &old_name);
> -       else
> +               preempt_enable_nested();
> +       } else {
>                 ret =3D task_call_func(task, klp_check_and_switch_task, &=
old_name);
> +       }
>
>         switch (ret) {
>         case 0:         /* success */
>
>
> The above variant is for this preliminary patch.
>
> The next patch would need to replace preempt_disable_nested() with
> preempt_disable() because it will be needed when called under
> rcu_read_lock() with PREEMPT_RCU even without PREEMPT_RT.
>
> Ufff. Does it make sense, please?

Yes, it makes perfect sense. Thank you for the deep dive.

It seems a fix tag should be added:

Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu")

The direct check of the current task was added by 383439d3d400
("livepatch: Skip task_call_func() for current task"), but the
preemption requirement comes from the per-CPU buffer, so I'd tag the
percpu conversion.

--=20
Regards
Yafang
