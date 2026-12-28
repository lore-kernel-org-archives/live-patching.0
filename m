Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462314;
	b=bc5FpF1uQUFV3XCZiNqENQ3qlQJAq42KEXjc2tPWdejbja7c+MradLCEOVRB5e5aGUHb
	 CatE3mIUMYK2OdE2VGmUei6R8XUVgVWUograIaNLohxzuzwsnozxHUHJZKkGuZZj3S6IF
	 8tE/LcC7tywkW2XH2F/diJ2pD1L0VKZBM/GxqVbJ1KkACmBawnqP9MJwnKxzEghEPubf8
	 Cj9Yr4Qn40G4sy1A+1TajMK87a4J7zSJWKQMLP2QUoV/PuOWY8Qh3UvdSgB6aB/YUgwjg
	 nxhp/NMnT+5b5JlUXoUW9qEO6PONP8K/WkOLRAt/nhD3tqnwlX/8Cz2JtQhhSdtXi+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462314;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QK4Q8+X2StbiKheueMUtgNfMWnMxhz385HZAWxuNESM=;
	b=p4sIZA/L+Zo+qfj16MyiS9yGvUjbsB1RAMwWCWdUfo0DzSAVFFBnvB5NhBJQ2vb+Sy1Q
	 cVfziXWy97gaQX2Od9zt4P/CCJ+rB5NJqBAglE2YfIhmtx2GpiuT1aizYIidxe4sc+VWC
	 qOSM7bTpOkKmVguxNHSWXwfaeaCBERsXxeRcBC3kCV+kTiix9rWR8U7ln6UaNqHSGxZ7e
	 PinTvC3z4anWjI3p7Sl57wh41NSbvtchKkdtVFkkf8DkbrI3/7LR5eUQAs4Iv/rvdUg79
	 CYIzixud7dH6f/jSRfXKrLumP0Ze+LJcGfN1xAb6QN/XKmwXznFDrmEg0vP7R5aWEUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5VSevRd;
	arc=none smtp.remote-ip=91.218.175.140
Received: from out-140.mta0.migadu.com (out-140.mta0.migadu.com [91.218.175.140])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02CBF606A31F
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02CBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u5VSevRd
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YhVpjYgAZBdprIqeWLC2W0ZUuYxVVBO77aj0tE1AX9E=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462312; v=1; x=1799067112;
 b=u5VSevRd5bbBH8c0H5kT2ChEkrkqd9j66beE6QEEXi6XU6EqJWXls1hQwrFBGbmaPRRKT0np
 4EiLjcVHFtfcVAEJ/r+8M4WDCUJzA7MtZQmonEbPhwjErA8D7Q3kXO0xB4tHngNxv5/s8Cxwa3+
 k5CYixAnfihQtLIGnsdDT9zs=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6f3a5cb2763fed6;
	Mon, 28 Dec 2026 12:51:51 +0000
X-Mizu-Trace-ID: c6f3a5cb2763fed6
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
Subject: [PATCH v4 9/9] objtool/klp: Add test for PFE relocations without a target
Date: Mon, 28 Dec 2026 04:50:43 -0800
Message-ID: <20261228125043.92863-10-dongtai.guo@linux.dev>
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

A linker can leave a PFE relocation for a discarded section, as R_NONE or
with a null symbol.

Check that klp diff ignores such an entry, and still finds the CALL_OPS
offset for a changed and a new function.  Cover a null symbol with and
without R_NONE, and R_NONE with a defined symbol.  Also check that a valid
entry which follows R_NONE in the same section is kept.  Write the entries
by hand, as the compiler-generated objects tested don't contain them.

Verified that the test fails without the R_NONE check, without the
undefined symbol check, and when create_fake_symbols() takes the entry
size from the first relocation or skips a section which starts with
R_NONE.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 .../tests/arm64/fixtures/pfe_no_target.c      | 61 +++++++++++++++++++
 .../objtool/tests/arm64/test-pfe-no-target.sh | 61 +++++++++++++++++++
 2 files changed, 122 insertions(+)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_no_target.c
 create mode 100755 tools/objtool/tests/arm64/test-pfe-no-target.sh

