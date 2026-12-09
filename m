Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851376;
	b=DDhV/qaptU446EZbYo0BPlShvBEpJWvZzcZCYIxmsREkKnk1snnyFobBZ3FxapoyctLK
	 zTROPcQa72KCrjxorbaeCyHv5KbIrvNQaHfuPQK/8lUTqGLjs57XfrfAkT9B5/dyEnoF3
	 pMJYE8AaCS7cH1Np+I/fG/SwJiuITeSMIMQL0jSCaUd55iBZnq7x3xuhWJdRM8l1RdZm7
	 GXuQag0DyksbQeiHfFccmgguV9eax8T3stGv5VYS6qO3FAOxkcoDX40DTNBgh9Bl7Oy+T
	 nVLkza8dx0IKo/5hF769gfBYaNPpNCy+WPNV0AUD52jpP92N+JdPbQU+evPE5SrLfDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r/7492RIbG+pGVs4SNqVGmSsyg8k3IlWfjtFZ74hQUI=;
	b=UF0XY47GBgbXFdWmcv0am+S6i/CQgT07RMLlwgXdh6Q3dRH3s8vQLL1bMcLAqabvqLJA
	 Y+hXn5kZgE8vEAa3orK+vQxP+FDJ1fBeoXYUg830x3YZekuVD0PySc3NvdFrf9gGhW1fH
	 07rXWjEcq7j6pYlTeIbXCQr1VudxlB4KvFlCKOtUJajsHqQ9+vk2huTKGYL6DiXHs6Jrn
	 cOvJ61q3G+k9ZJ/EMfGH1DZy8Mzavz0tzAl7Wj3EG+h7jVy8Z9Zr5CKsG7Ro7maTog7nc
	 tY6ywHVfcdk8YZzQf7ijtsRUqtrcL3Wng0vnOAFKQnA3o03aEKIO+s8pKL+fiUOaPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKR12lDc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE22606A31A;
	Wed,  9 Dec 2026 21:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eKR12lDc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543F81F00936;
	Wed,  9 Dec 2026 21:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851376;
	bh=r/7492RIbG+pGVs4SNqVGmSsyg8k3IlWfjtFZ74hQUI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eKR12lDcZdmoY5JiTuzTWrC0Fo/6agkONe6obu6I47dpVFrGVfztONKx6uZVfdcfK
	 U7lZ3VHqb3pkDdyjbx8DUIYcM+2x13mgQfsODDlX9laxg6XzjcPXbpz2WkdE2QWHjx
	 MDXCPuV274iansXt80CFjuRJNqmBCYtkteuA/5Q0p4IhpkTSpY1JMApnZ4ciWU+0D2
	 W/K7QPGNy9nDjvjFxE/8HzBsbR16aVCeu1hJG3Ie0D7i2VQFanwfjqWbk+NVUTuG7W
	 IHOIfeSJw+Y5lhzDU1Qz1sfHWA2ip9/GK0Q5x1OzUVURBIokI12fx5EKZJyh6hbMh0
	 NlBSPFNKeRezA==
Message-ID: <sashiko-outbox-259717@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 03/31] bpf: Make bpf_spin_lock helpers
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Alexei
 Starovoitov" <ast@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, bpf@vger.kernel.org, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>, "H.
 Peter Anvin" <hpa@zytor.com>, x86@kernel.org, "Juergen Gross" <jgross@suse.com>
In-Reply-To: <20261208212023.2149318-4-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-4-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:22:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: copy_map_value() and bpf_obj_memcpy() not marked
  __always_inline
--

commit 55da5a8b71d878cf6972ac581b92e8a614030ca5
Author: Song Liu <song@kernel.org>

bpf: Make bpf_spin_lock helpers __always_inline

This commit marks the internal bpf_spin_lock helpers and x86's paravirt
queued_spin_unlock() as __always_inline so they remain untraced once
plain inline no longer implies notrace.

> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index 0f4a709682406..f8dcc37938e06 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c

[ ... ]

> @@ -330,7 +330,7 @@ static inline void __bpf_spin_unlock(struct bpf_spin_=
lock *lock)
> =20
>  static DEFINE_PER_CPU(unsigned long, irqsave_flags);
> =20
> -static inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock=
 *lock)
>  {
>  	unsigned long flags;
> =20
> @@ -353,7 +353,7 @@ const struct bpf_func_proto bpf_spin_lock_proto =3D {
>  	.arg1_btf_id    =3D BPF_PTR_POISON,
>  };
> =20
> -static inline void __bpf_spin_unlock_irqrestore(struct bpf_spin_lock *lo=
ck)
> +static __always_inline void __bpf_spin_unlock_irqrestore(struct bpf_spin=
_lock *lock)
>  {
>  	unsigned long flags;

[Severity: Medium]
Should copy_map_value() and bpf_obj_memcpy() in include/linux/bpf.h also
be marked __always_inline?

copy_map_value_locked() calls copy_map_value() while holding the
bpf_spin_lock with irqsave_flags populated.  Both copy_map_value() and
bpf_obj_memcpy() remain plain static inline, and bpf_obj_memcpy() has a
loop and three memcpy() calls that a compiler can emit out-of-line.

Once commit "compiler_types: Move notrace from inline to __always_inline"
removes notrace from inline, an out-of-line copy in kernel/bpf/helpers.o
becomes fentry-attachable, allowing a tracing program to re-enter
bpf_spin_lock():

copy_map_value_locked()
  __bpf_spin_lock_irqsave(lock)
    local_irq_save(flags)
    __bpf_spin_lock(lock)
    __this_cpu_write(irqsave_flags, flags)
  copy_map_value() -> bpf_obj_memcpy()
    <fentry prog>
      bpf_spin_lock(lock)  <-- spins forever with interrupts disabled

Even if the fentry program takes a different bpf_spin_lock, its
__bpf_spin_lock_irqsave() overwrites the single per-CPU irqsave_flags
slot with disabled-interrupt flags, so copy_map_value_locked() returns
with interrupts left disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D3
