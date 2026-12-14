Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233350;
	b=vAlhAm7uswyd9wKl9Q8FgHu40ktbcxF71775CyRpauInp0cc0Opbmkqhg5sQBWruMeQe
	 NQzpm22GN6qTDxof1324lRrD/lR+0l/VzYU1Q1RPQMfXHIKiUMHWtwGhPvaY5+XOuTKh4
	 5IMRp/LyoQKuuhmpm8i8RCe5ic6GoBIF7RCQs0BN8VPepdt9W2Qsb9Jf+C2BhI8iU3dfU
	 58ONOGRE4ie+Pqfu19RcS07Ra6dj8bPtaEUYNi3DN5yz6mN6UtxYOYpzZgvrPVcqmhRhe
	 gCct4kxXbGa/264gDCAodkZ0g++fS42rjSv3MdadlFbO+6sAqhIBOdxOn20LBkBCAsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AjXBAz+TJYvs2FZpISyB2g4Ap6HHhv8uwAKb1pTX+lI=;
	b=mW9MlWqn3h91aL6uVSrS+WfqdD61P4tdPeh0mjlAwgAC2QmEgwYTsP5z1g6H4zSqOchz
	 IvXN5mD+iJwob1sP+fmYxX8ohx9Kc3UTZrpAWomhOjqNjdE6ExmQjTKaQSBERSb2c4IH1
	 h7OECqs6N3PtERzatKW/NBLTHpQTjsmPoMmgMFk426uC/mVNfo9h2GjUXdfITfWlzUdNC
	 tHEHrMWEN7Haq8PTl5lXPFLKsx8NAlVTwMQfKkYTwL3pGSI7INwNzTb3URE10MvLGkRYk
	 eyhrAWwmsC8tICsd4IheXSl3+YUJxDKQqZXBiWbuQx+Thwjcj4QF3P9tAbI/ZwEkciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLq1T57j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD56560A6F4C;
	Mon, 14 Dec 2026 07:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLq1T57j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09CDD1F01823;
	Mon, 14 Dec 2026 07:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233350;
	bh=AjXBAz+TJYvs2FZpISyB2g4Ap6HHhv8uwAKb1pTX+lI=;
	h=From:To:Cc:Subject:Date;
	b=WLq1T57j1SLmgJSK2KJiO1Gd2aHKNe1ww7scPGEctejFPZ4mhDFlB5sVCXOA9GTga
	 zonvtDjx8E0M7LbDE/X9iQ6x1q17hrbT15pddorZCQr8fqKPfYsYNxgtUNd6DDmX1H
	 hFqynShj1h57d7pFh+h1bcLwAk6bDtRYGVOqgOJ+JkxRhkZA0nwGvnJxE3/RZsCdb8
	 90gyJYgxpABe2CsJgPtzXRn//cBpnBs199JGj5cpmEgdtuGJred3vB5nmrCtKbgZIT
	 OWzEAoB6AmmYfxsNJGyesHlEdX0GBLFEOt8223TccFvJyEtxd0bEHO9HVTLLwRU1tz
	 7hI+iYbRtdqEQ==
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Date: Sun, 13 Dec 2026 23:28:15 -0800
Message-ID: <cover.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072815.r9BvieeBDCsmxJmzThquSAkPSTSCJW8z4pyfW7RlvYk@z>

This is basically just a rebase of v4.  I hope to merge this set soon if
there are no objections.

----

Port objtool and the klp-build tooling (for building livepatch modules)
to arm64.

Note this doesn't bring all the objtool bells and whistles to arm64, nor
any of the CFG reverse engineering.  This only adds the bare minimum
needed for 'objtool --checksum'.

And note that objtool still doesn't get enabled at all for normal arm64
kernel builds, so this doesn't affect any users other than those running
klp-build directly.

Based on tip/master.

v5:
- Rebase
- Fix abs_and_addressable test

v4: https://lore.kernel.org/cover.1786230311.git.jpoimboe@kernel.org
- Replace "objtool: Allow empty alternatives" with "arm64: Remove unnecessary empty alternatives" [Peter]
- Add "objtool/klp: Fix .kcfi_traps special section extraction" [Joe]
- Fix vmlinux.o objtool options leaking in from Makefile.lib [Sashiko]
- Tighten jump-to-end-of-function check [Sashiko]
- Drop unneeded linux/kconfig.h include [Sashiko]
- Fix bisectability issue with is_mapping_sym()/is_data_mapping_sym() [Sashiko]
- Add missing ALLOW_ERROR_INJECTION() to arm64 syscall macro [Sashiko]

