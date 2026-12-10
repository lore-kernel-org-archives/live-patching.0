Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872691;
	b=IwXd2mjOSMma2yqQ4h4Mb1bFxomLICBw+mtO9PSg4SjPhniuY008tnDuvbK8dn4g0cLQ
	 obLNc8WpMhfaZQmbXEw1SbN2R2evds0f8niAKFH8M16hteGrZwi0iA9gJaRBMlQcU9U9V
	 fsTAuNAIPGenOHBjcwpqnN5+gMPN6YV2PoI0J1CxW+OQfFwo1JJZ4PmZrhVAyAUDBjpoV
	 v1/IwkZ767oiVS9kvdXffbDFZ0ElX0piFYgnLXcNoirGWev4ghzQtpyt9h0q9+246ZR++
	 IBZ963irl/1hLUGxTPdY56G9UE19bMj/vdsKeTvSq8KzvjwYSxQcIwo3jrTYl/1cp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hPupKmDtH8jXnXE5xSvktOpFHdlTxzWtrvBvWeFgWyk=;
	b=ktTNzIqMDUJOIvTMYyV0J6SNfLG3y9bw+JY/HsKfvF6eMClGwoxxu37cD6m3OmTH8m9a
	 O4iNFlPBvtVktXNxeEjZOlLmBCJSHYt1mtkNJuIGOIaD9yHkkg3R/VjflWXvMU/QMSkNY
	 Cvi74aGiD+PW9C3mN+iKCV1xohyjHoIYF5Bi0kKgzl7Nck6A9PtCOpaBX+HV24JSb/6Ud
	 r0/meZZIT2X4F/y/O+CYNzQ8M+cHRBrE0TP4uHt+Dv0VGV+8NzE1PsoTmJujWclaQOTqG
	 VW0LC6rzX/ekbGufkd168USpV50hvDCs/nvlvSUF1gWJVe0vPnlLr4J/TJBpHCKJ4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E5UnNrf9;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17511606A682
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17511606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E5UnNrf9
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so1118269a91.3
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872690; x=1797477490; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hPupKmDtH8jXnXE5xSvktOpFHdlTxzWtrvBvWeFgWyk=;
        b=E5UnNrf9+deq5U0pwbuNzslNwn+V1edoNZesqcp7XujL6SQo8AWVCShhmZZ7ItF1IK
         DsCs7LqqRp2sKJgtEnnKh2SBw/3/FhB+6wJNtZHEnAl80JdfZo9HKYeJ/NfkqBtnXhGQ
         lgRZulHq22qGnYLR4Fk6ZADElh5IxRXOjmdwD5WHBeqasJGBo/9/ut1Luusxqlfza7s7
         ktt+uo1KEJ3hLxEjLL7jTPFb+rB4UbGXILPMMyXc6vGkajbE8rrijxaErn3krCDwj8K5
         8H9yHlVjrUtmMNcbedXkR0sWd4GubBVk758Vs15eXd/KYHF6EiOQGA7EuphR26l4IL8g
         Vzzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872690; x=1797477490;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hPupKmDtH8jXnXE5xSvktOpFHdlTxzWtrvBvWeFgWyk=;
        b=r65V3Z6ncATexHLR5UGrMQXxp+4tQrUHc+rByVy6QONk+DfWD/cFJBLcJSenrkJ42W
         +X5BpIeyDV/A4mjKLp8aWHDEov687G+CBJJElf8lO7NyRU0/0fCGIoHTS0WCUq3RwvRI
         aohMOnhQPDHYczHE7LHveQGiJFywuV21Wo1eZHVyOgKLuIM7osx45UURai6CaEd2Lfbv
         HRga19iY4kpQokCsQKKs3RcnlFbnPQwUmlH749qFkd7uDbYOGqraVKHpdVL/T0u9ad8z
         cP+hweZ+lmbp7mFfUruOV/RzfpETK1ytzp6Wdry0tF9tVU3Q9Relp+luH2abjVsoIcDv
         HIPg==
X-Forwarded-Encrypted: i=1; AL+hErEKk4L/DnGXE1JENQFEM29uT94o1jN/3QTbYsWxcFTKH8Mc4M2znHAG6y3zNqj1kkLnlsArqften5O+Kr96@vger.kernel.org
X-Gm-Message-State: AB4q+uFFPRBEPyAth0wjYSOVWuBbbFYS8a5dejXinqnyJvxUy/bmm0sB
	GBz+6R/noaj64jIyKz+RtDDjSKRFrG1dSTsL5lmv8csOsv1Wc7u76T0cg2Qdar+q1I9lA17EPHK
	cg3rnBvdudLuM8+SIR8pi7AvElw==
X-Received: from pfgu23.prod.google.com ([2002:a05:6a00:997:b0:8e2:eb7:542c])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a4f:b0:3b4:c0a:9b01 with SMTP id 98e67ed59e1d1-3b86f6d73bemr4304540a91.35.1796872690301;
 Wed, 09 Dec 2026 19:18:10 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:58 +0000
