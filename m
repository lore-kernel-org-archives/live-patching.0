Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842285;
	b=Rj6NA6qlnZzSs5WJHr0AwjYU8FmoJbW46WjWv8JK2wlvUosX/fAeEFTzrycNvfUzJdnj
	 MLQklYphmZ6DjBaji0KyLuQJCDlm6BN87LGLxNHVI1FDjcx3PKQQDfwGSrXy/c0Gj4j8w
	 x35S10L8CWTLdbUO5JslBGqeJDlyyGBiOBiV/7M32FrI/kuT8e7Q1COxZZZ6qMLaZVuIO
	 QhJVH9ofKtpAhC6X4wAwb+rkQU9dwZg5Xj+vndmWFnpIPqM0WT3LlNs593mk7rNX9ib13
	 Am7sievjPMDHGFnvOs1u8U335OWCLnEnIt7cFxYik8AMYIyFm00ntgKLxHbzjtF1/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842285;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rohvLS6UYFu65PKCD6iYncaqI42pXZYw1t58LwR4dz4=;
	b=uSNj9tUQavZo8FNm9aw6D66wH1WOnyzgBAz8dvnSyD1j77Q1oGW9RYzuDxjrRqKILHOB
	 W7i9w7iuDZc+iT11cK3kCLrrayGzHKPZ9+UOtAvB9MAmXFMt2NUAWV9ZpP5eopVrz6Agz
	 /J/tqQAmFITlBg/5KK7jW9NRvwNXNMYac9ShiuqajYaqZOcwL9Y/K/yH41E4OTXS8aQg3
	 gjPzPRM/R7BKtTXkOmj2oBtVGChs/CMPtmxvywJG4irQwwDbYC924k3CIi/5g12skB4u0
	 shaCfifcU0KRa/CECRDJgAxFximZo0VOToQ/JEv6q+kdNEaw+DfPfKDXhuru/fSGJKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeF1CfIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4B79606A31A
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 18:51:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeF1CfIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50FD81F00A07
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 18:51:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842285;
	bh=rohvLS6UYFu65PKCD6iYncaqI42pXZYw1t58LwR4dz4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aeF1CfIBVvVg8zLP6ngVZh0PK4sxbDvDRO6L6yoBDuexivqIJSAMA+j+QqSWl8tNW
	 +RO4tjL6CArzbQUakvKtcz6n9VKQpQgrAAaRZW1cp6gtmYwA9alnh9Tj09FNvsBkc1
	 YK3ghMi5J91AvZPpo0eb9u499afq6sSeNufiv+TnVZsXXQOwZVGnNaKeoB/e1DeOCv
	 +q/pcobRnLrRDHFZUAIyuYw0WYp4OiEAqzU575xI/n9XwmhxtNwr5tEc76J/nwu2Qt
	 m3iSFBHP4VvkXFf7UQG2MQ9B1WPg18IADZ4zwkchp6C90H2Da1Xjo6EhYt5/Gx/eZH
	 vFTfOvsgknGLA==
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso12743696d6.1
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 10:51:25 -0800 (PST)
X-Gm-Message-State: AB4q+uFIakw7Em05vxvtf+fdV9wXESSHLc5aJkijtzeRI7Or4RpyEFXF
	5vsA1fFgnAY9sMrh5LtQ5aaGlvXOjnwZ2fZi0jlCqrZ64cOnEAlcOoTYQssOhck4zRluoEZzn6H
	5QDPO43ZcNngIkPXXll28qjPhe/Zbrco=
X-Received: by 2002:a05:6214:c8d:b0:921:dabc:d639 with SMTP id
 6a1803df08f44-923c36d4c6cmr56037066d6.15.1796842284441; Wed, 09 Dec 2026
 10:51:24 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208012153.999193-1-song@kernel.org> <CADBMgpyRqV57-7LVG0U8GJTD523_eyckrm2XW8bh-bWekitwjA@mail.gmail.com>
In-Reply-To: <CADBMgpyRqV57-7LVG0U8GJTD523_eyckrm2XW8bh-bWekitwjA@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Wed, 9 Dec 2026 10:51:12 -0800
X-Gmail-Original-Message-ID: <CAPhsuW4uUXf77_oEqbuH0V1Dgf1w5tm3E0X9hHE=xvi-+ZDROQ@mail.gmail.com>
X-Gm-Features: Aa3M54q7bIvr88sfzzT77Iy2zo1ydAWzW9wqUrL1Gc5gQ5vuigcSo6efz8swHY8
Message-ID: <CAPhsuW4uUXf77_oEqbuH0V1Dgf1w5tm3E0X9hHE=xvi-+ZDROQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] livepatch: Handle .cold parts of functions
To: Dylan Hatch <dylanbhatch@google.com>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, mbenes@suse.cz, 
	pmladek@suse.com, joe.lawrence@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 4:35=E2=80=AFPM Dylan Hatch <dylanbhatch@google.com>=
 wrote:
>
> On Mon, Dec 7, 2026 at 5:22=E2=80=AFPM Song Liu <song@kernel.org> wrote:
> >
> > With CONFIG_AUTOFDO_CLANG, Clang moves the blocks that the profile says
> > are cold out of a function and into a separate "<func>.cold" symbol,
> > which the function enters with a jump.  The livepatch stack check only
> > covers the function's own symbol, so it misses a task sleeping in a cal=
l
> > made from the .cold part.  When unpatching, the livepatch module can th=
en
> > be removed while such a task still has a return address into it.
> >
> > Patch 1 makes the stack check cover .cold parts as well.  Patch 2 adds
> > selftests for the .cold parts of both the old and the new function.  Th=
e
> > tests use GCC's __cold to create .cold parts without a profile, so they
> > need GCC 14 or newer.
>
> I wonder if this is more a stacktracing problem, and less a
> livepatching problem. Are there other stacktrace callers that also
> might not be accounting for .cold symbols?

I think it is less a stacktrace problem. We have the correct addresses in
stacktrace. Since foo jumps to foo.cold, they are one single function from =
the
stacktrace's point of view.  However, on the livepatch side, we should know
the address range of foo.cold technically belongs to foo.

Thanks,
Song
