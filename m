Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570581;
	b=uaKfuEdRyUkeEvCuLWApnpioRXI8mHqklbebMGgZ/tBQgcpxv/80r5r2FClYPPBdWbxK
	 SeOHNkAYdkcPNAHivVfYbwnRcgOC79CWv+LOmvQEsKWZgK2w45s+3b0son/RiT6Dc+03q
	 b2Noo/X8H/XCNP9MsrBJQWLJahLuYdcf06e4uQ1pe3BKoiGMK6zzOq6hmD4zBaO4c6hgK
	 o+sVcuN5p4N6J3Lask75pqVdxOn6gJH/uABITZwQTFLUvdHQ68Lol8W7tE/PXvKrfD+Ol
	 XDuWOacpMjs6NualEN84sPQDdNRGNJGc3do7+odK9zIUH2+KlgPRq1hswRdF+lpu0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=piyOQ+hG/0lAV9qtU+Q3paj/F4bZxLc6RAzonNIkUkE=;
	b=lbYfJ3AqAEoxdf1RVkkG/oqaLZl4GuakIb2SmVgCfmVqKhfdXKL59vvtS9pLRTmJe5Xb
	 ZT3HOKuNmSP9tyfVFmpJjT7gL+1nzzsKDpG7yYMTUS8wP5UcUDsJSlJ8RK1nuKv5M8TLs
	 Xwjs2tyxpK7J9TgZK6Gv97iSComsdUDHEnd2guKCyp829P2QJOyGHzp4ykgzE0QIUHmew
	 h3BWCPOPgZUGkGlYEBvVjcS8pg5XAXWUKX4DoaevjqNiEdUOOVHpeW3ZCNSPdLx+Ged6j
	 wdOsDmovCDVVMO8zVfO7LoBDwS5u6jWhnVFUiupzgXlYhq8/xCKYlHInmh/VH6VqGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wno1eTgg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E239E606A31D;
	Fri, 18 Dec 2026 05:09:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wno1eTgg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F65C1F000D9;
	Fri, 18 Dec 2026 05:09:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570580;
	bh=piyOQ+hG/0lAV9qtU+Q3paj/F4bZxLc6RAzonNIkUkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wno1eTgg+363lX+mBOuAPDCSmFBo409plWyGc4BHa1VWqr6Oehb2FslXxsZiDZYsN
	 2VEMOOUf4Q8WudrANyg7jiJEPXL7G7ogwAyYO08JFghAp8l00qMOYBqiPlT248tfQC
	 Xut2EwC59wT1LjUjdovw2fAg1193WC8ZqI0Qgj76IS9gVHuRp7o7Wxtg2RbMoymIGV
	 ncI+tSkN7GBErZPtG7uXTaC5JdVSK82U6naIKQY8v98Bk4j4Pnf4XMln6sA/ajhYfT
	 Mk137yNgQn/zh7d6sOSrMglhkbe7USvtPw0O2IE+oxJ76dX3st+NBW+QqYYGINjKh/
	 qjrANFJP6dB9Q==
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
Subject: [PATCH v5 2/5] selftests/livepatch: Test of the API for specifying functions to search for on a stack
Date: Thu, 17 Dec 2026 21:09:23 -0800
Message-ID: <20261218050926.1846111-3-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261218050926.1846111-1-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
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

