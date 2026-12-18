Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570575;
	b=XjUn/4RtPrAxQF20u/RmPUc0h8iHEl7deE+JaLAAov3GF0/F967i0uzm9pNPXuFvfvgb
	 m5q5ME5okX5CgT2BCk3xecQdfg0r9vUqlFKOUQYy5QrSzyrK0nzaJpWNNHDJ2v+4kAUju
	 X7UiLvUuIzcTvXWBVX/2bGy5hCimrQpe1TmKe34LjPdBE69ORqC+h5b3B8F1ofzDrNjp8
	 glRJeg845jYkl8T06OqFtsnWv/+OBMdlZcTgFC+3n3arIa4nxrIQ88OALRnWLMm1YnecM
	 YBVd7SiRBBWSe5NUkDclGYDrlHHSKw0Ju8AVE+W4zHeXr2NfeItMlFTcr9Ka1JAo9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570575;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nom2f9Zqxifw0CWmctM8lWe27I6MYFl8kakpTHSyEes=;
	b=cetAx1wQyV2W9Ulgu7k9I2hftAX0DjRVb4xzgYSgMVToaQwZ2IWr29CM2sBd15oR8oiO
	 ycX1nkPTEkmlsu+fW82JfvEhWHZ6FveCTchKlJH5QGazXtoLue4uPi51pIPblAjAxZvYy
	 BgdZurZZamLmvYIubr2SLwyMI9pxTBQSaRWuOQXmZDFB6sLOgdSyZJmKGB7ev/eX0ZriU
	 oT+HD3stLqTxCAbdFUW9rbeGKI3fFCF3bcnTCwktJK4F7W1WJEvQ79WyvxjJmCHuX4ERW
	 7wMpzmdjy+jYYYSUKlnlWfkhM2+6dFdO3SocYUrgnee91/OXJXW3mEUfErd+yn7ZEzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tc4QEUMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C865E606A31D;
	Fri, 18 Dec 2026 05:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tc4QEUMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 364071F000DB;
	Fri, 18 Dec 2026 05:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570575;
	bh=nom2f9Zqxifw0CWmctM8lWe27I6MYFl8kakpTHSyEes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tc4QEUMR5QTMr7Un97bqbSlT4ErRNMN/NJi/hlJFPCApSqLDnU0UhDxmMmHld/Gsq
	 qqM4bN8hHeiQhQrCyZEgKasX19mWWT6U4Hx35miOESJnKcLS9BuhFwTppDioLDJFY9
	 1YEKukl23/Foe4xtdrhS199dwWeGVLcPQ1wzk5HGvybN42aEpmjKlO36tJ/GmK1N/G
	 ys3Ivfh8UPdp9SbzPYG1R8id0BfieDmTv8kVeH+5Rw2KQVDDqKhE1aPrim4IP45++f
	 ljIHJQiZMan5mw66MCOqYY6aDkfSrHv7wq3ZwSopS5Pssjvlu1oYbGmzM2OuMyLbCa
	 /eFNzLnQwcKDg==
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
Subject: [PATCH v5 1/5] livepatch: Allow user to specify functions to search for on a stack
Date: Thu, 17 Dec 2026 21:09:22 -0800
Message-ID: <20261218050926.1846111-2-song@kernel.org>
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

livepatch's consistency model requires that no live patched function
must be found on any task's stack during a transition process after a
live patch is applied. It is achieved by walking through stacks of all
blocked tasks.

The user might also want to define more functions to search for without
them being patched at all. It may either help with preparing a live
patch, which would otherwise require adding more functions just to
achieve the consistency, or it can be used to overcome deficiencies the
stack checking inherently has.

Consider the following example, in which GCC may optimize function
parent() so that a part of it is moved to a different section
(child.cold()) and parent() jumps to it. If both parent() and child2()
are to patching targets, things can break easily if a task sleeps in
child.cold() and new patched child2() changes ABI. parent() is not found
on the stack, child.cold() jumps back to parent() eventually and new
child2() is called.

  parent():		/* to-be-patched */
    ...
    jmp child.cold()	/* cannot be patched */
      ...
      schedule()
      ...
      jmp <back>
    ...
    call child2()	/* to-be-patched */
    ...

The same can happen in the other direction.  When a live patch is
disabled, a task may sleep in the .cold part of the new parent(), in the
live patch module.  The transition completes, the module can be removed,
and the task later returns into freed memory.

