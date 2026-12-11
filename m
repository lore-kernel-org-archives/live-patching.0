Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017738;
	b=aE4NIeCALYrav3ihlQPZMVeX9t41B8EE5IeNBQhvD2dIqn02HJH9DPb4j5nKEoRvKKdt
	 h9Hb6XpbIjq4nK+bB2ncfpe3owTyRqErNMgV29u7MwxunmugRGFF6rHABKgsEc/uCDlPI
	 1mKUTREfIEHiVNWmKx2aL7d3JMJeYGB28ICJZ6cfKpI/MTCzdCRy2kDqEZislUPcG3akv
	 s+6MlLKhFakPTWsehB2vxV5finiVG5dv+AIKJgbG+h0gjwArVwJ7cWJIJi+WhKU9CLlDE
	 61lG3vt5HWIZVjZQz/5lqS6Z0VeYNL08qcfq4z8JqhSpHSwWKpBHyaoB73S+EFWZDmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017738;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=mXeWe0EnrbFMa/G4KQJpQASC0hGtd5qNfEIBM54DtJM=;
	b=LuONEOPcvdyuILYtuutehSlKeuV4SNLryzRQ+Bf2cnrhxKbbXOkWurD46KibfrH5PvBo
	 FbhWNKcBpmqe4jCdT3269vpv+4tPDMeC9WWMcFdOMCvcg2Q8I4BpdRkm3XKQ6G17sQ4LK
	 XwXhanl4v8dG7h1tlrFTXo9cR+yDCUiMfPa9SI8zqyQ2dSvvYFsEOl5+p0FyfdgMQmyMg
	 B2dbb/9njikEYyj4P8JmPHMP/SC8zoPXvqfGZmeHGJSRsMIJgD+tp/RVSuea2RZGmIQMy
	 1XxmxfX3VW8vLpass6hMekV/wTsRkiO3DQu1pJnw2M286yXL3vM0e2bbgQ8oNYocyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D21v0Mqr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AE8606A32D
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 19:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D21v0Mqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB9421F01565
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 19:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017737;
	bh=mXeWe0EnrbFMa/G4KQJpQASC0hGtd5qNfEIBM54DtJM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D21v0MqrIklJRxkFf8taSnctMohclUy+3iLMSryZedBmKqcCVBmEi1dJxNrmNvdbT
	 YzSlSMxxoLfGc8jBM184FOcLMOw7UIGrVJC/VW1qXsOxCStWbNFq7UHgLlj2Ylz9RT
	 VlDBHRbOMRpoQtrw3QJtbe1wskIYKxpmMrS48UUlF2c3lccn7jmVooQ63tttPEs77d
	 XLgHRhjaWYmSr6LjC6dnDMYTD49oA43eep01KQNLEZ7EIQW4C8Qka2dErJeSXlxBeO
	 1sFvsAcscpy76LLhqLNFI1fj2OuTd4BB5tgdu8EW0IW/t8WwuvC/VMFQ9EBFNA3bgz
	 LQezqDsy3Tnhg==
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-949589c1495so115816585a.3
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 11:35:37 -0800 (PST)
X-Gm-Message-State: APuU4Z8K/B9wEOzKc04fqhHbDA7Rt3qnxvhmXHhQuEEP9cCJxpOIETH5
	sWefiQaEzlKHORC0++FLNC9cBZd23bD5nCmOiVMA2heC7/87tgOfljdX0ZOPdNkLcRdZfpImoOf
	a0Ycg/nH/Sdnttb7DL0M8xWpFQN/XoXU=
X-Received: by 2002:a05:620a:2a01:b0:949:698f:8bea with SMTP id
 af79cd13be357-94ae6d7cc1fmr600526785a.34.1797017737184; Fri, 11 Dec 2026
 11:35:37 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209203906.800579-1-song@kernel.org> <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz>
In-Reply-To: <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz>
From: Song Liu <song@kernel.org>
Date: Fri, 11 Dec 2026 11:35:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
X-Gm-Features: Aa3M54oLPd1ZspuSTrYS2316Bgh5DYWLIJ55Qv-Bbax63DzhSo5shSy8MEZUxwo
Message-ID: <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] livepatch: Handle split-off parts of functions
To: Miroslav Benes <mbenes@kernel.org>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, pmladek@suse.com, 
	joe.lawrence@redhat.com, Dylan Hatch <dylanbhatch@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Miroslav,

On Fri, Dec 11, 2026 at 4:45=E2=80=AFAM Miroslav Benes <mbenes@kernel.org> =
wrote:
[...]
>
> this is a lot and before we (I) dive into it I have a question about the
> approach. It reminds me of a patch I submitted 5 years ago (uhm, almost
> precisely)
> https://lore.kernel.org/live-patching/20211210124449.21537-1-mbenes@suse.=
cz/

This does look like a potential fix for the problem. I am not sure whether
the final solution will be simpler than this set though. This is because th=
is
set contains the logic that matches <func> to <func>.cold (and more);
while the earlier set didn't have this logic. OTOH, I think it is better to
do the <func> to <func>.xxx matching at build time.

Thanks,
Song

> I have never got to finish it because there was no real pressure. Could
> something like this be used to solve your problem? Moreover, the situatio=
n
> today is much better. We have klp-build which can generate the input
> automatically. Especially given that objtool has the information about
> parent/child links already. If everything is wired together properly, it
> might work and perhaps not so many changes would be needed. Maybe I am
> missing something though. It is Friday afternoon here after all.

[...]
