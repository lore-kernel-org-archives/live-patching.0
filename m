Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960649;
	b=xPDYz0dqP1BuqrjwU6XgEGnMMXaypF9CQNsI0b+7QnnlLI9uozQhE06L5v4kp9RP6yFU
	 9NI5vm2sL8HPPYKk5girHXg/WnwBLFgswodjH2F0s+ntR9e3aQMHoIdCz1X675rtADeMw
	 dm8Pjbst6mCvk2IGVmekZ83qW7G9XkwsYpHwzuL1g4oaSVwEIi84vzRM6qF2I+Kh8e9Qm
	 9qnniVj6WAx5xKUO2X2hKYZnuMTq8prVP2CDk36anQT36Q+felf8jVAOli3ce14uJY3IM
	 gt3pQz2YTIsr+Y7iOsEDpX/oDaiixH7pO6TMNAETTXm4PMGK+86Q/hs3Yjx11057HpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
	b=2+iALhMXZRsDwmj2oVWPIc3eKMIETd7mue0wcmsef6tExGSpc0+2vJYjT7k+uRwwIWTa
	 /vHhnJMbi9yyf/0t0TgLAd9eoCQC3uEagC5VTm515LcU6TB7frrdPdRbK+Hju0G3TTduQ
	 QXhUrXO5IlgdjCEAQKmmG+KbSV69gnqmfKi5nvRXsdG1/FQ/x4anGHoEfHWDxiY7XzhFL
	 1tthQCtpitQUauPAJIYoYS0K5opXnNbXCE70lcISo+ZPxW2xrT1nPPVGiWFHCgyWl+qWW
	 nSN+nYwcGTtOgMt/YS9aO/dwzy5d5KGIBwAy7U/LOgtHxnMixF8IQXUr0XQtPCvxKJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98920606A685
	for <live-patching@vger.kernel.org>; Tue, 22 Dec 2026 17:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98920606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C0qLhLNC
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efce28383aso673703f8f.1
        for <live-patching@vger.kernel.org>; Tue, 22 Dec 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960647; x=1798565447; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=C0qLhLNCRqFivUjCSFp8MQ0R5v3UOskE0Jmelk7rKFZr3ahKD+DsODDdZO/vEoMm9N
         UwAukZzx1ROPUrArNfqqX0jmBEqto05JMYUxFInbMw2TVaR7+/qQRr+uftxgI64FkZ8K
         k7wMX6d2uA+nlFWXjex1ltJbQeQ6xNVFJ3q8P48Ir3L671GvqVHNctC2CPlDxU/cn0U6
         NqJgcHnqo9J4PRn/auoAvgr1WQ5QRUclRvpD1Ak2oO87hTBayGb9FYzXeNoLf5/mmH1d
         2zjbmw7v/3Aid7J9MO4tiaBsZHaRpig8HKVmAy8Gtso78z0zg7zPb7un87SASj5Au6kr
         a32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960647; x=1798565447;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pIfiGZAW4AtYsJFCNgADP4u4RC4afI+krfgQV2/wUN8=;
        b=gW4MFuDaiDIOiGJPpnE3weblkQCc7FGCvMNlGPzLa4+2KdJAlUXLVz+ha/A93qER3A
         qLIVvtR5vTyPiP4vurbTaa68rMunZCz2CfkLQstczKlBAq3v+g74g3TiIUNHzj7CrCLh
         qBvcU8kxpiRvausVvrCVMgWqVRezFMpWCYjdmCRMigNFHAxKJPa16tL0XSOCkkwIINt9
         XjfOqKbU7eMjG/GX0CXJx0xNJyEemOTs4VJAHeShfdgHeKlkF2LLCCUebVFXts79NyHY
         RnRj2+NC3DdByUcmPHNbmvk5dacGxfGBG/zryuSTPzgUEMFjYAVr3bn3XWWl9AJoJSyh
         Rm1A==
