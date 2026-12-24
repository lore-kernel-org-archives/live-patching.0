Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798100771;
	b=NN9q/4Gi7ouBaxB3wVos4ltWq7RVASCfdz8s4r1rEWprPgL58X7S6wCx0q9jVHfVT9oO
	 bxzEc79kRlPg8TrHB+k1bfi6cw5666dm5XRG0TQIiJNraJQJF6lsyUhVV0bpkKVY9xH6T
	 SelulFYrHoGEMM4+K74BWHXFl7cE12GgkKHNSUb1TNbwrinUjcUwg/O/HRafLoF8gcx3m
	 oVJfoUOTMb1rYaQmjl006N1QscOEyEOB81w4aJHEj+XMpuhUIFG7bUgqmqR/DmUftE/Eu
	 RBRVZnxG6H9bQZEH3SLZItsAwmO3vkrqte+9iHiOPcb8tkuAKGrFEFtj+ALjC3FNOAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
	b=BvRDOcqiWUM6J50ypQJwQ6kH2x00JrnDiQTszCnIRzI0rqOswTAm3L8ee4F4ToxgL8hr
	 GXwQ0Bpdmjes6XKUPSjH1OuTSQBgjPHsLPdIr/GPp9Oh04AqJR3e2My8TkkNWgfr6jQOo
	 WhnEyyAVMoUcHNsN1ad5rQwNLbFSyuOwdqHLufl3+plR7IA0h4iQTl5kFPx9UfYN/3b6E
	 JOYtHavkr5zhgEat3n952PHrzfW0rWo0wpJAAYp9v+WjVF4FkfD18jAN69b36f/tLSt9B
	 IFgwU5+QYeVEcxu9Kg4sLfX80yganRZNvbnZ/gVhAWvvANQUvJ5Gn97EohIzBb12hFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejeOCHo8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A74C606A320
	for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 08:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A74C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ejeOCHo8
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-68226988f6cso1031279d50.2
        for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 00:26:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798100770; cv=none;
        d=google.com; s=arc-20260327;
        b=rJgKQU6rGXXHeaNhEqTsp/zJzmudtu4F83UnFPhX03IJQW1vC6sxi/RZzx33zbD2YA
         FZ2d8466+gqS7z7MWKqBGHVqIk+xcg5NYyqgFRzTLejffg9h8PXKE0fu2OoCQSTNY53W
         Xcw84m4Oo6XJw3LNCA60t+ee8YDjd+ACJYQ6qQf8pefd5KbiXqmE1jkUmRj6uupT4mHV
         p8UXHvcl26Bea85jVhokkH35nu/D5FC+u+hZjDVp82a104Y7hPEVYHBoXkzk8LbP7Maa
         HYEg7nJP14+LWJqvcl3P1WomQuPHYtHrW1T3/fzcg1Y0vnbguLy1KLUWwITRIt7PhEXV
         gjtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        fh=qDNTJOWL0KYvR4b+ggNhiylIRFwFIq0Gu/NF/Wf4OjY=;
        b=l4j9GFWavE1VM776Il1iPGpoLTqftkQinrPdtzC44vx4OitAsJ0TIMhBIS9UMRmAl3
         EDzTf4kjWKy/wULmqUt/OWM1abuINbJU19Yt5Lqs5xF0Irih42zfT5TTYdmFDZmy0rVi
         dtU5lmNkkOrkblZ2HdrR7D2XZMHSIUf9e/9xsHcbbNyp9tXsEGaiau11bvIObz0CsNa5
         /1a1yTysz9DBIsexuMTC9uMCEzk32jvVh+XqE/sygXautCEowx+3Vro5ZSLu81bwCnEN
         8tkb9be/7GPxjnFxAhrtvIvPDQ4BbqzY7jFcViwHRLcMJ8M+bl+NNjz1XGxhPJPqDR+H
         C+PA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100770; x=1798705570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        b=ejeOCHo8thtfEbyeV7umMLagEkIjXjlr01W8jh4AUF3E8IaqlE/UgbipKCib4RRmJd
         0roeekUZ11HXJif+y+/BMTGZNf4wvMJpeaNqF2c9Xj0WPUcEBoPJM1hzrcDMkrSGDRce
         dvGxxLFrJhXU0U8S4sFH9nkb9zd/X19iW9x28kuZoSlD3AK694TgPDqKVE4/8et19pSD
         9AmmwY3S4IbUsg93GiQsARjF1UAFRS4BUPGwNU6fSNPhKbJs6+PiweSns59XhSBgbI1I
         EZt+yU47liVZP95GxDzt5XUMGW/QOdm15f+hKC8LavZXrOe/wkewuxAsNXIUaDQ/QbEc
         /TTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100770; x=1798705570;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U/bMICfKMu7MHycPl9D1lLgMg4DhmRkR2zhnCof34ng=;
        b=Jdf0KZwMsgdz5nQ2ZA8oMxHTUlff3XyHbLHVJ3zbRtLaiUXMuneg9gUZswCL3jZ1ob
         KFFCf73L/Ll9iJFfPSQfbGC3I5+eypWQ4OcGe60VVi+flCJgsbO5IMhWzu6zmZYTePdQ
         Y4yBRiE0zSWzgu1VDWxeSkJtoHNLdgbyxqXCePIDXtHobMGmKdv4okD7n1rNjI3mnbRR
         qxNvO1AavDFkIc96Z+lrwxXmgSfoFYZPw026uEs6uuyTmPgpXVTiKSTRALiJVfC+xWlZ
         U5qx+zxmQFARCYKVJ2IT2YUOoxLoCoOMRYsy2mEr2edRdDE1AZBMFdcPBAsA0NEjG1ac
         ZvMw==