Allow the user to specify such code using stack_only member of struct
klp_func.  A stack_only function isn't patched.  As Josh suggested [1],
it names the code to search for in both directions: old_name, if set,
names code in the patched object to search for when patching, such as
child.cold() in the example, and new_func, if set, points to code to
search for when unpatching, such as the .cold part of the new parent().
Either may be missing, as only the old or only the new function may have
such a part.  new_func is used rather than a new name, so that the tool
generating the live patch can point to the code just like it points to
the new function.

When patching, tasks also leave the code of the other enabled live
patches: an atomic replace removes it, and a function patched again
moves away from the new function of the live patch below.  The stack
check finds their patched functions through the nops and the
ops->func_stack, but not their stack_only functions.  So when a
transition starts, collect the stack_only functions with new code of
the other enabled live patches, and check them while the target state
is patched.  Without an atomic replace, only the ones for the functions
patched again would be needed, but nothing links them to those.  The
stack check can't walk klp_patches itself: it runs from __schedule()
without klp_mutex, while a live patch disabled earlier may be removed
from the list and freed.  The enabled live patches stay until the
transition completes, so the collected array is freed then, after
klp_synchronize_transition().  Collect them when unpatching too, in
case the transition is reversed.  klp_init_transition() can fail now,
so it returns an error.

An atomic replace can be reversed too.  Tasks then go back to the
replaced live patches from the original code, which they may have run
through the nops.  So when an atomic replace starts, also collect the
stack_only functions with old code, and check that code when the target
state is unpatched.

As the stack check may look for the new code of a stack_only function
before the patched object is loaded, look up its size in
klp_init_func(), so that it doesn't change later.

A stack_only function of a replaced live patch needs no nop, as nothing
is patched.  A stack_only function of the new live patch doesn't stand
in for a function that a replaced live patch patches, which still needs
a nop [2].

stack_only functions aren't shown in sysfs.  Nothing is patched, and a
stack_only function with only new code has no name to show.  For the
same reason, klp_for_each_func_static() also checks stack_only, so that
an entry with neither old_name nor new_func is rejected rather than
taken as the end of the array.

[1] https://lore.kernel.org/r/20211214234836.3x3clp45ut6gtol6@treble
[2] https://lore.kernel.org/r/20211213190008.r4rjeytfz5ycbstb@treble

Signed-off-by: Miroslav Benes <mbenes@suse.cz>
Assisted-by: Claude:claude-opus-5-5
Co-developed-by: Song Liu <song@kernel.org>
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/livepatch.h     |  10 ++-
 kernel/livepatch/core.c       | 110 ++++++++++++++++++-----
 kernel/livepatch/patch.c      |   6 ++
 kernel/livepatch/transition.c | 158 +++++++++++++++++++++++++++++++---
 kernel/livepatch/transition.h |   2 +-
 5 files changed, 249 insertions(+), 37 deletions(-)

diff --git a/include/linux/livepatch.h b/include/linux/livepatch.h
index 5f74f79c22b4..9dad726c29ef 100644
--- a/include/linux/livepatch.h
+++ b/include/linux/livepatch.h
@@ -29,6 +29,12 @@
  * @new_func:	pointer to the patched function code
  * @old_sympos: a hint indicating which symbol position the old function
  *		can be found (optional)
+ * @stack_only:	don't patch anything; only make sure that no task is running
+ *		the given code when the transition completes.  @old_name, if
+ *		set, names the code to look for when patching, and @new_func,
+ *		if set, points to the code to look for when unpatching.  For
+ *		example, the "<func>.cold" parts the compiler split off the old
+ *		and the new function.
  * @old_func:	pointer to the function being patched
  * @kobj:	kobject for sysfs resources
  * @node:	list node for klp_object func_list
