Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295258;
	b=4axnJkJWNaj9kO38bGw2fgXqhvfq1EDo7gKvhCAsGCNLgKYIt6Y0r1PNdadu8VEgkbKs
	 cs8ylKvBC1MIoBIG+RADoqhNgrGUcX23UzVjrdN6awCcdUYXYpCqUxixpLmp00MMiTEIF
	 GV8RgBtd3IEVerhCK3RELSLte/AhcUnA/SVCmBLU72hpW/Qo7HMzT+t785BDbE6GcrrBT
	 aBHk2nAw1AAyG03i2M0wyvaBZ9tF6zDGpf9GfgpVCzhYPe+HJ4c4KljyXX1SwYELz/zZm
	 vIyGftw4xCEiKMW9npn/Yv/NNtC+iiHPNDRmLEoHSah7av+miwwF3IPk3/k/1K38hjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295258;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	b=K9UA+4FnpRKCNkYoHKu1pHxVXfBcABOr9J8iZkfpo1UMdkwmH13Ev3zZ30tkf4erwB9q
	 Ry0yucMPntqqwjPfi9W5v8OqIFz6u33j6FKpkT0HIshMqYi93pQ/fHtAftRji8iMtA8iW
	 OsNCpHwW6BdlihjVZ+oU5/hQKpEXuY56fnuJnUlqQR5j4beYzau3a+8x1wbYFXuxykzsW
	 tBWhBsgtESkyiG45gmckjq482WFDaJoRyQUzd0KMtEr2iooPtPv4S0eVODO8YofWRC5RI
	 c/gwpAFlZX9+eVt9ZO3NaiTg+VHKXo23E0DdrnaS92go64e3TPFfJg3iqJL2Vx8bfDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51384606A332
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0471B1F01570
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295258;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mMcGMzR2JI9051xJoaW5MnXBVidqN3EiuNmWkKok7aIxJYDMNg9ygGqLInH+09zH8
	 Jw8JkrCuoB8s7edX4z3RlZBKWRkJ65z0UrMQVlKSVbmfy/F5kd8F9CODCsd0v3xeF8
	 Fv3Cc3x0l3sH3lskrS49VnxYfsDUi08UeYB91b0557OECzFCxk5O1irD7WZSM3dU8E
	 vL7vfWbuBBbh1zcZ+Xw/Je4YwUnMPl7iXil6mgZGeowCbzXzwwHdBKoBmeSkaohuIR
	 y64sTsTx4s5GDbkuSH2k5L6gT+GoOhdeXVVOAIU1kWKCRMkPcVqnEEArvqS8h1K7J6
	 2XD8pH77Zkf1Q==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93f3c616c84so16202585a.1
        for <live-patching@vger.kernel.org>; Mon, 14 Dec 2026 16:40:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8yU+8SdLIeJdFkmUVZYxDXnJIZPJvMGuZFm+RB8M5sLmafNnRzgDn+1JuVrEfN7HBCILMbkqWIV2HW0lN@vger.kernel.org
X-Gm-Message-State: APuU4Z8R2+ZFLKx5aZ+4AG9sMyTG1m53Pt7odfyxdXDtzujV1gJFV0u5
	zcILIN5DVmHcXaF8nTF2pAkUHRb7imm0Rdpp5twV67XWkGo/WHClgBx84dPxB5t3fEac0YoT5St
	5z9gBH3VLUEVPu+UDBmrFOLzFQ7Y6dHQ=
X-Received: by 2002:a05:620a:44d4:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94caea9f512mr105055085a.51.1797295257144; Mon, 14 Dec 2026
 16:40:57 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:40:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
X-Gm-Features: Aa3M54rbNiZCEQQQaUMllq_CYC6ksXeJZkoH3G58Izpif5TFpS3kc3YktOCgX3I
Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Sounds good. Let's try to land some changes via subsystem trees.

Thanks,
Song
