Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467034;
	b=KGL7arzKhQMNlXbKiUZHmKksSkMWofHVPiQvGcgkXjVbt5WsFs1sPyXR0LbuBtziv940
	 UD3B/PqE4XxBt54e6zNhXv/1ebTd6VYWw6w2ukQkEk4Lx/A4un7c05vqQDRrt/4Sg+JJC
	 w6d0oY32r2LGe8K2jfcb1V2prTaEgfaJHGBpw8CzshVGaACrefJYuOOoJoDwSOByU8c6L
	 i6f4dSHvhJAZk5zhWnmR0xd6t0k/H3CQBVdk5WZ4kCfkGPZ2a1znTqQFjyn9+Go/mnh7R
	 dCRMj+zKyanBBfJZELiaRO4Qcg55u2frIoBrKnSTHaf7vFsYFFk0fm++ycHeHRGTtrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1oFnvJL1mFIxBShNQidHmh84/AY+38ncDXmPR7pgS8I=;
	b=Sxa9OPEs6N240Q2v5mt3sfcPCAuFPy+Vvbu9r1CAVPaJyvcesCvJmyRVcS1WbLRyL5OR
	 g2iUgek0YAGXDvH6jahAYus6dqqBAbFs13N7L3qESHEaJluMJoaKUivXwZ5953Ijdh1Zd
	 OEXDQGh1eLMVt/fQkuSC1ZnCZ9uy65XdkvNuRZ72SadCCxibvh49GYAFTX4jig61gQIAR
	 vlD4VLSaknAXaQRuIm4VJbv4zVicvicDcz3oWCtCgKgdXvUgK0Z/QnE+b5mmdX58whYLS
	 k49RJnQZXgDvNurNKpNaUStpMvSckkd96eGNQT2y5oKyShXHarMVKqCWrdmihHXYVJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExWXsA6G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0140C606A31D;
	Thu, 17 Dec 2026 00:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExWXsA6G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89D6B1F00936;
	Thu, 17 Dec 2026 00:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467033;
	bh=1oFnvJL1mFIxBShNQidHmh84/AY+38ncDXmPR7pgS8I=;
	h=From:To:Cc:Subject:Date;
	b=ExWXsA6GVCcQ2YWdwtzHIGMSlrP8CzJL7VdSqL2AARI3Qa10BgPQt65p1NXERKXRO
	 W3pOEG7rVHkQ7eCzW5zL/pvCmf401h2n0jKB65yEK4m+JyR8E0C0A64n9uIfsvS5cw
	 F1jzmrv6VECmSUz7gxCzkahIrQ881Pjcq6V75EVL9NnQI7J/W4xm4XyNmdS4PmnFm/
	 /vxTaybxVThYgWGw4bjk3eTXowzw4wjewlT3V9oOm3EC9h6CnWKEkrBbC48TKAkjY4
	 n7UmRTX2X/NUm/sxyjP7nfaQyd9LK2NzpjQHFvJ8vwkBu6rDFLNUrPQQkyL8VpabN8
	 +zFlPZKQmdoJg==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	peterz@infradead.org,
	dylanbhatch@google.com,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v4 0/5] livepatch: Handle .cold parts of functions
Date: Wed, 16 Dec 2026 16:23:39 -0800
Message-ID: <20261217002344.3758609-1-song@kernel.org>
X-Mailer: git-send-email 2.53.1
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

GCC on x86, and Clang with CONFIG_AUTOFDO_CLANG, move the cold blocks of
a function into a separate "<func>.cold" symbol, which the function
enters with a jump.  The livepatch stack check only covers the
function's own symbol, so it misses a task sleeping in a call made from
the .cold part.  When unpatching, the livepatch module can then be
removed while such a task still has a return address into it.

As Miroslav suggested, this takes over his stack_only series from 2021
[1] and lets klp-build generate the stack_only functions:

 - Patch 1 is Miroslav's patch.  A stack_only function can now also
   point to code in the new function, which is checked when unpatching.
   When patching, the stack_only functions of the other enabled live
   patches are checked too.

 - Patch 2 is Miroslav's selftest.

 - Patch 3 keeps objtool from taking an undefined "<func>.cold" symbol
   for a cold subfunction.  The .cold selftest refers to such a symbol,
   which is undefined when the compiler doesn't split the function.

 - Patch 4 makes objtool klp diff add stack_only functions for the
   .cold parts of the changed functions.

 - Patch 5 adds selftests for the .cold parts of the old and the new
   function.

