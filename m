Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692928;
	b=vGzQbmK8+9K37ztApMaQSS1tTv8yjuyluVFiacJfsOZTg+NXfPCZW0M95YH4MBaQp0wu
	 yy33mfVaqUtPd4OMf9wVLxSoxCMyI6mw+jv1C5oiO55R08IpA6kT8ek5RCEZLVBpRwCH8
	 SNvqJSmxvbc/ybW7FKsdE6weouDwZURcGL+3bx3DXe9eTJs1uOhEkocgtXGxGJ5w+1bnP
	 83rpGyZasJaAjL6Yp7pqVxOYRxidhR/JCHFREqrSIQgsmbI3MAjjuHSuJ89g4NsVZpBej
	 uuANxGZR5RBJgE/qTedAe1z2Krs4gcrWDljiTaFmaEILSFgCBTEkAl89Za80wJ9FYWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PXrM1h2RSMXgFRuwFnwCnrGhSjy9JcQnC2eV/n2haG8=;
	b=dLH2kCxtAhTZcoJy305mlxG2UIDSHwIAWH3Tx7a+yiLAz1Bzy2CBcCxv8ybFaXPkdbnx
	 DQQwZnXiXXQVhwgkmD1cr4Ba0mR/3u3MnQppgn4SYf0as9T35h+nBLDvEMW+EREmoUn9p
	 SGsZvrcw/vT/eNacKox4YzGt0oBv5DD7ESXwVAE0UZ62Q97FNla2BBV2h/jeE8yVtucsJ
	 k+p4sZ5PVKX/mvOnW4cKjCU/EsxVSDcL7ckFEgh/zS5o7Y4SE7+2WK/ZkmfIODIJoyRAS
	 K2re5iOIyG/69xuYaC3pdJz/RrAz4ygDk9R4X5zn/FhytH4dfKiCHZ2+lQoGH9YE2rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5yfDyGu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26BE606A31D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 01:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5yfDyGu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22A701F00A07;
	Tue,  8 Dec 2026 01:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692927;
	bh=PXrM1h2RSMXgFRuwFnwCnrGhSjy9JcQnC2eV/n2haG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5yfDyGu6uIIO5Ul9LaJR4YQdJ+gADaEQb6mPjuEOzIpR6y2M5yVAq+Q0/Zsl1nDO
	 QDMgpMfdQeuCtUUYuIvmzFrGsPyZh0Le6nXMwAVN2i3iemTV8VPSjPwS8XXLa+GrlF
	 ObSbEk5APX5RSQUv9m2b5Gj9vGYRo96mWHViR+sST8oDXwPwuUy9jR5jAYrTtpfmLl
	 N4QEuLoxDtpT8p9pvs983gRXHPA4LcuZBoX2XqT/oaFAgl5RDjltA8ybUAfKXW6+yi
	 XWnZNae0cJagsSAw9F2qdBb4hgkYsPtj+lZ7Eb2eZ5iDVnWPjqHMOBjZqsTdIOtXNh
	 +eRZJOtTMGBUA==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	Song Liu <song@kernel.org>
Subject: [PATCH 1/2] livepatch: Check .cold parts of functions in the stack check
Date: Mon,  7 Dec 2026 17:21:52 -0800
Message-ID: <20261208012153.999193-2-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208012153.999193-1-song@kernel.org>
References: <20261208012153.999193-1-song@kernel.org>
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

With CONFIG_AUTOFDO_CLANG=y, Clang's machine function splitter
(-fsplit-machine-functions, or -plugin-opt=-split-machine-functions at
the ThinLTO link) moves the blocks that the AutoFDO profile says are
cold out of a function and into a separate "<func>.cold" symbol.  The
function enters its .cold part with a jump, not a call.  When a task
sleeps in a call made from the .cold part, or is preempted there, no
return address on its stack points into <func> itself.

klp_check_stack_func() only checks [func, func + size), and the size
from kallsyms covers the hot part only, so the stack check misses such
a task:

 - When patching, a task in the old <func>.cold is switched even though
   it is still running the old function.  It finishes the old code after
   it was marked patched.

 - When disabling a livepatch, or replacing it atomically, a task in the
   new <func>.cold, in the livepatch module, is switched.  The transition
   completes, the livepatch module can be removed, and the task later
   returns into freed memory.

GCC creates .cold parts as well, for blocks it predicts never run, such
as ones that call a __cold function.

When the object is loaded, look up "<func>.cold" in kallsyms for the old
function, and the same for the new function, using its own symbol name.
Check those ranges in klp_check_stack_func() as well.  Kallsyms doesn't
say which function a .cold part belongs to, so when a static function
name isn't unique within the object, record every "<func>.cold" with
that name.  That can make a transition wait longer than needed, but it
never misses a task.

The ranges are freed together with the rest of what
klp_init_object_loaded() sets up, in klp_free_object_loaded().  When
klp_module_coming() fails, call klp_free_object_loaded() for the object
that failed as well, instead of only clearing obj->mod, so that they
don't leak.

