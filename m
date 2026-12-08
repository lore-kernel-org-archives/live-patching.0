Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712830;
	b=L8Br3vswSGtHtcGcz3437OjmsYVVUMUC00gfeCGpoZUvFxMU8eZMrjeX1XANa4QRTQ+S
	 8y9Pb8z6SG3FP33NnVsqrWeCZje1xEU9mGnJ0c3Go/zNWlYk7IXykOydJNedy0lGsgcoK
	 WKg+oyETGbK6s4ibO1ji3xzVKHrEkB37uV+ZaEHIgD8IwwZ62p+gksX0ECVtaw3xLhXq5
	 MYxjvgb2FB3IQ/plUK2dYKLzVfU2MaLAGRq9eYaNo3Q8PF3NslvE4WStU1uiCgcRzqd03
	 kKFTQzefkLLUV6lmfwOZRA52GyNqRLv5xC5RdDE2P/Xt6umt2O1eJTyP40gB56Y1fGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712830;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJWNrAhTuCfRRU2TMKhT1PP0seR5F2FBGx3mazQ44Sk=;
	b=aVUnNaWy0BVrvR/ci/Y6ZyuPuJUf8e0W+UDWrL/oNgZ7IZjzBO8x/uYs/x8su/lvL60I
	 LcztlRBsKh+jbO4suTkK6jB3w9avBmT8zNtY8IVwiQu66dzV2Z2MLrRp+XpSUR7G/Qx9d
	 axt9JC46mrBh2U3oC51chWCCoPeKBLaCB5GB3xyZ/FWqVK98xDb6W1DBY/aysBoAE96YE
	 Ly7bozE4HO9IaqACw9l2hu44qKmi+t///ftdHmrrir+OGHCXI3+GXZPkLu5uEcFsSTx+Z
	 eDyQr5pI5H2KXnu8UxIAKVJHKyKauSbWi8kWvtJae8akGWkTDne1CXdNGQqS8cd0PfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wgPxf+FH;
	arc=none smtp.remote-ip=115.124.30.130
