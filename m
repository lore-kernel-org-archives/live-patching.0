Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816879;
	b=UatQRQr+UViZIylMr9DMhYsStuKPRidebHwXL/saHIJAyFdajyGZ+X3TtFK0s7Gq6Art
	 ka64qy9+Usc2TegfXipKpYrhvpQdn097HWilWsHWWFl8mohPnlqEaTmJRgGMgbB7hqQkF
	 WWBm+zH+ZWCzKUs9bTCvPD1C0ha0DZ48n6SmKQlpVinxdV4Odk22pVhvgU11WAfaoEG4p
	 M6Wl2NWnwAxozZfCo4ZN6RotlQG3zmLOHM1GhEy11ev8E0MjEM6M73F07Q8l61LDbugus
	 Rg1MncJGCFaQyih5qteG6Y0sZOcNcsmw6e1l929BGBb3XPAG2nIa2gqP4A3jbtHLCcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
	b=KpuxRq2cQr5f7nzTUcZ47Q1WPvcQZkONwlKe+z1t1bWIGp6BdZ3p1d5qRBchp5guL3/R
	 v8DKGJDZf3pBWXMq/KYwFctE7DTacO6beyCUH+Tne8tPNY9BMKuXWHSTuQAjnY2VJ43q/
	 zGplH2xsP+LzZQ2QD4IovBNDxsAE8cJKxA0RcsX4KBOSTA2Q1QxRcRW+lKSnVUlsCeXxH
	 +3KvRbTSoy6W7DogvKMKpOvV+BrkTpYLoe+yyuLIfVt7xzMc53aIwanH668C69vb3RZEh
	 WtyeYuPq3mZPE9OGsljc8hmqnGLCjRRLWXzkhetzkkPLaHWdxHYyacWoA3h8mHPJdsw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZ7TrNfb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43173606A32D
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 11:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43173606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YZ7TrNfb
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67da69e7c31so898104d50.3
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 03:47:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796816878; cv=none;
        d=google.com; s=arc-20260327;
        b=BU70lSS4+9oct+9EyV6qmaMcml+dTongfixPtGZWDPRgc8QQKQBAGtNvcXFjJEaiI5
         1TF3xIVVx/RO5EUEU6jQAWbJqNBSjmmQOqZUGPSlqg/JVnAS6VZx5g3usF/aI7biWB3W
         UT58HzLPHTtgzmLd/s491H30KToJ3H6yqCSDGfKUpJ2xRVAwnRYOeih42ZfXa+WxkrWQ
         NVW6z7K9LEq6MW/fkPLxzpbWPT4kj428aHjFGIdmKs4D9f+UxNekkrSCF9cOo/T1xNzv
         1ZLV0rHouzDkytPn9h366nFQ5t/y4HXUAU8qzv7r8MS3qyHrSBSkmLnMYyexF7Lq0Sd2
         z/Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        fh=R2cBQk1Mzhnp5ZdIiNw56STKlPKfAgItLz+fqZYllfs=;
        b=lfXHXKjlZ+VkZHQq//betclgfiLVKhYs6bDbmWB4BhQwAaYjMtxB/K7+mXbXqLSRWv
         v7sZ19yasL0nipkfnQFWZNuVBe6skKbzQr86qdZaf/guf+XUfSVLTBOlx3mzYzcksivv
         JyROWGu4OaOev1BMrsIzJA3i8QFLjEM4iYTrRBRDCCosPBdrzuy5g4oHGdYdqQo/fOYf
         AO9HfNf969ofTHiaFkgBAiIdJ3IHFTsNgZbyz0aD3gFtGp5k938351uOuNYXkHm4/EyF
         Y/ROl7lKiWro/NzLzQJaRaFwpHsxMb+d2w9IHYVMu0mPlCcqgvYtKYOPE3NSkMpPq89C
         6j4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796816878; x=1797421678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        b=YZ7TrNfbPEcH+nZUHsFVBY+I0PxyG41APcRuegD/wtH+FX0yDh8FmlTcf7XovylyYJ
         Q5+BdpPpczFDJua86UNkOLuUfTVElEAVq7AZ1UmZEHvVCBGWgwzVn2WWKpgC2A1xD8V5
         Jk1x3JLv4NTrx2Clk8uHHUMmhNGti5NzyRyfw+F+0M32Hn8pE42axSi3IwApIopOcpPi
         I3YMTClqv6n95SOFOZyVUTEywP88ud8FpVbwrVslTJTa3iSRLGOObC8Oqbw730BsmQnQ
         WolXRXSbgq3MmhvjqAXU2LNlQq5jbKXmIE7J6IAh58wZ2qQ6WyhyuCjUhtSpM41RvW8k
         TV/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816878; x=1797421678;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sHQaIVeux3JXmjxLB6FQtmgkDIPueasUo05JNveusj0=;
        b=dV3J+c7dkS1KYDI2xoni/96ht2QykWRUecOEQi07uBKugJuw8hpR8i/l9yBsHDjNrb
         qULWp5wc6pHiA/IaQ9s7y9kwKtvEtP+KBZ1fnM2aubbTtfol6e5eQ3aXVbrWJ6FVJFMd
         C648PF9eoUXYyzODPPQ1PedfHNUWrk//sqfQu9EAku7GuS6W8nHnVkHqPCEQIWbyy22s
         IcKcgksq5ymGxDNYCGGOpxVcqk3XaFLyl2TeC6ML8268P5HOqU+ZegUPym3+jr9J45Dk
         oERr2rT+2rcyamupQhRjMjirgugv/RZJi4vlSeyvEaelctwvPnUoYRnX537j726uYEir
         IXDg==
