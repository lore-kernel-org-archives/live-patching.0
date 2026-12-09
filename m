Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851378;
	b=Y4RzJU3Ez5XP8XMa+1C2AW+rygq0SEiM2ZlpO7b3Xvu8k47LEpU5Q+s4StFqEBMZ0EKI
	 50rA6Ug+kR3CGGRTQnVQP5MhjD0+c17lvPMTVegr5rmqvp1+nsoOZR59FG46hHr+bKUUb
	 PuhFEX7NYmXoiEwWrpnM2B/SpWNma0eWc++seSqGnGY0VLhrk73nGbd73qlkYmHH5Zx+Q
	 c7xlzOOZCbgI6RQEhAs4Z1p5xASfuzxEfDkVCzY4DIUZ92qVxGcSiQEKzKM28dhFCyRL9
	 kuGXMU5IHBrUjRZbVQ4EEEOo0eRpPiXmcuFpzoXc+kw67tKWqrD4gLezmUEUji45Bsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Uh6LkoARUx70QY9m5H8PNnsk8BvFpXTPn6XWO/F9YcQ=;
	b=jb1hdGO0V5e3bBNS2j4eJWlC+wbk7uNkLX8NEQVXDmICiHMZspm9CA8sSjMQnv6k+cCA
	 jz6s2L9V7VfRqy4ZCHw4xE5WF1hDRwRuJFAynGNGru6v7o42zZHbCYT7rzIpHGkmvWTQE
	 erV+xVB0nQUTm63cJvGHL2FRTwLJXuUefqt+DWtGkvpWBAkIKvL9wmGGrztZPBTW+UD2K
	 gpKzteiW8ljVoIYkt1QnFQz98dqtQgMwPLJZ25ifp4Ej+DuadCg/Jz2M0yje1wVfHVOrP
	 4uQiXy3yKGxzdLSZyqzc277wyjPizh3Um0ifD0Z9h+JgW+Ve5f/oOdWc4fzsnAUQhRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="at7YO/LH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F90606A31D;
	Wed,  9 Dec 2026 21:22:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=at7YO/LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027421F00936;
	Wed,  9 Dec 2026 21:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851378;
	bh=Uh6LkoARUx70QY9m5H8PNnsk8BvFpXTPn6XWO/F9YcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=at7YO/LHPVpoY2pNqR+I7zhJFEqBZlIPBPKPgWn+cQg8msDsLld33DkT3LXkntjcT
	 09AB6prPO/Ah8pS1RUrf9f8MSWvzmqDwVRvbIVrnDHi5sRsxKK5kBiGsqVYbnWO48y
	 Rw7ZpONhm0Cx4gxVEvPK/jQ14xPsW9UoBhAM10CYODGCkdZuL75DqFjp5Rx9hGNMhZ
	 aOwWv7OOzBJpfyHMOJmmGd6A3RZPfADBg/n6UFPlWrE4bqLeR/ZLsxhajJP1DSWsuj
	 Nu0pfawrBPwu4OpJgkFAnlAYi0bYacg2BBpQLHLdz8ic3pLOMtUNTNZYmiyfWRruKt
	 9E7Q+J7lBzWAQ==
Message-ID: <sashiko-outbox-259720@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 06/31] u64_stats: Make the update helpers used by BPF
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Ingo
 Molnar" <mingo@redhat.com>, "Will Deacon" <will@kernel.org>, "Boqun Feng" <boqun@kernel.org>, bpf@vger.kernel.org
In-Reply-To: <20261208212023.2149318-7-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-7-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] u64_stats: 32-bit seqcount write helpers call plain inline KCSAN
  stubs
--

commit 90666bb3e9ef93855c35e96bba519517653d2dc9
Author: Song Liu <song@kernel.org>

u64_stats: Make the update helpers used by BPF __always_inline

This commit converts the u64_stats update helpers used by notrace BPF code
and the 32-bit seqcount write helpers they call from inline to
__always_inline, so they remain untraced if inline stops implying notrace.

> diff --git a/include/linux/seqlock.h b/include/linux/seqlock.h
> index f865491c4f2c2..b220a3002ea68 100644
> --- a/include/linux/seqlock.h
> +++ b/include/linux/seqlock.h

[ ... ]

> @@ -426,7 +426,7 @@ do {									\
>  	do_raw_write_seqcount_begin(seqprop_ptr(s));			\
>  } while (0)
> =20
> -static inline void do_raw_write_seqcount_begin(seqcount_t *s)
> +static __always_inline void do_raw_write_seqcount_begin(seqcount_t *s)
>  {
>  	kcsan_nestable_atomic_begin();
>  	s->sequence++;
> @@ -447,7 +447,7 @@ do {									\
>  		preempt_enable();					\
>  } while (0)
> =20
> -static inline void do_raw_write_seqcount_end(seqcount_t *s)
> +static __always_inline void do_raw_write_seqcount_end(seqcount_t *s)
>  {
>  	smp_wmb();
>  	s->sequence++;

[Severity: Low]
Do kcsan_nestable_atomic_begin() and kcsan_nestable_atomic_end() in
include/linux/kcsan-checks.h also need __always_inline?

When CONFIG_KCSAN=3Dn, both stubs are plain static inline.  Under
CONFIG_DEBUG_SECTION_MISMATCH (-fno-inline-functions-called-once), GCC can
emit empty static inline stubs out of line, as seen in 9ac50f7311dc
("context_tracking: Always inline ct_{nmi,irq}_{enter,exit}()").

Because kernel/bpf/syscall.c and kernel/bpf/trampoline.c each call the
u64_stats update helpers once, an out-of-line copy on a 32-bit kernel
becomes traceable once commit "compiler_types: Move notrace from inline to
__always_inline" lands.

Attaching a BPF fentry program to that stub would then cause infinite
recursion in bpf_prog_inc_misses_counter() or __update_prog_stats().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D6
