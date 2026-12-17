Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467053;
	b=L/siQ5Ou0I7v8Yc6UNZmLbjSzamPew6/EowYH/S02UVE6SDFGDUpS9+gQCJ4BbdLB5i6
	 k+jhE8sutS3iKVNCheRGTpBiPHr5GgOU1xxQ9rFLsu5R0wvpmUHTG9UBcxYwXAJgpN7FQ
	 c1GP0/6i7zxZyo9pWT+2NUUjW4Izzx5DPZXkYLGholexNICUb/D5nXxo66KeUTrp0e7GV
	 hrNEzJp/PuhWHdJJVSi0HuJjeX2tv8laWeGBIP8/FELND7wwqE3fguCOGpY14n2UkrCni
	 I7VCphKbL/H5rtsAJDBN2X4ouZIxwn7qrnuRnEHnhzqQ8AD9U/n66TxeTbVQi2aZI4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xdIaJZTj5Mchro+mIaRJlv8lO1LqBDYC/YDLl+jYp0M=;
	b=Kv2rmFOp1N0oRA+3pDtdFdg+RIt2CS8oPdUEPCZMnT+zFrksdr8Y5xKRcTI5clcp1UuB
	 RAaDFwgixiAgNmNtr3PhZEt74RxwnqepiIKZNY088Daei8J77jyqbw2c/Ybc7Z0akS4MO
	 89nEya5xjKlELUmQrk7glcvctktE/WAgPO95oeWtsFi04ObF/xvetvx40MDheUASe0/yv
	 Vx+Vi2ZtErkiNt60pmaNltdKfVPK8Ll9TSv/CPlcV0aayMhBC32mE0yjeNlws1LQMr+UE
	 /RmXgivokf0rQGyA6VfX6WzFnOzTrSyhtADEyPv/DlaLLuO4hE9m46X9jdZOpD86dXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4IZRhBG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52499606A31D;
	Thu, 17 Dec 2026 00:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4IZRhBG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC98B1F01564;
	Thu, 17 Dec 2026 00:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467052;
	bh=xdIaJZTj5Mchro+mIaRJlv8lO1LqBDYC/YDLl+jYp0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g4IZRhBGhApiD+CeqGE3OT5lsaT1M6OQOuKuMDWRUqT8Pt4U4eBFKJ+j1Y2n2XwL4
	 +Vp+CxBDVRKWKAvXu5nSbKB8XXD2A4bLWvs2RT2FMEAMKhurd05XebPlM6CJ7b3I+s
	 q6PZ2AXq2fBLUoOwvmcBALWRKt1mxl/8aVCwTzU9ZyxZk/NumX6cQoKCoBDM9n0SyO
	 8wDVbQgWpLzp6aemLqyizgIiZEOsj2jnYxbDWuy9kdc1CshBK1Ap9ioMYhkyRl4Rvk
	 DfPcDVQu08boVz9B8J+67RQqsZVqF24TO9YDoDgSnZGLE3xPjWsDkJnIo5HHSs6s2Y
	 xa1aGNg7rAbmA==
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
Subject: [PATCH v4 4/5] objtool/klp: Add stack_only functions for .cold parts
Date: Wed, 16 Dec 2026 16:23:43 -0800
Message-ID: <20261217002344.3758609-5-song@kernel.org>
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

GCC on x86, and Clang with CONFIG_AUTOFDO_CLANG=y, move the cold blocks
of a function into a separate "<func>.cold" symbol, which the function
enters with a jump.  While a task sleeps in a call made from the .cold
part, no return address on its stack points into <func> itself, so the
livepatch stack check misses it:

 - When patching, a task still running the old function in its .cold
   part is switched to the new one.

 - When unpatching, a task in the .cold part of the new function is
   switched, and the livepatch module can be removed under it.

objtool already links each .cold part to its function, and klp-diff
always takes the .cold part along with a changed function.  For each
changed function whose original or patched version has a .cold part,
add a stack_only function, with the original .cold part as old_name and
the new one as new_func, so that the transition waits for tasks in
them.  Add stack_only to struct klp_func_ext, and copy it in
scripts/livepatch/init.c.

