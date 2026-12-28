Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462283;
	b=rIjN7t51n+iZ1pFlfnkd2EIaHegrsWq9U4Hw6Zs3d56YNf+WReoi+40Pz7SE5rHPc9Gb
	 KEMe+CTImXnWpnhItdvIvz3irZLVwfP0ZOwdwrNndJLxXsWZVaOQp/Bp8RJmbahMZAWPE
	 qt15dc33JIscpp5DwWztM000JckVDXarHmTHf+XdODeJJwS4L3ZEcGScLNn7Qh6Ygbz81
	 p8bUHyOuWRgvMzixtpcg+R8sCE6UYQn5DnC4vn9g2bOLmJJsEZZR5Ay/dH9Vo1iogaTmp
	 1DAOKfWJVX7VkSiKYH8a3Dxw2oe67zuT2/SAzcyTTZ+k6jjHt7Q7yAZz3Um9LOR82Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462283;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ew3aCE9GTXXMbXeeqWsOl/HT9lWQsI8PDECeRxwJfKU=;
	b=HDAtOnB0QGxvPXhGYtS2xUDHUxjl4IRqc4LG3J9lC+Cu/MSz0JovoU2TxP7RZO5aia0K
	 XozIy7qJjA3Vbhp2F3wmxBWHdiF3IN2jPFjm38x2SmYvcjFuXrXqPLUD9ny/7x1KsDSy9
	 GHTYrrvPWHZLMGT9PL13izXgNW3O5KNXQGlGv9ST00ql1Ut6BK1qXTG0n+ol9k0n/Rb+q
	 aU/Yic3NYrxe20RR2DmlisIKFclA4CTyZVO8pfZMKEXbsheqiLJ+VS52EIf8ilNxCyYWw
	 RewkuAcKamuJ6KpSXQebnrgD/GfmoWiq47qsRuQFTn0+FS6NcVSXmxBpJKOAItxm3cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DxXj5EBL;
	arc=none smtp.remote-ip=95.215.58.225