Propeller (CONFIG_PROPELLER_CLANG) can also create "<func>.__part.N"
symbols, which this doesn't cover.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/livepatch.h     |  16 ++++
 kernel/livepatch/core.c       | 143 +++++++++++++++++++++++++++++++++-
 kernel/livepatch/transition.c |  24 ++++++
 3 files changed, 182 insertions(+), 1 deletion(-)

diff --git a/include/linux/livepatch.h b/include/linux/livepatch.h
index 5f74f79c22b4..e38e9c5506ff 100644
--- a/include/linux/livepatch.h
+++ b/include/linux/livepatch.h
@@ -23,6 +23,16 @@
 #define KLP_TRANSITION_UNPATCHED	 0
 #define KLP_TRANSITION_PATCHED		 1
 
+/**
+ * struct klp_cold_part - a "<func>.cold" part split off a function
+ * @addr:	start address
+ * @size:	size
+ */
+struct klp_cold_part {
+	unsigned long addr;
+	unsigned long size;
+};
+
 /**
  * struct klp_func - function structure for live patching
  * @old_name:	name of the function to be patched
@@ -36,6 +46,10 @@
  * @obj:	back pointer to the owning object
  * @old_size:	size of the old function
  * @new_size:	size of the new function
+ * @old_cold:	.cold parts of the old function
+ * @new_cold:	.cold parts of the new function
+ * @old_nr_cold: number of entries in @old_cold
+ * @new_nr_cold: number of entries in @new_cold
  * @nop:        temporary patch to use the original code again; dyn. allocated
  * @patched:	the func has been added to the klp_ops list
  * @transition:	the func is currently being applied or reverted
@@ -75,6 +89,8 @@ struct klp_func {
 	struct list_head stack_node;
 	struct klp_object *obj;
 	unsigned long old_size, new_size;
+	struct klp_cold_part *old_cold, *new_cold;
+	unsigned int old_nr_cold, new_nr_cold;
 	bool nop;
 	bool patched;
 	bool transition;
diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index 517fe427ff92..3000347eca94 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -193,6 +193,135 @@ static int klp_find_object_symbol(const char *objname, const char *name,
 	return -EINVAL;
 }
 
+struct klp_cold_arg {
+	const char *name;
+	struct klp_cold_part *cold;	/* NULL while counting */
+	unsigned int max;
+	unsigned int nr;
+};
+
+static int klp_cold_match_callback(void *data, unsigned long addr)
+{
+	struct klp_cold_arg *args = data;
+
+	if (args->cold) {
+		if (args->nr == args->max)
+			return 1;
+		args->cold[args->nr].addr = addr;
+	}
+	args->nr++;
+
+	return 0;
+}
+
+static int klp_cold_find_callback(void *data, const char *name,
+				  unsigned long addr)
+{
+	struct klp_cold_arg *args = data;
+
+	if (strcmp(args->name, name))
+		return 0;
+
+	return klp_cold_match_callback(data, addr);
+}
+
+static void klp_cold_walk(const char *objname, struct klp_cold_arg *args)
+{
+	if (objname)
+		module_kallsyms_on_each_symbol(objname, klp_cold_find_callback,
+					       args);
+	else
+		kallsyms_on_each_match_symbol(klp_cold_match_callback,
+					      args->name, args);
+}
+
+/*
+ * With CONFIG_AUTOFDO_CLANG, Clang's machine function splitter moves the
+ * blocks that the profile says are cold out of a function and into a
+ * separate "<name>.cold" symbol.  GCC does the same for blocks it predicts
+ * never run, such as ones that call a __cold function.  The function enters
+ * its .cold part with a jump, not a call, so a task sleeping in a call made
+ * from the .cold part has no return address inside the function itself.
+ * The stack check has to cover the .cold part too.
+ *
+ * Kallsyms doesn't say which parent a .cold part belongs to.  When a static
+ * function name isn't unique, this returns every "<name>.cold" in the object.
+ * That can only make a transition wait longer than needed, never miss a task.
+ */
+static int klp_find_cold(const char *objname, const char *name,
+			 struct klp_cold_part **cold, unsigned int *nr_cold)
+{
+	struct klp_cold_arg args = {};
+	unsigned int i;
+	int ret = 0;
+
+	args.name = kasprintf(GFP_KERNEL, "%s.cold", name);
+	if (!args.name)
+		return -ENOMEM;
+
+	klp_cold_walk(objname, &args);
+	if (!args.nr)
+		goto out;
+
+	args.cold = kcalloc(args.nr, sizeof(*args.cold), GFP_KERNEL);
+	if (!args.cold) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	args.max = args.nr;
+	args.nr = 0;
+	klp_cold_walk(objname, &args);
+
+	for (i = 0; i < args.nr; i++) {
+		if (!kallsyms_lookup_size_offset(args.cold[i].addr,
+						 &args.cold[i].size, NULL)) {
+			pr_err("kallsyms size lookup failed for '%s'\n",
+			       args.name);
+			kfree(args.cold);
+			ret = -ENOENT;
+			goto out;
+		}
+	}
+
+	*cold = args.cold;
+	*nr_cold = args.nr;
+out:
+	kfree(args.name);
+	return ret;
+}
+
+static int klp_find_new_cold(struct klp_object *obj, struct klp_func *func)
+{
+	char name[KSYM_NAME_LEN];
+	char *modname;
+
+	/* A nop's new function is the old one. */
+	if (func->nop)
+		return klp_find_cold(obj->name, func->old_name,
+				     &func->new_cold, &func->new_nr_cold);
+
+	/* The new function's own name, which needn't be old_name. */
+	if (!kallsyms_lookup((unsigned long)func->new_func, NULL, NULL,
+			     &modname, name)) {
+		pr_err("kallsyms lookup failed for '%s' replacement\n",
+		       func->old_name);
+		return -ENOENT;
+	}
+
+	return klp_find_cold(modname, name, &func->new_cold,
+			     &func->new_nr_cold);
+}
+
+static void klp_free_cold(struct klp_func *func)
+{
+	kfree(func->old_cold);
+	kfree(func->new_cold);
+	func->old_cold = NULL;
+	func->new_cold = NULL;
+	func->old_nr_cold = 0;
+	func->new_nr_cold = 0;
+}
+
 static int klp_resolve_symbols(Elf_Shdr *sechdrs, const char *strtab,
 			       unsigned int symndx, Elf_Shdr *relasec,
 			       const char *sec_objname)