objtool knows a single .cold part per function, so this doesn't cover
the "<func>.__part.<N>" parts of CONFIG_PROPELLER_CLANG=y.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/livepatch_external.h       |   1 +
 scripts/livepatch/init.c                 |   1 +
 tools/include/linux/livepatch_external.h |   1 +
 tools/objtool/klp-diff.c                 | 117 ++++++++++++++++++-----
 4 files changed, 94 insertions(+), 26 deletions(-)

diff --git a/include/linux/livepatch_external.h b/include/linux/livepatch_external.h
index 138af19b0f5c..348127535bd9 100644
--- a/include/linux/livepatch_external.h
+++ b/include/linux/livepatch_external.h
@@ -64,6 +64,7 @@ struct klp_func_ext {
 	const char *old_name;
 	void *new_func;
 	unsigned long sympos;
+	bool stack_only;
 };
 
 struct klp_object_ext {
diff --git a/scripts/livepatch/init.c b/scripts/livepatch/init.c
index 16aff8f736eb..e18d80813355 100644
--- a/scripts/livepatch/init.c
+++ b/scripts/livepatch/init.c
@@ -59,6 +59,7 @@ static int __init livepatch_mod_init(void)
 			funcs[j].old_name   = funcs_ext[j].old_name;
 			funcs[j].new_func   = funcs_ext[j].new_func;
 			funcs[j].old_sympos = funcs_ext[j].sympos;
+			funcs[j].stack_only = funcs_ext[j].stack_only;
 		}
 
 		obj->name = obj_ext->name;
