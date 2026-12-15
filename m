Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344438;
	b=EdvHxQ+WZMfrUGiU+g0si8IN008sryADMEaeQavXpb71+6gRbQHFvJEH1NGnmJvkJKe6
	 vkaSvki9SQ8oLAlmrW5nuVr6tDtTL9TwsvgNCxaBVgTSk2MAuUBgfr5VdnMgTVAewWksG
	 MW5kvtmPqhlElZ0cV+58kgVDX/y5Ph/uasuKRieAFU8J3sxTEwd3y3oP/W55PMoz5KirV
	 AMKUsKkJoPLjDcMWcASzR5Zc0RjZvRACD/TVIboSFaaPupvg8lT5trTsxUNRZiVCLlkHu
	 v8zPEgQK4jE3pIPGMQL6/YmDw10vM4lLUgQe8l4hMNyQ8LW+ISG+lQRcYNPdOSLkD4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344438;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4uJDHjur/o4HoSwqlekgAJt6+8xW9uyNyh4Y1XYOHio=;
	b=aFh/gahxeFE66qvyMX7rdKPXjf4xnHIWAdsM0uwMo2vCVIfJmK6lWs8YHWDt48rc4crV
	 Npm6tuBAV5x/es/uPawzATssVD/WyYk2kA225dPsJTQi3Rg2XTasmjK6OdCDd3sYJ1kTJ
	 Nni7sE+ofgDLqL5HaoWl0ixCcYhu1TUcelEHh6GljQ1sd+AtU2b0KmYXl93GHNYjLXA0n
	 TktJ0Y6IVna1vnoEvmWTzxzq0AQ+Cip6F1tFk+BrVzMkp8M5lF5/zvyFJsS+cspVECot+
	 acsglGmAV9u8aBpyfaZkUKgAj9HJNF6FozPLsL/2HX/De8Ba87nc04qvRaRQDW9B2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jfScBDdq;
	arc=none smtp.remote-ip=95.215.58.61