@@ -67,6 +73,7 @@ struct klp_func {
 	 * in kallsyms for the given object is used.
 	 */
 	unsigned long old_sympos;
+	bool stack_only;
 
 	/* internal */
 	void *old_func;
@@ -164,7 +171,8 @@ struct klp_patch {
 
 #define klp_for_each_func_static(obj, func) \
 	for (func = obj->funcs; \
-	     func->old_name || func->new_func || func->old_sympos; \
+	     func->old_name || func->new_func || func->old_sympos || \
+	     func->stack_only; \
 	     func++)
 
 #define klp_for_each_func_safe(obj, func, tmp_func)			\
diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index 517fe427ff92..36b574da66aa 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -88,6 +88,10 @@ static struct klp_func *klp_find_func(struct klp_object *obj,
 	struct klp_func *func;
 
 	klp_for_each_func(obj, func) {
+		/* It doesn't stand in for a function that is patched. */
+		if (func->stack_only)
+			continue;
+
 		/*
 		 * Besides identical old_sympos, also consider old_sympos
 		 * of 0 and 1 are identical.
@@ -577,6 +581,17 @@ static struct klp_func *klp_alloc_func_nop(struct klp_func *old_func,
 	return func;
 }
 
+static bool klp_is_object_stack_only(struct klp_object *old_obj)
+{
+	struct klp_func *old_func;
+
+	klp_for_each_func(old_obj, old_func)
+		if (!old_func->stack_only)
+			return false;
+
+	return true;
+}
+
 static int klp_add_object_nops(struct klp_patch *patch,
 			       struct klp_object *old_obj)
 {
@@ -586,12 +601,23 @@ static int klp_add_object_nops(struct klp_patch *patch,
 	obj = klp_find_object(patch, old_obj);
 
 	if (!obj) {
+		/*
+		 * Do not create nop klp_object for old_obj which contains
+		 * stack_only functions only.
+		 */
+		if (klp_is_object_stack_only(old_obj))
+			return 0;
+
 		obj = klp_alloc_object_dynamic(old_obj->name, patch);
 		if (!obj)
 			return -ENOMEM;
 	}
 
 	klp_for_each_func(old_obj, old_func) {
+		/* Nothing is patched, so there is nothing to revert. */
+		if (old_func->stack_only)
+			continue;
+
 		func = klp_find_func(obj, old_func);
 		if (func)
 			continue;
@@ -805,20 +831,45 @@ void klp_free_replaced_patches_async(struct klp_patch *new_patch)
 
 static int klp_init_func(struct klp_object *obj, struct klp_func *func)
 {
-	/*
-	 * NOPs get the address later. The patched module must be loaded,
-	 * see klp_init_object_loaded().
-	 */
-	if (!func->new_func && !func->nop)
-		return -EINVAL;
+	if (func->stack_only) {
+		/* Either of them may be missing, but not both. */
+		if (!func->old_name && !func->new_func)
+			return -EINVAL;
+	} else {
+		/*
+		 * NOPs get the address later. The patched module must be
+		 * loaded, see klp_init_object_loaded().
+		 */
+		if (!func->new_func && !func->nop)
+			return -EINVAL;
+	}
 
-	if (strlen(func->old_name) >= KSYM_NAME_LEN)
+	if (func->old_name && strlen(func->old_name) >= KSYM_NAME_LEN)
 		return -EINVAL;
 
 	INIT_LIST_HEAD(&func->stack_node);
 	func->patched = false;
 	func->transition = false;
 
+	if (func->stack_only) {
+		/*
+		 * The new code is in the live patch module, so look up its
+		 * size now.  The stack check of another live patch may look
+		 * for it before the patched object is loaded, see
+		 * klp_init_enabled_stack_only(), so it must not change later.
+		 */
+		if (func->new_func &&
+		    !kallsyms_lookup_size_offset((unsigned long)func->new_func,
+						 &func->new_size, NULL)) {
+			pr_err("kallsyms size lookup failed for stack_only new code in '%s'\n",
+			       klp_is_module(obj) ? obj->name : "vmlinux");
+			return -ENOENT;
+		}
+
+		/* Nothing is patched, and there may be no name to show. */
+		return 0;
+	}
+
 	/* The format for the sysfs directory is <function,sympos> where sympos
 	 * is the nth occurrence of this symbol in kallsyms for the patched
 	 * object. If the user selects 0 for old_sympos, then 1 will be used
@@ -885,20 +936,27 @@ static int klp_init_object_loaded(struct klp_patch *patch,
 	}
 
 	klp_for_each_func(obj, func) {
-		ret = klp_find_object_symbol(obj->name, func->old_name,
-					     func->old_sympos,
-					     (unsigned long *)&func->old_func);
-		if (ret)
-			return ret;
-
-		ret = kallsyms_lookup_size_offset((unsigned long)func->old_func,
-						  &func->old_size, NULL);
-		if (!ret) {
-			pr_err("kallsyms size lookup failed for '%s'\n",
-			       func->old_name);
-			return -ENOENT;
+		/* A stack_only function may have no old code to look for. */
+		if (func->old_name) {
+			ret = klp_find_object_symbol(obj->name, func->old_name,
+						     func->old_sympos,
+						     (unsigned long *)&func->old_func);
+			if (ret)
+				return ret;
+
+			ret = kallsyms_lookup_size_offset((unsigned long)func->old_func,
+							  &func->old_size, NULL);
+			if (!ret) {
+				pr_err("kallsyms size lookup failed for '%s'\n",
+				       func->old_name);
+				return -ENOENT;
+			}
 		}
 
+		/* klp_init_func() looked up the new code of stack_only ones. */
+		if (func->stack_only)
+			continue;
+
 		if (func->nop)
 			func->new_func = func->old_func;
 
@@ -1015,6 +1073,7 @@ static int klp_init_patch(struct klp_patch *patch)
 static int __klp_disable_patch(struct klp_patch *patch)
 {
 	struct klp_object *obj;
+	int ret;
 
 	if (WARN_ON(!patch->enabled))
 		return -EINVAL;
@@ -1022,7 +1081,9 @@ static int __klp_disable_patch(struct klp_patch *patch)
 	if (klp_transition_patch)
 		return -EBUSY;
 
-	klp_init_transition(patch, KLP_TRANSITION_UNPATCHED);
+	ret = klp_init_transition(patch, KLP_TRANSITION_UNPATCHED);
+	if (ret)
+		return ret;
 
 	klp_for_each_object(patch, obj)
 		if (obj->patched)
@@ -1057,7 +1118,11 @@ static int __klp_enable_patch(struct klp_patch *patch)
 
 	pr_notice("enabling patch '%s'\n", patch->mod->name);
 
-	klp_init_transition(patch, KLP_TRANSITION_PATCHED);
+	ret = klp_init_transition(patch, KLP_TRANSITION_PATCHED);
+	if (ret) {
+		pr_warn("failed to enable patch '%s'\n", patch->mod->name);
+		return ret;
+	}
 
 	/*
 	 * Enforce the order of the func->transition writes in
@@ -1111,7 +1176,8 @@ static int klp_check_patch(struct klp_patch *patch)
 		if (!obj->funcs)
 			return -EINVAL;
 		klp_for_each_func_static(obj, func) {
-			if (!func->old_name)
+			/* A stack_only function may have only new code. */
+			if (!func->old_name && !func->stack_only)
 				return -EINVAL;
 		}
 	}
diff --git a/kernel/livepatch/patch.c b/kernel/livepatch/patch.c
index 3f54a017bbf6..3fa90cda7c4b 100644
--- a/kernel/livepatch/patch.c
+++ b/kernel/livepatch/patch.c
@@ -235,6 +235,9 @@ static void __klp_unpatch_object(struct klp_object *obj, bool nops_only)
 		if (nops_only && !func->nop)
 			continue;
 
+		if (func->stack_only)
+			continue;
+
 		if (func->patched)
 			klp_unpatch_func(func);
 	}
@@ -258,6 +261,9 @@ int klp_patch_object(struct klp_object *obj)
 		return -EINVAL;
 
 	klp_for_each_func(obj, func) {
+		if (func->stack_only)
+			continue;
+
 		ret = klp_patch_func(func);
 		if (ret) {
 			klp_unpatch_object(obj);
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..172a9ec12bbd 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -8,6 +8,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/cpu.h>
+#include <linux/slab.h>
 #include <linux/stacktrace.h>
 #include <linux/static_call.h>
 #include "core.h"
@@ -27,6 +28,14 @@ static int klp_target_state = KLP_TRANSITION_IDLE;
 
 static unsigned int klp_signals_cnt;
 
+/*
+ * The stack_only functions of the other enabled patches, and whether their old
+ * code is checked too, see klp_find_enabled_stack_only().
+ */
+static struct klp_func **klp_enabled_stack_only;
+static unsigned int klp_nr_enabled_stack_only;
+static bool klp_enabled_stack_only_old;
+
 /*
  * When a livepatch is in progress, enable klp stack checking in
  * schedule().  This helps CPU-bound kthreads get patched.
@@ -143,6 +152,12 @@ static void klp_complete_transition(void)
 	pr_notice("'%s': %s complete\n", klp_transition_patch->mod->name,
 		  klp_target_state == KLP_TRANSITION_PATCHED ? "patching" : "unpatching");
 
+	/* No task runs the stack check anymore, see klp_synchronize_transition(). */
+	kvfree(klp_enabled_stack_only);
+	klp_enabled_stack_only = NULL;
+	klp_nr_enabled_stack_only = 0;
+	klp_enabled_stack_only_old = false;
+
 	klp_target_state = KLP_TRANSITION_IDLE;
 	klp_transition_patch = NULL;
 }
@@ -198,6 +213,24 @@ void klp_update_patch_state(struct task_struct *task)
 	preempt_enable_notrace();
 }
 
+static int klp_check_stack_range(unsigned long func_addr,
+				 unsigned long func_size,
+				 unsigned long *entries,
+				 unsigned int nr_entries)
+{
+	unsigned long address;
+	int i;
+
+	for (i = 0; i < nr_entries; i++) {
+		address = entries[i];
+
+		if (address >= func_addr && address < func_addr + func_size)
+			return -EAGAIN;
+	}
+
+	return 0;
+}
+
 /*
  * Determine whether the given stack trace includes any references to a
  * to-be-patched or to-be-unpatched function.
@@ -205,11 +238,19 @@ void klp_update_patch_state(struct task_struct *task)
 static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 				unsigned int nr_entries)
 {
-	unsigned long func_addr, func_size, address;
+	unsigned long func_addr, func_size;
 	struct klp_ops *ops;
-	int i;
 
-	if (klp_target_state == KLP_TRANSITION_UNPATCHED) {
+	if (func->stack_only) {
+		/* A missing one has address 0 and matches nothing. */
+		if (klp_target_state == KLP_TRANSITION_UNPATCHED) {
+			func_addr = (unsigned long)func->new_func;
+			func_size = func->new_size;
+		} else {
+			func_addr = (unsigned long)func->old_func;
+			func_size = func->old_size;
+		}
+	} else if (klp_target_state == KLP_TRANSITION_UNPATCHED) {
 		 /*
 		  * Check for the to-be-unpatched function
 		  * (the func itself).
@@ -237,14 +278,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 		}
 	}
 
-	for (i = 0; i < nr_entries; i++) {
-		address = entries[i];
-
-		if (address >= func_addr && address < func_addr + func_size)
-			return -EAGAIN;
-	}
-
-	return 0;
+	return klp_check_stack_range(func_addr, func_size, entries, nr_entries);
 }
 
 /*
@@ -254,9 +288,11 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 static int klp_check_stack(struct task_struct *task, const char **oldname)
 {
 	unsigned long *entries = this_cpu_ptr(klp_stack_entries);
+	unsigned long func_addr, func_size;
 	struct klp_object *obj;
 	struct klp_func *func;
 	int ret, nr_entries;
+	unsigned int i;
 
 	/* Protect 'klp_stack_entries' */
 	lockdep_assert_preemption_disabled();
@@ -272,12 +308,34 @@ static int klp_check_stack(struct task_struct *task, const char **oldname)
 		klp_for_each_func(obj, func) {
 			ret = klp_check_stack_func(func, entries, nr_entries);
 			if (ret) {
-				*oldname = func->old_name;
+				*oldname = func->old_name ? : "stack_only function";
 				return -EADDRINUSE;
 			}
 		}
 	}
 
+	if (klp_target_state == KLP_TRANSITION_UNPATCHED &&
+	    !klp_enabled_stack_only_old)
+		return 0;
+
+	/* A missing one has address 0 and matches nothing. */
+	for (i = 0; i < klp_nr_enabled_stack_only; i++) {
+		func = klp_enabled_stack_only[i];
+		if (klp_target_state == KLP_TRANSITION_PATCHED) {
+			func_addr = (unsigned long)func->new_func;
+			func_size = func->new_size;
+		} else {
+			func_addr = (unsigned long)func->old_func;
+			func_size = func->old_size;
+		}
+		ret = klp_check_stack_range(func_addr, func_size, entries,
+					    nr_entries);
+		if (ret) {
+			*oldname = func->old_name ? : "stack_only function";
+			return -EADDRINUSE;
+		}
+	}
+
 	return 0;
 }
 
@@ -544,21 +602,93 @@ void klp_start_transition(void)
 	klp_signals_cnt = 0;
 }
 
