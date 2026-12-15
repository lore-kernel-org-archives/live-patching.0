Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357307;
	b=ys7jXyfEXs3FooXlM1FUPvDMXykDR565SVTQZjAr4JDHZvD+l5vDuaeepnNhk4O/BBPr
	 +HWiOHiB3xi+x/HtrgFXrW9uJBi9UWs/4PkUEzR5Hga3bEdkR5w8SqhxtF3vMHdT97+WS
	 Ap58OBzwkgW2l8IACotgFlTR9R3LA/xyDfIGTuD4c+Xj4OIskAqF70kPHTJ2gT+8ssnmF
	 N8jEzSyMp2KfM/zjfCyx9P4Nh/DnP/ZPy2s0m8a+QqFKFeNWjvFwcJ4g//AHNAIV5fiXC
	 cAgvqT8j4Q38yLjiri0Pzxb9pohHATjtX3Nf5aeTHwgvJGXQ34RUtO+2uPPlA8A5qLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357307;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	b=XtP8kI0JcdTfumQnC/yublGQ8E6Z3xJS+sYzGq/ZuwPlYZ/HwcvEi9EKvGAhUTGRkIYs
	 CpK6QqbgTRPN6116R+ynuHLQsd3ep+sPd0W6/sBasHlO+7aMttXRUsl6Cr43VcoVLszkc
	 iOmPRiuYTpCkExRMkdrWs4SP0LuCCtGIomYutKm0svt6mc1HB1gxkNL0RgXARvTfL5M95
	 vuT5U9DT5SsgyA55KNIShtrR0yfxwDeiRKZnKtTA9Q/6zw5q+OX/qnUm0viYzmJOy2tJy
	 1gwUG+hMzkTXiVXu67Fac5dWjMW4fWXmh9zCRsiMeMhgGk0/0sC0DJCzzA2lqT/01rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF8B606A327
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE74B1F00936
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357306;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y1fm09wMzitA+6oid3ywoOauO31ioX8G5rLNNDWwxOwcA1Owaz2z9R64k5GVaec9e
	 2U6vv6HUxQ8Lzaef30OmcQxFWoEykQ1xzrvcU1o5Xgqx1ub2UkC1dxLglsFFSFTLVw
	 a5lWF+5zNZxwaY/Z/ZaZgAl7VLIw/h+8ZU/hNic1UTxIFW48WgygEg/kxJDw1YC4rf
	 QGNWZy0lHRfJ1Js11X81BTP67S7HgyQWltKbWcw7mdKLW09tIYylcTwWKAGH06CYxk
	 jtxFuXPmZwaZPM0G19z+pWj+TIc+E21dCp83bHfKt5uafX/5SOwEyNKELh+YlqBmtp
	 NN9xakGM3YWLw==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94960131b30so97633785a.0
        for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 09:55:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGqh2cJccYNRDF2lcnHDC2Pq0g7cqlGIuxCjFtIpAoR713mdwW9YJQF5+/9RsAJiMa037t7KGapmIGTH3VG@vger.kernel.org
X-Gm-Message-State: AB4q+uGD3fVEVJEvPqva93TIXoVmI8kJ2dsyCpscSbGR4NyLNH2Wx0/s
	D0MJ8xhDiRwLFKdCOLMdUta2e3y+z4CYQ7axdzYX8aPYogXLLKxzTVzluNOiS1Rkfp8cHBhiUcI
	Dvx87bCHGBouitGb7nxJQZabtsQKFE1w=
X-Received: by 2002:a05:620a:1a08:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94b003638b9mr1992318785a.40.1797357306062; Tue, 15 Dec 2026
 09:55:06 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com> <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
In-Reply-To: <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
From: Song Liu <song@kernel.org>
Date: Tue, 15 Dec 2026 09:54:53 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
X-Gm-Features: Aa3M54pz5kgyj4yLAZ1WiEj5iW0W6qJsJEnPTymtdEVm6LWT5E4VBH86_wGMGpQ
Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 15, 2026 at 9:27=E2=80=AFAM Paul E. McKenney <paulmck@kernel.or=
g> wrote:
>
[...]
> >
> > [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@ganda=
lf.local.home/
>
> Just to make sure we are in sync, these two patches are to go via RCU,
> correct?  If not, please point me in the right direction.
>
> https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
> https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/

Yes, these patches should go via RCU.

Thanks!
Song
