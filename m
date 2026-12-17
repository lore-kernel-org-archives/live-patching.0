Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467058;
	b=quwBE7FAn4X1Ho1hLEt5KJlJC09n/YCDMQ4HhgBFECfBXq3MRr2dZFDOHXoqk8pf/IQb
	 zs2TG7/dxK1WV2cKA79MLSv9+GRQ4CeVTpZlFDLsmsfPQrnJd+tP/PZaiYAEpviqZo4rm
	 Z7SgS/wwwypyjS59sD18wYc5lZiVgz3wImD+Lw9Wz29s3i/x9T+IkqwJF2CHjbOW3+BJS
	 4rYAduuIZAiK7SADPH5CztnZ83itLwM43EalKCdYvQLbypAeWkmmeMtb00uJMoegxR+OA
	 DbtVP11OSr+4wEDVI81D4cBDylsSPNrRtO+VqInLXN6jJLor+BaJoBnpsnzZ1f/2UpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467058;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=S3epC8xP8lhjenHE73Jqyfy+9uZhe2SBralqX7BKyrM=;
	b=qVL8hS36JpcHyFX4Dho+GcBsAAnCx+lgUWbtQXsM5kG6swEwe8S5TVj80w1s5NWubeag
	 aALtun264AJckM23ZhVOMtmGjqaqZcGarmu/NT+DNm/WcltJXNO0/0+I8wq0RoSXwE38c
	 BQhtMFxy7mj/E1A2bfMY6i+Kbp89UFcITaRTzs8l8waHCVjrOYzSiu6Lt2HbXjiHqdChe
	 WF4tTefD6OQBZquBHWShWTfoEoxA8Saw7Z4I+M7Z5MJDi8JWx5dVbb/Epj2X0DFQGrBI+
	 uWzgjSgyZ5Z2q3Sx7J2JW40OIBVStWUK0C76wsaGdmn7gHs0sd5qZE68+Gke77u0cLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbixjB9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0001606A31D;
	Thu, 17 Dec 2026 00:24:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbixjB9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5F71F01566;
	Thu, 17 Dec 2026 00:24:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467057;
	bh=S3epC8xP8lhjenHE73Jqyfy+9uZhe2SBralqX7BKyrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kbixjB9gK/YJWuN470FiJO6QO1fV9ZkXkIA/1vDyoAx87RpGqJ5rsMc3GyGoWGMrd
	 urYZdXyokdXYmnjMe308QS1Qb1nSYBjkUfL9ui/Zyt1BSkaUrHz3ClEg1jzacfHwH6
	 Vl+Ful2egC++w2OxQbkAZfMED4H+GRlrc+q1HIPsqomzEMHTz043abeur9NEOUkQuQ
	 21oRpjhp9rnC2EE/i7iqIUWB9jnnZpATyhWhVyJvrJDDE4iWj8CmD0nkTU4Ui3Z6W5
	 uRVV09LBMMnS6rH6Y0BdZch48MK5lE6CxYu8mv1SYRwiLH/xMdKIKl7mHP4EnenNKq
	 y8VvVTsNvgthA==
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
Subject: [PATCH v4 5/5] selftests/livepatch: Test functions with .cold parts
Date: Wed, 16 Dec 2026 16:23:44 -0800
Message-ID: <20261217002344.3758609-6-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217002344.3758609-1-song@kernel.org>
References: <20261217002344.3758609-1-song@kernel.org>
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

Add tests for stack_only functions that name the .cold parts of the old
and the new function.  The livepatch names them in two stack_only
functions, one with only old code and one with only new code, so that
both cases are covered:

 - A task sleeps in a call made from the .cold part of the function
   being patched.  The patching transition must wait for it.

 - A task sleeps in a call made from the .cold part of the new function,
   in the livepatch module.  The unpatching transition must wait for it.

 - The same, but an atomic replace livepatch replaces the livepatch.
   Its patching transition must wait for the task.

 - The same, but another livepatch patches the function again, without
   an atomic replace.  Its patching transition must wait for the task.