X-Forwarded-Encrypted: i=1; AL+hErHxKUs6uKZSL0rPIjTrTCVH7taGeG6qItb5uXiLh5lD/qMDmatW//O0WEJ0ywxn21hdEkCy8+TF3GWh2cA5@vger.kernel.org
X-Gm-Message-State: AB4q+uF5nA+HuK3jT/lPZDhGSXW7wJcG/HsAI5ZUkjOWIooJ+0hzh4tS
	yJ7JMhUi+ehymSkUOJqRekrKiiY0ieaMjyPdWQnkubZFtnEpPnmialwZcjqDTSuZSfQPTwRxIdf
	c/zx0ABlt3p4FHNOlTjC4h50Hgnu3RUU=
X-Gm-Gg: AZFdTZesYKUZWRC709Lg+t6anYaWRvLAXHgPYAZb3p7lJfEaEXUsQxeIotinQVPqsvU
	FbP4VhpklFlWvLOLlMRFVRdxosi9s2MNQcd1bBrWaUiP0+RFzLnqRaARfw+de5e6iWxhWlYhhSI
	R6b6bHOu7ElfSGIuRcZ5JTPW3sRh1iPjXqnTWMitkIlQzT3kWN2dxKUi7iVtwazPslcpPxMbhjU
	I4/YHVhRwQ5bX/NfI7Gk3/pS7LtOb9bT5l6L++luXVJysPtF+szzrfsh85617AkitSNDTQxuA+8
	vGPd+MiSiKl28JLoDgX04EyFbhHEJeygtT3m8Xf7WJF4Ye5mhTKsxkR3viju1xn8KAq2qE/FfYK
	H45wIYIksqIhTkurjV3h948H9qD7C/B4PTalFnxYA9vJ34EYC8slt+13QwY+1Qd3WeMViLFUqAa
	0tr4tLJFq1m7yBQA==
X-Received: by 2002:a05:690e:169b:b0:679:a2c3:b2e9 with SMTP id
 956f58d0204a3-6820eba7ab0mr2458601d50.101.1798100769778; Thu, 24 Dec 2026
 00:26:09 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224021759.37443-1-laoar.shao@gmail.com> <20261224021759.37443-3-laoar.shao@gmail.com>
 <sashiko-outbox-286771@kernel.org>
