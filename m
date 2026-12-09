Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848759;
	b=1R2KiPMhpSWVCh6OkLEK4A1XZAKahDJelq4Y6GIZIpWieDouBFYno89iHjomQZW0Hh/e
	 8dljYKbJ0Th1PnIHb/x0em1NmYfEnCbvr6ohZmBFpaG+z2xKFmT8cgIvbPo3qzFaUSxNO
	 FrgG1vDD7wOKNLxy+RZlREirJ8kODwIQLcuhqhHsGSWFSfBygBR4yDUZHGOA14IecQxQm
	 JF8wXC67XHMkazOkwG5bCYEDra3N3JjAbWAxmi0Sx+1g90BB984Ql3w3FprJmBoaXvWeK
	 Le+IIWexw6pcf16AZZ7YOhpIW3SOrvqOr3GXcU4GdQV3SrjBAj6s/GOOTDBH2VXvvtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bWgJJCmDAPinlTsIAl1QyuI1+6whJxQr77yEXwvMuuM=;
	b=OdiIy/0NuR2VN9r3iK6v/yAKYznqcYk89TOgRLdCUQXo6/ild3jzbuMQ59EvoPTqyesl
	 QQeBLUWSytdSgjpRkEHqSnu3bk5hHQJoE9EogIjB74E+L+llkWZzMPr6MJ83gVgSQg90R
	 VBfNnMomKEfgqLwtFl4d+P2UzMoEZvAUjuMH5u9BA/AHWb/gsexQBOIQtiG3Uls8gA6ts
	 mMo2QVeBwUZelV4BjVdG+gpYkqNRvA+XzV+sI3XHQVtFAdUWGpyFS88HLC/Ir97G8Wz/v
	 hbxc4s8rX1/UXCiJztqxJ2d/3jMBrE72Oac0QSDbl5YFBqZsL1ln9hPXnRp3fhfruqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwLyJjG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA92C606A33F;
	Wed,  9 Dec 2026 20:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TwLyJjG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9E21F00936;
	Wed,  9 Dec 2026 20:39:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848759;
	bh=bWgJJCmDAPinlTsIAl1QyuI1+6whJxQr77yEXwvMuuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TwLyJjG6nodiRfXLW5QGpbW6utIhTNbgBfIPVbP3Ix5rVkKjqrApTPF+XglIuGsBO
	 YOpPR+QiSKqWKB6xsmXMFp9rExMZd6x5mqecaQ+fQvqpbtFoe3Zsgj2mteu7420HGW
	 B1576n+d5G4dVgkgC3kxIG+CobY4PvKY9TlV9/XUDKefnxaT051f+lMiE2nk4ogqm9
	 Ht0me2IChVH+lB97sIM+R+DMnkUT/0lnB2wZeNjFrwKkiuBQy9zXuK0AXob530Baaa
	 mL8zLt86p+ZBGx1XbSWrYNgJIkWdAkI79DjCTe6U5HPb34dse0esU2K/3GJvVGNuop
	 8J9S0oLZw55IQ==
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
Subject: [PATCH v2 2/3] livepatch: Check split-off parts of functions in the stack check
Date: Wed,  9 Dec 2026 12:39:05 -0800
Message-ID: <20261209203906.800579-3-song@kernel.org>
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

