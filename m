Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712845;
	b=NVsQvxCc/iJY9RzTLuJHjwYF597hO9rnd2gcaVkbJsXzkb9jBi6ppOweiK9unWivJKWH
	 GS7ujTTN1ndVdIyxpi6n+Hck+CIGIkO3LVA9goD8Z5cok14CHRCcZUL9bq4UGizGM7laO
	 aNPjY7Zj8nYn8tcEaVGURywI/x6plqfXEW45YrQfQLtzR2kCxAtfeY+/li0E56QJvN26o
	 vakHn5mVPSyZ/+spxA+6BuvEIqTY6Pq3qzbBopC+4GgKX7iPNZQR5GI+h4jqlMdfJ37KS
	 xnIRQ7wxMd71QPrlM5FqrIG3hyAC6P3z/44o37tHw4HF/Gb8ESMOcQm9sW8ownRzIag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712845;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pDL2a9NEIqHVW3Q4apvk/KhbgSJjb9jGO608Rpo1Vl4=;
	b=q7kNzKqjk1Id2rdMdLvZrcfvcpKNOoZx5T+1AI8wQ/tlaXyxJk9xyayMUF0g8+GKRM0E
	 qUCgGBLCbZAvkF+56xXvpmAWWBFGyK1FufDoVNKKtXi8KzHWLDSir4kOmSCscfyFejdbJ
	 0t1/BkFOBIWDwRJ25MIKorHuHvR88mZJ3jawGu9F5vyG10rUmKh8rrdD30VIimYY/u7RU
	 aOQA7lI6JCdekS2nzoXljl4TRGrmntWvLQSiomMbAa+qy+3kY9C4DzSzEaM4EEoFJHwEt
	 Zzexw8Jh6L0FZx1Y4VO/CJIoOObKV0X1gKgADRb8s+OSf+gkLibY9FHuMNMf0hBapzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e9k0wXbA;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516C7606A680;
	Tue,  8 Dec 2026 06:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 516C7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=e9k0wXbA
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712841; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pDL2a9NEIqHVW3Q4apvk/KhbgSJjb9jGO608Rpo1Vl4=;
	b=e9k0wXbA0ZE76/peeOGx6TxR7NQUzCQumTnwZIDVUZW6NihGEUiGSfSsTG0fcEpcsOmJp/+csYU9vjmP8r8cfzSULZqZbaGISfZreubkMVZtnLUojnPuA237U48/de/a/ld5ZdA/ifWX+K+WJTVZpFlcI+LhQPinrK69WZPA250=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R371e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJUn_1796712839;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJUn_1796712839 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:54:00 +0800
From: Shuai Xue <xueshuai@linux.alibaba.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Song Shuai <suagrfillet@gmail.com>,
	Marcos Paulo de Souza <mpdesouza@suse.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	linux-riscv@lists.infradead.org,
	live-patching@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 09/13] riscv: module: support late livepatch relocations
Date: Tue,  8 Dec 2026 14:53:19 +0800
Message-ID: <20261208065323.35358-10-xueshuai@linux.alibaba.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
References: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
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

When livepatch applies module-specific .klp.rela.<module>.* relocations
during klp_enable_patch() or klp_module_coming(), the livepatch module has
already passed complete_formation() and free_copy():

  1. Under CONFIG_STRICT_MODULE_RWX, module text (.text, .plt) is mapped
     ROX and rodata (.rodata, .got, .got.plt) is mapped RO, so direct
     stores in apply_relocate_add(), module_emit_got_entry(), and
     module_emit_plt_entry() trigger a kernel store page fault and lack
     an instruction cache flush.

  2. module_frob_arch_sections() caches raw Elf_Shdr pointers into the
     temporary info->sechdrs buffer in mod->arch.{plt,got,got_plt}.shdr,
     which free_copy() frees via vfree().  Late GOT/PLT emission
     dereferences these freed pointers (use-after-free).

  3. Unloading and reloading a target module at a new address re-applies
     the same .klp.rela.<module>.* section; without clearing and reusing
     GOT/PLT slots, num_entries grows past max_entries and hits BUG_ON().

Fix all three issues so RISC-V supports late livepatch relocations:

  * Store section indices (shndx) instead of Elf_Shdr pointers in
    struct mod_section and pass sechdrs into module_emit_{got,plt}_entry()
    (matching arm64 and loongarch), so late relocations resolve section
    addresses from mod->klp_info->sechdrs.
  * Route module memory writes through riscv_module_write(), which uses
    memcpy() while mod->state == MODULE_STATE_UNFORMED and falls back to
    patch_insn_write() under text_mutex for formed modules, followed by
    flush_icache_all() at the end of apply_relocate_add().
  * Implement clear_relocate_add() to zero GOT/GOT.PLT slots belonging
    to an unloading target module, and allow module_emit_{got,plt}_entry()
    to reuse cleared slots instead of exhausting max_entries.

Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/include/asm/module.h     |  38 +++-
 arch/riscv/kernel/module-sections.c | 139 +++++++++----
 arch/riscv/kernel/module.c          | 292 +++++++++++++++++++---------
 3 files changed, 327 insertions(+), 142 deletions(-)

diff --git a/arch/riscv/include/asm/module.h b/arch/riscv/include/asm/module.h
index 0f3baaa6a9a85..dffe7eb019c6f 100644
--- a/arch/riscv/include/asm/module.h
+++ b/arch/riscv/include/asm/module.h
@@ -8,12 +8,18 @@
 #include <linux/elf.h>
 
 struct module;