In-Reply-To: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-7-dylanbhatch@google.com>
Subject: [PATCH 6/7] objtool/klp: Compute sympos for colliding non-local symbols
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Livepatch resolves target symbols in kallsyms and module_kallsyms by name
alone, regardless of ELF binding or type.  When an STB_GLOBAL or STB_WEAK
symbol shares a name with an STB_LOCAL symbol in another translation unit
(for example, trace_export.c's global event_function object colliding with
kernel/events/core.c's static event_function() function), emitting sympos
0 causes klp_find_object_symbol() to fail at patch load time with
"unresolvable ambiguity".

klp_find_sympos() previously returned 0 immediately for all non-STB_LOCAL
symbols, klp-symid.c only emitted .klp.symid entries for STB_LOCAL
symbols, and clone_reloc_klp() hardcoded sympos 0 even for same-object
exports (such as module exports or vmlinux EXPORT_SYMBOL_FOR_MODULES()).
Commit 15fa203ef91e ("objtool/klp: Fix symbol resolution for duplicate
data symbols") moved find_sympos() to klp-sympos.c while keeping the
STB_LOCAL short-circuit.

Fix all three places so colliding non-local symbols are disambiguated
reliably across vmlinux (including CONFIG_LTO_CLANG_THIN and
-shared -Bsymbolic links, where the linker demotes STV_HIDDEN globals and
weaks to STB_LOCAL in vmlinux) and loadable modules:

  - In klp-symid.c, emit .klp.symid entries for duplicate-named non-local
    defined symbols as well as locals, and allow duplicate detection
    against symbols defined outside vmlinux.o (appearing as SHN_UNDEF in
    vmlinux.o).
  - In klp-sympos.c, remove the STB_LOCAL short-circuit.  For vmlinux,
    resolve duplicate symbols uniformly via .klp.symid, with a fallback
    to a unique non-local vmlinux symbol for non-locals without a symid
    (such as SHN_UNDEF linker-script symbols or STT_NOTYPE assembly
    symbols), and return 0 for unresolved undefined symbols.  For
    modules, skip undefined, section, file, .init.*, and non-SHF_ALLOC
    symbols when counting symbol table positions (matching
    is_core_symbol() in kernel/module/kallsyms.c), and return 0 for
    undefined symbols.
  - In clone_reloc_klp(), compute sympos for same-object exports whose
    twin is present in the original object.  Cross-object exports (where
    the defining object is not opened by klp diff) remain at sympos 0.

Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diffing object files")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/objtool/klp-diff.c   | 14 +++++++++
 tools/objtool/klp-symid.c  |  6 ++--
 tools/objtool/klp-sympos.c | 58 ++++++++++++++++++++++++--------------
 3 files changed, 54 insertions(+), 24 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 95d0d86666d7a..9abfe40df0e9d 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1448,6 +1448,20 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 		sym_modname = export->mod;
 		sym_orig_name = export->sym;
 		sympos = 0;
+
+		if (patched_sym->twin) {
+			const char *modname = find_modname(e);
+
+			if (!modname)
+				return -1;
+
+			if (!strcmp(export->mod, modname)) {
+				sympos = klp_find_sympos(e->orig,
+							 patched_sym->twin);
+				if (sympos == ULONG_MAX)
+					return -1;
+			}
+		}
 	} else {
 		sym_modname = find_modname(e);
 		if (!sym_modname)
diff --git a/tools/objtool/klp-symid.c b/tools/objtool/klp-symid.c
index b19f76dff13e9..b316bcb31fd44 100644
--- a/tools/objtool/klp-symid.c
+++ b/tools/objtool/klp-symid.c
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-or-later
 /*
  * Emit the .klp.symid table which allows "objtool klp diff" to reliably
- * disambiguate duplicate-named local symbols in vmlinux.
+ * disambiguate duplicate-named symbols in vmlinux.
  *
  * Livepatch identifies a duplicate-named symbol by its position (sympos)
  * among the same-named kallsyms entries, counted in ascending address order
@@ -52,7 +52,7 @@ static bool symid_needed(struct elf *elf, struct symbol *sym)
 {
 	struct symbol *s;
 
-	if (!is_local_sym(sym) || is_undef_sym(sym))
+	if (is_undef_sym(sym))
 		return false;
 
 	if (!is_func_sym(sym) && !is_object_sym(sym))
@@ -65,7 +65,7 @@ static bool symid_needed(struct elf *elf, struct symbol *sym)
 		return false;
 
 	for_each_sym_by_name(elf, sym->name, s) {
-		if (s == sym || is_sec_sym(s) || is_file_sym(s) || is_undef_sym(s))
+		if (s == sym || is_null_sym(s) || is_sec_sym(s) || is_file_sym(s))
 			continue;
 		return true;
 	}
diff --git a/tools/objtool/klp-sympos.c b/tools/objtool/klp-sympos.c
index dfca9dd746812..409dc328d892f 100644
--- a/tools/objtool/klp-sympos.c
+++ b/tools/objtool/klp-sympos.c
@@ -18,6 +18,7 @@ struct vmlinux_sym {
 	struct hlist_node hash;
 	const char *name;
 	u64 addr;
+	bool local;
 };
 
 struct vmlinux_symid {
@@ -167,7 +168,7 @@ static int read_orig_vmlinux(const char *filename)
 			continue;
 
 		name = elf_strptr(vmlinux.elf, strtab_idx, s.st_name);
-		if (!name)
+		if (!name || !*name)
 			continue;
 
 		vsym = calloc(1, sizeof(*vsym));
@@ -178,6 +179,7 @@ static int read_orig_vmlinux(const char *filename)
 
 		vsym->name = name;
 		vsym->addr = s.st_value;
+		vsym->local = GELF_ST_BIND(s.st_info) == STB_LOCAL;
 		hash_add(vmlinux.syms, &vsym->hash, str_hash(name));
 	}
 
@@ -289,8 +291,6 @@ static int find_vmlinux_o_symid(struct symbol *sym, u64 *id)
 		}
 	}
 
-	ERROR("no %s entry for symbol %s in orig vmlinux.o", KLP_SYMID_SEC,
-	      sym->name);
 	return -1;
 }
 
@@ -310,23 +310,33 @@ static int find_vmlinux_symid_addr(u64 id, u64 *addr)
 }
 
 /*
- * Find the sympos of a vmlinux-local symbol by ranking its final address
- * among the duplicately named symbols in the linked orig vmlinux, replicating
+ * Find the sympos of a vmlinux symbol by ranking its final address among
+ * the duplicately named symbols in the linked orig vmlinux, replicating
  * the order in which kallsyms_on_each_match_symbol() counts them.
  */
 static unsigned long find_vmlinux_sympos(struct symbol *sym)
 {
-	unsigned long nr_matches = 0, sympos = 1;
+	unsigned long nr_matches = 0, nr_nonlocal = 0, sympos = 1;
 	u32 key = str_hash(sym->name);
 	struct vmlinux_sym *vsym;
 	bool found = false;
-	u64 id, addr;
+	u64 id, addr = 0;
 
-	hash_for_each_possible(vmlinux.syms, vsym, hash, key)
-		if (!strcmp(vsym->name, sym->name))
-			nr_matches++;
+	hash_for_each_possible(vmlinux.syms, vsym, hash, key) {
+		if (strcmp(vsym->name, sym->name))
+			continue;
+
+		nr_matches++;
+		if (!vsym->local) {
+			addr = vsym->addr;
+			nr_nonlocal++;
+		}
+	}
 
 	if (!nr_matches) {
+		if (is_undef_sym(sym))
+			return 0;
+
 		ERROR("can't find symbol %s in orig vmlinux", sym->name);
 		return ULONG_MAX;
 	}
@@ -339,12 +349,15 @@ static unsigned long find_vmlinux_sympos(struct symbol *sym)
 	if (nr_matches == 1)
 		return 0;
 
-	if (find_vmlinux_o_symid(sym, &id))
-		return ULONG_MAX;
-
-	if (find_vmlinux_symid_addr(id, &addr)) {
-		ERROR("no %s entry for symbol %s in orig vmlinux", KLP_SYMID_SEC,
-		      sym->name);
+	if (!find_vmlinux_o_symid(sym, &id)) {
+		if (find_vmlinux_symid_addr(id, &addr)) {
+			ERROR("no %s entry for symbol %s in orig vmlinux",
+			      KLP_SYMID_SEC, sym->name);
+			return ULONG_MAX;
+		}
+	} else if (is_local_sym(sym) || nr_nonlocal != 1) {
+		ERROR("no %s entry for symbol %s in orig vmlinux.o",
+		      KLP_SYMID_SEC, sym->name);
 		return ULONG_MAX;
 	}
 
@@ -386,23 +399,26 @@ unsigned long klp_find_sympos(struct elf *elf, struct symbol *sym)
 		return ULONG_MAX;
 	}
 
-	if (sym->bind != STB_LOCAL)
-		return 0;
-
 	/*
 	 * vmlinux: the final link reorders symbols relative to vmlinux.o,
-	 * so the position needs to be derived from the linked orig vmlinux via
-	 * the .klp.symid table.
+	 * so the position needs to be derived from the linked orig vmlinux.
 	 */
 	if (vmlinux.elf)
 		return find_vmlinux_sympos(sym);
 
+	if (is_undef_sym(sym))
+		return 0;
+
 	/*
 	 * modules: the final .ko preserves symbol table order, so a
 	 * symtab-order count here matches the runtime count done by
 	 * module_kallsyms_on_each_symbol().
 	 */
 	for_each_sym(elf, s) {
+		if (is_undef_sym(s) || is_sec_sym(s) || is_file_sym(s) ||
+		    is_init_sym(s) || !(s->sec->sh.sh_flags & SHF_ALLOC))
+			continue;
+
 		if (!strcmp(s->name, sym->name)) {
 			nr_matches++;
 			if (s == sym)
-- 
2.56.1.987.g2ec0ab4260-goog