Propeller's "<func>.__part.<N>" parts aren't covered yet, as objtool
knows a single .cold part per function.

Tested on x86_64:

 - The livepatch selftests with GCC 11, 13 and 15, and with Clang 22,
   with and without ThinLTO.

 - The objtool klp tests with the same compilers.

 - Livepatches built by klp-build, with changed functions that keep,
   gain and lose a .cold part.  A task sleeps in the new .cold part
   while the livepatch is disabled, replaced, or has another livepatch
   stacked on top.

Changes in v4:

 - When patching, check the stack_only functions with new code of all
   the other enabled live patches, not only of the ones an atomic
   replace removes.  Without atomic replace, a live patch which patches
   a function again moves tasks away from the new function of an
   earlier one too (Sashiko).

 - Look up the size of the new code of a stack_only function when the
   live patch is initialized, as the code is in the live patch module
   (Sashiko).

 - klp_for_each_func_static() also checks stack_only, so that an entry
   with neither old_name nor new_func is rejected rather than taken as
   the end of the array (Sashiko).

 - New patch 3.  Without it, the test modules failed to build with
   Clang, or when GCC doesn't split the function (Sashiko).

 - In the stack_only selftest, the target module's work function polls
   block_transition, and the messages are always in the same order.  The
   atomic replace test loads the stack_only live patch before its target
   modules, so that a nop for a stack_only function would block it
   (Sashiko).

 - The .cold selftests also run with Clang, which is given a basic block
   sections list (Dylan), and test a second live patch stacked without
   atomic replace.

Changes in v3:

 - Use the stack_only API, with its input generated by objtool, instead
   of finding the parts of functions by name in the kernel (Miroslav).
   Drop kallsyms_on_each_prefix_symbol().

 - The .cold selftests need GCC 9 or newer instead of GCC 14.

[1] https://lore.kernel.org/r/20211210124449.21537-1-mbenes@suse.cz

v3: https://lore.kernel.org/r/20261215025125.3778187-1-song@kernel.org
v2: https://lore.kernel.org/r/20261209203906.800579-1-song@kernel.org
v1: https://lore.kernel.org/r/20261208012153.999193-1-song@kernel.org

Miroslav Benes (2):
  livepatch: Allow user to specify functions to search for on a stack
  selftests/livepatch: Test of the API for specifying functions to
    search for on a stack

Song Liu (3):
  objtool: Don't take undefined symbols as cold subfunctions
  objtool/klp: Add stack_only functions for .cold parts
  selftests/livepatch: Test functions with .cold parts

 include/linux/livepatch.h                     |  10 +-
 include/linux/livepatch_external.h            |   1 +
 kernel/livepatch/core.c                       | 110 +++++--
 kernel/livepatch/patch.c                      |   6 +
 kernel/livepatch/transition.c                 | 137 ++++++++-
 kernel/livepatch/transition.h                 |   2 +-
 scripts/livepatch/init.c                      |   1 +
 tools/include/linux/livepatch_external.h      |   1 +
 tools/objtool/elf.c                           |   3 +-
 tools/objtool/klp-diff.c                      | 117 ++++++--
 tools/testing/selftests/livepatch/Makefile    |   2 +
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 272 ++++++++++++++++++
 .../livepatch/test-func-stack-only.sh         | 162 +++++++++++
 .../selftests/livepatch/test_modules/Makefile |  19 ++
 .../livepatch/test_modules/test_klp_cold.bb   |  10 +
 .../test_modules/test_klp_cold_mod.c          | 102 +++++++
 .../test_modules/test_klp_cold_patch.c        | 129 +++++++++
 .../test_modules/test_klp_cold_patch2.c       |  55 ++++
 .../test_klp_func_stack_only_demo.c           |  66 +++++
 .../test_klp_func_stack_only_demo2.c          |  61 ++++
 .../test_klp_func_stack_only_mod.c            |  76 +++++
 22 files changed, 1281 insertions(+), 64 deletions(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
 create mode 100755 tools/testing/selftests/livepatch/test-func-stack-only.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch2.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo2.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_mod.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.53.1-Meta