diff --git a/tools/include/linux/livepatch_external.h b/tools/include/linux/livepatch_external.h
index 138af19b0f5c..348127535bd9 100644
--- a/tools/include/linux/livepatch_external.h
+++ b/tools/include/linux/livepatch_external.h
@@ -64,6 +64,7 @@ struct klp_func_ext {
 	const char *old_name;
 	void *new_func;
 	unsigned long sympos;
+	bool stack_only;
 };
 
 struct klp_object_ext {
diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 34da55e45609..625688cb3e75 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1990,6 +1990,62 @@ static int clone_special_sections(struct elfs *e)
  * sections provided as input to the patch module's init code for building the
  * klp_patch, klp_object and klp_func structs for the livepatch API.
  */
+/*
+ * Add a klp_func_ext.  @old_sym, the function in the original object, and
+ * @new_sym, the function in the output object, may be NULL for a stack_only
+ * one.
+ */
+static int create_klp_func(struct elfs *e, struct section *funcs_sec,
+			   struct section *str_sec, struct symbol *str_sym,
+			   unsigned int nr_funcs, struct symbol *old_sym,
+			   struct symbol *new_sym, bool stack_only)
+{
+	unsigned long offset = nr_funcs * sizeof(struct klp_func_ext);
+	unsigned long sympos = 0;
+	void *func_data;
+	s64 addend;
+
+	/* allocate klp_func_ext */
+	func_data = elf_add_data(e->out, funcs_sec, NULL, sizeof(struct klp_func_ext));
+	if (!func_data)
+		return -1;
+
+	if (old_sym) {
+		/* klp_func_ext.old_name */
+		addend = elf_add_string(e->out, str_sec, old_sym->name);
+		if (addend == -1)
+			return -1;
+
+		if (!elf_create_reloc(e->out, funcs_sec,
+				      offset + offsetof(struct klp_func_ext, old_name),
+				      str_sym, addend, R_ABS64))
+			return -1;
+
+		sympos = klp_find_sympos(e->orig, old_sym);
+		if (sympos == ULONG_MAX)
+			return -1;
+	}
+
+	/* klp_func_ext.new_func */
+	if (new_sym &&
+	    !elf_create_reloc(e->out, funcs_sec,
+			      offset + offsetof(struct klp_func_ext, new_func),
+			      new_sym, 0, R_ABS64))
+		return -1;
+
+	/* klp_func_ext.sympos */
+	BUILD_BUG_ON(sizeof(sympos) != sizeof_field(struct klp_func_ext, sympos));
+	memcpy(func_data + offsetof(struct klp_func_ext, sympos), &sympos,
+	       sizeof_field(struct klp_func_ext, sympos));
+
+	/* klp_func_ext.stack_only */
+	BUILD_BUG_ON(sizeof(stack_only) != sizeof_field(struct klp_func_ext, stack_only));
+	memcpy(func_data + offsetof(struct klp_func_ext, stack_only), &stack_only,
+	       sizeof_field(struct klp_func_ext, stack_only));
+
+	return 0;
+}
+
 static int create_klp_sections(struct elfs *e)
 {
 	size_t obj_size  = sizeof(struct klp_object_ext);
@@ -2054,42 +2110,51 @@ static int create_klp_sections(struct elfs *e)
 		return -1;
 
 	for_each_sym(e->out, sym) {
-		unsigned long offset = nr_funcs * func_size;
-		unsigned long sympos;
-		void *func_data;
-
 		if (!is_func_sym(sym) || is_cold_func(sym) ||
 		    !sym->clone || !sym->clone->changed)
 			continue;
 
-		/* allocate klp_func_ext */
-		func_data = elf_add_data(e->out, funcs_sec, NULL, func_size);
-		if (!func_data)
+		if (create_klp_func(e, funcs_sec, str_sec, str_sym, nr_funcs,
+				    sym->clone->twin, sym, false))
 			return -1;
 
-		/* klp_func_ext.old_name */
-		addend = elf_add_string(e->out, str_sec, sym->clone->twin->name);
-		if (addend == -1)
-			return -1;
+		nr_funcs++;
+	}
 
-		if (!elf_create_reloc(e->out, funcs_sec,
-				      offset + offsetof(struct klp_func_ext, old_name),
-				      str_sym, addend, R_ABS64))
-			return -1;
+	/*
+	 * A function enters its .cold part with a jump, so while a task sleeps
+	 * in a call made from it, no return address points into the function
+	 * itself.  Add a stack_only function, so that the transition waits for
+	 * tasks in the .cold part of the original function when patching, and
+	 * in the .cold part of the new function when unpatching.
+	 */
+	for_each_sym(e->out, sym) {
+		struct symbol *patched_sym, *orig_sym, *old_cold, *new_cold;
 
-		/* klp_func_ext.new_func */
-		if (!elf_create_reloc(e->out, funcs_sec,
-				      offset + offsetof(struct klp_func_ext, new_func),
-				      sym, 0, R_ABS64))
-			return -1;
+		if (!is_func_sym(sym) || is_cold_func(sym) ||
+		    !sym->clone || !sym->clone->changed)
+			continue;
 
-		/* klp_func_ext.sympos */
-		BUILD_BUG_ON(sizeof(sympos) != sizeof_field(struct klp_func_ext, sympos));
-		sympos = klp_find_sympos(e->orig, sym->clone->twin);
-		if (sympos == ULONG_MAX)
+		patched_sym = sym->clone;
+		orig_sym = patched_sym->twin;
+
+		old_cold = orig_sym->cfunc != orig_sym ? orig_sym->cfunc : NULL;
+
+		new_cold = NULL;
+		if (patched_sym->cfunc != patched_sym) {
+			new_cold = patched_sym->cfunc->clone;
+			if (!new_cold) {
+				ERROR("%s: .cold part wasn't included", sym->name);
+				return -1;
+			}
+		}
+
+		if (!old_cold && !new_cold)
+			continue;
+
+		if (create_klp_func(e, funcs_sec, str_sec, str_sym, nr_funcs,
+				    old_cold, new_cold, true))
 			return -1;
-		memcpy(func_data + offsetof(struct klp_func_ext, sympos), &sympos,
-		       sizeof_field(struct klp_func_ext, sympos));
 
 		nr_funcs++;
 	}
-- 
2.53.1-Meta