+/*
+ * When patching, tasks leave the code of the other enabled patches too: an
+ * atomic replace removes it, and a function patched again moves away from the
+ * new function of the patch below.  Their patched functions are found on the
+ * ops->func_stack, but their stack_only functions have to be checked
+ * separately.  Without an atomic replace, only the ones of the functions which
+ * are patched again would be needed, but nothing links them to those.
+ *
+ * If an atomic replace is reversed, tasks go back to the replaced patches from
+ * the original code, which they may have run through the nops.  So also collect
+ * the stack_only functions with old code then, and check that code when the
+ * target state is unpatched.  Its address is 0 while the object isn't loaded.
+ *
+ * The stack check runs without klp_mutex, when a disabled patch may be removed
+ * from klp_patches and freed, so collect them here.  The enabled patches stay
+ * until the transition completes.  Collect them when unpatching too, in case
+ * the transition is reversed.
+ */
+static unsigned int klp_find_enabled_stack_only(struct klp_patch *patch,
+						struct klp_func **funcs,
+						bool old)
+{
+	struct klp_patch *other;
+	struct klp_object *obj;
+	struct klp_func *func;
+	unsigned int nr = 0;
+
+	klp_for_each_patch(other) {
+		if (other == patch || !other->enabled)
+			continue;
+
+		klp_for_each_object(other, obj) {
+			klp_for_each_func(obj, func) {
+				if (!func->stack_only ||
+				    (!func->new_func && !(old && func->old_name)))
+					continue;
+				if (funcs)
+					funcs[nr] = func;
+				nr++;
+			}
+		}
+	}
+
+	return nr;
+}
+
+static int klp_init_enabled_stack_only(struct klp_patch *patch, int state)
+{
+	bool old = patch->replace && state == KLP_TRANSITION_PATCHED;
+	unsigned int nr;
+
+	nr = klp_find_enabled_stack_only(patch, NULL, old);
+	if (!nr)
+		return 0;
+
+	klp_enabled_stack_only = kvmalloc_array(nr, sizeof(*klp_enabled_stack_only),
+						GFP_KERNEL);
+	if (!klp_enabled_stack_only)
+		return -ENOMEM;
+
+	klp_nr_enabled_stack_only =
+		klp_find_enabled_stack_only(patch, klp_enabled_stack_only, old);
+	klp_enabled_stack_only_old = old;
+
+	return 0;
+}
+
 /*
  * Initialize the global target patch state and all tasks to the initial patch
  * state, and initialize all function transition states to true in preparation
  * for patching or unpatching.
  */
