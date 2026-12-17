Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467043;
	b=mzaX4IKX5R57rBayax0bFfW2FZIGczB71GHcp7TqAZ9oG0z0xP0+sOskzDVMPhNtqSRf
	 csbO/KYKI6oVpMdZt/XhtH7R0MFHZFLqZxp8yaxoYFyvK0GoaDMIp9pR27eOV7vGEIOEm
	 dj5M9Nkwg34EwKuOispG/enqxAAHzgaPcFJhtqSiLmk5jyXkgKkylWkcPgBa5wAtbLKaO
	 1y3SAbDtklKd/VWTFd1nJXT2BXSfjie6zMI4eu4t0kUa3TCUfZRM1P47IpkbmiXKnce0r
	 W8IrIaoVq7jL5ktc86aUCt41U2iYwQ8FeRCecBxEOet6D2Xa+wXvcqAaFPs64T2cDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467043;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=piyOQ+hG/0lAV9qtU+Q3paj/F4bZxLc6RAzonNIkUkE=;
	b=dsISgKH7T+CEubjg8YWYk5L5AYzopvu+l3Yw8yiuHVlyHcX96bGCQA0WKpNI7ozGa6Vo
	 9ltsUDsEtDT7/HxqzHhom4vsJDWheVKU+NZpOpRZj1vgdfpC4maemwXrPQTMee3sVR4lL
	 lTARZpwkMswI9JQPF67GQPAdnbiJWXDpnJXh/WrMW1g9TNL6tIZEIErIaaq5AbAIYLUii
	 r+CuNpAb4PUJaQkULMYVVebVGOXvsm7lYamYFXCJgearpECjZtrmwYKmvjvIKYO00481J
	 hlmW9YZKwIN0hhj5F68fk/YgJQUEeFj8jbglgrgRBL0MTcm8G52HsiHlFOqHMRQr0Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT1GQvad;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E74606A31D;
	Thu, 17 Dec 2026 00:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VT1GQvad
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418E91F01567;
	Thu, 17 Dec 2026 00:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467043;
	bh=piyOQ+hG/0lAV9qtU+Q3paj/F4bZxLc6RAzonNIkUkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VT1GQvadz1pN5GcpF+AvPsGYZb9A8a+6nTX7HoGICW2PYuDC8Wh0cfO1oFCcxj2/u
	 Fx/h6Lq5t7OlpZjU6DtHDuwTLi8HxXVT/C0ZGucn3l2+mnZSWgCQ+DDtcvr2wY6E8g
	 COoc3YRZX2V/gzKMQz9EBnjKGPqn+1JcZ3V3zfuMs1XNDGpVI2vc7BjyH8WiSDfC2c
	 OfGPvgxLltYkaAsPGFq5xsDVMYXxMfQW79xVLTz4903O7TZZNDmVtqG0/BHTMIaKJ+
	 C4lwoQNQg0+PhQ8b053JC8fsg1tJ6gde0TA32vi+Mic7dhBH2h1D8wC5q/fm55zC2n
	 Q77jxRACob21A==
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
Subject: [PATCH v4 2/5] selftests/livepatch: Test of the API for specifying functions to search for on a stack
Date: Wed, 16 Dec 2026 16:23:41 -0800
Message-ID: <20261217002344.3758609-3-song@kernel.org>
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

From: Miroslav Benes <mbenes@suse.cz>

Add tests for the API which allows the user to specify functions which
are then searched for on any tasks's stack during a transition process.

While block_transition is set, the target module's work function sleeps
in parent_function() in a loop, like test_klp_callbacks_busy does,
rather than waiting for a completion.  So it doesn't trigger hung task
warnings, and clearing the module parameter releases it.  The module's
init returns once child_function() has been called, and it waits for the
whole work function if it doesn't block, so that the messages are always
in the same order.

The atomic replace test loads the stack_only live patch before its
target modules, and their functions then sleep.  A nop created for a
stack_only function would patch a sleeping function and block the
transition.

Signed-off-by: Miroslav Benes <mbenes@suse.cz>
Assisted-by: Claude:claude-opus-5-5
Co-developed-by: Song Liu <song@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
---
 tools/testing/selftests/livepatch/Makefile    |   1 +
 .../livepatch/test-func-stack-only.sh         | 162 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   3 +
 .../test_klp_func_stack_only_demo.c           |  66 +++++++
 .../test_klp_func_stack_only_demo2.c          |  61 +++++++
 .../test_klp_func_stack_only_mod.c            |  76 ++++++++
 6 files changed, 369 insertions(+)
 create mode 100755 tools/testing/selftests/livepatch/test-func-stack-only.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo2.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_mod.c

