Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993108;
	b=v4zcw4dv/9em2+TNX+0zuXtzFUHjstBUv9XEYIsNmmr8U94uu+aTKE7C0MzbaTrrpice
	 vqDVkR0di5bd/HmRY+5dY0rTNoMImnQSu1B9B/JgLJIpH3ASWssub0IB6lhyWrlC9xTLx
	 WQ34PqxdYATl6/fwBGKlwAJpFvTMrMxQf7baI0l+yxZEn5Aj7xIS7HExP7b+/YxQkfowX
	 Z351F6QBjTvoBrOO0WrGds/JCzhuWctIey7b9+dpcLUya5u25WAYd1drVCOdWvTqYeS5/
	 lC4D/G/cYml0IiOW1Es1+KJy3TQ1TDaib3+HyC92b3LNz++OC5fXD1zY4RQNIy+NVBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993108;
	h=Received:DKIM-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type;
	bh=axMBHqXTndXJm8ntE+JtnujT4aSYR+43LM4+IFcim/w=;
	b=fFG7Y7UYq7A8RTZkSmCmG8hq0oppYKvVe+QgN7XZUsT/kgXDcxdF/yd1ErkyLXFeYp/7
	 cZjoFV90skOArfZcydOvieYN2chEatC5w08WiMD5TEUB3IxND7KTVYNYg3H88MepFH5YN
	 DKa+4uyCmawsS+bhq/LgH5gqJfX46XYhmZMR0ouDt4pT9vaujsUwC6c/KwGUjn4F3FAh7
	 +csX8u/8JdDhSdsoaRcz2WfRrvj89YU/vY8/c3gfLs5VM+wOM+9tTMi0+qXsOVPAntxEA
	 cF8dXaFmLCXSxurJXgjOwQiWv7dBR+V1TI+49qQGgcqNkaYFjHZcw3x6T+4FTpNpHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5ne36j2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FC2606A325;
	Fri, 11 Dec 2026 12:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a5ne36j2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC79C1F00A04;
	Fri, 11 Dec 2026 12:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993107;
	bh=axMBHqXTndXJm8ntE+JtnujT4aSYR+43LM4+IFcim/w=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=a5ne36j2erT6O7hmWqoxosYGacZashbxMP8zb6OCwRViQy4BP3lwvYx/Gq1+wHGLv
	 Z2dRf0PILU7g851SQYA4StNbZcWi9EQXzDA7fsMbLvOfToxvlHt2/7ulzhVQencFti
	 Q2ZwXwhU9DjaV3D3Ha/UYX7cwovdr4cyx6bRc0vC5031G6GQRC6xDTBT9eaZzvyuEP
	 SjlMRg95t1NWH/1Uj/BSzlQ/Z+YZRx5fOJ6ICLfdMdWBj/3wY690zM2OSUWRvUAxQA
	 crtaSEspaYjENl+VJKJi4GB6Tz3TbWYNAoWE5e2WmTQJDo+UoXugyKUzw0g7KOQasx
	 uqLdyQ5u6++Ew==
Date: Fri, 11 Dec 2026 13:45:05 +0100 (CET)
From: Miroslav Benes <mbenes@kernel.org>
X-X-Sender: mbenes@pobox.suse.cz
To: Song Liu <song@kernel.org>
cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, pmladek@suse.com, 
    joe.lawrence@redhat.com, Dylan Hatch <dylanbhatch@google.com>, 
    Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] livepatch: Handle split-off parts of functions
In-Reply-To: <20261209203906.800579-1-song@kernel.org>
Message-ID: <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz>
References: <20261209203906.800579-1-song@kernel.org>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Hi,

On Wed, 9 Dec 2026, Song Liu wrote:

> Compilers can move part of a function into a separate symbol, which the
> function enters with a jump: "<func>.cold" with CONFIG_AUTOFDO_CLANG and
> with GCC on x86, and "<func>.__part.<N>" and "<func>.cold" with
> CONFIG_PROPELLER_CLANG.  The livepatch stack check only covers the
> function's own symbol, so it misses a task sleeping in a call made from
> one of these parts.  When unpatching, the livepatch module can then be
> removed while such a task still has a return address into it.
> 
> The unwinder reports the right return addresses.  What's missing is
> that the stack check doesn't know those addresses belong to the
> function.

...

>  include/linux/kallsyms.h                      |   8 +
>  include/linux/livepatch.h                     |  26 ++
>  kernel/kallsyms.c                             |  42 +++
>  kernel/kallsyms_selftest.c                    |  86 ++++++
>  kernel/livepatch/core.c                       | 262 +++++++++++++++++-
>  kernel/livepatch/transition.c                 |  23 ++
>  tools/testing/selftests/livepatch/Makefile    |   3 +-
>  tools/testing/selftests/livepatch/README      |   3 +
>  .../testing/selftests/livepatch/test-cold.sh  | 146 ++++++++++
>  .../selftests/livepatch/test_modules/Makefile |   2 +
>  .../test_modules/test_klp_cold_mod.c          |  87 ++++++
>  .../test_modules/test_klp_cold_patch.c        |  74 +++++
>  12 files changed, 759 insertions(+), 3 deletions(-)
>  create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
>  create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
>  create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c

this is a lot and before we (I) dive into it I have a question about the 
approach. It reminds me of a patch I submitted 5 years ago (uhm, almost 
precisely) 
https://lore.kernel.org/live-patching/20211210124449.21537-1-mbenes@suse.cz/ 

I have never got to finish it because there was no real pressure. Could 
something like this be used to solve your problem? Moreover, the situation 
today is much better. We have klp-build which can generate the input 
automatically. Especially given that objtool has the information about 
parent/child links already. If everything is wired together properly, it 
might work and perhaps not so many changes would be needed. Maybe I am 
missing something though. It is Friday afternoon here after all.

Regards,
Miroslav