X-Forwarded-Encrypted: i=1; AL+hErHV8Nx2kK7boY7/UNbWUPnyTvEUWJnLxEh16AmnRnqsbNrdemPGySc1qUWIR0efPB6bylQi7NT1hy0maFrK@vger.kernel.org
X-Gm-Message-State: APuU4Z8xZxRMAnheIz0wJlnx26FQFue1hWsFVWiEnuv7Um7hr8wq8UV9
	utjQdxU4Ka9Mt2FIVhxcynZ5H7XZ4NPc+WH33isg7PuuLgeiQQS3q2dRWWRgzT9oKKx6zOJBfne
	r5k2CaSO4XXGYe3P1buABjMU9sNskb/g=
X-Gm-Gg: AZFdTZdmSwu8LGV9tBzvgCSOd+eL0HmumRiDI+uXI9xUqyG+qN/o0734/LUJ6TLNHwj
	jR0jPoWH/inYBqbGWYu5Y97VNG1CsWYcOhgy/f/uGhnkPy++rgsCH4GApn2rsG2kSyePRL3wmOu
	mnk1yMzWhsd4NvPuzwNM/EguQTKtDkghxv4o4qhjyNkvfrZ/EhEwwJVWtnM/BnQq1V1OWE7CWVc
	bq3c2Kr5MJ7ZjEr9YaXLMOGGDshdE3i0MB8Le6ANtcGqSOIIP8igWCFHiNK6VPDfQyILHLWAdGM
	tRlgVknoiVtA7/fzY13KlGf9FwjalhVN6bg5TGPzTO/+Ec0LSIxCHRE62OC1qaKlttTnQvE0umS
	IFeBrKPgju0FNgpWC7J16MEWwGkWAan7l8NlEd4R56+0M+v96bihr7nQuSjgwVeGisno=
X-Received: by 2002:a05:690e:a47:b0:67d:b5fe:1ce1 with SMTP id
 956f58d0204a3-6802da9b0f6mr1065434d50.20.1796816878013; Wed, 09 Dec 2026
 03:47:58 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123024119.16154-1-laoar.shao@gmail.com> <axfQ_IkoyYU8FPwa@pathway.suse.cz>
In-Reply-To: <axfQ_IkoyYU8FPwa@pathway.suse.cz>
From: Yafang Shao <laoar.shao@gmail.com>
Date: Wed, 9 Dec 2026 19:47:21 +0800
X-Gm-Features: Aa3M54qfkNRsn011EVj9UB3ObIPgE8311ZO9IBfM0jnXhOuh5XSs1RrxRgbJb_M
Message-ID: <CALOAHbCCG+rvRBCX=2HJ8GPQ+wyEyyOwxthpvqZtFe+xqvoWrA@mail.gmail.com>
Subject: Re: [PATCH v2] livepatch: Avoid blocking tasklist_lock too long
To: Petr Mladek <pmladek@suse.com>
Cc: jpoimboe@kernel.org, mbenes@suse.cz, joe.lawrence@redhat.com, 
	song@kernel.org, live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:42=E2=80=AFPM Petr Mladek <pmladek@suse.com> wrote=
:
>
> On Mon 2026-11-23 10:41:19, Yafang Shao wrote:

[...]

>
> IMHO, the above backtraces and times are not that interesting.

I will drop them.

