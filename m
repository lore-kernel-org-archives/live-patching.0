Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060040;
	b=Q13pB6Qd5tMQUf/Rp8ntOTR6oPqzB6Z78vpQIFm6NsnFABesaKLl2TapphQqhq/W+JrL
	 q44bu6tIziuomihnzu66UPZO54xo4N9RDfB5wDnk2zCQ/K5VCPQbNwkpqw19bXvLv/6pJ
	 DM8LIAkc0Toe+vJlF1MCdvazC7REIFkAToGHXVZY/DDgHCA+0SNXP8RP84o25U+uQ1kha
	 jeCrvSRawB5blNcwiIs0t8UBmSK17tv7AMfopkkkTlzofotXZIMqQ7l+61wXqFQ9HnxCW
	 tr/30/petNtKsS/y4UEdPhlX8eVRdqdDtL+3mE2RoO+kd5JHUCcjfcKLt8qNcSE+mdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Tf2rEdzPUSBFBsHSXEqetT4NOXuyWS46PQDdBipQ4rk=;
	b=RtNCxZt3s+xJjq95/A0vH/hyE1ZBNd0kP4y/dN+XFmV16din17zP/r9EEj/nmmLYQ2xy
	 Y9xVlaMeARUtz5UOjrYhK24cfyFRzsPViF9qTDo6KDvBHI43BeZigmWd01d3/HVRSig1M
	 84ZfdfJZ4eIET+GYwKEsuBkHbMRmmKPwG2k089ul8Cf1pPMDnT97bbbnAa6r2dgPdH6Ax
	 6XzRvEDj1oUmfyIWaUlXGuVswVdCsK8ud4mUlThYqW9etR6cScjnTkW97dNmTeZSTa1QW
	 t09Yz+3Pfb8tB6GSLY2xg1XWDZh/6ZQyl8T5ILJl+LFyzn617i1zYlsjBGxVd10na8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j58D6bGD;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B931606A31A
	for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 21:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B931606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j58D6bGD
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so8902075e9.1
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 13:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060039; x=1798664839; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tf2rEdzPUSBFBsHSXEqetT4NOXuyWS46PQDdBipQ4rk=;
        b=j58D6bGDQDvJzaup0/CGU6TEwlY/ZxIgmTIti7CD/EVMZc2oNZDZuH4vNjk2iy4uBf
         VPRfNO6v01+lU+riQ7ZFhNaRW/JpFBYIxbK1iU9dJDHdbHXkrb9GshDWn7V7EFC+I1SM
         3qSCZOhkut9jsUK/GP/BSwzAVDKmKnnPe7k4hRyR6wcTdi7pnAAPs58um0ruLNbPDkOo
         xgWbjHJ6wzCpOKpMJ4xdL9y+gPMXGQRYl58M8DayD+cWyr/r844QWSjiPuuQ/ZSumGBb
         K3QkX57pLYv6hfbWnrIV/OI4FsaFxLS1IRecJ2qjFjZFS1X5wgal3XX/05m6/7zHW+0r
         dW/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060039; x=1798664839;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tf2rEdzPUSBFBsHSXEqetT4NOXuyWS46PQDdBipQ4rk=;
        b=Mu1Lb5KgIP25eckt8fbzrc6nnDP6lKtmiBc6pQhwBXRhZZvg8Edd1k1TXtlpq/rm2T
         4pvsGU77iL+uJkmlJBxu0MzgwPEhmOs6fWLXAESxvQAZ1qYIBijMeCNwOvTHooigyI7y
         8zBTW39Cc+JGalqqf8S1zBltFv4SYphb5OrMHOflT0h6yqmGsDHzQ1upLq5GRGRVo8wp
         i+Wu/+dGDzKcQJjoD3X7L0glReoAy1YSJMjQl2VJHcJKRJ6XclauTThVQcRfEazhsdaB
         fVCznv456FNlhfD0yMup4Tg1GSK5MOsAKAQ5HDZiK3/6Q8Jn/fqIdn652rZqrg6h+H8X
         p/fA==