Compilers can move some of a function's code into separate symbols:

 - With CONFIG_AUTOFDO_CLANG=y, Clang's machine function splitter
   (-fsplit-machine-functions, or the corresponding linker option with
   ThinLTO) moves the blocks that the AutoFDO profile says are cold into
   "<func>.cold".

 - With CONFIG_PROPELLER_CLANG=y, Clang's basic block sections put the
   clusters of blocks after the first one into "<func>.__part.<N>", and
   the blocks that the Propeller profile doesn't list into
   "<func>.cold".  Since commit 2566fa7b2f24 ("kconfig: Remove the
   architecture specific config for Propeller"), this isn't limited to
   x86 anymore.

 - On x86, GCC moves the blocks it predicts never run, such as ones that
   call a __cold function, into "<func>.cold", or "<func>.cold.<N>"
   with GCC 8.  An x86_64 defconfig kernel built with GCC 15 has
   thousands of them.

The function enters these parts with a jump, not a call.  When a task
sleeps in a call made from one of them, or is preempted there, no return
address on its stack points into <func> itself.

klp_check_stack_func() only checks [func, func + size), and the size
from kallsyms covers the first part only, so the stack check misses such
a task:

 - When patching, a task in a part of the old function is switched even
   though it is still running the old function.  It finishes the old
   code after it was marked patched.

 - When disabling a livepatch, or replacing it atomically, a task in a
   part of the new function, in the livepatch module, is switched.  The
   transition completes, the livepatch module can be removed, and the
   task later returns into freed memory.

When the object is loaded, record the address and size of every part
of the old functions.  Do the same for the new functions, by their own
symbol names, in the object they live in, normally the livepatch module.
Check those ranges in klp_check_stack_func() as well.

The parts can't be looked up one name at a time, because Propeller skips
the numbers of clusters that end up empty.  In vmlinux, list the symbols
that start with "<func>." with kallsyms_on_each_prefix_symbol(), which
doesn't have to expand every symbol name.  A module's symbols aren't
sorted by name, so walk them, once for all the functions in the module.

Kallsyms doesn't say which function a part belongs to, so when a static
function name isn't unique within the object, record the parts of every
function with that name.  That can make a transition wait longer than
needed, but it never misses a task.

__klp_sched_try_switch() runs the stack check without klp_mutex, and a
patched module can be removed during a transition, which frees its
ranges.  So keep the ranges of each function in a single struct
klp_parts, published with rcu_assign_pointer().  The stack check runs
with preemption disabled and reads it with rcu_dereference_sched(), and
the struct is freed with kfree_rcu().

The ranges are freed together with the rest of what
klp_init_object_loaded() sets up, in klp_free_object_loaded().  When
klp_module_coming() fails, call klp_free_object_loaded() for the object
that failed as well, instead of only clearing obj->mod, so that they
don't leak.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/livepatch.h     |  26 ++++
 kernel/livepatch/core.c       | 262 +++++++++++++++++++++++++++++++++-
 kernel/livepatch/transition.c |  23 +++
 3 files changed, 309 insertions(+), 2 deletions(-)

diff --git a/include/linux/livepatch.h b/include/linux/livepatch.h
index 5f74f79c22b4..9f6c244a7fb7 100644
--- a/include/linux/livepatch.h
+++ b/include/linux/livepatch.h
@@ -23,6 +23,28 @@
 #define KLP_TRANSITION_UNPATCHED	 0
 #define KLP_TRANSITION_PATCHED		 1
 
+/**
+ * struct klp_part - a part split off a function, such as "<func>.cold"
+ * @addr:	start address
+ * @size:	size
+ */
+struct klp_part {
+	unsigned long addr;
+	unsigned long size;
+};
+
+/**
+ * struct klp_parts - the parts split off a function
+ * @rcu:	for freeing after an RCU grace period
+ * @nr:		number of entries in @part
+ * @part:	the parts
+ */
+struct klp_parts {
+	struct rcu_head rcu;
+	unsigned int nr;
+	struct klp_part part[] __counted_by(nr);
+};
+
 /**
  * struct klp_func - function structure for live patching
  * @old_name:	name of the function to be patched
@@ -36,6 +58,8 @@
  * @obj:	back pointer to the owning object
  * @old_size:	size of the old function
  * @new_size:	size of the new function
+ * @old_parts:	parts split off the old function, or NULL
+ * @new_parts:	parts split off the new function, or NULL
  * @nop:        temporary patch to use the original code again; dyn. allocated
  * @patched:	the func has been added to the klp_ops list
  * @transition:	the func is currently being applied or reverted
@@ -75,6 +99,8 @@ struct klp_func {
 	struct list_head stack_node;
 	struct klp_object *obj;
 	unsigned long old_size, new_size;
+	struct klp_parts __rcu *old_parts;
+	struct klp_parts __rcu *new_parts;
 	bool nop;
 	bool patched;
 	bool transition;
diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index 517fe427ff92..533abccdbf2a 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -10,6 +10,7 @@
 
 #include <linux/module.h>
 #include <linux/kernel.h>
+#include <linux/ctype.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/list.h>
@@ -193,6 +194,260 @@ static int klp_find_object_symbol(const char *objname, const char *name,
 	return -EINVAL;
 }
 
+/*
+ * Compilers can move some of a function's code into separate symbols:
+ *
+ *   <func>.cold	  On x86, GCC moves the blocks it predicts never run here.
+ *			  With CONFIG_AUTOFDO_CLANG, Clang's machine function
+ *			  splitter moves the blocks the profile says are cold.
+ *			  With CONFIG_PROPELLER_CLANG, Clang moves the blocks
+ *			  the profile doesn't list.
+ *   <func>.cold.<N>	  The same, from GCC 8.
+ *   <func>.__part.<N>	  With CONFIG_PROPELLER_CLANG, the clusters of blocks
+ *			  after the first one.
+ *
+ * The function enters these parts with a jump, not a call, so a task sleeping
+ * in a call made from one of them has no return address inside the function
+ * itself.  The stack check has to cover the parts too.
+ *
+ * Kallsyms doesn't say which function a part belongs to.  When a static
+ * function name isn't unique, every part with that name is recorded.  That
+ * can only make a transition wait longer than needed, never miss a task.
+ */
+
+/* Return the length of the name of the function @name is a part of, or 0. */
+static size_t klp_part_func_len(const char *name)
+{
+	size_t len = strlen(name);
+	const char *p = name + len;
+
+	if (len > 5 && !strcmp(p - 5, ".cold"))
+		return len - 5;
+
+	while (p > name && isdigit(p[-1]))
+		p--;
+	if (p == name + len)
+		return 0;
+
+	if (p - name > 6 && !strncmp(p - 6, ".cold.", 6))
+		return p - name - 6;
+	if (p - name > 8 && !strncmp(p - 8, ".__part.", 8))
+		return p - name - 8;
+
+	return 0;
+}
+
+/* A function whose parts are looked up, and the parts found so far. */
+struct klp_parts_target {
+	const char *objname;		/* NULL for vmlinux */
+	const char *name;
+	char *name_buf;			/* name, if allocated here */
+	size_t len;
+	bool walked;
+	struct klp_parts *parts;
+	struct klp_parts __rcu **slot;
+};
+
+struct klp_parts_walk {
+	struct klp_parts_target *targets;
+	unsigned int nr;
+	const char *objname;		/* the module being walked */
+	int ret;
+};
+
+static bool klp_same_object(const char *a, const char *b)
+{
+	return a == b || (a && b && !strcmp(a, b));
+}
+
+static int klp_add_part(struct klp_parts_target *t, unsigned long addr)
+{
+	unsigned int nr = t->parts ? t->parts->nr : 0;
+	struct klp_parts *parts;
+
+	parts = krealloc(t->parts, struct_size(parts, part, nr + 1), GFP_KERNEL);
+	if (!parts)
+		return -ENOMEM;
+	parts->nr = nr + 1;
+	parts->part[nr].addr = addr;
+	t->parts = parts;
+	return 0;
+}
+
+/* Called for each vmlinux symbol whose name starts with "<t->name>.". */
+static int klp_vmlinux_parts_callback(void *data, const char *name,
+				      unsigned long addr)
+{
+	struct klp_parts_target *t = data;
+
+	if (klp_part_func_len(name) != t->len)
+		return 0;
+
+	return klp_add_part(t, addr);
+}
+
+/* Called for each symbol of a module, for all the targets in that module. */
+static int klp_module_parts_callback(void *data, const char *name,
+				     unsigned long addr)
+{
+	struct klp_parts_walk *walk = data;
+	size_t len = klp_part_func_len(name);
+	struct klp_parts_target *t;
+	unsigned int i;
+
+	if (!len)
+		return 0;
+
+	for (i = 0; i < walk->nr; i++) {
+		t = &walk->targets[i];
+
+		if (t->len != len || strncmp(t->name, name, len) ||
+		    !klp_same_object(t->objname, walk->objname))
+			continue;
+
+		walk->ret = klp_add_part(t, addr);
+		if (walk->ret)
+			return 1;
+	}
+
+	return 0;
+}
+
+/*
+ * Find the parts of the old and the new function of each func in @obj.  The
+ * new function is looked up by its own symbol name, which needn't be the old
+ * name, in the object it lives in, normally the livepatch module.
+ *
+ * The names of the parts have to be listed, not guessed, because Propeller
+ * skips the numbers of clusters that end up empty.  In vmlinux, kallsyms lists
+ * the names that start with "<func>.".  A module's symbols aren't sorted, so
+ * they are walked, once for all the functions that live in the module.
+ */
+static int klp_find_parts(struct klp_object *obj)
+{
+	struct klp_parts_walk walk = {};
+	struct klp_parts_target *t;
+	char name[KSYM_NAME_LEN];
+	struct klp_func *func;
+	unsigned int i, j;
+	char *modname;
+	int ret = 0;
+
+	klp_for_each_func(obj, func)
+		walk.nr += 2;
+
+	walk.targets = kcalloc(walk.nr, sizeof(*walk.targets), GFP_KERNEL);
+	if (!walk.targets)
+		return -ENOMEM;
+
+	t = walk.targets;
+	klp_for_each_func(obj, func) {
+		t->objname = obj->name;
+		t->name = func->old_name;
+		t->slot = &func->old_parts;
+		t++;
+
+		t->slot = &func->new_parts;
+		if (func->nop) {
+			/* A nop's new function is the old one. */
+			t->objname = obj->name;
+			t->name = func->old_name;
+		} else {
+			if (!kallsyms_lookup((unsigned long)func->new_func, NULL,
+					     NULL, &modname, name)) {
+				pr_err("kallsyms lookup failed for '%s' replacement\n",
+				       func->old_name);
+				ret = -ENOENT;
+				goto out;
+			}
+			t->name_buf = kstrdup(name, GFP_KERNEL);
+			if (!t->name_buf) {
+				ret = -ENOMEM;
+				goto out;
+			}
+			t->objname = modname;
+			t->name = t->name_buf;
+		}
+		t++;
+	}
+
+	for (i = 0; i < walk.nr; i++)
+		walk.targets[i].len = strlen(walk.targets[i].name);
+
+	for (i = 0; i < walk.nr; i++) {
+		t = &walk.targets[i];
+
+		if (!t->objname) {
+			/* No symbol is that long, so there are no parts. */
+			if (snprintf(name, sizeof(name), "%s.", t->name) >=
+			    sizeof(name))
+				continue;
+			ret = kallsyms_on_each_prefix_symbol(klp_vmlinux_parts_callback,
+							     name, t);
+		} else if (!t->walked) {
+			walk.objname = t->objname;
+			module_kallsyms_on_each_symbol(walk.objname,
+						       klp_module_parts_callback,
+						       &walk);
+			ret = walk.ret;
+
+			for (j = i; j < walk.nr; j++) {
+				if (klp_same_object(walk.targets[j].objname,
+						    walk.objname))
+					walk.targets[j].walked = true;
+			}
+		}
+		if (ret)
+			goto out;
+	}
+
+	for (i = 0; i < walk.nr; i++) {
+		t = &walk.targets[i];
+
+		for (j = 0; t->parts && j < t->parts->nr; j++) {
+			if (!kallsyms_lookup_size_offset(t->parts->part[j].addr,
+							 &t->parts->part[j].size,
+							 NULL)) {
+				pr_err("kallsyms size lookup failed for a part of '%s'\n",
+				       t->name);
+				ret = -ENOENT;
+				goto out;
+			}
+		}
+	}
+
+	for (i = 0; i < walk.nr; i++) {
+		t = &walk.targets[i];
+
+		/* Pairs with rcu_dereference_sched() in klp_check_stack_func(). */
+		rcu_assign_pointer(*t->slot, t->parts);
+		t->parts = NULL;
+	}
+out:
+	for (i = 0; i < walk.nr; i++) {
+		kfree(walk.targets[i].parts);
+		kfree(walk.targets[i].name_buf);
+	}
+	kfree(walk.targets);
+	return ret;
+}
+
+/*
+ * When a patched module is removed during a transition, a task may still be
+ * checking its stack against the parts in klp_check_stack_func(), called from
+ * __klp_sched_try_switch() without klp_mutex.  It does so with preemption
+ * disabled, so free them after an RCU grace period.
+ */
+static void klp_free_parts(struct klp_func *func)
+{
+	struct klp_parts *old_parts, *new_parts;
+
+	old_parts = rcu_replace_pointer(func->old_parts, NULL, true);
+	new_parts = rcu_replace_pointer(func->new_parts, NULL, true);
+	kfree_rcu(old_parts, rcu);
+	kfree_rcu(new_parts, rcu);
+}
+
 static int klp_resolve_symbols(Elf_Shdr *sechdrs, const char *strtab,
 			       unsigned int symndx, Elf_Shdr *relasec,
 			       const char *sec_objname)
@@ -671,6 +926,8 @@ static void klp_kobj_release_func(struct kobject *kobj)
 	func = container_of(kobj, struct klp_func, kobj);
 	obj = func->obj;
 
+	klp_free_parts(func);
+
 	if (func->nop)
 		klp_free_func_nop(func);
 	kobject_put(&obj->kobj);
@@ -703,6 +960,7 @@ static void klp_free_object_loaded(struct klp_object *obj)
 
 	klp_for_each_func(obj, func) {
 		func->old_func = NULL;
+		klp_free_parts(func);
 
 		if (func->nop)
 			func->new_func = NULL;
@@ -911,7 +1169,7 @@ static int klp_init_object_loaded(struct klp_patch *patch,
 		}
 	}
 
-	return 0;
+	return klp_find_parts(obj);
 }
 
 static int klp_init_object(struct klp_patch *patch, struct klp_object *obj)
