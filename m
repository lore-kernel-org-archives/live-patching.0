Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344381;
	b=05u47YL5k3zsXZlr3I8+Xi0sRdmgzzeGvi86pk3MCcSgoHCG5uPQBGZ5mhbSZnUDqHse
	 KmxVrR0cWGa4ORMnWWUi5JBT7m2GHOERFFUpO+jlZEI1CgWetWokoaV7z9dAnxuXYfB6h
	 oEnIUUo5GbvUz8/baU4DdSsAq9pRzVclNrxMkvCjPxJUilpfHU1i8UNL+PZfATiAXPWuz
	 rRR77jQILEDQMrZssJk/uf0+ckfBtZPFQGz2IAROl3xFNoasucQHLqBjdnsdKHBN0JyyD
	 Zt2ncaDqGB6tJ+ZHK5AhcoxEQ3y3yH+1VWXerd2DorFktsunqHUQvMV/3FGMTz2Y8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344381;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6aOFztIPVHZHIFOAKJcqNm/DPnfp31Oy2/DqFjeHIBg=;
	b=ohIqKOy+GLfKfCZml3bQD5bWG1Gt1LqwO2lqgHE0cY2ZMS3Ugtj6z0GTRjrt1T7JC+an
	 wKM68xzDsYgq4WKShAV4LvlII+TTuMw+5TvDizxCHA4i5GonKFHM45eUL2/X7wyVCCZ03
	 qJt+GtCR0604BGXl0QWCVx+7J3dxkABLyf5vSq4M/s/vqik6pL4OJwLYpp7/+HQpG0Wjr
	 jReMSUkMab3LLU2sl2UtbPA1P9APDFtHHIWX3BaTHd5ISOcg4XCcNmh07Rt7ygVf7GMJz
	 KzlVtqxmHV2SazhzPJg1INplcOpbO4R17EuG2388kaawqhzDGOfNrPFGj4mgRPzIH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujPdZ244;
	arc=none smtp.remote-ip=91.218.175.146
Received: from mta0.migadu.com (out-146.mta0.migadu.com [91.218.175.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4175A606A321
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4175A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ujPdZ244
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0RhJrCx0/v+yhcenqd4pKYyaOT84veQJL6vIp8zjtEw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344377; v=1; x=1797949177;
 b=ujPdZ2449M/uKrcheV58kbuj6/XZKE5hL0p9HW86e3MBLpN3smU2tUX/jJkLFgmB/CKR60dl
 HQGR/UUmS3/PTwvP9q+h5NO6/F1fMp2h6+QPMwvFhtF30TWTJWhRkT8ADb/2POLt6SOLw8e/q3l
 R5xLYg6vkNLm8NFKmwOI+9G4=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5aa22e9a9bfaa521;
	Tue, 15 Dec 2026 14:19:35 +0000
X-Mizu-Trace-ID: 5aa22e9a9bfaa521
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 00/19] LoongArch: Add livepatch build (KLP) support
Date: Tue, 15 Dec 2026 06:18:57 -0800
Message-ID: <20261215141916.16384-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

This series adds LoongArch support for the klp-build livepatch tooling,
enabling automated livepatch module generation using objtool on
LoongArch.

It is based on Josh Poimboeuf's klp-build series [1] (see base-commit
below) and extends it with the LoongArch-specific objtool and build
pieces, plus the toolchain and relocation fixes required to make
livepatch modules load, generate, and run correctly under both GCC and
Clang.

Prerequisites
=============

Two fixes were sent on their own and are listed as prerequisite patches
below:

 - "LoongArch: Fix PCALA64 relocations that cross a page in modules" [3]
   fixes the module loader for mainline and is marked for stable. The
   livepatch modules this series builds reach vmlinux static data with
   these relocations.
 - "objtool/klp: Find ftrace call sites in __patchable_function_entries"
   [4] fixes klp-build-arm64. Without it klp diff rejects every changed
   function on LoongArch, as on arm64.

Overview
========

 - Patches 1-7: objtool/klp-diff support and fixes found by running the
   full klp-build flow under GCC and Clang.
 - Patches 8-10: the LoongArch objtool hooks.
 - Patches 11-13: klp-build: the build flags, the syscall patching macro,
   and the data code model plugins.
 - Patches 14-17: special-section marking (including the inline
   ALTERNATIVE() replacement), EFI linking, and wiring up LoongArch
   klp-build.
 - Patches 18-19: run the objtool klp self-tests on LoongArch.

Static data
===========

A livepatch module is loaded too far from vmlinux for the normal code
model to reach vmlinux data. v4 turned address references
(pcalau12i + addi.d) into GOT loads, but a direct load or store of a
static variable cannot be converted in place. The special-static test
livepatch found this: it changes copy_signal(), which GCC inlines into
copy_process(), and klp diff rejected it at the load of
task_struct_cachep.

v5 gives static data the extreme (64-bit PC-relative) code model in
klp-build's two builds, using a GCC plugin and an LLVM pass plugin that
klp-build builds and loads itself (patch 13). objtool keeps the
resulting sequences (patch 7), and the module loader relocates them
correctly when they cross a page [3]. The running kernel is built as
before and needs no new option.

Neither compiler has an option to use the extreme code model for data
only (-mcmodel=extreme changes calls too). Such an option would replace
the plugins.

special-static now builds on LoongArch with GCC 16 and with Clang 21,
and both modules load, and disable and unload cleanly. Cross-built on
x86_64 with GCC 15 and Clang 22, the modules reach task_struct_cachep
and signal_cachep with PCALA64 relocations.

