Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848764;
	b=YK4NytyDZvsWxoGvXyLdYO2Ub0I9JNaRnf+ln+UOeEzEka/d59yGbb1jKtWWn49lrJ2e
	 NJPwahXksf+b45ufzNUcElwCHa1U4wO1ELrQUXXorhqhlSvW9ff0CZ4YxLmTxTFsf/dxV
	 hgOxKr2Dnm0gJG84OokuaKbj0eQz4K86DqvwSd30WMHzcRy6j1gzbpD9UR2+XeDkgokah
	 KyYWPKXC8PCWen6kCsOK96jq1MnPdB8IpHFH7Sq4yIvY+gd2+FW3NUKbs7+WaJCXqjVxU
	 UbUoeuohSN6+BPXjXpj0X9FYBsYorjum0+TOH0uUza8o8HYsQL07qqyZdsXH8imhHmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L1W/BZ0Z/DFuWwfCSDlO5ky+WkJCGMmZZ2LyMPNqx5U=;
	b=lhhOyG7w8ipAF4xw4pj83Flm7hT1mLNbMZz0hgX/HhE1SNO5Bw9GDNqy/C/X/YpEze9+
	 f2CzzhFBIDT9e/+Zkf7EETp0u+g+cuqUeZGowF1I3uyWDfNyNjkk9uGd5a8LzzKn9U45z
	 MNCs4bi04Zt/fXP3x2+6/rtyEwySk/UWWTdRe4j3ru7mU7sDAx+mQWCP//g9/03/4UeKH
	 fDDj/O7ZS4LYwAtuHcLRgiTbFyRBRFlplhxuF95At2dT1bYzRuJZ3lY6UfzZfRrIK2PFJ
	 WT/3K86g2od4LLvNgdCUQMMK/jG0V++51E+H2ScuessBSy6tQOwtuF6rmbbOaQbrI9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjd3xFnv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 811DC606A684;
	Wed,  9 Dec 2026 20:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fjd3xFnv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C3CB1F0092B;
	Wed,  9 Dec 2026 20:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848764;
	bh=L1W/BZ0Z/DFuWwfCSDlO5ky+WkJCGMmZZ2LyMPNqx5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fjd3xFnvk/pkwKODBaqXYH8gLnVjqQbBikUYgYnEsYIY2Virra4945qNcWHQlVNGg
	 V7I2tHZOKLBMIkPELFlaEDmM04Y/5iM4zknbRlRazOegZ9E2hVL0l4Svlc1t93ELhl
	 rJ1+Ptsu6Mkxr41qNkMkBrjHI4241x8/nMKCV19xwOap5Vq/iMRLhjahGXXWbpGzKx
	 aLbNAZyvNzbPpW0n0kqAaupn3A394/wISXw9/aDBg8uG3Logvt7i7WJYIDZQ+Jlz3j
	 XP1ERzDrm7Lm1A0sOzcjorMT7Wg5OEPGPEHGCesh1P6p7IOBZl2WGmC2Vii8b66zyB
	 Ob2z6HuahJz8g==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	Dylan Hatch <dylanbhatch@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Song Liu <song@kernel.org>
Subject: [PATCH v2 3/3] selftests/livepatch: Test functions with .cold parts
Date: Wed,  9 Dec 2026 12:39:06 -0800
Message-ID: <20261209203906.800579-4-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209203906.800579-1-song@kernel.org>
References: <20261209203906.800579-1-song@kernel.org>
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

Add tests for the stack check with functions split into a hot and a
.cold part, as Clang does with CONFIG_AUTOFDO_CLANG=y:

 - A task sleeps in a call made from the .cold part of the function
   being patched.  The patching transition must wait for it.

 - A task sleeps in a call made from the .cold part of the new function,
   in the livepatch module.  The unpatching transition must wait for it.

Clang only splits functions when it has a profile, so the test modules
rely on GCC, which on x86 moves the paths that call a __cold function
into a .cold part.  The kernel's __cold is empty with GCC older than 14
when CONFIG_FUNCTION_ALIGNMENT is set, which is always the case on
x86_64.  So the tests need the modules to be built for x86_64 with GCC
14 or newer, and are skipped when the functions have no .cold part.

Propeller's "<func>.__part.<N>" parts need a profile for the exact code
being built, so the tests don't cover them.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 146 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   2 +
 .../test_modules/test_klp_cold_mod.c          |  87 +++++++++++
 .../test_modules/test_klp_cold_patch.c        |  74 +++++++++
 6 files changed, 314 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c

diff --git a/tools/testing/selftests/livepatch/Makefile b/tools/testing/selftests/livepatch/Makefile
index a080eb54a215..defbc62e21d0 100644
--- a/tools/testing/selftests/livepatch/Makefile
+++ b/tools/testing/selftests/livepatch/Makefile
@@ -11,7 +11,8 @@ TEST_PROGS := \
 	test-ftrace.sh \
 	test-sysfs.sh \
 	test-syscall.sh \