Received: from out30-130.freemail.mail.aliyun.com (out30-130.freemail.mail.aliyun.com [115.124.30.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B25606A31D;
	Tue,  8 Dec 2026 06:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62B25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=wgPxf+FH
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712826; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=GJWNrAhTuCfRRU2TMKhT1PP0seR5F2FBGx3mazQ44Sk=;
	b=wgPxf+FH8j9AIfr0LcYJgJM6JdWhFMAQUCYolYd05bTNON4O3Vj767ZfwKbA/sh6zsaAfw6UKCgYzi0FiccnrT+5Qu7cxcoJcCaPOVVJ4yDbCwbM7g3noCZi3xzWdbljxAjcTaLW6mJ831pSxkjRUHtx+i0AzsMCUxgYMaRchkw=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R911e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJDh_1796712804;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJDh_1796712804 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:44 +0800
From: Shuai Xue <xueshuai@linux.alibaba.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Song Shuai <suagrfillet@gmail.com>,
	Marcos Paulo de Souza <mpdesouza@suse.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	linux-riscv@lists.infradead.org,
	live-patching@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 00/13] riscv: Add reliable stack unwinding for livepatch
Date: Tue,  8 Dec 2026 14:53:10 +0800
Message-ID: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
X-Mailer: git-send-email 2.54.0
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

This is v8 of the RISC-V reliable stack unwinding series for livepatch.

The series starts with three standalone fixes for the existing stack
walkers: Karl Mehltretter's fix for arch_stack_walk() reporting the
walker's own frame, its KUnit test, and a fix for the function-graph
return-address cookie.  It then adds explicit frame-record metadata,
preserves the frame pointer and builds valid frame records across
dynamic ftrace and rethook trampolines, adds late livepatch module
relocation support, replaces the open-coded stack walker with a
conservative frame-pointer based unwinder, enables the RISC-V livepatch
capability, and adds the syscall-wrapper selftest prefix.

Changes since v7:

* Rebase onto the current riscv/for-next (based on 7.4-rc4).

* Note Karl Mehltretter's confirmation on v7 [1] that folding his two
  patches (1/13 and 2/13) into this series is fine.

* Address all Sashiko AI review findings on v7:

  - Patch 01/13: initialize pc to 0 instead of walk_stackframe in the
    !CONFIG_FRAME_POINTER path of __walk_stackframe() so the placeholder
    is filtered out and return_address() (now level + 2) does not stop
    one caller too early.

  - Patch 02/13: change RISCV_STACKTRACE_KUNIT_TEST to depend on KUNIT=y
    instead of KUNIT to prevent vmlinux link failures when CONFIG_KUNIT=m
    (e.g. allmodconfig) and keep symbol names free of module suffixes.

  - Patch 04/13: use "call handle_bad_stack" instead of "tail
    handle_bad_stack" in handle_kernel_stack_overflow() so
    handle_bad_stack()'s prologue does not pair the overflow pt_regs
    frame pointer with a stale pre-overflow ra.

  - Patch 07/13 (new): maintain valid callsite and trampoline frame
    records in ftrace_caller() (modelled on arm64) so unwinding from
    ftrace callbacks no longer skips the traced function and its caller;
    drop the bogus s0 adjustment in return_to_handler()'s
    SAVE_RET_ABI_STATE that pointed s0 above uninitialized stack words,
    and export return_to_handler_end.

  - Patch 08/13 (new): initialize PT_EPC and a FRAME_META_TYPE_PT_REGS
    metadata frame record in arch_rethook_trampoline() so unwinding from
    arch_rethook_trampoline_callback() preserves the probed function's
    caller in normal traces and is rejected as unreliable by
    arch_stack_walk_reliable().

  - Patch 09/13 (new): support late livepatch relocations in
    arch/riscv/kernel/module{,-sections}.c by storing section indices
    (shndx) instead of freed info->sechdrs pointers (fixing UAF), routing
    writes on formed modules through patch_insn_write() under text_mutex
    with flush_icache_all() (fixing store page faults under
    CONFIG_STRICT_MODULE_RWX), and implementing clear_relocate_add() with
    GOT/PLT slot reuse for target module unload/reload.

  - Patch 11/13: reinstate leaf-function unwinding from pt_regs and
    __kernel_text_address() filtering in arch_kunwind_consume_entry(),
    reject frames inside [return_to_handler, return_to_handler_end) in
    arch_reliable_kunwind_consume_entry(), remove the now-unused
    walk_stackframe() wrapper and extern declaration, and fix the
    metadata type offset comment (at fp rather than fp + 16).
    Martin Kaiser's Reviewed-by/Tested-by tags were dropped on this
    patch due to the substantial v8 changes.

Testing:

Fresh v8 build and QEMU TCG verification:

* Built with riscv64-unknown-linux-gnu-gcc 16.2.0 and binutils 2.46 on
  top of riscv/for-next:
  - Per-patch incremental builds across all 13 patches for both
    CONFIG_FRAME_POINTER=y and CONFIG_FRAME_POINTER=n.
  - Additional config matrix builds: CONFIG_KUNIT=m,
    CONFIG_RELOCATABLE=y/n (CONFIG_MODULE_SECTIONS=y/n),
    CONFIG_LIVEPATCH=y/n, CONFIG_FUNCTION_GRAPH_TRACER=n &
    CONFIG_KPROBES=n, and rv32_defconfig.
* QEMU 11.1.1, rv64 virt, 4 CPUs (CONFIG_RELOCATABLE=y,
  CONFIG_MODULE_SECTIONS=y, CONFIG_STRICT_MODULE_RWX=y,
  CONFIG_LIVEPATCH=y, CONFIG_FUNCTION_GRAPH_TRACER=y,
  CONFIG_KRETPROBES=y):
  - KUnit riscv-stacktrace-skip (2/13): 5/5 passed;
    !CONFIG_FRAME_POINTER boots and its backtrace unwinds cleanly
    without a bogus walk_stackframe entry.
  - Verified W+X page check passes ("no W+X pages found").
  - Runtime test modules verified ftrace_caller reliable unwinding
    (retaining both traced function and caller), return_to_handler
    unwinding (reliable inside traced function, clean normal unwind and
    -EINVAL reliable unwind inside ftrace_return_to_handler),
    arch_rethook_trampoline unwinding (preserving caller in normal
    unwind and -EINVAL in reliable unwind), leaf-function pt_regs
    unwinding, and late .klp.rela.<module>.* relocations
    (R_RISCV_GOT_HI20, R_RISCV_CALL_PLT, R_RISCV_64 on .srodata) across
    3 target-module load/unload cycles.
  - Upstream livepatch selftest modules (livepatch, mod_patch/mod_target,
    syscall, callbacks, shadow_vars, state, atomic_replace, kprobe) all
    passed with no BUG, WARNING, or Oops.

Prior coverage carried over on unchanged/lightly adjusted patches:

* Patches 1-2/13 were previously tested by Karl with the KUnit suite on
  QEMU virt (clang 22 / LLVM=1 and GCC 15.2) and on BeagleV Ahead
  (TH1520), where all five cases passed (v8 only adjusts the !FP
  placeholder and KUNIT=y Kconfig dependency).
* Unchanged patches carried over from v6/v7 (04-06, 10, 12-13) retain
  Martin Kaiser's Reviewed-by/Tested-by (rv64 QEMU and rv64 CHERI).

Base:
riscv/for-next commit 9606889b9da7 ("riscv: smp: Report an unusable boot CPU node")

Previous versions:
v7: https://lore.kernel.org/r/20261110013750.36800-1-xueshuai@linux.alibaba.com
v6: https://lore.kernel.org/r/20260914092648.51254-1-xueshuai@linux.alibaba.com
v5: https://lore.kernel.org/r/20260804103626.2803112-1-wanghan@linux.alibaba.com
v4 RESEND: https://lore.kernel.org/r/20260629072713.3273743-1-wanghan@linux.alibaba.com
v3: https://lore.kernel.org/r/cover.194d76e3a15b.v3.riscv-livepatch.wanghan@linux.alibaba.com
v2: https://lore.kernel.org/r/20260528082310.1994388-1-wanghan@linux.alibaba.com
v1: https://lore.kernel.org/r/20260527123530.2593918-1-wanghan@linux.alibaba.com

[1] https://lore.kernel.org/r/avK6oydgmtsa_Sjg@gmail.com

Karl Mehltretter (2):
  riscv: stacktrace: do not report the walker's own frame from
    arch_stack_walk()
  riscv: Add KUnit test for stack trace start frames

Shuai Xue (4):
  riscv: ftrace: use the frame pointer as the function graph
    return-address cookie
  riscv: ftrace: maintain valid frame records in ftrace_caller and
    return_to_handler
  riscv: rethook: add metadata frame record in arch_rethook_trampoline
  riscv: module: support late livepatch relocations

Wang Han (7):
  riscv: stacktrace: Add frame record metadata
  riscv: stacktrace: disable KASAN and KCOV instrumentation for
    stacktrace.o
  riscv: ftrace: always preserve s0 in dynamic ftrace register frame
  riscv: stacktrace: introduce stack-bound tracking helpers
  riscv: stacktrace: switch to frame-pointer based unwinder
  riscv: Kconfig: enable HAVE_RELIABLE_STACKTRACE and HAVE_LIVEPATCH
  selftests/livepatch: Add RISC-V syscall wrapper prefix

 arch/riscv/Kconfig                            |   4 +
 arch/riscv/include/asm/ftrace.h               |   4 +
 arch/riscv/include/asm/module.h               |  38 +-
 arch/riscv/include/asm/ptrace.h               |   9 +
 arch/riscv/include/asm/stacktrace.h           |  69 +-
 arch/riscv/include/asm/stacktrace/common.h    | 159 +++++
 arch/riscv/include/asm/stacktrace/frame.h     |  53 ++
 arch/riscv/kernel/Makefile                    |   6 +
 arch/riscv/kernel/asm-offsets.c               |   6 +
 arch/riscv/kernel/entry.S                     |  41 +-
 arch/riscv/kernel/ftrace.c                    |   6 +-
 arch/riscv/kernel/head.S                      |  23 +
 arch/riscv/kernel/mcount-dyn.S                |  28 +-
 arch/riscv/kernel/mcount.S                    |   2 +-
 arch/riscv/kernel/module-sections.c           | 139 ++--
 arch/riscv/kernel/module.c                    | 292 +++++---
 arch/riscv/kernel/perf_callchain.c            |   2 +-
 arch/riscv/kernel/probes/rethook_trampoline.S |  16 +
 arch/riscv/kernel/process.c                   |  33 +-
 arch/riscv/kernel/return_address.c            |   2 +-
 arch/riscv/kernel/stacktrace.c                | 630 +++++++++++++++---
 arch/riscv/kernel/tests/Kconfig.debug         |  12 +
 arch/riscv/kernel/tests/Makefile              |   1 +
 arch/riscv/kernel/tests/stacktrace_test.c     | 142 ++++
 .../livepatch/test_modules/test_klp_syscall.c |   2 +
 25 files changed, 1458 insertions(+), 261 deletions(-)
 create mode 100644 arch/riscv/include/asm/stacktrace/common.h
 create mode 100644 arch/riscv/include/asm/stacktrace/frame.h
 create mode 100644 arch/riscv/kernel/tests/stacktrace_test.c

-- 
2.39.3

