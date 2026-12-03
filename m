Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796264348;
	b=C+il87Z7m+vuiEaD6KT+6v2dLVSOuDU6Btp36oJQnMMxYAqP5Paw7Zu9UnQqdpbpVouh
	 wuSRCdp7uJiH9BhuFTcfhqQwWUORVB0JQy+SOh93px0zsgTfzH4yEkj00sT4pylCvVt5r
	 kQxsrEDU5Sax5eKjWb8UOz8Np0Z3jIHNyWfT8NhR0EqksQwtHjWKemtEadJC5TBMJlJnf
	 WIbpUdQEmcissGk4u/LOWhLoLgclowpCFA8/NJX9Tb7k9/HeCpGUoUCrpkDYm6N8cHNDT
	 QDicw8PoTTpZ8d6Eyg3jpa1B7I93upXgwBiKijQjYFotW9cjlD80rKFW10AsKb8S1Gw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
	b=UEs6HUhR3fL3NHQNVcPThWIq9DI4OIJ30qC1dJBh+4coqc+LSyMU+lUSnIYHCxGWW1+l
	 92QrimV7A7ObLNfrZeaRtFYePFcV17HI2iuDSYhLr5iWt2T5hIuAEQYy+gd2kKYo+K1Zq
	 AhMZiK3e+55p/p/G/SO2F9TJjkvMqbXKR3tRRsj3rMoY5wMfoPF7zunwO0JRQoPn8nMZw
	 HLMnEqR/I8x5LiIY5sooc08VVQCwtEXDiHCLPBpQEOXTP+XboOVKC3/TVxJcgHH3B6knC
	 yqzNwd9/NagQi/Ajg8uyIXL35FMnYfPqYKhk+IY45Waz/KeFw9cYeVb4s7de7VyK9/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BufdijXZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.49