X-Forwarded-Encrypted: i=1; AL+hErGIM7sMrXpzXjXchHZTdKeV1TyQ+fkds2oCJ2471jF3LgPbJ9Jt593lRCoho1+lwgRXCogV6feLhudDJyvf@vger.kernel.org
X-Gm-Message-State: AB4q+uGl9vz/ZuOZCTx5NsLWAyUHgfCDpFhHMGxj498qBxTZFAHo0Iz7
	Xw2H7zVLkCqYQM2oPM6i4gQuyUqwvMMqTmbt46qrfb+QPOAXbIfKfoWJ
X-Gm-Gg: AZFdTZeYCA2XKCtNW+Y1M1NqKGbQRRAst3rfsor5qb18lJX5jwWmOMJmmkElv9aA6R5
	z0fA8AwMoE+j/DIpzYJtrLbhUP0a5Jlfy31S/VqPmZzgFpxdcpW6oCSsBMAaBhfExtu4SVk6iwe
	nKiO46Todcb+wvLpP4WNi8o+fWQA++V3/Fl8L2E1I9RA1fcfLh838SlZ8Y6pVosqVdpvEg5mW3E
	uHOh+QRJy5vON6+f0kSCvtFDZbv/6rsqzF2edFiblIrIuiEBS4vumkFh8JoY82ZaoUaVQS2oHLq
	9zkUtw3Kemag3IG6NcVi5mXK1ow8VhZl7Y+Jiz7RRJCmftN+u9p9Ud8A601poZkDziXUB4c4xa4
	s4SjWEAzatBVATb95TtvTlSUcpKbYclgW8rK6asqs3jMxfTmOUWVqmwofvUpogMqN+oXxPwBJSJ
	SBBYmjm2cUaV0Qm9HC7vX1gA4jXVsy/teAz55xPyMJAbgdmkx5C4m6OuYXCsG6AqPA0DBYLB6Ai
	urklJnTOJfuAlgVaZLFHCXfDw+MOnZBLK7V2+/gLg7SjEC8WhjjRntyjWz+2896ErsywG8jWqfN
	MOfUo7migSjScZG4IZdkouU5txoARy2hmCr+l1f8suV4TqtEfLCTeYp1BqGsgbgU/+sPrS5IYF/
	lHBBekdxnn7Qvodu5htcClis611wGXfCDJyOyCQsbyXLsG6npB+O2+XAu
X-Received: by 2002:a05:6000:41d3:b0:4ec:2bfa:c4b2 with SMTP id ffacd0b85a97d-4f005f071fdmr5619483f8f.24.1797960646545;
        Tue, 22 Dec 2026 09:30:46 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.30.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:30:44 -0800 (PST)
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
Subject: [PATCH bpf 0/2] bpf, x86: Fix IBT #CP with fexit on an IPMODIFY function
Date: Tue, 22 Dec 2026 19:30:16 +0200
Message-ID: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

On x86 with IBT enforced, a fexit or fmod_ret program on a function that
also has an IPMODIFY ftrace_ops (livepatch, a kprobe with a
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

or by hand: attach any fexit program to __x64_sys_nanosleep, write that
name to /sys/kernel/debug/fail_function/inject, and make a nanosleep
system call.

In-tree triggers: with FineIBT, the existing livepatch_trampoline
selftest hits this in steady state, since the livepatch function's ENDBR
is poisoned: unpatched, with IBT fatal, it panics on
livepatch_cmdline_proc_show when run without the new selftest (with it,
the new selftest panics first). Also: a kprobe with a post_handler plus
fexit on the same function (every call resumes at func+9); fexit on a
livepatched function during a transition (tasks in the unpatched state
resume at func+9); an atomic-replace patch's nop functions (from reading
the livepatch code; not tested).

Testing: I did not test on IBT hardware; all runtime testing was done in
the Bochs x86 emulator with CET (cpu model tigerlake), which enforces
kernel IBT. The guest ran a mainline 7.4-rc7+ (d74658b96e25) gcc-13
kernel with CONFIG_X86_KERNEL_IBT=y, booted with ibt=warn so that faults
are counted rather than fatal. Apart from fail_function and the
livepatch sample (steady state), the cases used small out-of-tree test
modules; the transition case used a livepatch sample variant that sleeps
in the new function. One boot per configuration; counts are "Missing
ENDBR" lines in dmesg:

                                          before   after
  kprobe post_handler + fexit (2 orders)    20       0
  redirect to an ENDBR'd function + fexit   10 (*)   0
  redirect to a non-ENDBR stub + fexit      10       0
  fail_function + fexit                      5       0
  livepatch disable transition + fexit       2       0
  rmmod of an IPMODIFY user during calls   252       0
  controls (fexit only, kprobe only,
    kprobe + fentry, livepatch steady)       0       0
  indirect call to a sealed function
    (instrument positive control)            1       1

  (*) all from the calls that were not redirected (func+9); the
      redirected calls did not fault.