-unsigned long module_emit_got_entry(struct module *mod, unsigned long val);
-unsigned long module_emit_plt_entry(struct module *mod, unsigned long val);
-
+int riscv_module_write(struct module *me, void *dst, const void *src, size_t len);
+unsigned long module_emit_got_entry(struct module *mod, Elf_Shdr *sechdrs,
+				    unsigned long val);
+unsigned long module_emit_plt_entry(struct module *mod, Elf_Shdr *sechdrs,
+				    unsigned long val);
 #ifdef CONFIG_MODULE_SECTIONS
+void module_clear_got_entry(struct module *mod, Elf_Shdr *sechdrs,
+			    unsigned long val);
+void module_clear_plt_entry(struct module *mod, Elf_Shdr *sechdrs,
+			    unsigned long val);
 struct mod_section {
-	Elf_Shdr *shdr;
+	unsigned int shndx;
 	int num_entries;
 	int max_entries;
 };
@@ -34,9 +40,10 @@ static inline struct got_entry emit_got_entry(unsigned long val)
 }
 
 static inline struct got_entry *get_got_entry(unsigned long val,
+					      const Elf_Shdr *sechdrs,
 					      const struct mod_section *sec)
 {
-	struct got_entry *got = (struct got_entry *)(sec->shdr->sh_addr);
+	struct got_entry *got = (struct got_entry *)sechdrs[sec->shndx].sh_addr;
 	int i;
 	for (i = 0; i < sec->num_entries; i++) {
 		if (got[i].symbol_addr == val)
@@ -87,9 +94,11 @@ static inline struct plt_entry emit_plt_entry(unsigned long val,
 	};
 }
 
-static inline int get_got_plt_idx(unsigned long val, const struct mod_section *sec)
+static inline int get_got_plt_idx(unsigned long val,
+				  const Elf_Shdr *sechdrs,
+				  const struct mod_section *sec)
 {
-	struct got_entry *got_plt = (struct got_entry *)sec->shdr->sh_addr;
+	struct got_entry *got_plt = (struct got_entry *)sechdrs[sec->shndx].sh_addr;
 	int i;
 	for (i = 0; i < sec->num_entries; i++) {
 		if (got_plt[i].symbol_addr == val)
@@ -99,17 +108,28 @@ static inline int get_got_plt_idx(unsigned long val, const struct mod_section *s
 }
 
 static inline struct plt_entry *get_plt_entry(unsigned long val,
+					      const Elf_Shdr *sechdrs,
 					      const struct mod_section *sec_plt,
 					      const struct mod_section *sec_got_plt)
 {
-	struct plt_entry *plt = (struct plt_entry *)sec_plt->shdr->sh_addr;
-	int got_plt_idx = get_got_plt_idx(val, sec_got_plt);
+	struct plt_entry *plt = (struct plt_entry *)sechdrs[sec_plt->shndx].sh_addr;
+	int got_plt_idx = get_got_plt_idx(val, sechdrs, sec_got_plt);
 	if (got_plt_idx >= 0)
 		return plt + got_plt_idx;
 	else
 		return NULL;
 }
 
+#else
+static inline void module_clear_got_entry(struct module *mod, Elf_Shdr *sechdrs,
+					  unsigned long val)
+{
+}
+
+static inline void module_clear_plt_entry(struct module *mod, Elf_Shdr *sechdrs,
+					  unsigned long val)
+{
+}
 #endif /* CONFIG_MODULE_SECTIONS */
 
 static inline const Elf_Shdr *find_section(const Elf_Ehdr *hdr,
diff --git a/arch/riscv/kernel/module-sections.c b/arch/riscv/kernel/module-sections.c
index b3b11b7f7ed95..f1ff847783738 100644
--- a/arch/riscv/kernel/module-sections.c
+++ b/arch/riscv/kernel/module-sections.c
@@ -11,51 +11,107 @@
 #include <linux/moduleloader.h>
 #include <linux/sort.h>
 
-unsigned long module_emit_got_entry(struct module *mod, unsigned long val)
+unsigned long module_emit_got_entry(struct module *mod, Elf_Shdr *sechdrs,
+				    unsigned long val)
 {
 	struct mod_section *got_sec = &mod->arch.got;
-	int i = got_sec->num_entries;
-	struct got_entry *got = get_got_entry(val, got_sec);
+	struct got_entry *got = get_got_entry(val, sechdrs, got_sec);
+	struct got_entry entry;
+	int i;
 
 	if (got)
 		return (unsigned long)got;
 
-	/* There is no duplicate entry, create a new one */
-	got = (struct got_entry *)got_sec->shdr->sh_addr;
-	got[i] = emit_got_entry(val);
+	/* There is no duplicate entry, reuse a cleared slot or allocate a new one */
+	got = (struct got_entry *)sechdrs[got_sec->shndx].sh_addr;
+	for (i = 0; i < got_sec->num_entries; i++) {
+		if (!got[i].symbol_addr)
+			break;
+	}
+
+	if (i == got_sec->num_entries &&
+	    WARN_ON_ONCE(i >= got_sec->max_entries))
+		return 0;
 
-	got_sec->num_entries++;
-	BUG_ON(got_sec->num_entries > got_sec->max_entries);
+	entry = emit_got_entry(val);
+	if (riscv_module_write(mod, &got[i], &entry, sizeof(entry)))
+		return 0;
+
+	if (i == got_sec->num_entries)
+		got_sec->num_entries++;
 
 	return (unsigned long)&got[i];
 }
 
-unsigned long module_emit_plt_entry(struct module *mod, unsigned long val)
+void module_clear_got_entry(struct module *mod, Elf_Shdr *sechdrs,
+			    unsigned long val)
+{
+	struct mod_section *got_sec = &mod->arch.got;
+	struct got_entry *got = get_got_entry(val, sechdrs, got_sec);
+	struct got_entry zero = { 0 };
+
+	if (got)
+		riscv_module_write(mod, got, &zero, sizeof(zero));
+}
+
+unsigned long module_emit_plt_entry(struct module *mod, Elf_Shdr *sechdrs,
+				    unsigned long val)
 {
 	struct mod_section *got_plt_sec = &mod->arch.got_plt;
 	struct got_entry *got_plt;
+	struct got_entry got_entry;
 	struct mod_section *plt_sec = &mod->arch.plt;
-	struct plt_entry *plt = get_plt_entry(val, plt_sec, got_plt_sec);
-	int i = plt_sec->num_entries;
+	struct plt_entry *plt = get_plt_entry(val, sechdrs, plt_sec, got_plt_sec);
+	struct plt_entry plt_entry;
+	int i;
 
 	if (plt)
 		return (unsigned long)plt;
 
-	/* There is no duplicate entry, create a new one */
-	got_plt = (struct got_entry *)got_plt_sec->shdr->sh_addr;
-	got_plt[i] = emit_got_entry(val);
-	plt = (struct plt_entry *)plt_sec->shdr->sh_addr;
-	plt[i] = emit_plt_entry(val,
-				(unsigned long)&plt[i],
-				(unsigned long)&got_plt[i]);
+	/* There is no duplicate entry, reuse a cleared slot or allocate a new one */
+	got_plt = (struct got_entry *)sechdrs[got_plt_sec->shndx].sh_addr;
+	plt = (struct plt_entry *)sechdrs[plt_sec->shndx].sh_addr;
+	for (i = 0; i < plt_sec->num_entries; i++) {
+		if (!got_plt[i].symbol_addr)
+			break;
+	}
+
+	if (i == plt_sec->num_entries &&
+	    WARN_ON_ONCE(i >= plt_sec->max_entries))
+		return 0;
 
-	plt_sec->num_entries++;
-	got_plt_sec->num_entries++;
-	BUG_ON(plt_sec->num_entries > plt_sec->max_entries);
+	got_entry = emit_got_entry(val);
+	if (riscv_module_write(mod, &got_plt[i], &got_entry, sizeof(got_entry)))
+		return 0;
+
+	plt_entry = emit_plt_entry(val,
+				   (unsigned long)&plt[i],
+				   (unsigned long)&got_plt[i]);
+	if (riscv_module_write(mod, &plt[i], &plt_entry, sizeof(plt_entry)))
+		return 0;
+
+	if (i == plt_sec->num_entries) {
+		plt_sec->num_entries++;
+		got_plt_sec->num_entries++;
+	}
 
 	return (unsigned long)&plt[i];
 }
 
+void module_clear_plt_entry(struct module *mod, Elf_Shdr *sechdrs,
+			    unsigned long val)
+{
+	struct mod_section *got_plt_sec = &mod->arch.got_plt;
+	int idx = get_got_plt_idx(val, sechdrs, got_plt_sec);
+	struct got_entry *got_plt;
+	struct got_entry zero = { 0 };
+
+	if (idx >= 0) {
+		got_plt = (struct got_entry *)sechdrs[got_plt_sec->shndx].sh_addr;
+		riscv_module_write(mod, &got_plt[idx], &zero, sizeof(zero));
+	}
+}
+
 static int cmp_rela(const void *a, const void *b)
 {
 	const Elf_Rela *x = a, *y = b;
@@ -121,27 +177,29 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
 	size_t scratch_size = 0;
 	int i;
 
+	Elf_Shdr *plt_sec, *got_sec, *got_plt_sec;
+
 	/*
 	 * Find the empty .got and .plt sections.
 	 */
 	for (i = 0; i < ehdr->e_shnum; i++) {
 		if (!strcmp(secstrings + sechdrs[i].sh_name, ".plt"))
-			mod->arch.plt.shdr = sechdrs + i;
+			mod->arch.plt.shndx = i;
 		else if (!strcmp(secstrings + sechdrs[i].sh_name, ".got"))
-			mod->arch.got.shdr = sechdrs + i;
+			mod->arch.got.shndx = i;
 		else if (!strcmp(secstrings + sechdrs[i].sh_name, ".got.plt"))
-			mod->arch.got_plt.shdr = sechdrs + i;
+			mod->arch.got_plt.shndx = i;
 	}
 
-	if (!mod->arch.plt.shdr) {
+	if (!mod->arch.plt.shndx) {
 		pr_err("%s: module PLT section(s) missing\n", mod->name);
 		return -ENOEXEC;
 	}
-	if (!mod->arch.got.shdr) {
+	if (!mod->arch.got.shndx) {
 		pr_err("%s: module GOT section(s) missing\n", mod->name);
 		return -ENOEXEC;
 	}
-	if (!mod->arch.got_plt.shdr) {
+	if (!mod->arch.got_plt.shndx) {
 		pr_err("%s: module GOT.PLT section(s) missing\n", mod->name);
 		return -ENOEXEC;
 	}
@@ -187,24 +245,27 @@ int module_frob_arch_sections(Elf_Ehdr *ehdr, Elf_Shdr *sechdrs,
 		kvfree(scratch);
 	}
 
-	mod->arch.plt.shdr->sh_type = SHT_NOBITS;
-	mod->arch.plt.shdr->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
-	mod->arch.plt.shdr->sh_addralign = L1_CACHE_BYTES;
-	mod->arch.plt.shdr->sh_size = (num_plts + 1) * sizeof(struct plt_entry);
+	plt_sec = sechdrs + mod->arch.plt.shndx;
+	plt_sec->sh_type = SHT_NOBITS;
+	plt_sec->sh_flags = SHF_EXECINSTR | SHF_ALLOC;
+	plt_sec->sh_addralign = L1_CACHE_BYTES;
+	plt_sec->sh_size = (num_plts + 1) * sizeof(struct plt_entry);
 	mod->arch.plt.num_entries = 0;
 	mod->arch.plt.max_entries = num_plts;
 
-	mod->arch.got.shdr->sh_type = SHT_NOBITS;
-	mod->arch.got.shdr->sh_flags = SHF_ALLOC;
-	mod->arch.got.shdr->sh_addralign = L1_CACHE_BYTES;
-	mod->arch.got.shdr->sh_size = (num_gots + 1) * sizeof(struct got_entry);
+	got_sec = sechdrs + mod->arch.got.shndx;
+	got_sec->sh_type = SHT_NOBITS;
+	got_sec->sh_flags = SHF_ALLOC;
+	got_sec->sh_addralign = L1_CACHE_BYTES;
+	got_sec->sh_size = (num_gots + 1) * sizeof(struct got_entry);
 	mod->arch.got.num_entries = 0;
 	mod->arch.got.max_entries = num_gots;
 
-	mod->arch.got_plt.shdr->sh_type = SHT_NOBITS;
-	mod->arch.got_plt.shdr->sh_flags = SHF_ALLOC;
-	mod->arch.got_plt.shdr->sh_addralign = L1_CACHE_BYTES;
-	mod->arch.got_plt.shdr->sh_size = (num_plts + 1) * sizeof(struct got_entry);
+	got_plt_sec = sechdrs + mod->arch.got_plt.shndx;
+	got_plt_sec->sh_type = SHT_NOBITS;
+	got_plt_sec->sh_flags = SHF_ALLOC;
+	got_plt_sec->sh_addralign = L1_CACHE_BYTES;
+	got_plt_sec->sh_size = (num_plts + 1) * sizeof(struct got_entry);
 	mod->arch.got_plt.num_entries = 0;
 	mod->arch.got_plt.max_entries = num_plts;
 	return 0;
diff --git a/arch/riscv/kernel/module.c b/arch/riscv/kernel/module.c
index 5ac3f2cd55bc1..a3889950c1a61 100644
--- a/arch/riscv/kernel/module.c
+++ b/arch/riscv/kernel/module.c
@@ -13,7 +13,10 @@
 #include <linux/moduleloader.h>
 #include <linux/sizes.h>
 #include <linux/pgtable.h>
+#include <linux/memory.h>
 #include <asm/alternative.h>
+#include <asm/cacheflush.h>
+#include <asm/text-patching.h>
 #include <asm/sections.h>
 
 struct used_bucket {
@@ -34,7 +37,8 @@ struct relocation_entry {
 };
 
 struct relocation_handlers {
-	int (*reloc_handler)(struct module *me, void *location, Elf_Addr v);
+	int (*reloc_handler)(struct module *me, Elf_Shdr *sechdrs,
+			     void *location, Elf_Addr v);
 	int (*accumulate_handler)(struct module *me, void *location,
 				  long buffer);
 };
@@ -52,49 +56,69 @@ static bool riscv_insn_valid_32bit_offset(ptrdiff_t val)
 #endif
 }
 
-static int riscv_insn_rmw(void *location, u32 keep, u32 set)
+int riscv_module_write(struct module *me, void *dst, const void *src, size_t len)
+{
+	int ret;
+
+	if (me->state == MODULE_STATE_UNFORMED) {
+		memcpy(dst, src, len);
+		return 0;
+	}
+
+	mutex_lock(&text_mutex);
+	ret = patch_insn_write(dst, src, len);
+	mutex_unlock(&text_mutex);
+
+	return ret;
+}
+
+static int riscv_insn_rmw(struct module *me, void *location, u32 keep, u32 set)
 {
 	__le16 *parcel = location;
+	__le16 new_parcel[2];
 	u32 insn = (u32)le16_to_cpu(parcel[0]) | (u32)le16_to_cpu(parcel[1]) << 16;
 
 	insn &= keep;
 	insn |= set;
 
-	parcel[0] = cpu_to_le16(insn);
-	parcel[1] = cpu_to_le16(insn >> 16);
-	return 0;
+	new_parcel[0] = cpu_to_le16(insn);
+	new_parcel[1] = cpu_to_le16(insn >> 16);
+	return riscv_module_write(me, location, new_parcel, sizeof(new_parcel));
 }
 
-static int riscv_insn_rvc_rmw(void *location, u16 keep, u16 set)
+static int riscv_insn_rvc_rmw(struct module *me, void *location, u16 keep, u16 set)
 {
 	__le16 *parcel = location;
+	__le16 new_parcel;
 	u16 insn = le16_to_cpu(*parcel);
 
 	insn &= keep;
 	insn |= set;
 
-	*parcel = cpu_to_le16(insn);
-	return 0;
+	new_parcel = cpu_to_le16(insn);
+	return riscv_module_write(me, location, &new_parcel, sizeof(new_parcel));
 }
 
-static int apply_r_riscv_32_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_32_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	if (v != (u32)v) {
 		pr_err("%s: value %016llx out of range for 32-bit field\n",
 		       me->name, (long long)v);
 		return -EINVAL;
 	}
-	*(u32 *)location = v;
-	return 0;
+	u32 val = v;
+
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
-static int apply_r_riscv_64_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_64_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
-	*(u64 *)location = v;
-	return 0;
+	u64 val = v;
+
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
-static int apply_r_riscv_branch_rela(struct module *me, void *location,
+static int apply_r_riscv_branch_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				     Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -103,10 +127,10 @@ static int apply_r_riscv_branch_rela(struct module *me, void *location,
 	u32 imm10_5 = (offset & 0x7e0) << (30 - 10);
 	u32 imm4_1 = (offset & 0x1e) << (11 - 4);
 
-	return riscv_insn_rmw(location, 0x1fff07f, imm12 | imm11 | imm10_5 | imm4_1);
+	return riscv_insn_rmw(me, location, 0x1fff07f, imm12 | imm11 | imm10_5 | imm4_1);
 }
 
-static int apply_r_riscv_jal_rela(struct module *me, void *location,
+static int apply_r_riscv_jal_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				  Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -115,10 +139,10 @@ static int apply_r_riscv_jal_rela(struct module *me, void *location,
 	u32 imm11 = (offset & 0x800) << (20 - 11);
 	u32 imm10_1 = (offset & 0x7fe) << (30 - 10);
 
-	return riscv_insn_rmw(location, 0xfff, imm20 | imm19_12 | imm11 | imm10_1);
+	return riscv_insn_rmw(me, location, 0xfff, imm20 | imm19_12 | imm11 | imm10_1);
 }
 
-static int apply_r_riscv_rvc_branch_rela(struct module *me, void *location,
+static int apply_r_riscv_rvc_branch_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 					 Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -128,11 +152,11 @@ static int apply_r_riscv_rvc_branch_rela(struct module *me, void *location,
 	u16 imm4_3 = (offset & 0x18) << (12 - 5);
 	u16 imm2_1 = (offset & 0x6) << (12 - 10);
 
-	return riscv_insn_rvc_rmw(location, 0xe383,
+	return riscv_insn_rvc_rmw(me, location, 0xe383,
 			imm8 | imm7_6 | imm5 | imm4_3 | imm2_1);
 }
 
-static int apply_r_riscv_rvc_jump_rela(struct module *me, void *location,
+static int apply_r_riscv_rvc_jump_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				       Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -145,11 +169,11 @@ static int apply_r_riscv_rvc_jump_rela(struct module *me, void *location,
 	u16 imm4 = (offset & 0x10) << (12 - 5);
 	u16 imm3_1 = (offset & 0xe) << (12 - 10);
 
-	return riscv_insn_rvc_rmw(location, 0xe003,
+	return riscv_insn_rvc_rmw(me, location, 0xe003,
 			imm11 | imm10 | imm9_8 | imm7 | imm6 | imm5 | imm4 | imm3_1);
 }
 
-static int apply_r_riscv_pcrel_hi20_rela(struct module *me, void *location,
+static int apply_r_riscv_pcrel_hi20_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 					 Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -161,20 +185,20 @@ static int apply_r_riscv_pcrel_hi20_rela(struct module *me, void *location,
 		return -EINVAL;
 	}
 
-	return riscv_insn_rmw(location, 0xfff, (offset + 0x800) & 0xfffff000);
+	return riscv_insn_rmw(me, location, 0xfff, (offset + 0x800) & 0xfffff000);
 }
 
-static int apply_r_riscv_pcrel_lo12_i_rela(struct module *me, void *location,
+static int apply_r_riscv_pcrel_lo12_i_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 					   Elf_Addr v)
 {
 	/*
 	 * v is the lo12 value to fill. It is calculated before calling this
 	 * handler.
 	 */
-	return riscv_insn_rmw(location, 0xfffff, (v & 0xfff) << 20);
+	return riscv_insn_rmw(me, location, 0xfffff, (v & 0xfff) << 20);
 }
 
-static int apply_r_riscv_pcrel_lo12_s_rela(struct module *me, void *location,
+static int apply_r_riscv_pcrel_lo12_s_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 					   Elf_Addr v)
 {
 	/*
@@ -184,10 +208,10 @@ static int apply_r_riscv_pcrel_lo12_s_rela(struct module *me, void *location,
 	u32 imm11_5 = (v & 0xfe0) << (31 - 11);
 	u32 imm4_0 = (v & 0x1f) << (11 - 4);
 
-	return riscv_insn_rmw(location, 0x1fff07f, imm11_5 | imm4_0);
+	return riscv_insn_rmw(me, location, 0x1fff07f, imm11_5 | imm4_0);
 }
 
-static int apply_r_riscv_hi20_rela(struct module *me, void *location,
+static int apply_r_riscv_hi20_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				   Elf_Addr v)
 {
 	if (IS_ENABLED(CONFIG_CMODEL_MEDLOW)) {
@@ -197,20 +221,20 @@ static int apply_r_riscv_hi20_rela(struct module *me, void *location,
 		return -EINVAL;
 	}
 
-	return riscv_insn_rmw(location, 0xfff, ((s32)v + 0x800) & 0xfffff000);
+	return riscv_insn_rmw(me, location, 0xfff, ((s32)v + 0x800) & 0xfffff000);
 }
 
-static int apply_r_riscv_lo12_i_rela(struct module *me, void *location,
+static int apply_r_riscv_lo12_i_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				     Elf_Addr v)
 {
 	/* Skip medlow checking because of filtering by HI20 already */
 	s32 hi20 = ((s32)v + 0x800) & 0xfffff000;
 	s32 lo12 = ((s32)v - hi20);
 
-	return riscv_insn_rmw(location, 0xfffff, (lo12 & 0xfff) << 20);
+	return riscv_insn_rmw(me, location, 0xfffff, (lo12 & 0xfff) << 20);
 }
 
-static int apply_r_riscv_lo12_s_rela(struct module *me, void *location,
+static int apply_r_riscv_lo12_s_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				     Elf_Addr v)
 {
 	/* Skip medlow checking because of filtering by HI20 already */
@@ -219,17 +243,21 @@ static int apply_r_riscv_lo12_s_rela(struct module *me, void *location,
 	u32 imm11_5 = (lo12 & 0xfe0) << (31 - 11);
 	u32 imm4_0 = (lo12 & 0x1f) << (11 - 4);
 
-	return riscv_insn_rmw(location, 0x1fff07f, imm11_5 | imm4_0);
+	return riscv_insn_rmw(me, location, 0x1fff07f, imm11_5 | imm4_0);
 }
 
-static int apply_r_riscv_got_hi20_rela(struct module *me, void *location,
+static int apply_r_riscv_got_hi20_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				       Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
 
 	/* Always emit the got entry */
 	if (IS_ENABLED(CONFIG_MODULE_SECTIONS)) {
-		offset = (void *)module_emit_got_entry(me, v) - location;
+		unsigned long got_addr = module_emit_got_entry(me, sechdrs, v);
+
+		if (!got_addr)
+			return -ENOSPC;
+		offset = (void *)got_addr - location;
 	} else {
 		pr_err(
 		  "%s: can not generate the GOT entry for symbol = %016llx from PC = %p\n",
@@ -237,10 +265,10 @@ static int apply_r_riscv_got_hi20_rela(struct module *me, void *location,
 		return -EINVAL;
 	}
 
-	return riscv_insn_rmw(location, 0xfff, (offset + 0x800) & 0xfffff000);
+	return riscv_insn_rmw(me, location, 0xfff, (offset + 0x800) & 0xfffff000);
 }
 
-static int apply_r_riscv_call_plt_rela(struct module *me, void *location,
+static int apply_r_riscv_call_plt_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				       Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -249,7 +277,11 @@ static int apply_r_riscv_call_plt_rela(struct module *me, void *location,
 	if (!riscv_insn_valid_32bit_offset(offset)) {
 		/* Only emit the plt entry if offset over 32-bit range */
 		if (IS_ENABLED(CONFIG_MODULE_SECTIONS)) {
-			offset = (void *)module_emit_plt_entry(me, v) - location;
+			unsigned long plt_addr = module_emit_plt_entry(me, sechdrs, v);
+
+			if (!plt_addr)
+				return -ENOSPC;
+			offset = (void *)plt_addr - location;
 		} else {
 			pr_err(
 			  "%s: target %016llx can not be addressed by the 32-bit offset from PC = %p\n",
@@ -260,11 +292,11 @@ static int apply_r_riscv_call_plt_rela(struct module *me, void *location,
 
 	hi20 = (offset + 0x800) & 0xfffff000;
 	lo12 = (offset - hi20) & 0xfff;
-	riscv_insn_rmw(location, 0xfff, hi20);
-	return riscv_insn_rmw(location + 4, 0xfffff, lo12 << 20);
+	return riscv_insn_rmw(me, location, 0xfff, hi20) ?:
+	       riscv_insn_rmw(me, location + 4, 0xfffff, lo12 << 20);
 }
 
-static int apply_r_riscv_call_rela(struct module *me, void *location,
+static int apply_r_riscv_call_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				   Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -279,17 +311,17 @@ static int apply_r_riscv_call_rela(struct module *me, void *location,
 
 	hi20 = (offset + 0x800) & 0xfffff000;
 	lo12 = (offset - hi20) & 0xfff;
-	riscv_insn_rmw(location, 0xfff, hi20);
-	return riscv_insn_rmw(location + 4, 0xfffff, lo12 << 20);
+	return riscv_insn_rmw(me, location, 0xfff, hi20) ?:
+	       riscv_insn_rmw(me, location + 4, 0xfffff, lo12 << 20);
 }
 
-static int apply_r_riscv_relax_rela(struct module *me, void *location,
+static int apply_r_riscv_relax_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	return 0;
 }
 
-static int apply_r_riscv_align_rela(struct module *me, void *location,
+static int apply_r_riscv_align_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	pr_err(
@@ -298,61 +330,61 @@ static int apply_r_riscv_align_rela(struct module *me, void *location,
 	return -EINVAL;
 }
 
-static int apply_r_riscv_add8_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_add8_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	*(u8 *)location += (u8)v;
 	return 0;
 }
 
-static int apply_r_riscv_add16_rela(struct module *me, void *location,
+static int apply_r_riscv_add16_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u16 *)location += (u16)v;
 	return 0;
 }
 
-static int apply_r_riscv_add32_rela(struct module *me, void *location,
+static int apply_r_riscv_add32_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u32 *)location += (u32)v;
 	return 0;
 }
 
-static int apply_r_riscv_add64_rela(struct module *me, void *location,
+static int apply_r_riscv_add64_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u64 *)location += (u64)v;
 	return 0;
 }
 
-static int apply_r_riscv_sub8_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_sub8_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	*(u8 *)location -= (u8)v;
 	return 0;
 }
 
-static int apply_r_riscv_sub16_rela(struct module *me, void *location,
+static int apply_r_riscv_sub16_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u16 *)location -= (u16)v;
 	return 0;
 }
 
-static int apply_r_riscv_sub32_rela(struct module *me, void *location,
+static int apply_r_riscv_sub32_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u32 *)location -= (u32)v;
 	return 0;
 }
 
-static int apply_r_riscv_sub64_rela(struct module *me, void *location,
+static int apply_r_riscv_sub64_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u64 *)location -= (u64)v;
 	return 0;
 }
 
-static int dynamic_linking_not_supported(struct module *me, void *location,
+static int dynamic_linking_not_supported(struct module *me, Elf_Shdr *sechdrs, void *location,
 					 Elf_Addr v)
 {
 	pr_err("%s: Dynamic linking not supported in kernel modules PC = %p\n",
@@ -360,14 +392,14 @@ static int dynamic_linking_not_supported(struct module *me, void *location,
 	return -EINVAL;
 }
 
-static int tls_not_supported(struct module *me, void *location, Elf_Addr v)
+static int tls_not_supported(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	pr_err("%s: Thread local storage not supported in kernel modules PC = %p\n",
 	       me->name, location);
 	return -EINVAL;
 }
 
-static int apply_r_riscv_sub6_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_sub6_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	u8 *byte = location;
 	u8 value = v;
@@ -376,7 +408,7 @@ static int apply_r_riscv_sub6_rela(struct module *me, void *location, Elf_Addr v
 	return 0;
 }
 
-static int apply_r_riscv_set6_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_set6_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	u8 *byte = location;
 	u8 value = v;
@@ -385,34 +417,35 @@ static int apply_r_riscv_set6_rela(struct module *me, void *location, Elf_Addr v
 	return 0;
 }
 
-static int apply_r_riscv_set8_rela(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_set8_rela(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v)
 {
 	*(u8 *)location = (u8)v;
 	return 0;
 }
 
-static int apply_r_riscv_set16_rela(struct module *me, void *location,
+static int apply_r_riscv_set16_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u16 *)location = (u16)v;
 	return 0;
 }
 
-static int apply_r_riscv_set32_rela(struct module *me, void *location,
+static int apply_r_riscv_set32_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	*(u32 *)location = (u32)v;
 	return 0;
 }
 
-static int apply_r_riscv_32_pcrel_rela(struct module *me, void *location,
+static int apply_r_riscv_32_pcrel_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				       Elf_Addr v)
 {
-	*(u32 *)location = v - (uintptr_t)location;
-	return 0;
+	u32 val = v - (uintptr_t)location;
+
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
-static int apply_r_riscv_plt32_rela(struct module *me, void *location,
+static int apply_r_riscv_plt32_rela(struct module *me, Elf_Shdr *sechdrs, void *location,
 				    Elf_Addr v)
 {
 	ptrdiff_t offset = (void *)v - location;
@@ -420,7 +453,11 @@ static int apply_r_riscv_plt32_rela(struct module *me, void *location,
 	if (!riscv_insn_valid_32bit_offset(offset)) {
 		/* Only emit the plt entry if offset over 32-bit range */
 		if (IS_ENABLED(CONFIG_MODULE_SECTIONS)) {
-			offset = (void *)module_emit_plt_entry(me, v) - location;
+			unsigned long plt_addr = module_emit_plt_entry(me, sechdrs, v);
+
+			if (!plt_addr)
+				return -ENOSPC;
+			offset = (void *)plt_addr - location;
 		} else {
 			pr_err("%s: target %016llx can not be addressed by the 32-bit offset from PC = %p\n",
 			       me->name, (long long)v, location);
@@ -428,17 +465,20 @@ static int apply_r_riscv_plt32_rela(struct module *me, void *location,
 		}
 	}
 
-	*(u32 *)location = (u32)offset;
-	return 0;
+	u32 val = (u32)offset;
+
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
-static int apply_r_riscv_set_uleb128(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_set_uleb128(struct module *me, Elf_Shdr *sechdrs,
+				     void *location, Elf_Addr v)
 {
 	*(long *)location = v;
 	return 0;
 }
 
-static int apply_r_riscv_sub_uleb128(struct module *me, void *location, Elf_Addr v)
+static int apply_r_riscv_sub_uleb128(struct module *me, Elf_Shdr *sechdrs,
+				     void *location, Elf_Addr v)
 {
 	*(long *)location -= v;
 	return 0;
@@ -455,47 +495,51 @@ static int apply_6_bit_accumulation(struct module *me, void *location, long buff
 		return -EINVAL;
 	}
 
-	*byte = (*byte & 0xc0) | (value & 0x3f);
-	return 0;
+	value = (*byte & 0xc0) | (value & 0x3f);
+	return riscv_module_write(me, location, &value, sizeof(value));
 }
 
 static int apply_8_bit_accumulation(struct module *me, void *location, long buffer)
 {
+	u8 val = (u8)buffer;
+
 	if (buffer > U8_MAX) {
 		pr_err("%s: value %ld out of range for 8-bit relocation.\n",
 		       me->name, buffer);
 		return -EINVAL;
 	}
-	*(u8 *)location = (u8)buffer;
-	return 0;
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
 static int apply_16_bit_accumulation(struct module *me, void *location, long buffer)
 {
+	u16 val = (u16)buffer;
+
 	if (buffer > U16_MAX) {
 		pr_err("%s: value %ld out of range for 16-bit relocation.\n",
 		       me->name, buffer);
 		return -EINVAL;
 	}
-	*(u16 *)location = (u16)buffer;
-	return 0;
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
 static int apply_32_bit_accumulation(struct module *me, void *location, long buffer)
 {
+	u32 val = (u32)buffer;
+
 	if (buffer > U32_MAX) {
 		pr_err("%s: value %ld out of range for 32-bit relocation.\n",
 		       me->name, buffer);
 		return -EINVAL;
 	}
-	*(u32 *)location = (u32)buffer;
-	return 0;
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
 static int apply_64_bit_accumulation(struct module *me, void *location, long buffer)
 {
-	*(u64 *)location = (u64)buffer;
-	return 0;
+	u64 val = (u64)buffer;
+
+	return riscv_module_write(me, location, &val, sizeof(val));
 }
 
 static int apply_uleb128_accumulation(struct module *me, void *location, long buffer)
@@ -504,7 +548,8 @@ static int apply_uleb128_accumulation(struct module *me, void *location, long bu
 	 * ULEB128 is a variable length encoding. Encode the buffer into
 	 * the ULEB128 data format.
 	 */
-	u8 *p = location;
+	u8 buf[16];
+	size_t len = 0;
 
 	while (buffer != 0) {
 		u8 value = buffer & 0x7f;
@@ -512,9 +557,11 @@ static int apply_uleb128_accumulation(struct module *me, void *location, long bu
 		buffer >>= 7;
 		value |= (!!buffer) << 7;
 
-		*p++ = value;
+		buf[len++] = value;
 	}
-	return 0;
+	if (!len)
+		return 0;
+	return riscv_module_write(me, location, buf, len);
 }
 
 /*
@@ -626,7 +673,7 @@ cleanup_accumulated_relocations(struct hlist_head **relocation_hashtable,
 	kvfree(*relocation_hashtable);
 }
 
-static void
+static int
 process_accumulated_relocations(struct module *me,
 				struct hlist_head **relocation_hashtable,
 				struct list_head *used_buckets_list)
@@ -655,6 +702,7 @@ process_accumulated_relocations(struct module *me,
 	struct relocation_entry *rel_entry_iter;
 	struct relocation_entry *rel_entry_iter_tmp;
 	int curr_type;
+	int ret = 0;
 	void *location;
 	long buffer;
 
@@ -670,17 +718,19 @@ process_accumulated_relocations(struct module *me,
 						 head) {
 				curr_type = rel_entry_iter->type;
 				reloc_handlers[curr_type].reloc_handler(
-					me, &buffer, rel_entry_iter->value);
+					me, NULL, &buffer, rel_entry_iter->value);
 				kfree(rel_entry_iter);
 			}
-			reloc_handlers[curr_type].accumulate_handler(
-				me, location, buffer);
+			if (!ret)
+				ret = reloc_handlers[curr_type].accumulate_handler(
+					me, location, buffer);
 			kfree(rel_head_iter);
 		}
 		kfree(bucket_iter);
 	}
 
 	kvfree(*relocation_hashtable);
+	return ret;
 }
 
 static int add_relocation_to_accumulate(struct module *me, int type,
@@ -800,7 +850,7 @@ int apply_relocate_add(Elf_Shdr *sechdrs, const char *strtab,
 		       struct module *me)
 {
 	Elf_Rela *rel = (void *) sechdrs[relsec].sh_addr;
-	int (*handler)(struct module *me, void *location, Elf_Addr v);
+	int (*handler)(struct module *me, Elf_Shdr *sechdrs, void *location, Elf_Addr v);
 	Elf_Sym *sym;
 	void *location;
 	unsigned int i, type;
@@ -882,9 +932,17 @@ int apply_relocate_add(Elf_Shdr *sechdrs, const char *strtab,
 					size_t offset = hi20_sym_val - hi20_loc;
 					if (IS_ENABLED(CONFIG_MODULE_SECTIONS)
 					    && hi20_type == R_RISCV_GOT_HI20) {
-						offset = module_emit_got_entry(
-							 me, hi20_sym_val);
-						offset = offset - hi20_loc;
+						unsigned long got_addr;
+
+						got_addr = module_emit_got_entry(
+							me, sechdrs, hi20_sym_val);
+						if (!got_addr) {
+							cleanup_accumulated_relocations(
+								&relocation_hashtable,
+								&used_buckets_list);
+							return -ENOSPC;
+						}
+						offset = got_addr - hi20_loc;
 					}
 					hi20 = (offset + 0x800) & 0xfffff000;
 					lo12 = offset - hi20;
@@ -919,7 +977,7 @@ int apply_relocate_add(Elf_Shdr *sechdrs, const char *strtab,
 							   relocation_hashtable,
 							   &used_buckets_list);
 		else
-			res = handler(me, location, v);
+			res = handler(me, sechdrs, location, v);
 
 		if (res) {
 			cleanup_accumulated_relocations(&relocation_hashtable,
@@ -928,12 +986,58 @@ int apply_relocate_add(Elf_Shdr *sechdrs, const char *strtab,
 		}
 	}
 
-	process_accumulated_relocations(me, &relocation_hashtable,
-					&used_buckets_list);
+	res = process_accumulated_relocations(me, &relocation_hashtable,
+					      &used_buckets_list);
+	if (res)
+		return res;
+
+	if (me->state != MODULE_STATE_UNFORMED)
+		flush_icache_all();
 
 	return 0;
 }
 
+#ifdef CONFIG_LIVEPATCH
+void clear_relocate_add(Elf_Shdr *sechdrs, const char *strtab,
+			unsigned int symindex, unsigned int relsec,
+			struct module *me)
+{
+	Elf_Rela *rel = (void *)sechdrs[relsec].sh_addr;
+	unsigned int num_relocations = sechdrs[relsec].sh_size / sizeof(*rel);
+	unsigned int i;
+
+	if (!IS_ENABLED(CONFIG_MODULE_SECTIONS))
+		return;
+
+	for (i = 0; i < num_relocations; i++) {
+		Elf_Sym *sym = (Elf_Sym *)sechdrs[symindex].sh_addr +
+			       ELF_RISCV_R_SYM(rel[i].r_info);
+		unsigned int type = ELF_RISCV_R_TYPE(rel[i].r_info);
+		Elf_Addr v;
+
+		if (!sym->st_value || IS_ERR_VALUE(sym->st_value))
+			continue;
+
+		v = sym->st_value + rel[i].r_addend;
+
+		switch (type) {
+		case R_RISCV_GOT_HI20:
+			module_clear_got_entry(me, sechdrs, v);
+			break;
+		case R_RISCV_CALL_PLT:
+		case R_RISCV_PLT32:
+			module_clear_plt_entry(me, sechdrs, v);
+			break;
+		default:
+			break;
+		}
+	}
+
+	if (me->state != MODULE_STATE_UNFORMED)
+		flush_icache_all();
+}
+#endif
+
 int module_finalize(const Elf_Ehdr *hdr,
 		    const Elf_Shdr *sechdrs,
 		    struct module *me)
-- 
2.39.3

