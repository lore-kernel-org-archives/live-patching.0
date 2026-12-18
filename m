Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570570;
	b=oqADNFGiN7oZZtSCP2RQ7GCx+LdAKAlfAaxRj+f+mqYS6iWNf7Oee7WZ1RKKgkrFistV
	 aEV9yFWFfzsBgCzDcybio235Jx22cp3B7nQSoz0ZNWDHMvNcxy23cxXvOLUKsbCQIcIJE
	 hmZ3UXKI0OHC5qhSfO/RGC81tkosEUHeVC5TLKCW5m9jVtqDOf9RUbjdgTfiFG9O0aWtN
	 g/9TlXE8PZxv6o9eIv+euSVW9AYu0j6XuhKJfiJdAeynd0uOJhY1/XAAkz43fPst9zyfT
	 7u5oRyMUCM293c7OxdcB2jlKUpqYvOSn3jaYeC+3xXhpmc3tuwh64VBv6DgjgneHaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UZktHgSWe0SL20MrbAkQL3bxj+Vh6Tr8owVGur1Uz64=;
	b=dWYNtEBv/uTiEw36czjCl/1fl37z+sjzR9IzSwtRW3UFuY0n1lzVUA+J6z3abKa9cuIz
	 ZdlpNZwqgTEj2vAfcYrvQo1FoSqKyYJv0ohUgRKgU6TGWXVKu9U6St43XWc7yIFaGkHdn
	 7nkSD9BLsvjKF30Et22N8QWaFRpDTGzzCyvlI8xqFk9xgihxLQRnmif1njpuzQ4/nD0P7
	 uqu+EEludC/9ctj1Z++zZ/8QXkCQTsmgwOI2FkK+ltPCZFx+frTg0lPfGaz7Q3uWdR3qr
	 WLPknss6IQT1QyeYl0jJhEDN2YtuPA2NMGk8lwzrKIkQhmEIG1u6L6cM34U/qMjJQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UaL//ruG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50323606A31D;
	Fri, 18 Dec 2026 05:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaL//ruG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FE921F000D9;
	Fri, 18 Dec 2026 05:09:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570570;
	bh=UZktHgSWe0SL20MrbAkQL3bxj+Vh6Tr8owVGur1Uz64=;
	h=From:To:Cc:Subject:Date;
	b=UaL//ruGMkaRrLTlG5r2hh82Z2wGB0Xw4SzNLnJUIefnUD9gFf6A4UVfuG4NN0eg7
	 WUOfzEdFSAGx9Hcu+s+vKj68G7xOcMzv9eIrCLLP2PMaHSpf9abb6yWvnH/YWnvMgW
	 vOqMHCpNKdUZgPeoaoplO4YSpEK+y8+HIVvXSBha/zMEokNTeVV6zBPyuJua8i2wh6
	 lVNxJ5zLG7fIDPNK70TZZQRAI0cQph1JrKbA7uJStmFqDvxGFV2MZnhY007t5G25qW
	 5wLmegt9t+mTnySoVDVxE2/3LugATDiP7DngVxzviCJZD2bJZD347OF8DsWQ17A7rz
	 Gmjl21YtfGqgw==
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
Subject: [PATCH v5 0/5] livepatch: Handle .cold parts of functions
Date: Thu, 17 Dec 2026 21:09:21 -0800
Message-ID: <20261218050926.1846111-1-song@kernel.org>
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
   patches are checked too, and so are the ones of the replaced live
   patches when an atomic replace is reversed.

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

Changes in v5:

 - When an atomic replace is reversed, check the old code of the
   stack_only functions of the replaced live patches.  Tasks may run the
   original code through the nops of the atomic replace (Sashiko).

 - The .cold selftests refer to the .cold part of the new function with
   a weak reference with Clang too, so that they still build when
   Propeller's flags override the basic block sections list (Sashiko).
   They also test reversing an atomic replace.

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

v4: https://lore.kernel.org/r/20261217002344.3758609-1-song@kernel.org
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
 kernel/livepatch/core.c                       | 110 ++++--
 kernel/livepatch/patch.c                      |   6 +
 kernel/livepatch/transition.c                 | 158 +++++++-
 kernel/livepatch/transition.h                 |   2 +-
 scripts/livepatch/init.c                      |   1 +
 tools/include/linux/livepatch_external.h      |   1 +
 tools/objtool/elf.c                           |   3 +-
 tools/objtool/klp-diff.c                      | 117 ++++--
 tools/testing/selftests/livepatch/Makefile    |   2 +
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 372 ++++++++++++++++++
 .../livepatch/test-func-stack-only.sh         | 162 ++++++++
 .../selftests/livepatch/test_modules/Makefile |  19 +
 .../livepatch/test_modules/test_klp_cold.bb   |  10 +
 .../test_modules/test_klp_cold_mod.c          | 144 +++++++
 .../test_modules/test_klp_cold_patch.c        | 124 ++++++
 .../test_modules/test_klp_cold_patch2.c       |  55 +++
 .../test_klp_func_stack_only_demo.c           |  66 ++++
 .../test_klp_func_stack_only_demo2.c          |  61 +++
 .../test_klp_func_stack_only_mod.c            |  76 ++++
 22 files changed, 1439 insertions(+), 64 deletions(-)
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