GCC on x86 moves the paths that call a cold function into a .cold part.
The kernel's __cold is empty with GCC older than 14 when
CONFIG_FUNCTION_ALIGNMENT is set, which is always the case on x86_64, so
the modules use the cold attribute directly on x86.  GCC 8 calls the
part "<func>.cold.<N>", so it must be GCC 9 or newer.

Clang only splits functions when it has a profile.  As Dylan Hatch
suggested, the Makefile gives clang a basic block sections list instead,
which leaves only the entry block in the test functions.  The two
objects are built without LTO, which would generate the code at link
time, without the list.  Clang drops the arguments of a static function
that is always called with the same ones, so the function being patched
isn't static.

The tests are skipped if the test modules have no .cold part.

The livepatch module refers to the .cold part of its new function with
a weak reference, so that it builds either way.  Clang's assembler makes
the target of a weak reference weak, though, and then objtool can't find
the function the part belongs to.  With the list, clang always splits
the function, so the module refers to the part directly.  It keeps the
reference in .init.klp_funcs, which objtool doesn't check for references
to code without ENDBR, like klp-build does.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 tools/testing/selftests/livepatch/Makefile    |   1 +
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 272 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |  16 ++
 .../livepatch/test_modules/test_klp_cold.bb   |  10 +
 .../test_modules/test_klp_cold_mod.c          | 102 +++++++
 .../test_modules/test_klp_cold_patch.c        | 129 +++++++++
 .../test_modules/test_klp_cold_patch2.c       |  55 ++++
 8 files changed, 588 insertions(+)
 create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch2.c

diff --git a/tools/testing/selftests/livepatch/Makefile b/tools/testing/selftests/livepatch/Makefile
index bd3127ec951c..9d6f5b0524c0 100644
--- a/tools/testing/selftests/livepatch/Makefile
+++ b/tools/testing/selftests/livepatch/Makefile
@@ -6,6 +6,7 @@ TEST_PROGS_EXTENDED := functions.sh
 TEST_PROGS := \
 	test-livepatch.sh \
 	test-callbacks.sh \
+	test-cold.sh \
 	test-shadow-vars.sh \
 	test-state.sh \
 	test-ftrace.sh \
diff --git a/tools/testing/selftests/livepatch/README b/tools/testing/selftests/livepatch/README
index d2035dd64a2b..7dc4148c1267 100644
--- a/tools/testing/selftests/livepatch/README
+++ b/tools/testing/selftests/livepatch/README
@@ -15,6 +15,9 @@ Config
 
 Set CONFIG_LIVEPATCH=y option and it's prerequisites.
 
+test-cold.sh needs the test modules to be built with GCC 9 or newer for x86,
+or with clang, and is skipped otherwise.
+
 
 Building the tests
 ------------------
diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testing/selftests/livepatch/test-cold.sh
new file mode 100755
index 000000000000..91a36965ece2
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test-cold.sh
@@ -0,0 +1,272 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+
+. $(dirname $0)/functions.sh
+
+MOD_TARGET=test_klp_cold_mod
+MOD_LIVEPATCH=test_klp_cold_patch
+MOD_LIVEPATCH2=test_klp_cold_patch2
+MOD_REPLACE=test_klp_atomic_replace
+
+setup_config
+
+# Compilers can move the cold blocks of a function into a separate
+# "<name>.cold" part, which the function enters with a jump, not a call.
+# A task sleeping in a call made from the .cold part has no return address
+# inside the function itself.  So the livepatch names the .cold parts of
+# the old and the new function in a stack_only function, which klp-build
+# does automatically, and the transition waits for tasks in them.
+#
+# On x86, GCC moves the paths that call a cold function into a .cold part.
+# GCC 8 calls the part "<name>.cold.<N>", so it must be GCC 9 or newer.
+# Clang only splits functions when it has a profile, so the test modules
+# give it a basic block sections list instead.
+
+for mod in $MOD_TARGET $MOD_LIVEPATCH $MOD_LIVEPATCH2 $MOD_REPLACE; do
+	[[ -f "test_modules/$mod.ko" ]] ||
+		die "Can't find \"test_modules/$mod.ko\", try \"make\""
+done
+
+# Look for the exact symbol name.  The livepatch module refers to the .cold
+# part of its new function by name even when there is none, so check the
+# target module, which is built the same way.  If the livepatch module has
+# no .cold part anyway, it fails to load.
+tr '\0' '\n' < "test_modules/$MOD_TARGET.ko" | grep -qxF "test_klp_cold_func.cold" ||
+	skip "test functions have no .cold part, this needs GCC 9 or newer on x86, or clang"
+
+# release_worker() - let the worker leave the .cold part
+function release_worker() {
+	log "% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition"
+	echo 0 > "/sys/module/$MOD_TARGET/parameters/block_transition"
+}
+
+# check_transition_blocked(modname) - the transition must wait for the
+#	worker while it sleeps in a .cold part.  Give the kernel 3 seconds,
+#	so it retries the transition a few times.
+#	modname - livepatch in transition
+function check_transition_blocked() {
+	local transition="$SYSFS_KLP_DIR/$1/transition"
+	local i
+
+	for i in $(seq 30); do
+		if [[ "$(cat "$transition" 2>/dev/null)" != "1" ]]; then
+			release_worker
+			die "transition finished while a task was sleeping in a .cold part"
+		fi
+		sleep .1
+	done
+}
+
+
+# A task sleeps in the .cold part of the function being patched:
+#
+# - Load the target module.  Its worker calls test_klp_cold_func() and
+#   sleeps in a call made from test_klp_cold_func.cold.
+#
+# - Load the livepatch.  The patching transition waits for the worker.
+#
+# - Release the worker, and the transition completes.
+
+start_test "patch a function while a task sleeps in its .cold part"
+
+load_mod $MOD_TARGET block_transition=Y
+load_lp_nowait $MOD_LIVEPATCH
+check_transition_blocked $MOD_LIVEPATCH
+release_worker
+loop_until 'grep -q '^0$' $SYSFS_KLP_DIR/$MOD_LIVEPATCH/transition' ||
+	die "failed to complete transition"
+disable_lp $MOD_LIVEPATCH
+unload_lp $MOD_LIVEPATCH
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_TARGET.ko block_transition=Y
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_TARGET: test_klp_cold_wait enter
+% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition
+$MOD_TARGET: test_klp_cold_wait exit
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit"
+
+
+# A task sleeps in the .cold part of the new function, in the livepatch
+# module:
+#
+# - Load the livepatch, then the target module.  The worker calls the
+#   new function and sleeps in a call made from
+#   livepatch_test_klp_cold_func.cold.
+#
+# - Disable the livepatch.  The unpatching transition waits for the
+#   worker.  If it didn't, the livepatch module could be removed while
+#   the worker still has a return address into it.
+#
+# - Release the worker, and the transition completes.
+
+start_test "unpatch a function while a task sleeps in the new function's .cold part"
+
+load_lp $MOD_LIVEPATCH
+load_mod $MOD_TARGET block_transition=Y
+log "% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled"
+echo 0 > "$SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled" || {
+	release_worker
+	die "failed to disable livepatch $MOD_LIVEPATCH"
+}
+check_transition_blocked $MOD_LIVEPATCH
+release_worker
+loop_until '[[ ! -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]' ||
+	die "failed to disable livepatch $MOD_LIVEPATCH"
+unload_lp $MOD_LIVEPATCH
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% insmod test_modules/$MOD_TARGET.ko block_transition=Y
+livepatch: applying patch '$MOD_LIVEPATCH' to loading module '$MOD_TARGET'
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait enter
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait exit
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit"
+
+
+# A task sleeps in the .cold part of the new function of a livepatch,
+# which an atomic replace livepatch replaces:
+#
+# - Load the livepatch, then the target module.  The worker sleeps in a
+#   call made from livepatch_test_klp_cold_func.cold.
+#
+# - Load an atomic replace livepatch, which doesn't patch the target
+#   module.  Its transition waits for the worker, as the replaced
+#   livepatch, and its module, go away when it completes.
+#
+# - Release the worker, and the transition completes.
+
+start_test "replace a livepatch while a task sleeps in its new function's .cold part"
+
+load_lp $MOD_LIVEPATCH
+load_mod $MOD_TARGET block_transition=Y
+load_lp_nowait $MOD_REPLACE replace=1
+check_transition_blocked $MOD_REPLACE
+release_worker
+loop_until 'grep -q '^0$' $SYSFS_KLP_DIR/$MOD_REPLACE/transition' ||
+	die "failed to complete transition"
+loop_until '[[ ! -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]' ||
+	die "replaced livepatch $MOD_LIVEPATCH wasn't removed"
+unload_lp $MOD_LIVEPATCH
+disable_lp $MOD_REPLACE
+unload_lp $MOD_REPLACE
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% insmod test_modules/$MOD_TARGET.ko block_transition=Y
+livepatch: applying patch '$MOD_LIVEPATCH' to loading module '$MOD_TARGET'
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait enter
+% insmod test_modules/$MOD_REPLACE.ko replace=1
+livepatch: enabling patch '$MOD_REPLACE'
+livepatch: '$MOD_REPLACE': initializing patching transition
+livepatch: '$MOD_REPLACE': starting patching transition
+% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait exit
+livepatch: '$MOD_REPLACE': completing patching transition
+livepatch: '$MOD_REPLACE': patching complete
+% rmmod $MOD_LIVEPATCH
+% echo 0 > $SYSFS_KLP_DIR/$MOD_REPLACE/enabled
+livepatch: '$MOD_REPLACE': initializing unpatching transition
+livepatch: '$MOD_REPLACE': starting unpatching transition
+livepatch: '$MOD_REPLACE': completing unpatching transition
+livepatch: '$MOD_REPLACE': unpatching complete
+% rmmod $MOD_REPLACE
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit"
+
+
+# A task sleeps in the .cold part of the new function of a livepatch, and
+# another livepatch patches the same function again, without an atomic
+# replace:
+#
+# - Load the livepatch, then the target module.  The worker sleeps in a
+#   call made from livepatch_test_klp_cold_func.cold.
+#
+# - Load the other livepatch.  Its transition waits for the worker, which
+#   still runs the new function of the first livepatch.
+#
+# - Release the worker, and the transition completes.
+
+start_test "patch a function again while a task sleeps in its new function's .cold part"
+
+load_lp $MOD_LIVEPATCH
+load_mod $MOD_TARGET block_transition=Y
+load_lp_nowait $MOD_LIVEPATCH2
+check_transition_blocked $MOD_LIVEPATCH2
+release_worker
+loop_until 'grep -q '^0$' $SYSFS_KLP_DIR/$MOD_LIVEPATCH2/transition' ||
+	die "failed to complete transition"
+disable_lp $MOD_LIVEPATCH2
+unload_lp $MOD_LIVEPATCH2
+disable_lp $MOD_LIVEPATCH
+unload_lp $MOD_LIVEPATCH
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% insmod test_modules/$MOD_TARGET.ko block_transition=Y
+livepatch: applying patch '$MOD_LIVEPATCH' to loading module '$MOD_TARGET'
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait enter
+% insmod test_modules/$MOD_LIVEPATCH2.ko
+livepatch: enabling patch '$MOD_LIVEPATCH2'
+livepatch: '$MOD_LIVEPATCH2': initializing patching transition
+livepatch: '$MOD_LIVEPATCH2': starting patching transition
+% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition
+$MOD_LIVEPATCH: livepatch_test_klp_cold_wait exit
+livepatch: '$MOD_LIVEPATCH2': completing patching transition
+livepatch: '$MOD_LIVEPATCH2': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH2/enabled
+livepatch: '$MOD_LIVEPATCH2': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH2': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH2': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH2': unpatching complete
+% rmmod $MOD_LIVEPATCH2
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit"
+
+exit 0
diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/tools/testing/selftests/livepatch/test_modules/Makefile
index 6204332cad2e..6ceef48e7b9d 100644
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -6,6 +6,9 @@ obj-m += test_klp_atomic_replace.o \
 	test_klp_callbacks_demo.o \
 	test_klp_callbacks_demo2.o \
 	test_klp_callbacks_mod.o \
