Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334804;
	b=5b9ByNrxkwyCKIGWsDFfXxo6l1rcK4K+tWAO9J1s6TXYrlP0WkUIFj/6ogAq/vGlZUcj
	 ZsBZyB9QyA3tjqR2v8WjtEf6fWTyZKOEQl5e/Hco9U7sgneAnBQIYdb7ohB8ijmlAYWZa
	 BV5kKFrjNyShc7s0D/bt1XMFO3LP46AW9KXTN0oYUHASl8swu01gwUHFO/lASz+KpxAPo
	 c93MthXrth+MGCYnNsVg0PpRVy5vynwhRsXgVAlG+79XOJI7bNt+uri4XeGBaaWW8lmvj
	 zhxBQTFYhBGzOQHAFYAtYWjy7jQsKUoEel+6cPcKlJuoeUNCwazntGtApkZ1dIjCuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334804;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QSJr3xjqW6ls2BoCHzEeH1VitHTeGKPDHY8I4e66yDc=;
	b=rM7xeyCVdlAWrD+2mNLjaEQViyyjbSHduLehvIfD6wIlQ0CQS9YO90/eMMRmouEmjoYg
	 mjsgHp/W5UCcebL9JH2mtlGIEP5Fb3RY4Wyt04uLGgestH8AoTOatFR3zGiLZsNO2bUrC
	 BbFv3BUjRLn/s/16H7ixM/ktJeE6ULxcfzIAbCosfvWm6AVAyg5lGiIvZAcXQwXNlaG0m
	 dGwVubkKMh1KgI/Dbjec5EotiXvHCiHedmqqw+m4U/5btarcja4iPZAIkFPFmQ88YC/8L
	 BpTYXSrc9xtjh29n7WiuYzmMr834nqlFcvw/sIFDEx9CJWK7uHFisnEzMdQ83FjCQhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=wobELOMB;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838D4606A31D;
	Tue, 15 Dec 2026 11:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 838D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=wobELOMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=QSJr3xjqW6ls2BoCHzEeH1VitHTeGKPDHY8I4e66yDc=; b=wobELOMB5zlg
	90r4IWO/N8B+WbOIvQWp21s2ItBr1gwJMv5ipUii2R/aIi9pvMNySp5kC+MXWJXzVKbId/SdeRprA
	IlV/bPKH5sgn6/1s+IiSFXr2903HmEmVFdOK0pFInMx2gHZgHQYGuwYSq4pRPHmXRdy7mIjHOFvx/
	FrRL4FYHeCU6TLBiG3VU+DakGiS8ANAOwo+kmm9DUglCRftylK44kbmpLhZdx9+h+K/RJ7VnAvS7c
	JdcBbpHBMlKEIVbds7264chwoaIAcqWZqyFlL/l48V5Jl9YVGO747N3GDov/W7Fb+My2XYZ+xp24g
	FRuTk+ma8I5QepWXpfGn7Q==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs3-00HAGc-0B;
	Tue, 15 Dec 2026 12:39:34 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/6] objtool/klp: Reject the address of a function with no usable ENDBR
Date: Tue, 15 Dec 2026 14:39:34 +0300
Message-ID: <20261215113937.976071-4-efim.shevrin@virtuozzo.com>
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

With IBT an indirect call must land on ENDBR.  objtool lists in
.ibt_endbr_seal every ENDBR of a function whose address is never taken,
and the kernel overwrites these at boot or at module load.

A patch can take the address of such a function.  If the function is
not included in the patch module, klp diff turns the reference into a
klp reloc to the original function, which has no ENDBR at run time.
The livepatch builds and loads, and the first call through the pointer
raises #CP.

Make klp diff fail if a klp reloc takes the address of the start of a
function, and the original function has no ENDBR or its ENDBR is
sealed.  ENDBR in the patched function tells that the kernel is built
with IBT.  Relocs in sections which validate_ibt() ignores are not
checked.

Like validate_ibt(), the check does not look at how the address is
used, so a patch which only compares it is rejected too.

Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diffing object files")
Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/arch/x86/decode.c      | 12 +++++
 tools/objtool/include/objtool/arch.h |  1 +
 tools/objtool/klp-diff.c             | 65 ++++++++++++++++++++++++++++
 3 files changed, 78 insertions(+)

diff --git a/tools/objtool/arch/x86/decode.c b/tools/objtool/arch/x86/decode.c
index 373187553b3..a5f0c97fa5c 100644
--- a/tools/objtool/arch/x86/decode.c
+++ b/tools/objtool/arch/x86/decode.c
@@ -134,6 +134,18 @@ u64 arch_adjusted_addend(struct reloc *reloc)
 	return addend + insn_off + insn.length - reloc_offset(reloc);
 }
 