X-Forwarded-Encrypted: i=1; AL+hErGox4inHdB+MTWo3uXAJwXCV6UeuVoFXcQlyOMeHpbW0rOkWB0gtqw7gLe5RPIHAriPZZ6/VlKj/Jv8vEtm@vger.kernel.org
X-Gm-Message-State: AB4q+uEuxU74IOOo4hHr/fL6CXQT/pr6ppzAIRbgOVmPTDfAHybG+06U
	BSCSWC9BI0FhDDwQHxqE+/rVUX2m8/qbLZhsrJqmaFaXYroktFMVpEeE
X-Gm-Gg: AZFdTZeFo7UZLV22wg/bOh0VSgENHP+8TrwxZiYws3X1VmABQRZOdgubzIdS0KlyAks
	i/JnZTFvZL6pkECzT7XitjViAUZFXQfiohVFZVb0Re1ger1/c5prSE1KBcvbH0x4aTMcRJQr+3p
	e2EU3+qnJ+TA8Osilcfkl4kFjpibgPvHIcQvA2miegZ68PBH5M96VYcZA3qXWGGvd1dDFuNSuJk
	IEHDazqjiNpU5fGaQFCXCVLnJoOBFAs8+cm3HpC8VQciuyWS9JyacMK/d7Mnk38KQhknR0LBovl
	/n+80hDfP2orhnZeKkTYN+ihxJ3gv/uqvMSAiYktYybRMVJ9spljvFhbxEZXG0Faq395njBKu9H
	IjbvFW7u3MOeAXhKKdOuG4Bm+jYrbI0TnALnE2WpaaBA6Jd7aZH+OzSY/85W5wZtjCD3B8ElWmt
	1BxdeC+shSMp0rV794arJJn1BVKAGMCbh3lpRMloo079f27opMOK75guAuRnc9ASfuXNtci5Epu
	l9nkBGCWAbA/58XNpYYj/ca6LjDSMwc6aaehkod7m9/LMeQvApnZ9qtTSusL+8b2hamdVUsBtFt
	9ZxmvrafmZXyXWLajA3S50xviVqbafwBqWPTQlfTJXvgHuMHFhk4nSJ3z8KLrOZepqcqY0d2TwZ
	0KQwIQQFqpmGIdDVKmn1yTMUz8x2ZhRbqi6BzEwxyP2yWkA7V4q6NZFnBdA==
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr125456115e9.1.1798060038681;
        Wed, 23 Dec 2026 13:07:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:18 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf v2 0/2] bpf, x86: Fix IBT #CP with fexit on an IPMODIFY function
Date: Wed, 23 Dec 2026 23:06:50 +0200
Message-ID: <20261223210652.17483-1-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On x86 with IBT enforced, a fexit, fmod_ret or fsession program on a
function that also has an IPMODIFY ftrace_ops (livepatch, a kprobe with a
post_handler, fail_function) can crash the kernel with #CP: the
BPF_TRAMP_F_ORIG_STACK trampoline reaches the function with an indirect
"call *%rbx" to wherever the ftrace_ops left regs->ip, which often has
no ENDBR. Patch 1 returns to that address instead, as ftrace does. Patch
2 adds a selftest. The sequence is emitted inline like the rest of the
JIT; I am happy to move it into a .S helper if that is preferred.

Reproduce on an IBT kernel with CONFIG_FAIL_FUNCTION=y:

  ./test_progs -t fexit_fail_function   # the selftest in patch 2
  => Missing ENDBR: __x64_sys_nanosleep+0x9/0xf0
     kernel BUG at arch/x86/kernel/cet.c:133!

With FineIBT and IBT fatal, the existing livepatch_trampoline selftest
also panics the unpatched kernel, since the livepatch function's ENDBR
is poisoned.