+	test_klp_cold_mod.o \
+	test_klp_cold_patch.o \
+	test_klp_cold_patch2.o \
 	test_klp_func_stack_only_demo.o \
 	test_klp_func_stack_only_demo2.o \
 	test_klp_func_stack_only_mod.o \
@@ -19,6 +22,19 @@ obj-m += test_klp_atomic_replace.o \
 	test_klp_state3.o \
 	test_klp_syscall.o
 
+# Clang only splits functions when it has a profile.  Give it a list that
+# moves all but the entry block of the test functions into a .cold part.
+# With LTO, the code would be generated at link time, without the list.
+ifdef CONFIG_CC_IS_CLANG
+CFLAGS_COLD := $(call cc-option,-fbasic-block-sections=list=$(TESTMODS_DIR)/test_klp_cold.bb)
+ifneq ($(CFLAGS_COLD),)
+CFLAGS_test_klp_cold_mod.o += $(CFLAGS_COLD)
+CFLAGS_test_klp_cold_patch.o += $(CFLAGS_COLD) -DTEST_KLP_COLD_LIST
+CFLAGS_REMOVE_test_klp_cold_mod.o += $(CC_FLAGS_LTO)
+CFLAGS_REMOVE_test_klp_cold_patch.o += $(CC_FLAGS_LTO)
+endif
+endif
+
 # Ensure that KDIR exists, otherwise skip the compilation
 modules:
 ifneq ("$(wildcard $(KDIR))", "")
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb b/tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
new file mode 100644
index 000000000000..fcefacf6405f
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
@@ -0,0 +1,10 @@
+# SPDX-License-Identifier: GPL-2.0
+#
+# Basic block sections list for clang, see the Makefile.  Only the entry
+# block stays in each function, and clang moves the other blocks into
+# "<function>.cold".  The list uses the original format, which all clang
+# versions that support the option read.
+!test_klp_cold_func
+!!0
+!livepatch_test_klp_cold_func
+!!0
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
new file mode 100644
index 000000000000..6063774d7788
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
@@ -0,0 +1,102 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/workqueue.h>
+
+/* load/run-time control from sysfs writer  */
+static bool block_transition;
+module_param(block_transition, bool, 0644);
+MODULE_PARM_DESC(block_transition, "block_transition (default=false)");
+
+static void test_klp_cold_work_func(struct work_struct *work);
+static DECLARE_WORK(work, test_klp_cold_work_func);
+static DECLARE_COMPLETION(test_klp_cold_started);
+
+/*
+ * The kernel's __cold is empty with GCC older than 14 when functions are
+ * aligned, which they always are on x86_64, because such GCC drops the
+ * alignment of cold functions.  That doesn't matter for this test function,
+ * so use the attribute directly on x86, where GCC splits functions.
+ */
+#ifdef CONFIG_X86
+#define __test_cold	__attribute__((__cold__))
+#else
+#define __test_cold	__cold
+#endif
+
+/*
+ * Because this function is cold, GCC moves the block that calls it out
+ * of test_klp_cold_func() and into test_klp_cold_func.cold, which
+ * test_klp_cold_func() enters with a jump.  Clang does the same, as the
+ * Makefile gives it a basic block sections list.  While the worker sleeps
+ * here, its return address points into test_klp_cold_func.cold only.
+ */
+static noinline __test_cold void test_klp_cold_wait(bool *block,
+						    struct completion *started)
+{
+	pr_info("%s enter\n", __func__);
+	complete(started);
+
+	while (READ_ONCE(*block))
+		msleep(20);
+
+	pr_info("%s exit\n", __func__);
+}
+
+/*
+ * test_klp_cold_patch replaces this function, so it must keep its name and
+ * arguments.  __noclone stops GCC from cloning it for the constant
+ * arguments, which would rename it to test_klp_cold_func.constprop.0.
+ * Clang would drop the arguments of a static function instead, so it isn't
+ * static.  "return 1" keeps the call above from becoming a tail call.
+ */
+int test_klp_cold_func(bool *block, struct completion *started);
+noinline __noclone int test_klp_cold_func(bool *block,
+					  struct completion *started)
+{
+	if (READ_ONCE(*block)) {
+		test_klp_cold_wait(block, started);
+		return 1;
+	}
+
+	return 0;
+}
+
+static void test_klp_cold_work_func(struct work_struct *work)
+{
+	/* Don't leave init waiting if block_transition was cleared already. */
+	if (!test_klp_cold_func(&block_transition, &test_klp_cold_started))
+		complete(&test_klp_cold_started);
+}
+
+static int test_klp_cold_mod_init(void)
+{
+	pr_info("%s\n", __func__);
+
+	if (READ_ONCE(block_transition)) {
+		schedule_work(&work);
+		/* Return once the worker is in the .cold part. */
+		wait_for_completion(&test_klp_cold_started);
+	}
+
+	return 0;
+}
+
+static void test_klp_cold_mod_exit(void)
+{
+	WRITE_ONCE(block_transition, false);
+	flush_work(&work);
+	pr_info("%s\n", __func__);
+}
+
+module_init(test_klp_cold_mod_init);
+module_exit(test_klp_cold_mod_exit);
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Song Liu <song@kernel.org>");
+MODULE_DESCRIPTION("Livepatch test: target function with a .cold part");
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c
new file mode 100644
index 000000000000..49abcc59dc7f
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c
@@ -0,0 +1,129 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/livepatch.h>
+
+/* See test_klp_cold_mod.c. */
+#ifdef CONFIG_X86
+#define __test_cold	__attribute__((__cold__))
+#else
+#define __test_cold	__cold
+#endif
+
+/*
+ * Same as test_klp_cold_wait() in test_klp_cold_mod, so that the new
+ * function also has a .cold part, in this module.
+ */
+static noinline __test_cold void livepatch_test_klp_cold_wait(bool *block,
+							      struct completion *started)
+{
+	pr_info("%s enter\n", __func__);
+	complete(started);
+
+	while (READ_ONCE(*block))
+		msleep(20);
+
+	pr_info("%s exit\n", __func__);
+}
+
+static noinline __noclone int livepatch_test_klp_cold_func(bool *block,
+							   struct completion *started)
+{
+	if (READ_ONCE(*block)) {
+		livepatch_test_klp_cold_wait(block, started);
+		return 1;
+	}
+
+	return 0;
+}
+
+/*
+ * GCC and clang call the .cold part of livepatch_test_klp_cold_func()
+ * "livepatch_test_klp_cold_func.cold".  objtool needs it to be a local
+ * symbol to find the function it belongs to.
+ *
+ * With the list from the Makefile, clang always splits the function, so
+ * refer to the part directly.  Otherwise, use a weak reference, which
+ * resolves to NULL if the compiler didn't split the function.  Unlike
+ * __weak, weakref leaves the .cold part local with GCC, but not with clang.
+ */
+#ifdef TEST_KLP_COLD_LIST
+extern char livepatch_test_klp_cold_func_cold[]
+	__asm__("livepatch_test_klp_cold_func.cold");
+#else
+static void livepatch_test_klp_cold_func_cold(void)
+	__attribute__((weakref("livepatch_test_klp_cold_func.cold")));
+#endif
+
+/*
+ * Nothing calls the .cold part through this pointer, but objtool warns about
+ * a data reference to code without ENDBR.  It doesn't check .init.klp_funcs,
+ * where klp-build puts such references, so keep the pointer there until
+ * test_klp_cold_patch_init() runs.
+ */
+static void *livepatch_cold_part __section(".init.klp_funcs") =
+	livepatch_test_klp_cold_func_cold;
+
+static struct klp_func funcs[] = {
+	{
+		.old_name = "test_klp_cold_func",
+		.new_func = livepatch_test_klp_cold_func,
+	},
+	/*
+	 * The stack check can't tell that a .cold part belongs to the function
+	 * it was split off, so name the parts explicitly.  klp-build puts both
+	 * in one stack_only function, but either may be missing, as only the
+	 * old or only the new function may have one.  Test both cases.
+	 */
+	{
+		.old_name = "test_klp_cold_func.cold",
+		.stack_only = true,
+	},
+	{
+		/* .new_func is set by test_klp_cold_patch_init(). */
+		.stack_only = true,
+	},
+	{},
+};
+
+static struct klp_object objs[] = {
+	{
+		.name = "test_klp_cold_mod",
+		.funcs = funcs,
+	},
+	{},
+};
+
+static struct klp_patch patch = {
+	.mod = THIS_MODULE,
+	.objs = objs,
+};
+
+static int __init test_klp_cold_patch_init(void)
+{
+	/* Don't let the compiler move the reference into .init.text. */
+	funcs[2].new_func = READ_ONCE(livepatch_cold_part);
+	if (!funcs[2].new_func) {
+		pr_err("livepatch_test_klp_cold_func() has no .cold part\n");
+		return -ENOENT;
+	}
+
+	return klp_enable_patch(&patch);
+}
+
+static void test_klp_cold_patch_exit(void)
+{
+}
+
+module_init(test_klp_cold_patch_init);
+module_exit(test_klp_cold_patch_exit);
+MODULE_LICENSE("GPL");
+MODULE_INFO(livepatch, "Y");
+MODULE_AUTHOR("Song Liu <song@kernel.org>");
+MODULE_DESCRIPTION("Livepatch test: replacement function with a .cold part");
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch2.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch2.c
new file mode 100644
index 000000000000..8f5102864fda
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch2.c
@@ -0,0 +1,55 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/completion.h>
+#include <linux/livepatch.h>
+
+/*
+ * Patches test_klp_cold_func() again, on top of test_klp_cold_patch, without
+ * an atomic replace.  It's never called in the test.
+ */
+static int livepatch2_test_klp_cold_func(bool *block, struct completion *started)
+{
+	return 0;
+}
+
+static struct klp_func funcs[] = {
+	{
+		.old_name = "test_klp_cold_func",
+		.new_func = livepatch2_test_klp_cold_func,
+	},
+	{},
+};
+
+static struct klp_object objs[] = {
+	{
+		.name = "test_klp_cold_mod",
+		.funcs = funcs,
+	},
+	{},
+};
+
+static struct klp_patch patch = {
+	.mod = THIS_MODULE,
+	.objs = objs,
+};
+
+static int test_klp_cold_patch2_init(void)
+{
+	return klp_enable_patch(&patch);
+}
+
+static void test_klp_cold_patch2_exit(void)
+{
+}
+
+module_init(test_klp_cold_patch2_init);
+module_exit(test_klp_cold_patch2_exit);
+MODULE_LICENSE("GPL");
+MODULE_INFO(livepatch, "Y");
+MODULE_AUTHOR("Song Liu <song@kernel.org>");
+MODULE_DESCRIPTION("Livepatch test: livepatch stacked on test_klp_cold_patch");
-- 
2.53.1-Meta