In-Reply-To: <sashiko-outbox-286771@kernel.org>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Thu, 24 Dec 2026 16:25:33 +0800
X-Gm-Features: Aa3M54pf7_YPmBMlNdQnqGPuiNK2jtmp1jBH1TfsfTWcHblFm-3ign4T5noWlmA
Message-ID: <CALOAHbBkaufhJpSYNAP4N4KMRaLXACPhZwV2pzZ948CZeWp+nA@mail.gmail.com>
Subject: Re: [PATCH v5 2/2] livepatch: Avoid blocking tasklist_lock too long
 during transition
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, 
	joe.lawrence@redhat.com, song@kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 10:35=E2=80=AFAM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] livepatch: unbroken rcu_read_lock() in
>   klp_try_complete_transition()
> --
>
> commit 0beadf582ffc2d5fc47bee8df58243f356eb8eb6
> Author: Yafang Shao <laoar.shao@gmail.com>
>
> livepatch: Avoid blocking tasklist_lock too long during transition
>
> This commit splits the task iteration in klp_try_complete_transition() in=
to
> an initial pass under rcu_read_lock() followed by a second pass under
> tasklist_lock if the first pass succeeds, and adds preempt_disable_nested=
()
> around copying the parent's patch state in klp_copy_process().
>
> Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail=
.com/ [0]
> Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
> Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimbo=
e/ [2]
>
> > diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transitio=
n.c
> > index 3d33ad01321c9..c36c68e9c704d 100644
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -455,12 +455,34 @@ void klp_try_complete_transition(void)
> >        *
> >        * Usually this will transition most (or all) of the tasks on a s=
ystem
> >        * unless the patch includes changes to a very common function.
> > +      *
> > +      * To avoid holding the tasklist_lock for too long, we iterate ov=
er the
> > +      * tasks in two passes. In the first pass, we use the lightweight=
 RCU
> > +      * read lock to iterate through most tasks. This pass will cover =
the
> > +      * majority of tasks, except for some newly forked tasks which ma=
y be
> > +      * added into the tasklist concurrently. In the second pass, we a=
cquire
> > +      * the tasklist_lock to handle the tasks missed in the first pass=
.
> >        */
> > -     read_lock(&tasklist_lock);
> > -     for_each_process_thread(g, task)
> > +
> > +     /* First pass: Iterate over tasks using the lightweight RCU read =
lock. */
> > +     rcu_read_lock();
> > +     for_each_process_thread(g, task) {
> >               if (!klp_try_switch_task(task))
> >                       complete =3D false;
> > -     read_unlock(&tasklist_lock);
> > +     }
> > +     rcu_read_unlock();
>
> [Severity: Medium]
> Can holding rcu_read_lock() unbroken across the entire task scan cause RC=
U
> callbacks from concurrent fork/exit traffic to pile up?
>
> Now that tasklist_lock is no longer held during the first pass,
> copy_process() and release_task() run freely on other CPUs while this
> multi-second scan blocks RCU grace periods system-wide.
>
> On each exit, release_task() immediately refunds RLIMIT_NPROC, cgroup
> pids.max, and the PID slot, while deferring task_struct, signal_struct, c=
red,
> and pid freeing via call_rcu() in put_task_struct_rcu_user() and free_pid=
().
>
> A high-rate fork/exit workload can therefore accumulate unreclaimable sla=
b
> memory in RCU callback queues, bypassing process limits and risking memor=
y
> pressure or premature memcg OOM until the pass finishes.
>
> Since the first pass is already best-effort before the second pass under
> tasklist_lock, could it periodically drop rcu_read_lock() and call
> cond_resched(), similar to rcu_lock_break() in kernel/hung_task.c?

Maybe a simple need_resched() should be enough

index 68ca44eb706a..b06271b245b3 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -469,6 +469,10 @@ void klp_try_complete_transition(void)
        for_each_process_thread(g, task) {
                if (!klp_try_switch_task(task))
                        complete =3D false;
+               if (need_resched()) {
+                       complete =3D false;
+                       break;
+               }
        }
        rcu_read_unlock();

--=20
Regards
Yafang
