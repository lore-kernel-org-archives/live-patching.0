Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796776527;
	b=qduWnmldwpXjI4Ab6wf3y5ohjX/N+PSIOY9EVbUaVHxlRcjn5Su6lMALCxlVBUlDIWP8
	 1VPVoEfU9UeCOnAAA6q5TCIHND3x//enJHbBRmFtGWH3jYtYKkDSzr0N1J3AyiJ7qXSgT
	 khoEzoAfStQeOTk5QvLxLUMNwfVblOq8GdPbFWCD779HBKVxKqwox3bJ3IL/KTTVLSZc2
	 X8uGsCwxKxS+licuL7QKv7FmSLmMxZSyqz6XW8V9G3QI0j/bEqd0hz8fTog/vSKU7IeHT
	 edCTtnU6iXo6jQLbbaE6qIUAJ454+Ix9ewSpQBDdtJ10xCxN7Ma9TUaNNY0IfjgBMzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=msnnxUlz9yeTvbJdMH/49z7W7e/4IFtk+7yn0/3fFsk=;
	b=34ScVUwNsKcvNJqOfhyyNviq4aGk9KL1KPBkUovNRsTFSJJFWrZ0jh+j7lGXHEmg6XvD
	 E1fe3XRLQJaTqHhbC2wR9E3cZy2aYYxkrB39ndk5Zunc65HC4HKHEpBXUse/HIZ2/HRk6
	 EqEuq9eGH3d+/uKNvZV8dwlGtqKxH/8iaMffknHOuXUWjb0OovUb/WX2ktUZpr6yJypX5
	 6+kRE1POc9jbo1rxBM+anzPV448seTfCn2VMn/s/GRwQbsZsrrc1Lci9vz/p9yvgAx7k0
	 I6Odp7OGPlKLrkIWL0JXGZgAqr5W9VF2P7O6j0vy22bWN5G5qCF7MHqWPkVQCzAKeLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D25j+OkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0E5D606A31D
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 00:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0E5D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D25j+OkR
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-78fb1fb9508so1114664137.1
        for <live-patching@vger.kernel.org>; Tue, 08 Dec 2026 16:35:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796776526; cv=none;
        d=google.com; s=arc-20260327;
        b=jlBAqRfSbG9ewSqErnCGD+xSWlUJpFXMrOUb9+k4JhboxyWmEVNMBpvypDOYdjg7it
         l+EoALkX6VdGGYgEvBDRw1/Bbye0ze1hkdHkHA2NRhNOTsoq/7QRQtnbqMp68w2s2pyI
         hjoV4lKcokX82CLY1PWOGgPsrbi2RK6ECOQD6Kifim0p5M8DI76jrjOSQlN4rO6CTD8f
         uFGIdxCK14tb7/XQI93g+Btp5ZOKch5P8DByBeuDML1VXYAFrWYRK3AJVlCWYGqJ7uy/
         KT7Z6W1MdPoINa0ZN0Kejd0t30CbAQZUFsEZQ05DntEjSp/WLwFTBJWCUvVD9T6cVvLk
         Hw3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=msnnxUlz9yeTvbJdMH/49z7W7e/4IFtk+7yn0/3fFsk=;
        fh=Fb+11IiEPlBGgZ6B1A27iDbOwS1QcoG2dO5FUlkHFis=;
        b=ZUnzH/USnsScfXE3EfiQYiJoK3JOwFE6FboOplL2upyG1+5iPgOEQO/op24zob+gL9
         vQN3U59zAlasx8xHvj8eLIfK10EgNyXtKeUYypWN1K7b61lOEr1sanmCyMEi5XCut7ys
         mX26UPneQF8x1vDR7QOFN6BTKLF6/w6iQpdSp3X7a6NFskWxd+0rhZiSb1CQbr/VINI3
         +MtcG5vWgur/hfEUh629uzD7jbZh0/hE48B2NUYc00NwrN/qU2CGMrLFELxXFFT1ZQ3N
         uxvc8qPATGTGKuWjV92Dc6Fbi+JMPG72cLqBMcgGrI4NqSmCaud4Nc+J01ORo2vZyKJU
         FEgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796776526; x=1797381326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=msnnxUlz9yeTvbJdMH/49z7W7e/4IFtk+7yn0/3fFsk=;
        b=D25j+OkRc5hLIp4pktFZgFCRkaSzbcVBV2sgdh97jvjepd1xoNbiAEoudzfL8CLO/L
         QwODumyDmpM6j3VI+1H9T6JA1v4yUG/ykiDpoAK5hP1xzbRYoMuFk0KpM2auOsvqiUXe
         658BpQH0fGoxF0jXk106OnjVz/11QxVQE9jyZNKc6hPccJDdso3qFGS7JyvCPE3MqSsY
         E2cueeO7fbvkG6PKmhjJtHP+ED62TlJu8AMcARt8sx4TSns7aqhVwar2ERgCTo67x6t2
         AWlQvsA0efGI8qmAwKaqYmHsfiQY9kn8h5wkeptzHc3Q/Wmh1Rg+etlRdYqWuNLjkt5j
         Sd8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796776526; x=1797381326;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msnnxUlz9yeTvbJdMH/49z7W7e/4IFtk+7yn0/3fFsk=;
        b=2N1Clq49sIai+mwxzKppKDZERtv47Xbavreg6aXdz/EBMuX6BqMHFSNxQ+f8IG+if/
         wT7HM4NlXimHNv1xT/kGH6IHcdeV11o8Mbu6QTSRu5xpa5QIOWPCiCqu3gqxZl25UXJa
         INo0dBA1pg8r+ma4SAgQdmdheqRbV+vb+tid0NJCLFcwF2Z+2hcyjes6NC/zfcnk7qHM
         5zBX1G2wp+/2o4NkUlg2uD5rERzgdt0QJkWhgWDszHRStBiuNHh5Kb1Sw1M8hFkefXeD
         CwmIQZf6+Z5pyLTIUfonFHfeM0x41jGRRNoGoIbYZ50ZW+7ELFDXAylmeiSq5ggOG1kx
         jcPw==
