Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782273;
	b=EtM3+XWPPIdd8VfGehKa5bOv83RAn5wyq2ge8VetC6cf0DF2Z+Uk858HAp6fjO+nYUCn
	 9EAytb+8/WU73/u4vp4+AE4ozcQ5ZKB/c8uaWbiGB+l2wgYMoRORWcyV14/hwlRiM/nO7
	 Y+S18v1lXhLpn+Go4Auk7yv30euIaRCeU0eoZUxYRFKC5N5sFZeXStfyDjxtCwqgg8Sll
	 yIOlT5+XFLADzp8V2gAcD6xZudRyInj62ZTf9J69D02krjAMl9BdQpoeRO10s+YgCnAIk
	 LKmT451T3FnXX3OAk4CMfGJ7h//B4/jHafRTkQbkclhKUhUzY9eBQ19Oh1LUO9f6YlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782273;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a7wDT2m095MRuycKpB55OoEiCJnT5McfAf09mdB7FMs=;
	b=epXMMKk5lSTYe74TA5qpu1Qtayx3anpA+KBwLY80bEJmhEjh5UacyTJunIjKkxcWuH+e
	 QjgeJd8COvPyupH48EROwAhIOcvA6XD9BnaszKzbP+rTLHrcm9O8S5xpggDDpQpe6MNgD
	 z7fuaqcT5B/+EB7JFuzBTi8tT3IQZ7KjChPDs4GhkCUxeaJCSXnnKZXLAXKmz0OOkOxj4
	 kl7wZMqnTPInqxtLdrPhtys8g7G23puC6PqeoYtwP+t2Fxiv01CIrOwVPlLPlIe6GtGvH
	 bbJM3c5EY3IyUZnBm6sieZ17WN5VD7NO5Q2QT1B5LzTVzSM4IcX6lErT+spieIO4LnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tHuPE6Qn;
	arc=none smtp.remote-ip=91.218.175.104
Received: from mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF11C606A332
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 15:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF11C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tHuPE6Qn
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=NVSKx2Jq25BhNtX0UzdRnMXWGWu0TL9Dt33rZSpovY4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782271; v=1; x=1798387071;
 b=tHuPE6QneXTxYcjKVIKMEKHrhC3H5iuiuEVuqZMhWFD4A19PItnXzdH4/B/trPfsnjz3XDty
 8N0Unh4kh6SSYvQ24odCdJ9SDl3NnmsjqRoTwTVpbsbqXwQ+uiye152zR0VkCT+L75WCimkwwPU
 1KQ9I7p0tv/8MwqlCe0xqPg4=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b3b1518b2427d09;
	Sun, 20 Dec 2026 15:57:50 +0000
X-Mizu-Trace-ID: 6b3b1518b2427d09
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
Subject: [PATCH v2 2/5] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Sun, 20 Dec 2026 07:57:36 -0800
Message-ID: <20261220155739.400833-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220155739.400833-1-dongtai.guo@linux.dev>
References: <20261220155739.400833-1-dongtai.guo@linux.dev>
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
the sites in __patchable_function_entries instead.  The linker script
collects both sections into the same table, but klp diff examines the
individual objects before linking and rejects traceable functions:

  error: objtool: target: no ftrace call site, can't patch

Scan all __patchable_function_entries sections for traceable functions.
An object can have many sections with that name, typically one per
function.

Use find_pfe_func() to handle entries before the function symbol and
functions with and without BTI C.  Read the PFE offset from the original
object, since making the only traceable function notrace can leave the
patched object without any PFE entries.

Fixes: dee7e5a566e7 ("objtool/klp: Reject changed functions without an ftrace call site")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 49 +++++++++++++++++++++++++++++++---------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 49442f65ae9d..66f7df6cb8ad 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1258,16 +1258,34 @@ static void mark_traceable_functions(struct elf *elf)
 	struct reloc *reloc;
 
 	sec = find_section_by_name(elf, "__mcount_loc");
-	if (!sec || !sec->rsec)
-		return;
+	if (sec && sec->rsec) {
+		for_each_reloc(sec->rsec, reloc) {
+			struct symbol *func;
 
-	for_each_reloc(sec->rsec, reloc) {
-		struct symbol *func;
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
+	 */
+	for_each_sec(elf, sec) {
+		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
+			continue;
 
-		func = find_func_containing(reloc->sym->sec,
-					    reloc->sym->offset + reloc_addend(reloc));
-		if (func)
-			func->traceable = 1;
+		for_each_reloc(sec->rsec, reloc) {
+			unsigned long target = reloc->sym->offset + reloc_addend(reloc);
+			struct symbol *func;
+
+			func = find_pfe_func(reloc->sym->sec, target, elf->pfe_offset);
+			if (func)
+				func->traceable = 1;
+		}
 	}
 }
 
@@ -2490,9 +2508,6 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (read_sym_checksums(e.patched))
 		return -1;
 
-	if (read_pfe_offset(e.patched))
-		return -1;
-
 	if (correlate_symbols(&e))
 		return -1;
 
@@ -2502,6 +2517,18 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (ret > 0)
 		return 0;
 
+	/*
+	 * Read the offsets only if something changed: read_pfe_offset() fails
+	 * if no PFE entry has a function symbol.
+	 *
+	 * The patched object may have no PFE entries even if the original does.
+	 */
+	if (read_pfe_offset(e.orig))
+		return -1;
+
+	if (read_pfe_offset(e.patched))
+		return -1;
+
 	if (validate_traceable_functions(&e))
 		return -1;
 
-- 
2.53.0

