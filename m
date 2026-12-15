Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334804;
	b=cqT14HPkQOeW8OwJomnsZGAVhqaARufRofFCAcrGf+CF1NHC2fbvZUF9CDowhnOO7zs9
	 JZkIcnRUsnZltCVJmMZXNi91y67ogrd+N/CGWsmadb4D60m6UnYasjWGlEqE1V8HzweE5
	 q5BfDmvwu0OZXBtgle3JTexi7/nf2MpY/I4KLCpmC8CbpnzU4Jv114PqC7vCHND73sWJf
	 hNwVkJ4IBpMNGALkqKfUMoF8ElBngKTCv4HE1lg+TZdmCAISCmdFQuq/18C18+8LjZsMn
	 esaQEyj5nq5T0eZoTJuq/i22A+m6yQL3T+9y/u6ZiKsSAFy029hWTGtnViyPsr4zDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334804;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GIQREdpS+Xsl5mGROqj3pnFdIwZ6yi9GPKJTmytWPMk=;
	b=zMOaD/xyJvOiv0vwfQN6LyBtI0zRjriGPZRV1VXQrPxpaltGHdtOAh0aOhKkhzpAklRW
	 AHMcYQ7IcIQIhWgtWxx/mOS5vaC/wVG2W5lYQeHyzJF6WA7jgwug3z3FouMoXJCWgppII
	 000J4FUscyi6WwiacC6E9P2KPoh615T9oOdSVfZe9g/LUhJwb8xSftMYymoG58q2FpwwK
	 RkWBsrAfhqdS17EGX5ajNfjDfaC/+XURwhz7nM+b8X4FB0v27SlR8M7cIb6d/Oghxd9RM
	 sIZdgLVz46LOIaFo+U5twzWNoVECjTh+ihdgcwtJZM3LwvKKsh9WafiWi52FKbRreyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=nf7VinEt;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45400606A321;
	Tue, 15 Dec 2026 11:40:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45400606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=nf7VinEt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=GIQREdpS+Xsl5mGROqj3pnFdIwZ6yi9GPKJTmytWPMk=; b=nf7VinEtqlk1
	Sj+prQd+JRqmH6yJzcVstkOcUkcwcQFWHTIGmORf1gRuQd1s9Z2mGtJE6xnBHnxVJzNXXET8snNcC
	3w4Jl+Au3UgXgM95h5HJP/FuE3lhlOnF7gC2Q00HReP8CY8yG9HHiXXw7tGfirp7FKMWRsW7PzvJD
	cqgGZfq6RGH+JsQAagzbLAiQpx8mULym54H+fIcmbYtADYxSEhcIJfQTD+D+4qouRrLjEw82kVjTJ
	yQvZhDhxoSFvzadEByL5ud+GFFRmcRMrGu/WInBoq4hL1D5lpfQ9eQw+kM8GaaRTlcJmBeZUQFTzR
	leowyx8w0ctm8iM8toVSaQ==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQrz-00HAGc-2C;
	Tue, 15 Dec 2026 12:39:31 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/6] objtool/klp: Fix pointers to patched functions
Date: Tue, 15 Dec 2026 14:39:31 +0300
Message-ID: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

klp diff turns every reference to a function included in the patch
module into a regular reloc to the copy in the module.  This is right
for a call, but not when patched code takes the address of a changed
function and stores it: the pointer can outlive the patch module.

How to reproduce: change timerfd_tmrproc() and timerfd_setup() in one
patch.  timerfd_setup() passes timerfd_tmrproc to hrtimer_setup(), so
an armed timer keeps the address of the copy in the patch module.
Disable the livepatch, unload the module, and the kernel crashes when
the timer fires.

kpatch-build handles this case on x86 by pointing such a reference at
the original function.  A call to the original is redirected by ftrace
to the current version, and the pointer is always valid.  This series
makes klp diff do that too.

Patches 1-2 add helpers.

Patch 3 adds a build time check for IBT.  A klp reloc which takes the
address of a function is only safe if the original function can be
called indirectly, i.e. it has ENDBR and the ENDBR is not sealed.  This
can already go wrong today: a patch takes the address of an unchanged
global function which is only called directly, the module builds, and
the call through the pointer raises #CP.

Patch 5 is the fix.  If IBT does not let the original be called
indirectly, the reference still goes to the copy, as it does now.

Patches 4 and 6 add tests.

Tested on x86_64, CONFIG_X86_KERNEL_IBT=y, gcc 14, with the timerfd
patch above built by klp-build:

 - without the series the module has a regular R_X86_64_32S reloc to
   its own timerfd_tmrproc, the timer is armed with
   "timerfd_tmrproc [livepatch_...]", and the machine dies when a
   timer armed before the unload fires;

 - with the series the reloc is in .klp.rela.vmlinux..text and refers
   to .klp.sym.vmlinux.timerfd_tmrproc,0, the timer is armed with the
   original timerfd_tmrproc, the patched code still runs, and a timer
   armed before the unload fires fine.

The test machine has no IBT, so the IBT part is only covered by the
tests.  tools/objtool/tests passes after every patch with gcc 14, and
at the end of the series with clang 19.

Not handled: a pointer in data of the patch module still refers to the
copy, so patched code must not compare it with the address which text
takes.  See patch 5.

The code, the tests and the changelogs were written with the help of
an LLM.  I reviewed and tested all of it.

Based on tip/objtool/core.

Fima Shevrin (6):
  objtool: Add ibt_ignore_sec() helper
  objtool/x86: Add arch_reloc_takes_addr()
  objtool/klp: Reject the address of a function with no usable ENDBR
  objtool/klp: Add test for the address of a function with a sealed
    ENDBR
  objtool/klp: Reference the original function when its address is taken
  objtool/klp: Add test for the address of a patched function

 tools/objtool/arch/x86/decode.c               |  65 ++++++--
 tools/objtool/check.c                         |  57 ++++---
 tools/objtool/include/objtool/arch.h          |   2 +
 tools/objtool/include/objtool/check.h         |   2 +
 tools/objtool/klp-diff.c                      | 148 ++++++++++++++----
 tools/objtool/tests/x86/fixtures/func_addr.c  |  87 ++++++++++
 tools/objtool/tests/x86/test-func-addr.sh     |  82 ++++++++++
 tools/objtool/tests/x86/test-ibt-func-addr.sh |  43 +++++
 8 files changed, 417 insertions(+), 69 deletions(-)
 create mode 100644 tools/objtool/tests/x86/fixtures/func_addr.c
 create mode 100755 tools/objtool/tests/x86/test-func-addr.sh
 create mode 100755 tools/objtool/tests/x86/test-ibt-func-addr.sh


base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.47.1