-void klp_init_transition(struct klp_patch *patch, int state)
+int klp_init_transition(struct klp_patch *patch, int state)
 {
 	struct task_struct *g, *task;
 	unsigned int cpu;
 	struct klp_object *obj;
 	struct klp_func *func;
 	int initial_state = !state;
+	int ret;
 
 	WARN_ON_ONCE(klp_target_state != KLP_TRANSITION_IDLE);
 
+	ret = klp_init_enabled_stack_only(patch, state);
+	if (ret)
+		return ret;
+
 	klp_transition_patch = patch;
 
 	/*
@@ -616,6 +746,8 @@ void klp_init_transition(struct klp_patch *patch, int state)
 	klp_for_each_object(patch, obj)
 		klp_for_each_func(obj, func)
 			func->transition = true;
+
+	return 0;
 }
 
 /*
diff --git a/kernel/livepatch/transition.h b/kernel/livepatch/transition.h
index 322db16233de..1070ac65abf5 100644
--- a/kernel/livepatch/transition.h
+++ b/kernel/livepatch/transition.h
@@ -6,7 +6,7 @@
 
 extern struct klp_patch *klp_transition_patch;
 
-void klp_init_transition(struct klp_patch *patch, int state);
+int klp_init_transition(struct klp_patch *patch, int state);
 void klp_cancel_transition(void);
 void klp_start_transition(void);
 void klp_try_complete_transition(void);
-- 
2.53.1-Meta