v3: https://lore.kernel.org/cover.1778642120.git.jpoimboe@kernel.org
- Too many changes to list.  Did a lot of testing and fixed a bunch of
  issues (many of which have already been merged in tip/objtool/core).

v2: https://lore.kernel.org/cover.1773787568.git.jpoimboe@kernel.org
- patches 1-2 were merged, rebase on tip/master
- improve commit message for "objtool: Extricate checksum calculation from validate_branch()"
- add review tags

v1: https://lore.kernel.org/cover.1772681234.git.jpoimboe@kernel.org

Josh Poimboeuf (22):
  klp-build: Reject patches to init/*.c
  objtool/klp: Fix abs_and_addressable test for arm64
  arm64: Annotate intra-function calls
  arm64: Fix EFI linking with -fdata-sections
  arm64: Rename TRAMP_VALIAS -> TRAMP_VALIAS_ASM in asm-offsets
  arm64: vdso: Discard .discard.* sections
  arm64: Annotate special section entries
  arm64: Remove unnecessary empty alternatives
  crypto: arm64: Move data to .rodata
  objtool: Allow setting --mnop without --mcount
  kbuild: Only run objtool if there is at least one command
  objtool: Ignore jumps to the end of the function for checksum runs
  objtool: Refactor elf_add_data() to use a growable data buffer
  objtool: Reuse string references
  objtool: Prevent kCFI hashes from being decoded as instructions
  objtool/klp: Add arm64 support for prefix/PFE detection
  objtool/klp: Filter arm64 mapping symbols in find_symbol_by_offset()
  objtool/klp: Don't correlate arm64 mapping symbols
  objtool/klp: Clone inline alternative replacements
  objtool/klp: Introduce objtool for arm64
  klp-build: Support cross-compilation
  klp-build: Add arm64 syscall patching macro

 arch/arm64/Kconfig                            |   2 +
 arch/arm64/include/asm/alternative-macros.h   |  27 ++-
 arch/arm64/include/asm/asm-bug.h              |   2 +
 arch/arm64/include/asm/asm-extable.h          |  21 +-
 arch/arm64/include/asm/assembler.h            |   4 +-
 arch/arm64/include/asm/jump_label.h           |   2 +
 arch/arm64/kernel/asm-offsets.c               |   7 +-
 arch/arm64/kernel/entry.S                     |  10 +-
 arch/arm64/kernel/proton-pack.c               |  12 +-
 arch/arm64/kernel/vdso/vdso.lds.S             |   1 +
 arch/arm64/kernel/vmlinux.lds.S               |   2 +-
 arch/x86/boot/startup/Makefile                |   2 +-
 include/linux/annotate.h                      |  14 +-
 include/linux/livepatch_helpers.h             |  20 ++
 include/linux/objtool_types.h                 |   1 +
 lib/crypto/arm64/sha2-armv8.pl                |  18 +-
 scripts/Makefile.build                        |   4 +-
 scripts/Makefile.lib                          |  52 ++--
 scripts/Makefile.vmlinux_o                    |  18 +-
 scripts/livepatch/klp-build                   |  24 +-
 tools/include/linux/objtool_types.h           |   1 +
 tools/objtool/Makefile                        |   4 +
 tools/objtool/arch/arm64/Build                |   2 +
 tools/objtool/arch/arm64/decode.c             | 177 ++++++++++++++
 .../arch/arm64/include/arch/cfi_regs.h        |  11 +
 tools/objtool/arch/arm64/include/arch/elf.h   |  15 ++
 .../objtool/arch/arm64/include/arch/special.h |  21 ++
 tools/objtool/arch/arm64/special.c            |  30 +++
 tools/objtool/arch/x86/include/arch/elf.h     |   2 +
 tools/objtool/builtin-check.c                 |   5 -
 tools/objtool/check.c                         |  52 ++--
 tools/objtool/elf.c                           | 175 ++++++++------
 tools/objtool/include/objtool/elf.h           |  47 +++-
 tools/objtool/klp-diff.c                      | 228 ++++++++++++++++--
 tools/objtool/klp-symid.c                     |   2 +-
 .../generic/fixtures/abs_and_addressable.c    |  11 +-
 36 files changed, 832 insertions(+), 194 deletions(-)
 create mode 100644 tools/objtool/arch/arm64/Build
 create mode 100644 tools/objtool/arch/arm64/decode.c
 create mode 100644 tools/objtool/arch/arm64/include/arch/cfi_regs.h
 create mode 100644 tools/objtool/arch/arm64/include/arch/elf.h
 create mode 100644 tools/objtool/arch/arm64/include/arch/special.h
 create mode 100644 tools/objtool/arch/arm64/special.c

-- 
2.56.1