Clang often puts the result of the last instruction of the sequence in
another register, which patch 7 also accepts. A livepatch that changes
proc_taint(), which reads tainted_mask that way, builds with Clang 22
too.

Testing
=======

The klp-build integration tests cmdline-string, proc-version, data-new,
gcc-static-local-var-6, syscall, new-globals, new-function and
shadow-newpid pass on LoongArch with GCC 16 and with Clang 21: each
module builds, loads, shows the patched behaviour, and disables and
unloads cleanly.

The objtool klp self-tests pass on LoongArch, cross-built with GCC 15
(41 pass) and with Clang 22 (43 pass), and the x86 results do not
change.

Changes since v4 [2]
====================

 - Rebased onto the current klp-build-arm64 branch [1].
 - Reordered the series by subsystem: objtool/klp, objtool/LoongArch,
   klp-build, LoongArch. (Huacai Chen)
 - Patch 6 (GOT rewrite): accept pcalau12i/addi.d pairs that the
   compiler scheduled apart. Each %pc_lo12 is matched to the nearest
   preceding pcalau12i that writes the register it reads, and all
   references to the same target are converted together or rejected
   together. copy_process() needs this for the address of the static
   function mmdrop_async_fn(). Errors now point at the instruction that
   cannot be converted.
 - Patch 2: reworded the changelog and a comment; no functional change.
 - New patch 10: add arch_alt_ignore_new_reloc(), which klp-diff in the
   new base calls. Without it objtool does not link with klp support.
 - New patches 7 and 13, and the loader fix [3]: reach vmlinux static
   data (see above).
 - New patches 18-19: LoongArch support in the objtool klp self-tests.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/jpoimboe/linux.git/log/?h=klp-build-arm64
[2] https://lore.kernel.org/all/20260724114128.31451-1-dongtai.guo@linux.dev/
[3] https://lore.kernel.org/all/20261210153535.45227-1-dongtai.guo@linux.dev/
[4] https://lore.kernel.org/all/20261215025438.40243-1-dongtai.guo@linux.dev/

George Guo (19):
  objtool/klp: Convert local label references
  objtool/klp: Fix ANNOTATE_DATA_SPECIAL parsing for local label
    references
  objtool/klp: Add LoongArch jump opcode bytes support
  objtool/klp: Fold LoongArch paired ADD/SUB relocations into PCREL
  objtool/klp: Keep LoongArch tablejump annotation table entries
  objtool/klp: Rewrite PC-relative data references to GOT on LoongArch
  objtool/klp: Leave LoongArch 64-bit PC-relative sequences alone
  objtool/LoongArch: Add arch_adjusted_addend() for KLP support
  objtool/LoongArch: Enable inline alternative cloning for KLP
  objtool/LoongArch: Add arch_alt_ignore_new_reloc()
  livepatch/klp-build: use -fPIC and drop direct-extern-access on
    LoongArch
  klp-build: Add LoongArch syscall patching macro
  livepatch/klp-build: Use extreme code model for LoongArch static data
  LoongArch: Mark special sections for KLP support
  LoongArch: Fix EFI linking with -fdata-sections
  LoongArch: Add livepatch build (KLP) support
  LoongArch: Select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY
  objtool/klp: Match LoongArch test fixtures to the kernel build
  objtool/klp: Adapt the klp test fixtures for LoongArch

 arch/loongarch/Kconfig                        |   2 +
 arch/loongarch/include/asm/alternative-asm.h  |  10 +-
 arch/loongarch/include/asm/alternative.h      |  11 +-
 arch/loongarch/include/asm/asm-extable.h      |  10 +-
 arch/loongarch/include/asm/bug.h              |   1 +
 arch/loongarch/include/asm/jump_label.h       |   2 +
 arch/loongarch/kernel/asm-offsets.c           |  18 +
 arch/loongarch/kernel/vmlinux.lds.S           |   2 +-
 include/linux/livepatch_helpers.h             |  22 +
 scripts/livepatch/klp-build                   | 138 ++++++-
 .../loongarch_model_extreme_pass.cpp          |  80 ++++
 .../loongarch_model_extreme_plugin.c          |  75 ++++
 tools/arch/loongarch/include/asm/inst.h       |  13 +
 tools/objtool/Makefile                        |   3 +-
 tools/objtool/arch/loongarch/decode.c         | 390 ++++++++++++++++++
 .../objtool/arch/loongarch/include/arch/elf.h |  37 ++
 tools/objtool/arch/loongarch/special.c        |  28 ++
 tools/objtool/klp-diff.c                      | 109 ++++-
 .../tests/generic/fixtures/jump_label.c       |  13 +-
 .../tests/generic/fixtures/static_call.c      |  13 +-
 .../tests/generic/test-thinlto-ambiguity.sh   |   3 +-
 .../tests/generic/test-thinlto-local.sh       |   6 +-
 tools/objtool/tests/lib.sh                    | 134 +++++-
 tools/objtool/tests/run-tests.sh              |   3 +
 24 files changed, 1095 insertions(+), 28 deletions(-)
 create mode 100644 scripts/livepatch/loongarch_model_extreme_pass.cpp
 create mode 100644 scripts/livepatch/loongarch_model_extreme_plugin.c


base-commit: be0790732a9e9c69f465b0543b91cc69c5ad02f5
prerequisite-patch-id: cdb7dcfed3a7450ca073bfaf63db585442e9a6cd
prerequisite-patch-id: 612329e0dcdb9d90461ee8444f1bed6c6e77bf8f
-- 
2.53.0

