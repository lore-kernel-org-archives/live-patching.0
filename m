Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334805;
	b=ak1PtM1AfmWLjOFI3LxEE12COSO+VpbKvUKIIc5FINbgjUREOT0eFhemuGHhljLq6mXV
	 xIHKoyoYwehdw/UGoLnawc2YgDkyfXYzLZKrIi5vK50OBii0wcyj3qP+NvLljsLyN6aO7
	 iEmkhVKVn1nEW8D9HdL1Af3LewSyoX6cCTxFQLmA1zwSNrfkeYyDn+Qz1GiOOxLTQyMWb
	 OYiDxB5xeWeMadd6bunfa+MaJ2jgaS1qCRaHbILyhyXsfZqmCjC2bEQY2brVJ/JPYTI03
	 JI9eLw5dQLCVZ09isTiaD63qIbMXSKFl1aTIdEz5nNw+kuUWbFxcQzKyrYMk4us5Jkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334805;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PJTw0qvHu1T8LDrZHLLi91pnTEIKTSgreuRjzUaUsR8=;
	b=qzaJH4XpZOEA9lpz2K+RtZcnKejkLd2qom55VqV0oYGjxN0ZoIq9fwRyu1OogCvc/DYN
	 esOy632f0MmjJj31TZ4Bc5Jz7QQIDlOI1HC8RNM3iY1lTZP5BBeJdozYkoW++JQ/S52oM
	 JXsTr81qjsxsspxKACce63TEBunsc3y/y4E5pbMmm01Wj255UU6oTuON4UQQ/ukdjqh4O
	 iLg12EUrRK24qO/yPbS9wHUsHgayoBV5dEW+KyRHcA+B07dKwhBuvpBWdGjVNpRvaWVS3
	 nfsx42RR+k2QLOukMa5MdGGugzg7TIfiBE2h8YvTB1NG/W4eyqHmWdzbisBCikVklJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b="tcyf7DF/";
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 361F5606A338;
	Tue, 15 Dec 2026 11:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 361F5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=tcyf7DF/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=PJTw0qvHu1T8LDrZHLLi91pnTEIKTSgreuRjzUaUsR8=; b=tcyf7DF/UjNi
	fw2Z4a92oF957FlRkLXTR76Jt0Fh9ZmJjqx1bwXDHlTymktGHb6VcFiE47yKeFcDYMUJcjuimv4mS
	DWCvjRwSvXcoBfsS6+wN93GtQvhzMO1k+clpYJsULMCWikqS6sheWRwa5swMtl5YU6h2dRNlYYb95
	BpFUXWNy39DBFW9G/uijaS4XiX9zf1bNHhsx0z9TY//ylU0mtNSMxoN4R+v2QNmw95SGkGzIDyRRj
	AOKegxk/vCZs3BUK5BAv/7Ql3MoBOll1q9oEtPljqg8T28yg9tb+aMXTcTJ01qY7MPkL8zEwg3tXl
	aeADxOXh35a41N+YRdY10w==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs5-00HAGc-0H;
	Tue, 15 Dec 2026 12:39:36 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/6] objtool/klp: Reference the original function when its address is taken
Date: Tue, 15 Dec 2026 14:39:36 +0300
Message-ID: <20261215113937.976071-6-efim.shevrin@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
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

klp diff turns every reference to a function included in the patch
module into a regular reloc to the copy in the module.  This is right
for a call or a jump.  But when patched code takes the address of a
changed function, the pointer can outlive the patch module.

For example, a patch changes a timer callback and the function which
arms the timer.  The armed timer keeps the address of the callback in
the patch module.  When the livepatch is replaced or disabled and its
module is unloaded, the timer points into freed module text, and the
kernel crashes when it fires.

The address of the original function is always valid, and a call to it
is redirected by ftrace to the current version of the function.  So
when text takes the address of the start of a changed function, create
a klp reloc to the original instead.  kpatch-build does the same on
x86.  As for any call of a patched function, the version which runs
then depends on the patch state of the task.

Calls, jumps and references into the middle of a function still use the
copy.  So does a new function: it has no original.  With IBT, so does a
function whose original has no ENDBR or has it sealed: it can't be
called through a pointer.  For example, gcc emits no ENDBR for a static
function until its address is taken.

Only relocs in text are handled.  A pointer in data of the patch
module still refers to the copy.  This includes a constant which the
compiler makes for an initializer of a local struct.  So patched code
must not compare a pointer from such data with the address of the
function.

Where the reference stays on the copy, the pointer still must not be
used after the patch module is unloaded.