diff --git a/tools/testing/selftests/livepatch/Makefile b/tools/testing/selftests/livepatch/Makefile
index a080eb54a215..bd3127ec951c 100644
--- a/tools/testing/selftests/livepatch/Makefile
+++ b/tools/testing/selftests/livepatch/Makefile
@@ -9,6 +9,7 @@ TEST_PROGS := \
 	test-shadow-vars.sh \
 	test-state.sh \
 	test-ftrace.sh \
+	test-func-stack-only.sh \
 	test-sysfs.sh \
 	test-syscall.sh \
 	test-kprobe.sh
diff --git a/tools/testing/selftests/livepatch/test-func-stack-only.sh b/tools/testing/selftests/livepatch/test-func-stack-only.sh
new file mode 100755
index 000000000000..3e7fc7cd4630
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test-func-stack-only.sh
@@ -0,0 +1,162 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (C) 2021 Miroslav Benes <mbenes@suse.cz>
+
+# The tests for stack_only API which allows users to specify functions to be
+# search for on a stack.
+
+. $(dirname $0)/functions.sh
+
+MOD_TARGET=test_klp_func_stack_only_mod
+MOD_TARGET_BUSY=test_klp_callbacks_busy
+MOD_LIVEPATCH=test_klp_func_stack_only_demo
+MOD_LIVEPATCH2=test_klp_func_stack_only_demo2
+MOD_REPLACE=test_klp_atomic_replace
+
+setup_config
+
+# Non-blocking test. parent_function() calls child_function() and sleeps. The
+# live patch patches child_function(). The test does not use stack_only API and
+# the live patching transition finishes immediately.
+#
+# - load a target module and let its parent_function() sleep
+# - load a live patch which patches child_function()
+# - the transition does not block, because parent_function() is not checked for
+#   its presence on a stack
+# - clean up afterwards
+
+start_test "non-blocking patching without the function on a stack"
+
+load_mod $MOD_TARGET block_transition=1
+load_lp $MOD_LIVEPATCH
+disable_lp $MOD_LIVEPATCH
+unload_lp $MOD_LIVEPATCH
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_TARGET.ko block_transition=1
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_TARGET: parent_function enter
+$MOD_TARGET: child_function
+% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit
+$MOD_TARGET: parent_function exit"
+
+# Blocking version of the previous test. stack_only is now set for
+# parent_function(). The transition is blocked.
+#
+# - load a target module and let its parent_function() sleep
+# - load a live patch which patches child_function() and specifies
+#   parent_function() as a stack_only function
+# - the transition blocks, because parent_function() is present on a stack
+#   while sleeping there
+# - clean up afterwards
+
+start_test "patching blocked due to the function on a stack"
+
+load_mod $MOD_TARGET block_transition=1
+load_lp_nowait $MOD_LIVEPATCH func_stack_only=1
+
+# Wait until the livepatch reports in-transition state, i.e. that it's
+# stalled on $MOD_TARGET::parent_function()
+loop_until 'grep -q '^1$' $SYSFS_KLP_DIR/$MOD_LIVEPATCH/transition' ||
+	die "failed to stall transition"
+
+disable_lp $MOD_LIVEPATCH
+unload_lp $MOD_LIVEPATCH
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_TARGET.ko block_transition=1
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_TARGET: parent_function enter
+$MOD_TARGET: child_function
+% insmod test_modules/$MOD_LIVEPATCH.ko func_stack_only=1
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': reversing transition from patching to unpatching
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit
+$MOD_TARGET: parent_function exit"
+
+# Test an atomic replace live patch on top of stack_only live patch. The aim is
+# to test the correct handling of nop functions in stack_only environment.
+#
+# - load a stack_only live patch before its target modules, so that nothing is
+#   checked on a stack when it is applied. It patches the first target module
+#   and defines parent_function() to be stack_only. So there is a klp_object
+#   with both !stack_only and stack_only functions. The live patch also has
+#   another klp_object with busymod_work_func() as stack_only function (and
+#   nothing else).
+# - load both target modules and let parent_function() and busymod_work_func()
+#   sleep
+# - load atomic replace live patch which patches a function in vmlinux. No nop
+#   function should be created for stack_only functions. A nop would patch
+#   parent_function() or busymod_work_func(), and the transition would block
+#   while they sleep
+# - clean up afterwards
+
+start_test "atomic replace on top of a stack_only live patch"
+
+load_lp $MOD_LIVEPATCH2
+load_mod $MOD_TARGET block_transition=1
+load_mod $MOD_TARGET_BUSY block_transition=1
+load_lp $MOD_REPLACE replace=1
+disable_lp $MOD_REPLACE
+unload_lp $MOD_REPLACE
+unload_lp $MOD_LIVEPATCH2
+unload_mod $MOD_TARGET_BUSY
+unload_mod $MOD_TARGET
+
+check_result "% insmod test_modules/$MOD_LIVEPATCH2.ko
+livepatch: enabling patch '$MOD_LIVEPATCH2'
+livepatch: '$MOD_LIVEPATCH2': initializing patching transition
+livepatch: '$MOD_LIVEPATCH2': starting patching transition
+livepatch: '$MOD_LIVEPATCH2': completing patching transition
+livepatch: '$MOD_LIVEPATCH2': patching complete
+% insmod test_modules/$MOD_TARGET.ko block_transition=1
+livepatch: applying patch '$MOD_LIVEPATCH2' to loading module '$MOD_TARGET'
+$MOD_TARGET: ${MOD_TARGET}_init
+$MOD_TARGET: parent_function enter
+$MOD_LIVEPATCH2: livepatch_child_function
+% insmod test_modules/$MOD_TARGET_BUSY.ko block_transition=1
+livepatch: applying patch '$MOD_LIVEPATCH2' to loading module '$MOD_TARGET_BUSY'
+$MOD_TARGET_BUSY: ${MOD_TARGET_BUSY}_init
+$MOD_TARGET_BUSY: busymod_work_func enter
+% insmod test_modules/$MOD_REPLACE.ko replace=1
+livepatch: enabling patch '$MOD_REPLACE'
+livepatch: '$MOD_REPLACE': initializing patching transition
+livepatch: '$MOD_REPLACE': starting patching transition
+livepatch: '$MOD_REPLACE': completing patching transition
+livepatch: '$MOD_REPLACE': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_REPLACE/enabled
+livepatch: '$MOD_REPLACE': initializing unpatching transition
+livepatch: '$MOD_REPLACE': starting unpatching transition
+livepatch: '$MOD_REPLACE': completing unpatching transition
+livepatch: '$MOD_REPLACE': unpatching complete
+% rmmod $MOD_REPLACE
+% rmmod $MOD_LIVEPATCH2
+% rmmod $MOD_TARGET_BUSY
+$MOD_TARGET_BUSY: busymod_work_func exit
+$MOD_TARGET_BUSY: ${MOD_TARGET_BUSY}_exit
+% rmmod $MOD_TARGET
+$MOD_TARGET: ${MOD_TARGET}_exit
+$MOD_TARGET: parent_function exit"
+
+exit 0
diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/tools/testing/selftests/livepatch/test_modules/Makefile
index a13d398585dc..6204332cad2e 100644
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -6,6 +6,9 @@ obj-m += test_klp_atomic_replace.o \
 	test_klp_callbacks_demo.o \
 	test_klp_callbacks_demo2.o \
 	test_klp_callbacks_mod.o \