Testing: not on IBT hardware. All runtime testing was done in the Bochs
x86 emulator with CET (cpu model tigerlake), which enforces kernel IBT,
one boot per configuration, on the bpf tree (204d9a62039b). Counts are
"Missing ENDBR" lines in dmesg with ibt=warn, on a gcc-13 kernel. Apart
from fail_function and the livepatch sample (steady state), the cases use
small out-of-tree test modules:

                                             before   after
  kprobe post_handler + fexit (2 orders)       20       0
  redirect to an ENDBR'd function + fexit      10 (*)   0
  redirect to a non-ENDBR stub + fexit         10       0
  fail_function + fexit                         5       0
  livepatch disable transition + fexit          2       0
  rmmod of an IPMODIFY user during calls       63       0
  controls (fexit only, kprobe only,
    kprobe + fentry, livepatch steady)          0       0
  indirect call to a sealed function
    (positive control)                          1       1

  (*) all from the calls that were not redirected (func+9); the
      redirected calls did not fault. In the next row, 5 are from
      redirected calls and 5 from others.

The total of these cases without the positive control, before and after,
in other configurations (the rmmod case depends on timing):

  call depth tracking                         110       0
  no return thunk                             114       0
  srso_return_thunk, forced, 2 vCPUs           97       0
  2 vCPUs                                     105       0
  clang, FineIBT                              684       0

With FineIBT the calls redirected to an ENDBR'd function fault as well,
since its ENDBR is poisoned; that includes one in the steady livepatch
control. The positive control does not fire with call
depth tracking (the call goes through a retpoline) or with FineIBT (the
CFI check fires first). retbleed_return_thunk and srso_alias_return_thunk
(Zen 3/4) cannot be selected on this CPU model and were not run. The nop
functions of an atomic-replace livepatch, which patch 1 also lists, are
from reading the code and were not tested.

fmod_ret and fsession programs next to an IPMODIFY user gave 50 before
and 0 after, and fexit_many_args (arguments on the stack) next to kprobes
with post_handlers 2 and 0, with correct results. In the fexit_many_args
runs, where two functions have such a kprobe, attaching also hits the
lockdep_assert_held_once() at kernel/bpf/trampoline.c:112, with and
without this series.

BPF selftests: the new one and 14 existing trampoline-related ones, not
the full test_progs. All pass with the series, without "Missing ENDBR",
on gcc (ibt=warn, IBT fatal, ibt=off, call depth tracking, and a
PREEMPT_LAZY kernel without lockdep, where 7 subtests are skipped with
and without the series) and on clang FineIBT (ibt=warn and IBT fatal).
Without the series, the new test takes two #CPs per run with ibt=warn and
panics with IBT fatal. bpf_testmod was built without two i128 kfuncs,
which the local pahole could not handle.

This was written with the help of an AI coding assistant (Claude Opus).
While working on an out-of-tree kernel module I came across an issue that
the assistant insisted was a bug in the kernel. Once I was convinced, it
did the root-cause analysis, wrote the patches, their descriptions and
the test modules, and ran the emulator tests above. I reviewed the
patches carefully, asked for changes, and approved the result.

Changes in v2:
 - Patch 1: fix a crash on the current bpf tree. Since commit
   71531b583c94 ("bpf, x86: Count the size of a trampoline, do not emit
   it") the size pass has no image, and two stores in v1 did not go
   through emit_code(). BPF CI panicked there with v1. The generated
   code is the same.
 - Patch 1 message and cover letter: say more exactly what the AI
   assistant did. Correct a few details in the patch 1 message.
 - Patch 2, after the Sashiko review:
   - Write fail-nth right before the system call, through a descriptor
     opened in advance, and reset it afterwards. In v1 another system
     call could consume it.
   - Print a reason (with -v) when the fail_function inject file is not
     writable.
   - Say in the commit message why the test is limited to x86.
 - Patch 2: retry when arming fail_function fails with EAGAIN, because
   another attach or detach holds the trampoline lock.
 - Stable note: 6.12 and later now need a small backport too.
 - Rebased to 204d9a62039b; all test results above are from there.

v1: https://lore.kernel.org/bpf/20261222173018.679096-1-yehoshuapw@gmail.com/

Yehoshua P Wallach (2):
  bpf, x86: Do not reach the traced function via call *%rbx
  selftests/bpf: Test fexit together with fail_function

 arch/x86/net/bpf_jit_comp.c                   | 26 +++++-
 .../bpf/prog_tests/fexit_fail_function.c      | 86 +++++++++++++++++++
 2 files changed, 110 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