The klp reloc needs a placeholder symbol for the regular reloc which is
kept until post-link.  The clone of an included function is the copy
itself and must not become a tombstone, so use the klp symbol as the
placeholder.  The original lives in the patched object, so do not look
at exports for the klp symbol name.

Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diffing object files")
Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/klp-diff.c | 91 ++++++++++++++++++++++++----------------
 1 file changed, 54 insertions(+), 37 deletions(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index c73225fd633..1d41ee9f1cb 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1265,7 +1265,7 @@ static bool takes_func_addr(struct reloc *reloc)
  * the kernel arch relocation code knows to apply them and where to find the
  * symbols.  Particularly, duplicate static symbols need to be disambiguated.
  */
-static bool klp_reloc_needed(struct reloc *patched_reloc)
+static bool klp_reloc_needed(struct elfs *e, struct reloc *patched_reloc)
 {
 	struct symbol *patched_sym = patched_reloc->sym;
 	struct export *export;
@@ -1274,9 +1274,21 @@ static bool klp_reloc_needed(struct reloc *patched_reloc)
 	if (patched_sym->dont_correlate)
 		return false;
 
-	/* For included functions, a regular reloc will do. */
+	/*
+	 * For included functions, a regular reloc will do.  But if text takes
+	 * the address of a changed function, use the original function: the
+	 * pointer can be used after the patch module is unloaded.
+	 *
+	 * Calls, jumps and references into the middle of the function need the
+	 * copy.  Only a changed, not cold function has a klp_func, see
+	 * create_klp_sections().  If IBT does not let the original be called
+	 * indirectly, there is only the copy to point to.
+	 */
 	if (patched_sym->included)
-		return false;
+		return patched_sym->changed && !is_cold_func(patched_sym) &&
+		       is_text_sec(patched_reloc->sec->base) &&
+		       takes_func_addr(patched_reloc) &&
+		       orig_can_call_indirect(e, patched_sym);
 
 	/*
 	 * If exported by a module, it has to be a klp reloc.  Thanks to the
@@ -1476,40 +1488,11 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 	}
 
 	/*
-	 * Keep the original reloc intact for now to avoid breaking objtool run
-	 * which relies on proper relocations for many of its features.  This
-	 * reloc now targets a functionally dead tombstone symbol and will be
-	 * disabled later by "objtool klp post-link".
-	 *
-	 * Convert the symbol to UNDEF/WEAK and rename to
-	 * .klp.tombstone.sym_name to prevent modpost from printing warnings or
-	 * creating false module dependencies.  The prefix is hidden from the
-	 * objtool run itself by read_symbols().
-	 */
-
-	sym = patched_sym->clone;
-	if (!sym) {
-		if (snprintf_check(tombstone_name, SYM_NAME_LEN,
-				   KLP_TOMBSTONE_PREFIX "%s", patched_sym->name))
-			return -1;
-
-		sym = elf_create_symbol(e->out, tombstone_name, NULL,
-					STB_WEAK, patched_sym->type, 0, 0);
-		if (!sym)
-			return -1;
-
-		patched_sym->clone = sym;
-		sym->clone = patched_sym;
-	}
-
-	if (!elf_create_reloc(e->out, sec, offset, sym, addend, reloc_type(patched_reloc)))
-		return -1;
-
-	/*
-	 * Create the KLP symbol.
+	 * Create the KLP symbol.  The original of an included function is in
+	 * this object, even if another object exports the same name.
 	 */
 
-	if (export) {
+	if (export && !patched_sym->included) {
 		sym_modname = export->mod;
 		sym_orig_name = export->sym;
 		sympos = 0;
@@ -1540,6 +1523,40 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 			return -1;
 	}
 
+	/*
+	 * Keep the original reloc intact for now to avoid breaking objtool run
+	 * which relies on proper relocations for many of its features.  This
+	 * reloc now targets a functionally dead tombstone symbol and will be
+	 * disabled later by "objtool klp post-link".
+	 *
+	 * Convert the symbol to UNDEF/WEAK and rename to
+	 * .klp.tombstone.sym_name to prevent modpost from printing warnings or
+	 * creating false module dependencies.  The prefix is hidden from the
+	 * objtool run itself by read_symbols().
+	 *
+	 * For an included function use the KLP symbol instead.  Its clone is
+	 * the copy in the patch module, or is not created yet, and must not
+	 * become a tombstone.
+	 */
+
+	sym = patched_sym->included ? klp_sym : patched_sym->clone;
+	if (!sym) {
+		if (snprintf_check(tombstone_name, SYM_NAME_LEN,
+				   KLP_TOMBSTONE_PREFIX "%s", patched_sym->name))
+			return -1;
+
+		sym = elf_create_symbol(e->out, tombstone_name, NULL,
+					STB_WEAK, patched_sym->type, 0, 0);
+		if (!sym)
+			return -1;
+
+		patched_sym->clone = sym;
+		sym->clone = patched_sym;
+	}
+
+	if (!elf_create_reloc(e->out, sec, offset, sym, addend, reloc_type(patched_reloc)))
+		return -1;
+
 	/*
 	 * Create the __klp_relocs.<objname> entry.  This will be converted to
 	 * an actual KLP rela by "objtool klp post-link".
@@ -1621,7 +1638,7 @@ static int clone_reloc(struct elfs *e, struct reloc *patched_reloc,
 	struct symbol *out_sym;
 	bool klp;
 
-	klp = klp_reloc_needed(patched_reloc);
+	klp = klp_reloc_needed(e, patched_reloc);
 
 	dbg_clone_reloc(sec, offset, patched_sym, addend, export, klp);
 
@@ -1980,7 +1997,7 @@ static int validate_special_section_klp_reloc(struct elfs *e, struct symbol *sym
 			continue;
 		}
 
-		if (!klp_reloc_needed(reloc))
+		if (!klp_reloc_needed(e, reloc))
 			continue;
 
 		export = find_export(reloc->sym);
-- 
2.47.1