X-Gm-Message-State: AB4q+uFTYpp9px5nbkMGlwyvZpIEQJY7Y35EB2aDiDjUPl+qWuVbxJe0
	hMw+AzZOdfJC0g+RF7KwOqXZklIbNYh5ZkWKIS5CTqAzhtxyhSAePN9J1TciNCXNEBi5phxVtSH
	0Tf4QdZKCkjodiyXvl0xeWnlDNGCSeSoVNc9zRhvP
X-Gm-Gg: AZFdTZfVEjO540VyPlWC1o+rGEx5Xw7cfkbtDNf4Z85t6zHTNDVVm+Sr9rhSqrK/8oK
	U7DqxcQcUiXI7KM1qNh0rsHorDZwRMecUKv9gY66vr+1kf628I8mWtXNfcGg6/Y48eIotO/OuxK
	gC51L1tihJV6/0p8Y5HK+R2FidpX44npsx/o2RaonmqLM8tSHzKxAdrzyU72y93jTZUpySe4WVH
	lQ0kONop2CSzsoajQFFNKQHDp3orddgxKpYrxH1vYFZH9RbQPvZjL/Jgic/lesTPlBCyWiB0feb
	u4ruZS3ui5zuW24umomdBVgO+AUoZAkvgWaqSQ+e14Uk+Bi3T8MgyU14o8tCVd239YqfooSpfm7
	iB2/dnWIDeu6miTniaTYsboLMyXW1ISRUJbL/9m7s+QUeOHT60H6qww2whw==
X-Received: by 2002:a05:6102:2b85:b0:7d8:70b0:6b08 with SMTP id
 ada2fe7eead31-7db48ecf10amr326543137.8.1796776525011; Tue, 08 Dec 2026
 16:35:25 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208012153.999193-1-song@kernel.org>
In-Reply-To: <20261208012153.999193-1-song@kernel.org>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Tue, 8 Dec 2026 16:35:13 -0800
X-Gm-Features: Aa3M54rIQw160aVVjavpjZXRS1-9dnwZgDBowj7AumNjfmNx3Ocx-skkyYrsqC8
Message-ID: <CADBMgpyRqV57-7LVG0U8GJTD523_eyckrm2XW8bh-bWekitwjA@mail.gmail.com>
Subject: Re: [PATCH 0/2] livepatch: Handle .cold parts of functions
To: Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, mbenes@suse.cz, 
	pmladek@suse.com, joe.lawrence@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:22=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> With CONFIG_AUTOFDO_CLANG, Clang moves the blocks that the profile says
> are cold out of a function and into a separate "<func>.cold" symbol,
> which the function enters with a jump.  The livepatch stack check only
> covers the function's own symbol, so it misses a task sleeping in a call
> made from the .cold part.  When unpatching, the livepatch module can then
> be removed while such a task still has a return address into it.
>
> Patch 1 makes the stack check cover .cold parts as well.  Patch 2 adds
> selftests for the .cold parts of both the old and the new function.  The
> tests use GCC's __cold to create .cold parts without a profile, so they
> need GCC 14 or newer.

I wonder if this is more a stacktracing problem, and less a
livepatching problem. Are there other stacktrace callers that also
might not be accounting for .cold symbols?

>
> Song Liu (2):
>   livepatch: Check .cold parts of functions in the stack check
>   selftests/livepatch: Test functions with .cold parts
>
>  include/linux/livepatch.h                     |  16 ++
>  kernel/livepatch/core.c                       | 143 +++++++++++++++++-
>  kernel/livepatch/transition.c                 |  24 +++
>  tools/testing/selftests/livepatch/Makefile    |   3 +-
>  tools/testing/selftests/livepatch/README      |   3 +
>  .../testing/selftests/livepatch/test-cold.sh  | 141 +++++++++++++++++
>  .../selftests/livepatch/test_modules/Makefile |   2 +
>  .../test_modules/test_klp_cold_mod.c          |  84 ++++++++++
>  .../test_modules/test_klp_cold_patch.c        |  74 +++++++++
>  9 files changed, 488 insertions(+), 2 deletions(-)
>  create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
>  create mode 100644 tools/testing/selftests/livepatch/test_modules/test_k=
lp_cold_mod.c
>  create mode 100644 tools/testing/selftests/livepatch/test_modules/test_k=
lp_cold_patch.c
>
>
> base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
> --
> 2.53.1-Meta
>
>