Received: from mail-ua1-f49.google.com (mail-ua1-f49.google.com [209.85.222.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 377EC606A322
	for <live-patching@vger.kernel.org>; Thu,  3 Dec 2026 02:19:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 377EC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BufdijXZ
Received: by mail-ua1-f49.google.com with SMTP id a1e0cc1a2514c-99e1babd683so7213565241.0
        for <live-patching@vger.kernel.org>; Wed, 02 Dec 2026 18:19:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796264347; cv=none;
        d=google.com; s=arc-20260327;
        b=L/Yi/9l+mRBM4AfkUupJMBjcWBK4GOKiRn2XyQacc7H9Z/i1G7v66DQWnwFzmEgjoH
         9cIfhaodG3roBvoF4QOoevF9Abz2RclsfgY8EvHcqJe+NNVDwSQpz/nrM7ABT/B5hbRP
         VVFywW3eBYoHGeVNpXMcsKsezCjru8hX9/OIFFxyiX4NPCkOKl9jYm+PK4UihOiFD1gv
         gDDx3nnoElb3u7xuNVvjX2iu4sxtKUZV01/sNCLnP0v9nEKjql2dp2HTajd5fOlknEtB
         goKGYSh4zu0c1EnzzYpu/w5Ho/7XMVq636UfW524cye5mIYa45ERsBX3yX35j0TvKV2u
         vc6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        fh=exJRrLK3NlDdefF7KF5Eo2cQK9IEChs5yLkPX/tf7Zk=;
        b=k3/6mH8OfPAcyib75S2LrHrxsnay8dQb3qGgwsmOl/pUvoiZMUzhpbtouaDNnurtfp
         LK6uN2sDfn4LtkTXSYkvW2hHjmV6qcgZ2woikjKg3d3x8AauZFA29ZAthznbwXFjt4/Q
         F+Dyba0DA9/N2pXfNA28AvEBhcccCzI0dYXgGdrns5N8adEa1ECCxsemjuvUOSQDPv70
         g3X8kOJVggzfYU5HKx0c5TUvG3w597BNMXNn9T1gi7GurFxSVrQLrcsv4SkXLfh7xMAs
         gO7+Hef4Hnlk6aqv1DDOZlDeOZM2FEBKdLJtiOlwLoTnXu3MkA8h+snd3cBunmvT0NR3
         rFfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796264347; x=1796869147; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        b=BufdijXZop2gOkHMjq7HXQoHYeOWK8wAlHSObDmiB/6fJFYNkQktr047Q9zaxk4jAH
         Cgea0KtybMilkVVNv44Z/MSPpxGaxGTY3Xdh5kuPRQ962DGaaLpASlJ1dNelz+vedfT5
         8VSNOUxH/lnY479jM8grXFqF++RpOKCmq46qOWkisPj98WoSWsoLdUJjXmdGWpGaMhvV
         RPqLPBMe7or2PWdHW3qrSF5jpp/85TcrSOydx+XIIVy8eRdCx5DwK6OjZ654mb4/tWAq
         uF2HrDxy6cVDFGHRyrOTkySBp/SRE/mEBBUuIubSs7gr2LiGfWoIzk8GjCdkal2ciorn
         AnWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264347; x=1796869147;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8E2C4gjqPEp53gZNTInx2nuFNk59DUaGDuGbr6qS8M=;
        b=t5jLtjeHS0C1RXlo2pLJUTr9wBq2LYGS+txzpkvmUrQexdWjRII2fK9TReUXp1T8KY
         bZDA7EXfosSAJKmkPhUUrckRuodGhpZq4CSXYq86wA7144L0ayF5TzgvEP//Bd/lRy2u
         rtgLAPwQYsXhbpqGVx6P4gGXLU+n1kdy2eghCMU/GsjnhFVi6EH2GhtMe9v6DEpFSU/E
         ZrFw8MOPPv2gfPU18keqO1cTB53u2Jhg+F1DSlPW+Q4C/puBJuJ8DxRdey97CE0c76BX
         zafaXeKam0VeseBBMxI9TE1cdlVr+FY5JbqtRLw4lIr30KJeDefRPNXviJjo+eCt7UHY
         pC/Q==
X-Forwarded-Encrypted: i=1; AL+hErEm/EeV0iAhZ1LXi2zogiFnk996sPhPFF20cA2uQniCwHAhC/92TbyKQTVAd80q1IwXG8DrIB93y80EXXta@vger.kernel.org
X-Gm-Message-State: APuU4Z8ni0h7rx+14YhOGHwHZUYoilQtqrw4VtXhP4SZsFhu2QVd5rzo
	Rx4Q5KyySttiLC+HzxhORfFkPsOXm1lmrGcVZh6jqb67DcpZTXXZA7G1DcNvS4DhUshBwkUtkak
	+MQyFRPARJ2Q4X5+miVfvaZ8ME45F4QQ+XZk1k+tg
X-Gm-Gg: AZFdTZf5kKDHXx1b/sFzE3x391Ix2GJBDGrQUwZZFb4NDra1C+ApOiBkNkedugvFQyr
	FWqlHGyE3q/vOMKF3pp99yb3g6nnmK781wj93NmDaSSZc5qrDh0SRHbrhn9JajqpzUBtraQKdXX
	O2IQwiLEtOfeaVEAtG/CayAF6xMaCPohb8NAvcT9D2dh1HeLia6Sz2E8stINEzI24GqnuNnDnkW
	/W02aeA4DBz1hkdPxh8NJACCErY3flTLo5CW9nw1jwrqGirCpQ8Ln6ByGmcncwcfwO5TY7ifR+y
	dDit7UrH2BHMKTDAjLgVzeCo/gHRIcypv2/xcO+5zZjkMYcS9JhP19WurssRYMgF/+9UqT3eaPy
	CLrxWZEZVbMetMW5FL4S8l5IhxR99oBazcbG2
X-Received: by 2002:a05:6102:4245:b0:7d1:cf05:f2fc with SMTP id
 ada2fe7eead31-7d73963a40bmr29346076137.27.1796264346571; Wed, 02 Dec 2026
 18:19:06 -0800 (PST)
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
 <20261125041900.3243569-2-dylanbhatch@google.com> <sashiko-outbox-232592@kernel.org>
In-Reply-To: <sashiko-outbox-232592@kernel.org>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Wed, 2 Dec 2026 18:18:55 -0800
X-Gm-Features: Aa3M54oTbe4RXgWeFwHSaFjnakU0jEqvSl22IMqnLYx42IwXB8wFX8umc8XfISU
Message-ID: <CADBMgpxjp3d40x1b7=YonfvMhSLKUYLgiwyR=8sTw1Ze2Q2W6w@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] sched, livepatch: Fix transition stall for
 CPU-bound tasks
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 24, 2026 at 8:46=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] livepatch: klp_sched_try_switch() transitions task inside
>   klp_ftrace_handler()
> --
>
> commit 838d28a5585cbc1f5e4b8cf8405e19da19b1f60d
> Author: Dylan Hatch <dylanbhatch@google.com>
>
> sched, livepatch: Fix transition stall for CPU-bound tasks
>
> This commit removes the TASK_FREEZABLE check from klp_sched_try_switch() =
and
> updates klp_send_signals() to wake PF_USER_WORKER threads and call
> resched_cpu() on running tasks with pending livepatch transitions.
>
> > diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_=
sched.h
> > index 065c185f27638..533b754f10da4 100644
> > --- a/include/linux/livepatch_sched.h
> > +++ b/include/linux/livepatch_sched.h
> > @@ -14,7 +14,7 @@ DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
> >  static __always_inline void klp_sched_try_switch(struct task_struct *c=
urr)
> >  {
> >       if (static_branch_unlikely(&klp_sched_try_switch_key) &&
> > -         READ_ONCE(curr->__state) & TASK_FREEZABLE)
> > +         unlikely(test_tsk_thread_flag(curr, TIF_PATCH_PENDING)))
> >               __klp_sched_try_switch();
> >  }
>
> [Severity: High]
> Can removing the TASK_FREEZABLE check switch a task while it is preempted
> at the end of klp_ftrace_handler(), after the handler has already redirec=
ted
> ftrace_regs to the previous patch state's function?
>
> During an unpatch transition (or a stacked/replace patch transition), a t=
ask
> with current->patch_state =3D=3D KLP_TRANSITION_PATCHED calling a patched
> function can be preempted before ftrace_caller transfers control to the
> selected target:
>
> ftrace_caller
>   klp_ftrace_handler()
>     ftrace_test_recursion_trylock()       /* disables preemption */
>     ftrace_regs_set_instruction_pointer(fregs, func->new_func)
>     ftrace_test_recursion_unlock()
>       preempt_enable_notrace()
>         preempt_schedule_notrace()
>           __schedule(SM_PREEMPT)
>             klp_sched_try_switch()
>               klp_check_stack()           /* sees only func->old_func */
>               klp_update_patch_state()    /* sets KLP_TRANSITION_UNPATCHE=
D */
>   /* returns to func->new_func while task is KLP_TRANSITION_UNPATCHED */
>
> ftrace_regs_set_instruction_pointer() only updates the saved IP inside
> ftrace_regs; the return address slot unwound by arch_stack_walk_reliable(=
)
> still holds func->old_func + MCOUNT_INSN_SIZE until klp_ftrace_handler()
> returns to ftrace_caller.  When klp_target_state is KLP_TRANSITION_UNPATC=
HED
> (or when patching over a stacked patch), klp_check_stack_func() checks th=
e
> stack against func->new_func (or prev->new_func), so klp_check_stack()
> succeeds and transitions the task.
>
> When __schedule() returns, ftrace_caller jumps into func->new_func even
> though the task's patch_state is now KLP_TRANSITION_UNPATCHED, breaking
> per-task consistency.  If __schedule() context-switches the task out afte=
r
> klp_sched_try_switch() marks it unpatched, klp_complete_transition() and
> klp_synchronize_transition() can also finish unpatching and allow the
> livepatch module to be unloaded before the task is scheduled back in and
> jumps to the freed func->new_func address.

Will fix this in a v3 prep patch.

>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261125041900.32=
43569-1-dylanbhatch@google.com?part=3D1
