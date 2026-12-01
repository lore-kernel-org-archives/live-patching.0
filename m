Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100057;
	b=TQr4F8EoiPFfwbN3GkXNzaffvhQw8iLZEi9QiJ5tzL1sy75ofDWNPPL9iyazmk/NuxjY
	 nWowlNVY56IAd1tNfxglFD2F9yCm1qmww+Dh0fgbKQAwTdWJqGxRATsnDNSNHreliFic7
	 qh3muGT0iZQekMr7otmWgGJA+x9RXUi/SzguK0dPIsJbFnF3VG1ftjcBUFdBp5V7RD1qn
	 1fYEs4cHOMQx18oQWD1OPPWam5eExcBNqHTaKe4ZuNBdXS5XOXb4yDbvup5rrHFiukmaA
	 tAc0NT2YmCrZBuw6Kj3GO1m9JTD7uZDFrbsCYYUJjTtUhyAkUONqHqxQhzS3OXftpvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100057;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	b=NOdwQ/4c0MQoLXLjLr0sT3X+/uRBRgqjuT4q683GIVYwtQUmyOsCx+C9H4LE1NbDDbUX
	 cWqzCH1/faROFC8gikH1TP7oCadp+IubnHAnU+FBu12Rm1U9PL4Kjf+eEpPKyJT5WQWs9
	 2xUHHcz6sSAeJgXxVfdx0TWw7eGzxo1h6Oa+BRrHVR2QMivBVzRA+L5/9kIkn+4umaha+
	 1EK6HO5QsaXntxGrHY6Kqqp8AMkOOG2fHGpFfAv7gLkowgidDZBQGEUyIOdPJ4DXgSouR
	 UA8JPgf3fWl/b+N5ICpyFJ4mseW5IjDmfCX9zTApDDxQ03OXESOxWlkfxn3EI2GV9yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46399606A32C
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 04:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozSNlCup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4051F00919
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 04:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100056;
	bh=j4Ymrc6GQoPVPvd392UNRGCDjSB8juIDJPxJLWSqKIw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ozSNlCup7xqn/FphvtzY28jKnEdfQXB87aHvw1FrFPrAmLfSN/t0qq6EE6toq+Rue
	 7Wa7Vf56RLH0+WQZhM04VQhhwjhGYhSYJ2nfn7TeNE6z61GemVkaB2kGPX2/GtWUwp
	 rXSDDkXvk5v0+b2KVryru2b/8mhnJ2vAwOSzPN6e+nZ9eVTrkj2Guc3+QclsT7gUay
	 NcnWe9/nja3/YtEeTq9AhJmkbMGHQqkJuPxXVThgmxCVb9K2YyfQMFR6EgAA8+F6ZO
	 V6EjwNxdTEMzpBxCdaX0f7ZUVOCqqEowBPtQkPiMZDbrnL36/Wm+EyOALlQm1lBSqc
	 Eb3dlAq/yqCLA==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f2f2edb19so934154885a.0
        for <live-patching@vger.kernel.org>; Mon, 30 Nov 2026 20:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGeYLFiOySDttuW9gI/SC3EfRmEaKMkIeazC5JssyGXMOEx3ex91zgIuA48lZPsqiK1adLWl8OS8vOkOoD3@vger.kernel.org
X-Gm-Message-State: APuU4Z/oa42jUqVQo8h1ghNv0PaJzxsq4nLLG6e4vv1dIgndOmpnH18B
	PxgksWN/sJFznqwFBpebh/1eUigpNYSkYyztWc9Xim8DLllRlnmMjJfnuk98ocYhi69Jh7Z5g1A
	p0smiUDQNS0xup+Kc0fIGxc/noiBPBy8=
X-Received: by 2002:a05:620a:3914:b0:949:673f:72c1 with SMTP id
 af79cd13be357-949bac9c6e7mr5272357385a.83.1796100055644; Mon, 30 Nov 2026
 20:40:55 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023011049.1164625-1-song@kernel.org> <20261023011049.1164625-8-song@kernel.org>
 <20261023093256.20d3e300@gandalf.local.home> <CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
 <20261028210844.105c431f@fedora> <CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
 <20261029134721.66bb584c@gandalf.local.home> <CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
 <20261116103450.4575d61b@gandalf.local.home> <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
 <20261130131001.4ad016a9@gandalf.local.home> <20261130131151.1f2bbae6@gandalf.local.home>
In-Reply-To: <20261130131151.1f2bbae6@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 30 Nov 2026 20:40:43 -0800
X-Gmail-Original-Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
X-Gm-Features: Aa3M54pHl_SobexxO6dLT57axgTySDxw8Zrikr8g7F6C6hmGq-EzhZsDSTUWA98
Message-ID: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Nov 30, 2026 at 11:12=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 30 Nov 2026 13:10:01 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > Ah, I never updated Patchwork to delegate these patches to me and was s=
till
> > thinking they were going through the BPF tree.
> >
> > I'll pull them into a separate branch and start testing them.
>
> They no longer apply to mainline. Can you send another version and rebase
> on either rc4 or rc5?

Please find v3 here:

https://lore.kernel.org/lkml/20261201042201.3199928-1-song@kernel.org/

It includes a few more notrace annotations.

Thanks,
Song