+	test_klp_func_stack_only_demo.o \
+	test_klp_func_stack_only_demo2.o \
+	test_klp_func_stack_only_mod.o \
 	test_klp_kprobe.o \
 	test_klp_livepatch.o \
 	test_klp_mod_patch.o \
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo.c b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo.c
new file mode 100644
index 000000000000..2a814fed4092
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo.c
@@ -0,0 +1,66 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (C) 2021 Miroslav Benes <mbenes@suse.cz>
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/livepatch.h>
+
+static int func_stack_only;
+module_param(func_stack_only, int, 0444);
+MODULE_PARM_DESC(func_stack_only, "func_stack_only (default=0)");
+
+static void livepatch_child_function(void)
+{
+	pr_info("%s\n", __func__);
+}
+
+static struct klp_func funcs[] = {
+	{
+		.old_name = "child_function",
+		.new_func = livepatch_child_function,
+	}, {}
+};
+
+/* Used if func_stack_only module parameter is true */
+static struct klp_func funcs_stack_only[] = {
+	{
+		.old_name = "child_function",
+		.new_func = livepatch_child_function,
+	}, {
+		.old_name = "parent_function",
+		.stack_only = true,
+	}, {}
+};
+
+static struct klp_object objs[] = {
+	{
+		.name = "test_klp_func_stack_only_mod",
+		.funcs = funcs,
+	}, {}
+};
+
+static struct klp_patch patch = {
+	.mod = THIS_MODULE,
+	.objs = objs,
+};
+
+static int test_klp_func_stack_only_demo_init(void)
+{
+	if (func_stack_only)
+		objs[0].funcs = funcs_stack_only;
+
+	return klp_enable_patch(&patch);
+}
+
+static void test_klp_func_stack_only_demo_exit(void)
+{
+}
+
+module_init(test_klp_func_stack_only_demo_init);
+module_exit(test_klp_func_stack_only_demo_exit);
+MODULE_LICENSE("GPL");
+MODULE_INFO(livepatch, "Y");
+MODULE_AUTHOR("Miroslav Benes <mbenes@suse.cz>");
+MODULE_DESCRIPTION("Livepatch test: func_stack_only demo");
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo2.c b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo2.c
new file mode 100644
index 000000000000..e90838df3bda
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_demo2.c
@@ -0,0 +1,61 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (C) 2021 Miroslav Benes <mbenes@suse.cz>
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/livepatch.h>
+
+static void livepatch_child_function(void)
+{
+	pr_info("%s\n", __func__);
+}
+
+static struct klp_func funcs_stack_only[] = {
+	{
+		.old_name = "child_function",
+		.new_func = livepatch_child_function,
+	}, {
+		.old_name = "parent_function",
+		.stack_only = true,
+	}, {}
+};
+
+static struct klp_func busymod_funcs[] = {
+	{
+		.old_name = "busymod_work_func",
+		.stack_only = true,
+	}, {}
+};
+
+static struct klp_object objs[] = {
+	{
+		.name = "test_klp_func_stack_only_mod",
+		.funcs = funcs_stack_only,
+	}, {
+		.name = "test_klp_callbacks_busy",
+		.funcs = busymod_funcs,
+	}, {}
+};
+
+static struct klp_patch patch = {
+	.mod = THIS_MODULE,
+	.objs = objs,
+};
+
+static int test_klp_func_stack_only_demo2_init(void)
+{
+	return klp_enable_patch(&patch);
+}
+
+static void test_klp_func_stack_only_demo2_exit(void)
+{
+}
+
+module_init(test_klp_func_stack_only_demo2_init);
+module_exit(test_klp_func_stack_only_demo2_exit);
+MODULE_LICENSE("GPL");
+MODULE_INFO(livepatch, "Y");
+MODULE_AUTHOR("Miroslav Benes <mbenes@suse.cz>");
+MODULE_DESCRIPTION("Livepatch test: func_stack_only demo 2");
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_mod.c
new file mode 100644
index 000000000000..c00de249ab28
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_only_mod.c
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: GPL-2.0
+// Copyright (C) 2021 Miroslav Benes <mbenes@suse.cz>
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/module.h>
+#include <linux/kernel.h>
+#include <linux/completion.h>
+#include <linux/delay.h>
+#include <linux/workqueue.h>
+
+/* parent_function() sleeps while block_transition is set */
+static bool block_transition;
+module_param(block_transition, bool, 0644);
+MODULE_PARM_DESC(block_transition, "block_transition (default=false)");
+
+/*
+ * work_started completion allows the _init function to make sure that the work
+ * (parent_function()) has really been scheduled and has called
+ * child_function() before returning.  It keeps the messages in order, and
+ * child_function() unpatched when it's called.
+ */
+static DECLARE_COMPLETION(work_started);
+
+static noinline void child_function(void)
+{
+	pr_info("%s\n", __func__);
+}
+
+/*
+ * If block_transition is set, parent_function() sleeps and thus it might block
+ * the live patching transition if it is specified as stack_only function.
+ */
+static void parent_function(struct work_struct *work)
+{
+	pr_info("%s enter\n", __func__);
+
+	child_function();
+
+	complete(&work_started);
+
+	while (READ_ONCE(block_transition))
+		msleep(20);
+
+	pr_info("%s exit\n", __func__);
+}
+
+static DECLARE_WORK(work, parent_function);
+
+static int test_klp_func_stack_only_mod_init(void)
+{
+	pr_info("%s\n", __func__);
+
+	schedule_work(&work);
+	wait_for_completion(&work_started);
+
+	/* Print all messages from the work function before returning. */
+	if (!block_transition)
+		flush_work(&work);
+
+	return 0;
+}
+
+static void test_klp_func_stack_only_mod_exit(void)
+{
+	pr_info("%s\n", __func__);
+
+	WRITE_ONCE(block_transition, false);
+	flush_work(&work);
+}
+
+module_init(test_klp_func_stack_only_mod_init);
+module_exit(test_klp_func_stack_only_mod_exit);
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Miroslav Benes <mbenes@suse.cz>");
+MODULE_DESCRIPTION("Livepatch test: func_stack_only module");
-- 
2.53.1-Meta