Received: from out-225.mta1.migadu.com (out-225.mta1.migadu.com [95.215.58.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE8C606A31F
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BE8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DxXj5EBL
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QMFErGoDB65trCwtESy/9MNsHtLYf/3w2eO/ZD0nHAU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462281; v=1; x=1799067081;
 b=DxXj5EBLibcQv1f7QX6yJylZoTBGBaJNtn+1gM7z/8cW6R4PwoF1TFlErnLOAuJeATHtMyWr
 yGoL8ivboMTCHoq5gl6F+S84gXa0DIXSHkARcdYWsyf8Ga4y0MEOM2OTwIjSWJETH0h/Y9sB7rT
 2mIKBtJEeKxjZpUJSC6PZF70=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b75592f56bf46dff;
	Mon, 28 Dec 2026 12:51:20 +0000
X-Mizu-Trace-ID: b75592f56bf46dff
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/9] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Mon, 28 Dec 2026 04:50:38 -0800
Message-ID: <20261228125043.92863-5-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

Livepatch redirects calls through the original function's ftrace call
site.  klp diff checks for that site by looking only in __mcount_loc.

On architectures such as arm64 and LoongArch, the compiler can record
the sites in __patchable_function_entries instead.  The vmlinux linker
script collects both sections into the same table, but klp diff examines
the relocatable objects before the final link and rejects traceable
functions:

  error: objtool: target: no ftrace call site, can't patch

Scan all __patchable_function_entries sections for traceable functions.
An object can have many sections with that name, typically one per
function.

Use find_pfe_func() to handle entries before the function symbol and
functions with and without BTI C.  Read the PFE offset separately from
each object.  The original offset is needed to identify ftrace sites
and the patched offset to copy function prefixes and PFE entries.

Making the last traceable function notrace can leave the patched object
without any PFE entries.  An overridden weak definition can also leave a
PFE entry without a corresponding function symbol.

Allow either object to have no usable PFE entries.  This also drops the
check for an unknown PFE layout, as klp diff can't reliably distinguish
it from orphan entries.  The arm64 kernel currently uses only the
layouts handled here.

Changed functions are still rejected if no ftrace call site is found in
the original object.

Skip the PFE sections on x86, where they come from CALL_PADDING rather
than ftrace.

Fixes: dee7e5a566e7 ("objtool/klp: Reject changed functions without an ftrace call site")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 66 +++++++++++++++++++++++++---------------
 1 file changed, 42 insertions(+), 24 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 167bfbc2acc2..64803ce3c802 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -288,13 +288,12 @@ static bool pfe_reloc_has_target(struct reloc *reloc)
  *
  *    CONFIG_DYNAMIC_FTRACE_WITH_ARGS with BTI (arm64)
  */
-static int read_pfe_offset(struct elf *elf)
+static void read_pfe_offset(struct elf *elf)
 {
-	bool has_pfe = false;
 	struct section *sec;
 
 	if (__is_defined(ARCH_HAS_PREFIX_SYMBOLS))
-		return 0;
+		return;
 
 	for_each_sec(elf, sec) {
 		struct reloc *reloc;
@@ -304,8 +303,6 @@ static int read_pfe_offset(struct elf *elf)
 		if (!sec->rsec)
 			continue;
 
-		has_pfe = true;
-
 		for_each_reloc(sec->rsec, reloc) {
 			unsigned long target;
 			struct symbol *func;
@@ -319,24 +316,17 @@ static int read_pfe_offset(struct elf *elf)
 			func = find_func_containing(reloc->sym->sec, target);
 			if (func) {
 				elf->pfe_offset = target - func->offset;
-				return 0;
+				return;
 			}
 
 			/* arm64 CALL_OPS */
 			func = find_func_by_offset(reloc->sym->sec, target + 8);
 			if (func) {
 				elf->pfe_offset = -8;
-				return 0;
+				return;
 			}
 		}
 	}
-
-	if (has_pfe) {
-		ERROR("can't find __patchable_function_entries offset");
-		return -1;
-	}
-
-	return 0;
 }
 
 /*
@@ -1273,16 +1263,44 @@ static void mark_traceable_functions(struct elf *elf)
 	struct reloc *reloc;
 
 	sec = find_section_by_name(elf, "__mcount_loc");
-	if (!sec || !sec->rsec)
+	if (sec && sec->rsec) {
+		for_each_reloc(sec->rsec, reloc) {
+			struct symbol *func;
+
+			func = find_func_containing(reloc->sym->sec,
+						    reloc->sym->offset + reloc_addend(reloc));
+			if (func)
+				func->traceable = 1;
+		}
+	}
+
+	/*
+	 * With FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY the call sites are
+	 * recorded in __patchable_function_entries.  An object can have many
+	 * sections with that name, typically one per function.
+	 *
+	 * On x86 those sections are for CALL_PADDING, not ftrace.
+	 */
+	if (__is_defined(ARCH_HAS_PREFIX_SYMBOLS))
 		return;
 
-	for_each_reloc(sec->rsec, reloc) {
-		struct symbol *func;
+	for_each_sec(elf, sec) {
+		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
+			continue;
 
-		func = find_func_containing(reloc->sym->sec,
-					    reloc->sym->offset + reloc_addend(reloc));
-		if (func)
-			func->traceable = 1;
+		for_each_reloc(sec->rsec, reloc) {
+			unsigned long target;
+			struct symbol *func;
+
+			if (!pfe_reloc_has_target(reloc))
+				continue;
+
+			target = reloc->sym->offset + reloc_addend(reloc);
+
+			func = find_pfe_func(reloc->sym->sec, target, elf->pfe_offset);
+			if (func)
+				func->traceable = 1;
+		}
 	}
 }
 
@@ -2518,9 +2536,6 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (read_sym_checksums(e.patched))
 		return -1;
 
-	if (read_pfe_offset(e.patched))
-		return -1;
-
 	if (correlate_symbols(&e))
 		return -1;
 
@@ -2530,6 +2545,9 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (ret > 0)
 		return 0;
 
+	read_pfe_offset(e.orig);
+	read_pfe_offset(e.patched);
+
 	if (validate_traceable_functions(&e))
 		return -1;
 
-- 
2.53.0

