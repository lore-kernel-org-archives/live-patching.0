Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286156;
	b=YptMbTVsbZILGmFicThUYXmld/xWxnzh4+947RbGGcC/X75Bez8rFSMOM5hUgw6zpZ83
	 /1LYWCW6A9TEzsNO082DIiz47Fm8+/5Fqco05e/eIWhxR8a1F4tEQmaFizmFjAIBY2K2H
	 EqmNqOznhaIcduNyYgziqfagg8mWEZ4439jbJzBetRpLvvtSzfCT50rXwwUEcj+zcLPD0
	 EWnaYzAdhLjJX7zZ/qOt6Z4nAQ8anwsWiQlQW56aZkHoun5AREs1BJesZr76uFzE8f4lN
	 egPHqa4dU7y+LdlfCIYydLaOmotttE2B6gxWalEAmQpGf8ww96avo6q02oX9f8gXW0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286156;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7HzSlsnXE61ZcxAekicG6S7Li2IftfJWR7C9ImCb+8s=;
	b=uHW90JmeUgFCi9MeTu8tXPBf6mGd5y3bDadcva7LBnxvr2u6WeBW0JN3gL/LrnUvUAXA
	 IAxksLcI/KbdFxdMrSa40s5kyC8lPg2RLWHOt9sHmw5unSf3a867c8NhiQQcthXg6GerI
	 mHzexJ2dF0pDZXXFMB3FvqgDswj1FeUp3E1xECTLVzcBaF4/IdtljEOPZOJ47omfcEFBC
	 qeEDZ2PFZSGg9L/A8tNPEJRde9q0Qra4AzerKMUTq3KBouIwx49aEOqrpNWs33b0RItCx
	 2fFjrtxUiIL/h74nm3S4A2D+oRLJSZRMptzZZpi2VRmNmIJwbATZctopudBVDDAB9Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="vl4z/xvl";
	arc=none smtp.remote-ip=95.215.58.28
Received: from out-28.mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86711606A31F
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86711606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vl4z/xvl
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VMDe6KMETIFe4+rthdv+LZc8jjoOSAtUH2BacHCBo94=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798286153; v=1; x=1798890953;
 b=vl4z/xvl3X1yn0LMStYwg1LhIkTK0fZUYnfl8sTncSTsxPuagJoGMrBw4+iHRAEOSsuW31vA
 eMQ3zmHWeTvo3htS6zlrArzhxaajGnUhsZJoXhv1Cy1dfhV03bIYqcnCJseRzq4kaHcZvlmKDwn
 9KKUIfVyisftNbsMNrBKDDrU=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1f7084b66be1555a;
	Sat, 26 Dec 2026 11:55:53 +0000
X-Mizu-Trace-ID: 1f7084b66be1555a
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
Subject: [PATCH v3 2/6] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Sat, 26 Dec 2026 03:55:19 -0800
Message-ID: <20261226115523.224712-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226115523.224712-1-dongtai.guo@linux.dev>
References: <20261226115523.224712-1-dongtai.guo@linux.dev>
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

Skip R_NONE entries when looking up functions, as their null symbol can
match an undefined function.  Skip the PFE sections on x86, where they
come from CALL_PADDING rather than ftrace.

Fixes: dee7e5a566e7 ("objtool/klp: Reject changed functions without an ftrace call site")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 73 ++++++++++++++++++++++++++--------------
 1 file changed, 48 insertions(+), 25 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 49442f65ae9d..4d0b27da96d9 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -278,13 +278,12 @@ static int read_sym_checksums(struct elf *elf)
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
@@ -294,34 +293,30 @@ static int read_pfe_offset(struct elf *elf)
 		if (!sec->rsec)
 			continue;
 
-		has_pfe = true;
-
 		for_each_reloc(sec->rsec, reloc) {
-			unsigned long target = reloc->sym->offset + reloc_addend(reloc);
+			unsigned long target;
 			struct symbol *func;
 
+			if (reloc_type(reloc) == R_NONE)
+				continue;
+
+			target = reloc->sym->offset + reloc_addend(reloc);
+
 			/* arm64 func */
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
@@ -1258,16 +1253,44 @@ static void mark_traceable_functions(struct elf *elf)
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
+			if (reloc_type(reloc) == R_NONE)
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
 
@@ -2490,9 +2513,6 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (read_sym_checksums(e.patched))
 		return -1;
 
-	if (read_pfe_offset(e.patched))
-		return -1;
-
 	if (correlate_symbols(&e))
 		return -1;
 
@@ -2502,6 +2522,9 @@ int cmd_klp_diff(int argc, const char **argv)
 	if (ret > 0)
 		return 0;
 
+	read_pfe_offset(e.orig);
+	read_pfe_offset(e.patched);
+
 	if (validate_traceable_functions(&e))
 		return -1;
 
-- 
2.53.0