diff --git a/tools/objtool/tests/arm64/fixtures/pfe_no_target.c b/tools/objtool/tests/arm64/fixtures/pfe_no_target.c
new file mode 100644
index 000000000000..a6abef267347
--- /dev/null
+++ b/tools/objtool/tests/arm64/fixtures/pfe_no_target.c
@@ -0,0 +1,61 @@
+// SPDX-License-Identifier: GPL-2.0
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+/*
+ * A PFE entry whose relocation has no target, as a linker can leave for a
+ * discarded section.  Written by hand to get each form reliably.
+ */
+#if defined(NULL_SYM)
+#define RELOC "R_AARCH64_ABS64"
+#elif defined(NONE_NULL_SYM) || defined(MIXED)
+#define RELOC "R_AARCH64_NONE"
+#elif defined(NONE_DEFINED_SYM)
+#define RELOC "R_AARCH64_NONE, target"
+#endif
+
+asm(
+	".pushsection __patchable_function_entries, \"aw\", %progbits\n"
+	"	.balign 8\n"
+	"	.reloc ., " RELOC "\n"
+	"	.quad 0\n"
+#if defined(MIXED) && defined(PATCHED)
+	"	.reloc ., R_AARCH64_ABS64, added - 8\n"
+	"	.quad 0\n"
+#endif
+	".popsection\n");
+
+/* An undefined function, which a lookup of the null symbol can match. */
+int undefined(int x);
+asm(".type undefined, %function");
+
+int target(int x)
+{
+#ifdef PATCHED
+	return undefined(x) + 2;
+#else
+	return undefined(x) + 1;
+#endif
+}
+
+#if defined(PATCHED) && defined(MIXED)
+/* Supply the CALL_OPS prefix without emitting a separate PFE for added. */
+asm(
+	".pushsection .text.added, \"ax\", %progbits\n"
+	"	.globl added\n"
+	"	.type added, %function\n"
+	"	nop\n"
+	"	nop\n"
+	"added:\n"
+	"	nop\n"
+	"	nop\n"
+	"	ret\n"
+	"	.size added, .-added\n"
+	".popsection\n");
+#elif defined(PATCHED)
+int added(int x)
+{
+	return undefined(x) * 3;
+}
+#endif
diff --git a/tools/objtool/tests/arm64/test-pfe-no-target.sh b/tools/objtool/tests/arm64/test-pfe-no-target.sh
new file mode 100755
index 000000000000..fb0e8030246f
--- /dev/null
+++ b/tools/objtool/tests/arm64/test-pfe-no-target.sh
@@ -0,0 +1,61 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# A linker can leave a PFE relocation for a discarded section, as R_NONE or
+# with a null symbol.  klp diff must not infer the PFE offset or the entry
+# size from it.  Use the CALL_OPS layout, as the wrong offset is 0, which is
+# right without CALL_OPS.
+#
+# Valid entries after R_NONE in the same section must be kept.
+
+. "$(dirname "$0")/../lib.sh"
+
+# first_pfe_section <object>: type and symbol of each relocation in it.
+first_pfe_section()
+{
+	in_relocs "$1" | awk '/\.rela__patchable_function_entries/ { pfe = 1 }
+		pfe && /^$/ { exit }
+		pfe && $3 ~ /^R_AARCH64_/ {
+			print $3, (NF > 4 ? $5 : "-")
+		}'
+}
+
+# check <fixture flag> <first relocation> [second relocation in patched.o]
+check()
+{
+	local obj name expected actual
+
+	setup
+	build_pair pfe_no_target.c -fpatchable-function-entry=4,2 "$1"
+
+	for obj in "$orig_obj" "$patched_obj"; do
+		expected="$2"
+		if [ "$obj" = "$patched_obj" ] && [ -n "${3:-}" ]; then
+			expected+=$'\n'"$3"
+		fi
+		actual="$(first_pfe_section "$obj")"
+		[ "$actual" = "$expected" ] ||
+			fail "$1: first PFE section in $obj: expected '$expected', got '$actual'"
+		in_symbols "$obj" |
+			awk '$4 == "FUNC" && $7 == "UND" && $8 == "undefined"' | grep -q . ||
+			fail "$1: no undefined function in $obj"
+	done
+
+	run_diff
+	assert_patched target
+	assert_patched added
+	assert_reloc_count __patchable_function_entries 2
+	for name in target added; do
+		section_relocs __patchable_function_entries |
+			awk -v n="$name" '$3 == "R_AARCH64_ABS64" && $5 " " $6 " " $7 == n " - 8"' |
+			grep -q . || fail "$1: expected a PFE relocation to $name - 8"
+	done
+	cleanup
+}
+
+check -DNULL_SYM "R_AARCH64_ABS64 -"
+check -DNONE_NULL_SYM "R_AARCH64_NONE -"
+check -DNONE_DEFINED_SYM "R_AARCH64_NONE target"
+check -DMIXED "R_AARCH64_NONE -" "R_AARCH64_ABS64 added"
+
+pass "PFE relocations without a target are ignored"
-- 
2.53.0