>
> > =3D=3D=3D [2026-11-15 15:18:08] klp scan held tasklist_lock(read) ~ 350=
4145 us (comm=3Dkworker/8:2)
> >
> >         klp_transition_work_fn+36
> >         process_one_work+492
> >         worker_thread+83
> >         kthread+235
> >         ret_from_fork+31
>
> This part should be enough to show the problem. It shows that the
> tasklist_lock gets blocked for 3.5s.

I will simplify it.

>
> >
> >   crash> p klp_signals_cnt
> >   klp_signals_cnt =3D $1 =3D 1
> >
> > The latency budget of our redis workload is 50 ms, while the clone() ca=
ll
> > observed during the livepatch transition took ~79 ms.
>
>
> > Environment used for the reproduction
> > ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> >
> >   server: 256C AMD EPYC server
> >   tasks: 1000~2000
> >   number of patched functions: around 80
> >
> > Solution
> > =3D=3D=3D=3D=3D=3D=3D=3D
> >
> > The redis application can work around this issue by removing the clone(=
)
> > from its data flush path, but I believe we should improve this in the
> > kernel if we can.
>
> Use the imperative mood, please. It should be enough to make a
> statement that blocking tasklist_lock for 3.5s is bad.

will change

>
> > In 2025, we discussed completely replacing tasklist_lock with RCU [1], =
but
> > Petr pointed out that it is far more complicated than we expected [2], =
so
> > we ended up abandoning that idea.
> >
> > We still have a more lightweight way to partially replace this heavy
> > tasklist_lock with RCU, as Josh suggested [3]:
> >
> >   : Maybe klp_try_complete_transition() could iterate the tasks in two
> >   : passes?  The first pass would use rcu_read_lock().  Then if all tas=
ks
> >   : appear to be patched, try again with tasklist_lock.
>
> Please, describe why it is not enough to replace tasklist_lock with
> RCU in an imperative language. And that it is solved by the two
> phasses.
>
> It is great to add links to the older discussion. But the basic
> facts should be mentioned/summarized in the commit message.

will change

>
> > This patch implements that suggestion.
> >
> > Verification
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > I verified this solution on my test server:
>
> Imperative style: The solution has been verified on:

will change

>
> >   server: 64C AMD virtual server
> >   tasks: ~2000 processes with ~8000 threads, ~30 running
> >   number of patched functions: 200
> >
> > - Before this patch
> >   the maximum clone() latency during the livepatch transition exceeded
> >   500 ms.
> >
> > - After this patch
> >   the maximum clone() latency during the livepatch transition is below
> >   20 ms, which is within the range expected by the redis side.
> >
> > Link: https://github.com/redis/redis [0]
> > Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gma=
il.com/ [1]
> > Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [2]
> > Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoim=
boe/ [3]
> > Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
> > Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
>
> > --- a/kernel/livepatch/transition.c
> > +++ b/kernel/livepatch/transition.c
> > @@ -681,17 +707,25 @@ void klp_copy_process(struct task_struct *child)
> >        * the thread flag was copied in setup_thread_stack earlier. Brin=
g
> >        * the task flag up to date with the parent here.
> >        *
>
> I would add here something like:
>
> <proposal>
>          * Note that a _running_ task can get migrated only by itself.
>          * It can be migrated by another context only under "rq" lock.
>          * So that the disabled preemption is enough to see consistent
>          * values here. And no extra memory barriers are needed.
> </proposal>

will add it.

>
> See below why.
>
> > -      * The operation is serialized against all klp_*_transition()
> > -      * operations by the tasklist_lock. The only exceptions are
> > -      * klp_update_patch_state(current) and __klp_sched_try_switch(), =
but we
> > -      * cannot race with them because we are current.
> > +      * Disabling preemption explicitly is only needed on CONFIG_PREEM=
PT_RT:
> > +      * there tasklist_lock is a sleeping lock, so write_lock_irq() do=
esn't
> > +      * disables preemption. Without it we could be preempted between =
the two
> > +      * reads below and the RCU pass could switch us, tearing the
> > +      * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
> > +      * tasklist_lock already disables preemption, so this is a no-op.
>
> My first reaction was that this did not make much sense. The disabled
> preemption is not enough to serialize a code against rcu_read_lock
> in general.
>
> I had to consult this with Gemini ;-)
>
> Of course, I missed the basic premise. The task can be migrated by
> another context only when it is not running... It was not mentioned
> anywhere in this patch and the touched code.
>
> Also I was curious whether we might need some memory barriers here.
> Then I realized that they are provided by the "rq" lock.
>
> This is why I suggest to add the comment above.

Thanks for the detailed explanation.

--=20
Regards
Yafang