+bool arch_func_has_endbr(struct symbol *func)
+{
+	static const unsigned char endbr64[] = { 0xf3, 0x0f, 0x1e, 0xfa };
+	struct section *sec = func->sec;
+
+	if (func->offset + sizeof(endbr64) > sec_size(sec))
+		return false;
+
+	return !memcmp(sec->data->d_buf + func->offset, endbr64,
+		       sizeof(endbr64));
+}
+
 /*
  * Does the reloc take the address of the start of its symbol?  A reloc in a
  * direct call or jump does not.  Other relocs in code, like "mov $func, %reg"
diff --git a/tools/objtool/include/objtool/arch.h b/tools/objtool/include/objtool/arch.h
index c9d1a65ebe2..43d1ff2268c 100644
--- a/tools/objtool/include/objtool/arch.h
+++ b/tools/objtool/include/objtool/arch.h
@@ -89,6 +89,7 @@ unsigned long arch_jump_destination(struct instruction *insn);
 s64 arch_insn_adjusted_addend(struct instruction *insn, struct reloc *reloc);
 u64 arch_adjusted_addend(struct reloc *reloc);
 bool arch_reloc_takes_addr(struct reloc *reloc);
+bool arch_func_has_endbr(struct symbol *func);
 
 const char *arch_nop_insn(int len);
 const char *arch_ret_insn(int len);
diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 95d0d86666d..c73225fd633 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -10,6 +10,7 @@
 #include <objtool/objtool.h>
 #include <objtool/warn.h>
 #include <objtool/arch.h>
+#include <objtool/check.h>
 #include <objtool/klp.h>
 #include <objtool/util.h>
 #include <objtool/special.h>
@@ -1205,6 +1206,58 @@ static const char *find_modname(struct elfs *e)
 	return modname;
 }
 
+/*
+ * With IBT an indirect call must land on ENDBR.  A function can not be called
+ * through a pointer if it has no ENDBR, or if its ENDBR is listed in
+ * .ibt_endbr_seal: the kernel overwrites such ENDBR at boot or module load.
+ */
+static bool ibt_can_call_indirect(struct elf *elf, struct symbol *func)
+{
+	struct section *sec;
+	struct reloc *reloc;
+
+	if (!arch_func_has_endbr(func))
+		return false;
+
+	sec = find_section_by_name(elf, ".ibt_endbr_seal");
+	if (!sec || !sec->rsec)
+		return true;
+
+	for_each_reloc(sec->rsec, reloc) {
+		if (reloc->sym->sec == func->sec &&
+		    reloc->sym->offset + reloc_addend(reloc) == func->offset)
+			return false;
+	}
+
+	return true;
+}
+
+/*
+ * Can the original of a patched function be called through a pointer?  ENDBR
+ * in the patched function means the kernel is built with IBT.
+ */
+static bool orig_can_call_indirect(struct elfs *e, struct symbol *patched_sym)
+{
+	if (!arch_func_has_endbr(patched_sym))
+		return true;
+
+	return ibt_can_call_indirect(e->orig, patched_sym->twin);
+}
+
+/* Does the reloc take the address of the start of a function? */
+static bool takes_func_addr(struct reloc *reloc)
+{
+	struct section *sec = reloc->sec->base;
+
+	if (!is_func_sym(reloc->sym))
+		return false;
+
+	if (ibt_ignore_sec(sec))
+		return false;
+
+	return arch_reloc_takes_addr(reloc);
+}
+
 /*
  * Copying a function from its native compiled environment to a kernel module
  * removes its natural access to local functions/variables and unexported
@@ -1410,6 +1463,18 @@ static int clone_reloc_klp(struct elfs *e, struct reloc *patched_reloc,
 		}
 	}
 
+	/*
+	 * If the reloc takes the address of a function, the original must be
+	 * callable through a pointer.
+	 */
+	if (patched_sym->twin && takes_func_addr(patched_reloc) &&
+	    !orig_can_call_indirect(e, patched_sym)) {
+		ERROR_FUNC(patched_reloc->sec->base, reloc_offset(patched_reloc),
+			   "can't take the address of %s(): with IBT the original can't be called indirectly",
+			   patched_sym->name);
+		return -1;
+	}
+
 	/*
 	 * Keep the original reloc intact for now to avoid breaking objtool run
 	 * which relies on proper relocations for many of its features.  This
-- 
2.47.1

