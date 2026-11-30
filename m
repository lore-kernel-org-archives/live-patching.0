Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062208;
	b=SnEBNtybwqG/FJZUx54WBBVdRLGIyIN1Hn5Ohi8MiMfbC376CrGM+Uwb5MZZvr+TjKgb
	 Dfgta9xrVC0AJEm/hePK8uoODmhbJtxDxKPwp85N6dVyZBIWHFdQjPMxNWIu0cdzBuDxb
	 /u/VJDgR+cdWdAFwWIqMVGh10C6HmJdn7RpZni6OWQaxkMg1sH2CtR2Px2rDi35MiXKlP
	 qDni1fNlIhdQvJgzIeLnktnJy3UkExdXXUssbUjOUe5xJTvuq+AZQba4JrR8qYaYS+PKS
	 0AzVZLtV1s2071SU0CBufK/o9ClwywoaNj1R/ON9YJeED4pMbCRviHZa9vsXOqDpU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062208;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=2AqIBuq/GPKF7trQsfcfhBNAkM6t6HkJ2ZhTmtyDpOo=;
	b=LZpvvJzTsVDd9Gp8iXHaTK5xTJITwZlW8WXyYPbMILoKwpL8DK1HbqO5rPqVFd1U9SVf
	 IAkXV2KwCei+JDJG76WpT5hzJu9UiVbo8ucc0b+jN3gQ2wZUUUhoCq926fluhu4sUFR6J
	 NqUhdripOhlbBYNFy99ciGImoyaRE1bwuD+tlObtcnvSOyq+vHqS/uSmmUDpiRs3bjxC9
	 4dJRbhI1sPJItFNSjdU+YTTgpidiD+b1rMVdzbxKBYZf3r48meFnmfKQmbt4sH9fs355m
	 b4mHg7fCIbvLpl/NgSnBv63hAUYawFDUz4GF4eq05X83Os3Rm++4JTEKUNe+P9sLsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Us5M1p++;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF9B606A31C;
	Mon, 30 Nov 2026 18:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACF9B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Us5M1p++
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id B7599A899C;
	Mon, 30 Nov 2026 18:10:05 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id B5D9817;
	Mon, 30 Nov 2026 18:10:03 +0000 (UTC)
Date: Mon, 30 Nov 2026 13:10:01 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 kernel-team@meta.com
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
Message-ID: <20261130131001.4ad016a9@gandalf.local.home>
In-Reply-To: <CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
References: <20261023011049.1164625-1-song@kernel.org>
	<20261023011049.1164625-8-song@kernel.org>
	<20261023093256.20d3e300@gandalf.local.home>
	<CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
	<20261028210844.105c431f@fedora>
	<CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
	<20261029134721.66bb584c@gandalf.local.home>
	<CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
	<20261116103450.4575d61b@gandalf.local.home>
	<CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: p6xkg7p1xj71wxgqk86wa3fwryjk5j1s
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: B5D9817
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/kRFZbbC1hqgcX4rBRwmjCGLXGsOCPQNA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=2AqIBuq/GPKF7trQsfcfhBNAkM6t6HkJ2ZhTmtyDpOo=; b=Us5M1p++3Ja1AXNzswBJB3sxuDP0kk/2Un00NdWbUIQJLCpO62BlIEiW8Vn562c9xiVoeLd0zmxGjMZAw6xegfA73jEHCgHhZK+y/o8RygZrOp5bZF2eNq9WOETz+qgAXN6AZWUtENZPWAHgL4dZx36rFnvS6QnDaIbtU0wXZbo=
X-HE-Tag: 1796062203-112084
X-HE-Meta: U2FsdGVkX18novQPRiqtZBhg8LPxBfFYIDr4JtcsXA5ByhcW5SbZvgGJbgIr4qnk6LGIqMG5/g1xyEKGKhVXM028jrrKICTcmd5XsE4MYMzy2N5nVEZqQpB6M7C9ff+MN4o2g4XlUZmoi2rDnTVfGSyut1uXdRU/rUV5JJuQeiv3h6X58ffNXWWABc/ARa/YBW70swmU7RRj4RYt81wpM8g42X2YQTgSYSWYrPF+PZg0xiTEKsaLaNcTPiX26mRgwTS1cYAbfPMYi59/f/tBpPeIrsnRUgfiKs0M7rIcYak0Kb4WGHj/1ZaiAN2QkR2G1RmILE0r/Lksts/viZtHlgY7gj3N25Vbiu3YuzeW6EbmlUIaimaP69QuMxj5DAXljX4/X+Sg6E993KpHAFkbuw==

On Mon, 30 Nov 2026 09:14:34 -0800
Song Liu <song@kernel.org> wrote:

> Hi Steven,
>=20
> On Mon, Nov 16, 2026 at 7:35=E2=80=AFAM Steven Rostedt <rostedt@goodmis.o=
rg> wrote:
> >
> > On Fri, 13 Nov 2026 12:33:28 -0800
> > Song Liu <song@kernel.org> wrote:
> > =20
> > > Hi Steven,
> > >
> > > On Thu, Oct 29, 2026 at 10:47=E2=80=AFAM Steven Rostedt <rostedt@good=
mis.org> wrote: =20
> > > > =20
> > > [...] =20
> > > > >
> > > > > I think this should go through the ftrace tree. It has very littl=
e to do with
> > > > > BPF. We discovered the need for this change when building live pa=
tches.
> > > > >
> > > > > Regarding ACKs, it is a bit tricky. For the code we touched in th=
is set,
> > > > > there is actually no behavior change at all. OTOH, the real change
> > > > > happens to "inline"s that we didn't touch in this set. If such a =
function
> > > > > was left out-of-line by the compiler, it was not traceable before=
, but is
> > > > > traceable after this set. How should we approach this? Maybe we c=
an
> > > > > just ask ACKs from the maintainers of all the code touched here.
> > > > > =20
> > > >
> > > > OK, I'll just add it to Linux next around -rc2 then. =20
> > >
> > > I haven't seen this set in linux-next yet. I guess we would like to q=
ueue it
> > > up soon so it gets enough pre-upstream testing? =20
> >
> > Sorry, I've been traveling. I'm trying hard to catch up on all my patch=
es this week. =20
>=20
> I just noticed that this set was not included in the for-next patchset [1=
].
> Did we miss this patchset?

Ah, I never updated Patchwork to delegate these patches to me and was still
thinking they were going through the BPF tree.

I'll pull them into a separate branch and start testing them.

-- Steve