@@ -1350,7 +1608,7 @@ int klp_module_coming(struct module *mod)
 	pr_warn("patch '%s' failed for module '%s', refusing to load module '%s'\n",
 		patch->mod->name, obj->mod->name, obj->mod->name);
 	mod->klp_alive = false;
-	obj->mod = NULL;
+	klp_free_object_loaded(obj);
 	klp_cleanup_module_patches_limited(mod, patch);
 	mutex_unlock(&klp_mutex);
 
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..0c9ae1b13963 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -198,6 +198,22 @@ void klp_update_patch_state(struct task_struct *task)
 	preempt_enable_notrace();
 }
 
+static bool klp_addr_in_parts(unsigned long addr, struct klp_parts *parts)
+{
+	unsigned int i;
+
+	if (!parts)
+		return false;
+
+	for (i = 0; i < parts->nr; i++) {
+		if (addr >= parts->part[i].addr &&
+		    addr < parts->part[i].addr + parts->part[i].size)
+			return true;
+	}
+
+	return false;
+}
+
 /*
  * Determine whether the given stack trace includes any references to a
  * to-be-patched or to-be-unpatched function.
@@ -206,6 +222,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 				unsigned int nr_entries)
 {
 	unsigned long func_addr, func_size, address;
+	struct klp_parts *parts;
 	struct klp_ops *ops;
 	int i;
 
@@ -216,6 +233,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 		  */
 		func_addr = (unsigned long)func->new_func;
 		func_size = func->new_size;
+		parts = rcu_dereference_sched(func->new_parts);
 	} else {
 		/*
 		 * Check for the to-be-patched function
@@ -227,6 +245,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 			/* original function */
 			func_addr = (unsigned long)func->old_func;
 			func_size = func->old_size;
+			parts = rcu_dereference_sched(func->old_parts);
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
@@ -234,6 +253,7 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 			prev = list_next_entry(func, stack_node);
 			func_addr = (unsigned long)prev->new_func;
 			func_size = prev->new_size;
+			parts = rcu_dereference_sched(prev->new_parts);
 		}
 	}
 
@@ -242,6 +262,9 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (address >= func_addr && address < func_addr + func_size)
 			return -EAGAIN;
+
+		if (klp_addr_in_parts(address, parts))
+			return -EAGAIN;
 	}
 
 	return 0;
-- 
2.53.1-Meta