@@ -671,6 +800,8 @@ static void klp_kobj_release_func(struct kobject *kobj)
 	func = container_of(kobj, struct klp_func, kobj);
 	obj = func->obj;
 
+	klp_free_cold(func);
+
 	if (func->nop)
 		klp_free_func_nop(func);
 	kobject_put(&obj->kobj);
@@ -703,6 +834,7 @@ static void klp_free_object_loaded(struct klp_object *obj)
 
 	klp_for_each_func(obj, func) {
 		func->old_func = NULL;
+		klp_free_cold(func);
 
 		if (func->nop)
 			func->new_func = NULL;
@@ -899,6 +1031,11 @@ static int klp_init_object_loaded(struct klp_patch *patch,
 			return -ENOENT;
 		}
 
+		ret = klp_find_cold(obj->name, func->old_name,
+				    &func->old_cold, &func->old_nr_cold);
+		if (ret)
+			return ret;
+
 		if (func->nop)
 			func->new_func = func->old_func;
 
@@ -909,6 +1046,10 @@ static int klp_init_object_loaded(struct klp_patch *patch,
 			       func->old_name);
 			return -ENOENT;
 		}
+
+		ret = klp_find_new_cold(obj, func);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
@@ -1350,7 +1491,7 @@ int klp_module_coming(struct module *mod)
 	pr_warn("patch '%s' failed for module '%s', refusing to load module '%s'\n",
 		patch->mod->name, obj->mod->name, obj->mod->name);
 	mod->klp_alive = false;
-	obj->mod = NULL;
+	klp_free_object_loaded(obj);
 	klp_cleanup_module_patches_limited(mod, patch);
 	mutex_unlock(&klp_mutex);
 
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..4f209ef32d20 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -198,6 +198,19 @@ void klp_update_patch_state(struct task_struct *task)
 	preempt_enable_notrace();
 }
 
+static bool klp_addr_in_cold(unsigned long addr, struct klp_cold_part *cold,
+			     unsigned int nr_cold)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr_cold; i++) {
+		if (addr >= cold[i].addr && addr < cold[i].addr + cold[i].size)
+			return true;
+	}
+
+	return false;
+}
+
 /*
  * Determine whether the given stack trace includes any references to a
  * to-be-patched or to-be-unpatched function.
@@ -206,6 +219,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 				unsigned int nr_entries)
 {
 	unsigned long func_addr, func_size, address;
+	struct klp_cold_part *cold;
+	unsigned int nr_cold;
 	struct klp_ops *ops;
 	int i;
 
@@ -216,6 +231,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 		  */
 		func_addr = (unsigned long)func->new_func;
 		func_size = func->new_size;
+		cold = func->new_cold;
+		nr_cold = func->new_nr_cold;
 	} else {
 		/*
 		 * Check for the to-be-patched function
@@ -227,6 +244,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 			/* original function */
 			func_addr = (unsigned long)func->old_func;
 			func_size = func->old_size;
+			cold = func->old_cold;
+			nr_cold = func->old_nr_cold;
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
@@ -234,6 +253,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 			prev = list_next_entry(func, stack_node);
 			func_addr = (unsigned long)prev->new_func;
 			func_size = prev->new_size;
+			cold = prev->new_cold;
+			nr_cold = prev->new_nr_cold;
 		}
 	}
 
@@ -242,6 +263,9 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (address >= func_addr && address < func_addr + func_size)
 			return -EAGAIN;
+
+		if (klp_addr_in_cold(address, cold, nr_cold))
+			return -EAGAIN;
 	}
 
 	return 0;
-- 
2.53.1-Meta