-	test-kprobe.sh
+	test-kprobe.sh \
+	test-cold.sh
 
 TEST_FILES := settings
 
diff --git a/tools/testing/selftests/livepatch/README b/tools/testing/selftests/livepatch/README
index d2035dd64a2b..1fe8f5e09c18 100644
--- a/tools/testing/selftests/livepatch/README
+++ b/tools/testing/selftests/livepatch/README
@@ -15,6 +15,9 @@ Config
 
 Set CONFIG_LIVEPATCH=y option and it's prerequisites.
 
+test-cold.sh needs the test modules to be built for x86_64 with GCC 14 or
+newer, and is skipped otherwise.
+
 
 Building the tests
 ------------------
diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testing/selftests/livepatch/test-cold.sh
new file mode 100755
index 000000000000..fa9ae0cecf86
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test-cold.sh
@@ -0,0 +1,146 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Meta Platforms, Inc. and affiliates.
+
+. $(dirname $0)/functions.sh
+
+MOD_TARGET=test_klp_cold_mod
+MOD_LIVEPATCH=test_klp_cold_patch
+
+setup_config
+
+# With CONFIG_AUTOFDO_CLANG, Clang moves the blocks that the profile says
+# are cold out of a function and into a separate "<name>.cold" part,
+# which the function enters with a jump, not a call.  A task sleeping in
+# a call made from the .cold part has no return address inside the
+# function itself, so the livepatch stack check has to look at the .cold
+# part too.
+#
+# Clang only splits functions when it has a profile.  These tests rely on
+# GCC instead, which on x86 moves the paths that call a __cold function
+# into a .cold part.  The kernel's __cold is empty with GCC older than 14
+# when CONFIG_FUNCTION_ALIGNMENT is set (always on x86_64), so the test
+# modules must be built for x86_64 with GCC 14 or newer.
+
+for mod in $MOD_TARGET $MOD_LIVEPATCH; do
+	[[ -f "test_modules/$mod.ko" ]] ||
+		die "Can't find \"test_modules/$mod.ko\", try \"make\""
+done
+
+grep -qaF "test_klp_cold_func.cold" "test_modules/$MOD_TARGET.ko" &&
+grep -qaF "livepatch_test_klp_cold_func.cold" "test_modules/$MOD_LIVEPATCH.ko" ||
+	skip "test functions have no .cold part, this needs x86_64 and GCC 14 or newer"
+
+# release_worker() - let the worker leave the .cold part
+function release_worker() {
+	log "% echo 0 > /sys/module/$MOD_TARGET/parameters/block_transition"
+	echo 0 > "/sys/module/$MOD_TARGET/parameters/block_transition"
+}
+
+# check_transition_blocked() - the transition must wait for the worker
+#	while it sleeps in a .cold part.  Give the kernel 3 seconds, so it
+#	retries the transition a few times.
+function check_transition_blocked() {
+	local transition="$SYSFS_KLP_DIR/$MOD_LIVEPATCH/transition"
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
+check_transition_blocked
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
+echo 0 > "$SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled"
+check_transition_blocked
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
+exit 0
diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/tools/testing/selftests/livepatch/test_modules/Makefile
index a13d398585dc..5c504c761701 100644
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -6,6 +6,8 @@ obj-m += test_klp_atomic_replace.o \
 	test_klp_callbacks_demo.o \
 	test_klp_callbacks_demo2.o \
 	test_klp_callbacks_mod.o \
+	test_klp_cold_mod.o \
+	test_klp_cold_patch.o \
 	test_klp_kprobe.o \
 	test_klp_livepatch.o \
 	test_klp_mod_patch.o \
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
new file mode 100644
index 000000000000..9cfd0cf5e73a
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
@@ -0,0 +1,87 @@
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
+ * Because this function is __cold, GCC moves the block that calls it out
+ * of test_klp_cold_func() and into test_klp_cold_func.cold, which
+ * test_klp_cold_func() enters with a jump.  While the worker sleeps here,
+ * its return address points into test_klp_cold_func.cold only.
+ */
+static noinline __cold void test_klp_cold_wait(bool *block,
+					       struct completion *started)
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
+ * test_klp_cold_patch replaces this function.  __noclone stops GCC from
+ * cloning it for the constant arguments, which would rename it to
+ * test_klp_cold_func.constprop.0.  "return 1" keeps the call above from
+ * becoming a tail call.
+ */
+static noinline __noclone int test_klp_cold_func(bool *block,
+						 struct completion *started)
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
index 000000000000..dbf56e573eb2
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c
@@ -0,0 +1,74 @@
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
+/*
+ * Same as test_klp_cold_wait() in test_klp_cold_mod, so that the new
+ * function also has a .cold part, in this module.
+ */
+static noinline __cold void livepatch_test_klp_cold_wait(bool *block,
+							 struct completion *started)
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
+static struct klp_func funcs[] = {
+	{
+		.old_name = "test_klp_cold_func",
+		.new_func = livepatch_test_klp_cold_func,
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
+static int test_klp_cold_patch_init(void)
+{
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
-- 
2.53.1-Meta