The same matrix with retbleed=force,stuff spectre_v2=retpoline (call
depth tracking active) gave 292 before and 0 after, and on a clang
kernel with FineIBT ("Using paranoid FineIBT CFI") 704 before and 0
after; with FineIBT the redirect to an ENDBR'd function and the
livepatch steady state also fault, since their ENDBRs are poisoned. In
those two configurations the positive control does not fire (the call
goes through a retpoline, or the CFI check fires first). On 2 vCPUs
(gcc, ibt=warn; the other matrix runs used 1) the counts matched, except
the rmmod row, which depends on timing (57 before, 0 after); the
positive control was not read there.

Stack-passed arguments: fexit_many_args (7 and 11 arguments), loaded by
a small standalone program while kprobes with post_handlers sit on the
same two functions (gcc, ibt=warn): the results are correct before and
after, with 2 "Missing ENDBR" before and 0 after. On this lockdep
kernel the attach also hits the lockdep_assert_held_once() in
bpf_tramp_ftrace_ops_func() (kernel/bpf/trampoline.c:112), identically
without this series.

BPF selftests: the new selftest plus 14 existing trampoline-related ones
(fentry_fexit, fentry_test, fentry_kprobe_shared, fexit_test,
fexit_bpf2bpf, fexit_sleep, fexit_stress, get_func_ip_test,
livepatch_trampoline, module_attach, module_fentry_shadow, tailcalls,
tracing_failure, trampoline_count), not the full test_progs. All 15
pass after the patch in every row; "Missing ENDBR" before -> after:

  gcc, ibt=warn                          2 -> 0
  gcc, ibt=warn, no lockdep              2 -> 0   (e)
  gcc, ibt=warn, call depth              2 -> 0   (c)
  gcc, IBT fatal                     panic -> 0   (a) (c)
  gcc, ibt=off                           0 -> 0
  clang FineIBT, ibt=warn                4 -> 0   (b)
  clang FineIBT, IBT fatal           panic -> 0   (d)

  (a) new selftest run alone, each of its two subtests panics; the 14
      existing tests pass (14/84)
  (b) 2 in the new selftest, 2 in livepatch_trampoline
      (livepatch_cmdline_proc_show)
  (c) also on 2 vCPUs: before and after with call depth, after only
      with IBT fatal
  (d) panics in the new selftest; the 14 existing tests without it
      also panic, in livepatch_trampoline, and so does
      livepatch_trampoline alone
  (e) PREEMPT_LAZY kernel without PROVE_LOCKING, which the other rows
      have; one tracing_failure subtest is skipped, before and after

bpf_testmod was built with two i128 kfuncs unregistered, which the local
pahole could not handle.

The patched test kernels and the new selftest were built from earlier
revisions of the two files changed here; only comments differ.
arch/x86/net/bpf_jit_comp.o builds without warnings with gcc W=1 with
CONFIG_X86_KERNEL_IBT, call depth tracking, or all mitigations each
disabled, and with clang W=0 (FineIBT config).

This was written with the help of an AI coding assistant (Claude Opus).
during work on out of tree kernel module came across a issue which AI coding
agent insisted is a bug in the kernel, and after me being convinced this
was true it did for me a full root-cause analysis and created the
initial version of those patches, which were reviewed carefully and
eventually approved by me.

Yehoshua P Wallach (2):
  bpf, x86: Do not reach the traced function via call *%rbx
  selftests/bpf: Test fexit together with fail_function

 arch/x86/net/bpf_jit_comp.c                   | 26 +++++++-
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 2 files changed, 83 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c


base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.53.0