Received: from mta1.migadu.com (out-61.mta1.migadu.com [95.215.58.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86901606A321
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86901606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jfScBDdq
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LbHUwfPu9WAnPrP53Gio8EvHUP1gzzOyFI2VI5rnOlc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344435; v=1; x=1797949235;
 b=jfScBDdqIm+Wv/WHyLTFei/KxtMasK8xwknfnHOgmC5dENBRXZHV0BkjUFvXZHFazpSor9Vy
 HnikF1C+UU5i0AE7ypaamSSDe/TphtHRGEnkytK9oA63h12pC4waUxPB+lhWfp/bcT0f3++k0Px
 bB4NpcMGUNgm1YVa6ZuDeJdo=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 349161ed351c68f1;
	Tue, 15 Dec 2026 14:20:30 +0000
X-Mizu-Trace-ID: 349161ed351c68f1
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 06/19] objtool/klp: Rewrite PC-relative data references to GOT on LoongArch
Date: Tue, 15 Dec 2026 06:19:03 -0800
Message-ID: <20261215141916.16384-7-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

Livepatch modules can be loaded beyond the +/-2GB range of PC-relative
references to symbols in vmlinux. GCC and Clang emit these references
for local symbols even with -fPIC.

Add an architecture hook to rewrite eligible klp references as GOT
accesses, replacing PCALA relocations with GOT relocations and addi.d
with ld.d. The module loader already reserves GOT slots for .klp.rela
sections.

The pcalau12i and addi.d need not be adjacent. Pair each addi.d with
the nearest preceding pcalau12i that writes its source register, and
convert all pairs for a target together. Reject a %pc_lo12 on a load
or store, which would need an extra instruction, and a pcalau12i
shared by different addends, which would need more than one GOT slot.
The hook gets the patched relocation so that it can check the other
relocations of the function.

This fixes the shadow-newpid livepatch for proc_pid_status(), which
references the file-local task_state_array[].

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/arch/loongarch/include/asm/inst.h       |  11 +
 tools/objtool/arch/loongarch/decode.c         | 217 ++++++++++++++++++
 .../objtool/arch/loongarch/include/arch/elf.h |  18 ++
 tools/objtool/klp-diff.c                      |  25 +-
 4 files changed, 269 insertions(+), 2 deletions(-)

diff --git a/tools/arch/loongarch/include/asm/inst.h b/tools/arch/loongarch/include/asm/inst.h
index d68fad63c8b7..0d4caa6522f1 100644
--- a/tools/arch/loongarch/include/asm/inst.h
+++ b/tools/arch/loongarch/include/asm/inst.h
@@ -25,6 +25,10 @@ enum reg1i21_op {
 	bcnez_op	= 0x12, /* bits[9:8] = 0x01 */
 };
 
+enum reg1i20_op {
+	pcalau12i_op	= 0x0d,
+};
+
 enum reg2_op {
 	ertn_op		= 0x1920e,
 };
@@ -66,6 +70,12 @@ struct reg0i26_format {
 	unsigned int opcode : 6;
 };
 
+struct reg1i20_format {
+	unsigned int rd : 5;
+	unsigned int immediate : 20;
+	unsigned int opcode : 7;
+};
+
 struct reg1i21_format {
 	unsigned int immediate_h  : 5;
 	unsigned int rj : 5;
@@ -111,6 +121,7 @@ union loongarch_instruction {
 	unsigned int word;
 	struct reg0i15_format	reg0i15_format;
 	struct reg0i26_format	reg0i26_format;
+	struct reg1i20_format	reg1i20_format;
 	struct reg1i21_format	reg1i21_format;
 	struct reg2_format	reg2_format;
 	struct reg2i12_format	reg2i12_format;
diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/loongarch/decode.c
index e2cdc6f2637d..8f49626f6acc 100644
--- a/tools/objtool/arch/loongarch/decode.c
+++ b/tools/objtool/arch/loongarch/decode.c
@@ -96,6 +96,223 @@ int arch_normalize_paired_reloc(struct elf *elf, struct reloc *reloc)
 	return 0;
 }
 
+static bool klp_read_insn(struct section *sec, unsigned long offset,
+			  union loongarch_instruction *insn)
+{
+	if (offset + sizeof(*insn) > sec_size(sec))
+		return false;
+
+	memcpy(insn, sec->data->d_buf + offset, sizeof(*insn));
+	return true;
+}
+
+/*
+ * A livepatch module is mapped far more than the +-2GB reachable by
+ * pcalau12i/addi.d, so a klp reloc which resolves to a symbol in vmlinux cannot
+ * be reached PC-relatively: the relocation overflows and the patched function
+ * computes a wild pointer.  Far calls are already handled by the module loader,
+ * which redirects them through a PLT stub, but there is no such indirection for
+ * data: the address is materialized inline.
+ *
+ * Compilers emit the direct PC-relative form for any symbol they consider local
+ * (in particular file-local 'static' data, which is never interposable, so
+ * -fPIC does not route it through the GOT).  This is correct for vmlinux and
+ * for ordinary modules; it only breaks once klp-diff extracts the function into
+ * a far away livepatch module while its data stays behind.
+ *
+ * Convert the reference to its GOT-indirect equivalent, which loads the full
+ * 64-bit address from a GOT slot the module loader fills in and so works at any
+ * distance:
+ *
+ *	pcalau12i rd, %pc_hi20(sym)	->  pcalau12i rd, %got_pc_hi20(sym)
+ *	addi.d    rd, rj, %pc_lo12(sym)	->  ld.d      rd, rj, %got_pc_lo12(sym)
+ *
+ * The two instructions need not be adjacent: the compiler may schedule others
+ * between them.  A pcalau12i result is consumed only by instructions carrying
+ * a %pc_lo12, so it is enough to convert every pcalau12i and every addi.d which
+ * reference the same target in the function, provided that this covers all of
+ * their uses.  The whole group is checked on each call, so it is converted
+ * completely or not at all:
+ *
+ *  - A %pc_lo12 on anything but addi.d is a load or store reading the symbol
+ *    directly.  Going through the GOT would need an extra instruction to
+ *    dereference the slot, and the function cannot grow without shifting every
+ *    offset, relocation and ORC entry.
+ *
+ *  - Each %pc_lo12 must be fed by a pcalau12i of the same target (symbol and
+ *    addend), taken to be the nearest preceding pcalau12i which writes the
+ *    register it reads.  If one pcalau12i fed accesses to different targets,
+ *    for instance two addends of one symbol, each would need its own GOT
+ *    slot, but the single GOT_PC_HI20 only spans one page: the result would
+ *    be correct only if those slots happened to share a page.
+ *
+ * The instructions are read from the patched object: in the output, an addi.d
+ * converted by an earlier call already reads as ld.d.
+ *
+ * Bail out on anything else instead of emitting a livepatch which is quietly
+ * broken.
+ */
+
+/* What a pcalau12i/%pc_lo12 reloc points at: symbol and addend */
+struct klp_pcala_target {
+	struct symbol *undef;	/* undefined symbol, or NULL */
+	struct section *sec;	/* section of a defined target */
+	s64 offset;		/* in sec, or the addend if undefined */
+};
+
+static void klp_pcala_target(struct reloc *reloc, struct klp_pcala_target *t)
+{
+	struct symbol *sym = reloc->sym;
+
+	if (is_undef_sym(sym)) {
+		t->undef = sym;
+		t->sec = NULL;
+		t->offset = reloc_addend(reloc);
+		return;
+	}
+
+	t->undef = NULL;
+	t->sec = sym->sec;
+	t->offset = sym->offset + reloc_addend(reloc);
+}
+
+static bool klp_pcala_same_target(struct reloc *a, struct reloc *b)
+{
+	struct klp_pcala_target ta, tb;
+
+	klp_pcala_target(a, &ta);
+	klp_pcala_target(b, &tb);
+
+	return ta.undef == tb.undef && ta.sec == tb.sec && ta.offset == tb.offset;
+}
+
+/*
+ * The pcalau12i feeding the %pc_lo12 at 'lo': the nearest one before it which
+ * writes the register it reads.
+ */
+static struct reloc *klp_pcala_feeder(struct section *text, struct reloc *lo,
+				      unsigned int rj)
+{
+	union loongarch_instruction insn;
+	struct reloc *r, *best = NULL;
+
+	for_each_reloc(text->rsec, r) {
+		if (reloc_type(r) != R_LARCH_PCALA_HI20 ||
+		    reloc_offset(r) >= reloc_offset(lo))
+			continue;
+
+		if (!klp_read_insn(text, reloc_offset(r), &insn) ||
+		    insn.reg1i20_format.opcode != pcalau12i_op ||
+		    insn.reg1i20_format.rd != rj)
+			continue;
+
+		if (!best || reloc_offset(r) > reloc_offset(best))
+			best = r;
+	}
+
+	return best;
+}
+
+/*
+ * Check that every pcalau12i/%pc_lo12 reference in 'text' to the target of
+ * 'reloc' can be converted, as described above.
+ */
+static int klp_check_pcala_group(struct section *text, struct reloc *reloc)
+{
+	union loongarch_instruction insn;
+	struct reloc *lo, *hi;
+	bool lo_in, hi_in;
+
+	for_each_reloc(text->rsec, lo) {
+		if (reloc_type(lo) != R_LARCH_PCALA_LO12)
+			continue;
+
+		if (!klp_read_insn(text, reloc_offset(lo), &insn)) {
+			ERROR("%s+0x%lx: PCALA_LO12 past end of section",
+			      text->name, reloc_offset(lo));
+			return -1;
+		}
+
+		hi = klp_pcala_feeder(text, lo, insn.reg2i12_format.rj);
+		lo_in = klp_pcala_same_target(lo, reloc);
+		hi_in = hi && klp_pcala_same_target(hi, reloc);
+
+		if (!lo_in && !hi_in)
+			continue;
+
+		if (!hi) {
+			ERROR("%s+0x%lx: cannot make klp reference GOT-indirect: no pcalau12i of %s writes the register this instruction reads (0x%08x)",
+			      text->name, reloc_offset(lo), reloc->sym->name,
+			      insn.word);
+			return -1;
+		}
+
+		if (lo_in != hi_in) {
+			ERROR("%s+0x%lx: cannot make klp reference GOT-indirect: the pcalau12i at +0x%lx is shared between %s+0x%lx and %s+0x%lx",
+			      text->name, reloc_offset(lo), reloc_offset(hi),
+			      hi->sym->name, (unsigned long)reloc_addend(hi),
+			      lo->sym->name, (unsigned long)reloc_addend(lo));
+			return -1;
+		}
+
+		if (insn.reg2i12_format.opcode != addid_op) {
+			ERROR("%s+0x%lx: cannot make klp reference GOT-indirect: direct load or store of %s (0x%08x), not addi.d",
+			      text->name, reloc_offset(lo), reloc->sym->name,
+			      insn.word);
+			return -1;
+		}
+	}
+
+	/* Every converted pcalau12i must feed at least one %pc_lo12 */
+	if (reloc_type(reloc) == R_LARCH_PCALA_HI20) {
+		for_each_reloc(text->rsec, lo) {
+			if (reloc_type(lo) != R_LARCH_PCALA_LO12 ||
+			    !klp_read_insn(text, reloc_offset(lo), &insn))
+				continue;
+
+			if (klp_pcala_feeder(text, lo, insn.reg2i12_format.rj) == reloc)
+				return 0;
+		}
+
+		ERROR("%s+0x%lx: cannot make klp reference GOT-indirect: no %%pc_lo12 of %s uses this pcalau12i",
+		      text->name, reloc_offset(reloc), reloc->sym->name);
+		return -1;
+	}
+
+	return 0;
+}
+
+int arch_klp_convert_reloc_to_got(struct elf *elf, struct section *sec,
+				  unsigned long offset,
+				  struct reloc *patched_reloc,
+				  unsigned int *type)
+{
+	struct section *text = patched_reloc->sec->base;
+	union loongarch_instruction lo;
+
+	if (*type != R_LARCH_PCALA_HI20 && *type != R_LARCH_PCALA_LO12)
+		return 0;
+
+	if (klp_check_pcala_group(text, patched_reloc))
+		return -1;
+
+	if (*type == R_LARCH_PCALA_HI20) {
+		*type = R_LARCH_GOT_PC_HI20;
+		return 0;
+	}
+
+	/* addi.d rd, rj, %pc_lo12(sym) -> ld.d rd, rj, %got_pc_lo12(sym) */
+	if (!klp_read_insn(text, reloc_offset(patched_reloc), &lo))
+		return -1;
+
+	lo.reg2i12_format.opcode = ldd_op;
+	if (elf_write_insn(elf, sec, offset, sizeof(lo), (const char *)&lo))
+		return -1;
+
+	*type = R_LARCH_GOT_PC_LO12;
+	return 0;
+}
+
 bool arch_pc_relative_reloc(struct reloc *reloc)
 {
 	return false;
diff --git a/tools/objtool/arch/loongarch/include/arch/elf.h b/tools/objtool/arch/loongarch/include/arch/elf.h
index 0103f27fccfc..f3df4d02fd85 100644
--- a/tools/objtool/arch/loongarch/include/arch/elf.h
+++ b/tools/objtool/arch/loongarch/include/arch/elf.h
@@ -27,6 +27,18 @@
 #ifndef R_LARCH_SUB64
 #define R_LARCH_SUB64		56
 #endif
+#ifndef R_LARCH_PCALA_HI20
+#define R_LARCH_PCALA_HI20	71
+#endif
+#ifndef R_LARCH_PCALA_LO12
+#define R_LARCH_PCALA_LO12	72
+#endif
+#ifndef R_LARCH_GOT_PC_HI20
+#define R_LARCH_GOT_PC_HI20	75
+#endif
+#ifndef R_LARCH_GOT_PC_LO12
+#define R_LARCH_GOT_PC_LO12	76
+#endif
 #ifndef R_LARCH_32_PCREL
 #define R_LARCH_32_PCREL	99
 #endif
@@ -47,9 +59,15 @@
 #define R_TEXT64		R_LARCH_32_PCREL
 
 #define ARCH_HAS_PAIRED_RELOCS	1
+#define ARCH_HAS_KLP_GOT_RELOCS	1
 
 struct elf;
 struct reloc;
+struct section;
 int arch_normalize_paired_reloc(struct elf *elf, struct reloc *reloc);
+int arch_klp_convert_reloc_to_got(struct elf *elf, struct section *sec,
+				  unsigned long offset,
+				  struct reloc *patched_reloc,
+				  unsigned int *type);
 
 #endif /* _OBJTOOL_ARCH_ELF_H */
diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 408609e701fb..2410e439af11 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1570,6 +1570,16 @@ static inline int arch_normalize_paired_reloc(struct elf *elf, struct reloc *rel
 }
 #endif
 
+#ifndef ARCH_HAS_KLP_GOT_RELOCS
+static inline int arch_klp_convert_reloc_to_got(struct elf *elf, struct section *sec,
+						unsigned long offset,
+						struct reloc *patched_reloc,
+						unsigned int *type)
+{
+	return 0;
+}
+#endif
+
 /*
  * Convert a relocation symbol reference to the needed format: either a section
  * symbol or the underlying symbol itself.  Return -1 error, 0 success, 1 skip.
@@ -1634,6 +1644,7 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 	char sym_name[SYM_NAME_LEN];
 	struct klp_reloc klp_reloc;
 	unsigned long sympos;
+	unsigned int type;
 
 	if (!patched_sym->twin) {
 		if (!export) {
@@ -1649,6 +1660,16 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 		}
 	}
 
+	/*
+	 * This reference resolves to a symbol which stays in the patched
+	 * object, arbitrarily far from the livepatch module.  Give the arch a
+	 * chance to convert a PC-relative reference into an indirect one which
+	 * can reach it (LoongArch: PCALA -> GOT).
+	 */
+	type = reloc_type(patched_reloc);
+	if (arch_klp_convert_reloc_to_got(e->out, sec, offset, patched_reloc, &type))
+		return -1;
+
 	/*
 	 * Keep the original reloc intact for now to avoid breaking objtool run
 	 * which relies on proper relocations for many of its features.  This
@@ -1676,7 +1697,7 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 		sym->clone = patched_sym;
 	}
 
-	if (!elf_create_reloc(e->out, sec, offset, sym, addend, reloc_type(patched_reloc)))
+	if (!elf_create_reloc(e->out, sec, offset, sym, addend, type))
 		return -1;
 
 	/*
@@ -1752,7 +1773,7 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 	klp_reloc_off = sec_size(klp_relocs);
 	memset(&klp_reloc, 0, sizeof(klp_reloc));
 
-	klp_reloc.type = reloc_type(patched_reloc);
+	klp_reloc.type = type;
 	if (!elf_add_data(e->out, klp_relocs, &klp_reloc, sizeof(klp_reloc), true))
 		return -1;
 
-- 
2.53.0

