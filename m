Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462307;
	b=rbBBYJCJiv2skb51069pOfu2kd6nsirIwxKHHW6HWHYUdpJAeW0/oBS4zTHEkeTYwo+3
	 q/ldKK5BN6wfpxcMqhbTPtuYp0QFgBPfS5ukuifaIoytubFUkRde+T/LjY9gnGiZ0jt0l
	 ha6Rr9JJy1E3dd6P/Xl+FYikd9pjX39D0o2id0lzxUl2SdjZvUfCm6L7OKWa5coY78tiL
	 aX3YySkGbhNyon0cAz6mYdcegoW6Hn+Yp9AMhrvy8i7JmJOZ8k9rSRJyc3WF9/xAWA3dp
	 2Jp8//7fWNh2dYYO+GO96ngflVueXWgmCVdti4NPT9uiBvUqR2zXYX84E1zX/GfTI1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462307;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8AZdwkeuNjmy6QS8tsCiSEmIJzk5hi9g6zecw6QlwII=;
	b=yL1cxlupglRVefU3Nvxd5F7GfqrC9IDW7G+Z2lVetdsXhSpHpClzSb8324JnaclheB6g
	 jSpxt3SHDFY2d3QX6djvdfs0a8/hXBidf0SI34eBMGkcOG+jIowTI/+oMOYVXAc6uDJho
	 AIUpl8TDSSUmFBlTDrYz+guNLsY2eWXa/ZwvzMdRv4Oat24F4m2qgUUZV/60KuLXbEK/l
	 vUb48oCNF5UMTAtiML3i1qI55zLgckGpYSh/yJBOVainQnoADD3t0qCyMPk6ww91DkU7H
	 orWA9JyHbZPELjASnfjR9Xgp3vNe04y/kjvgbrZLqP3c1TcECFpTRldxnzdX3zsS+wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eNK7T2JB;
	arc=none smtp.remote-ip=95.215.58.246
Received: from out-246.mta1.migadu.com (out-246.mta1.migadu.com [95.215.58.246])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B7DE606A683
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B7DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=eNK7T2JB
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=DmuApgNg5wMXU7vZBvpsBslQ6haIVqk/CWbmCs0J/gc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462304; v=1; x=1799067104;
 b=eNK7T2JB32YhajaXNV2wQaTLXTFbnM0ubheN96QKAgw+qFPf0RJmsC/jQqVifo/v5nxSxq4c
 TEs3DkOqnWy/nim+6snUL2i8gi4b90RJv8g3PqVVqOjU51wr6K1/8IRUF6t3G3KwvtqQ2v17PM/
 q306dCvpTf4aCgjuE/+vHUVM=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 21e6d27651ceef4b;
	Mon, 28 Dec 2026 12:51:44 +0000
X-Mizu-Trace-ID: 21e6d27651ceef4b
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
Subject: [PATCH v4 8/9] objtool/klp: Add test for arm64 objects with only orphan PFE entries
Date: Mon, 28 Dec 2026 04:50:42 -0800
Message-ID: <20261228125043.92863-9-dongtai.guo@linux.dev>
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

An overridden weak definition can leave a PFE entry without a
corresponding function symbol.  If an object contains only such entries,
klp diff can't determine the PFE layout from it.

Check that unrelated orphan entries don't prevent klp diff from adding a
traceable function, making the only traceable function notrace, or
adding a notrace function.

Also check that changing an existing notrace function is rejected with a
missing ftrace call site error.

Verified that making read_pfe_offset() fail on objects containing only
orphan PFE entries breaks all four test cases.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 .../objtool/tests/arm64/fixtures/pfe_orphan.c | 56 +++++++++++++
 tools/objtool/tests/arm64/pfe.sh              | 14 ++++
 tools/objtool/tests/arm64/test-pfe-orphan.sh  | 82 +++++++++++++++++++
 3 files changed, 152 insertions(+)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_orphan.c
 create mode 100644 tools/objtool/tests/arm64/pfe.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-orphan.sh

diff --git a/tools/objtool/tests/arm64/fixtures/pfe_orphan.c b/tools/objtool/tests/arm64/fixtures/pfe_orphan.c
new file mode 100644
index 000000000000..76dcf9803a77
--- /dev/null
+++ b/tools/objtool/tests/arm64/fixtures/pfe_orphan.c
@@ -0,0 +1,56 @@
+// SPDX-License-Identifier: GPL-2.0
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+/* Match notrace with CC_USING_PATCHABLE_FUNCTION_ENTRY. */
+#define notrace __attribute__((patchable_function_entry(0, 0)))
+
+/*
+ * A PFE entry with no function symbol at its target.  Written by hand because
+ * the compiler gives every function it emits a symbol.
+ */
+#if !defined(NEW_ORPHAN) || defined(PATCHED)
+asm(".pushsection .text.orphan, \"ax\", %progbits\n"
+    "	nop\n"
+    "	nop\n"
+    "	ret\n"
+    ".popsection\n"
+    ".pushsection __patchable_function_entries, \"awo\", %progbits, .text.orphan\n"
+    "	.balign 8\n"
+    "	.quad .text.orphan\n"
+    ".popsection\n");
+#endif
+
+#ifdef ADD_FUNCTION
+
+notrace int unchanged(int x)
+{
+	return x + 1;
+}
+
+#ifdef PATCHED
+#ifdef NEW_ORPHAN
+notrace
+#endif
+int added(int x)
+{
+	return x * 3;
+}
+#endif
+
+#else /* !ADD_FUNCTION */
+
+#if defined(PATCHED) || defined(CHANGE_NOTRACE)
+notrace
+#endif
+int target(int x)
+{
+#ifdef PATCHED
+	return x + 2;
+#else
+	return x + 1;
+#endif
+}
+
+#endif
diff --git a/tools/objtool/tests/arm64/pfe.sh b/tools/objtool/tests/arm64/pfe.sh
new file mode 100644
index 000000000000..3fe47d781fca
--- /dev/null
+++ b/tools/objtool/tests/arm64/pfe.sh
@@ -0,0 +1,14 @@
+# SPDX-License-Identifier: GPL-2.0
+# Print the offset of a section-relative PFE from its function symbol.
+pfe_offset()
+{
+	local obj="$1" name="$2" entry start
+
+	entry="$(in_relocs "$obj" | awk -v s=".text.$name" '
+		/\.rela__patchable_function_entries/,/^$/ {
+			if ($3 == "R_AARCH64_ABS64" && $5 == s && $6 == "+") print $7
+		}')"
+	start="$(in_symbols "$obj" | awk -v f="$name" '$4 == "FUNC" && $8 == f { print $2 }')"
+	[[ $entry =~ ^[[:xdigit:]]+$ && $start =~ ^[[:xdigit:]]+$ ]] || return 1
+	echo "$((16#$entry - 16#$start))"
+}
diff --git a/tools/objtool/tests/arm64/test-pfe-orphan.sh b/tools/objtool/tests/arm64/test-pfe-orphan.sh
new file mode 100755
index 000000000000..7ff1527474dd
--- /dev/null
+++ b/tools/objtool/tests/arm64/test-pfe-orphan.sh
@@ -0,0 +1,82 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Some PFE entries have no function symbol.  If one object has only such
+# entries, klp diff can't tell the PFE layout from it, but must still accept
+# the patch when the other object shows the layout.
+
+. "$(dirname "$0")/../lib.sh"
+. "$(dirname "$0")/pfe.sh"
+
+# pfe_syms <object>: the symbols its PFE relocations refer to.
+pfe_syms()
+{
+	in_relocs "$1" | awk '/\.rela__patchable_function_entries/,/^$/ {
+		if ($3 == "R_AARCH64_ABS64") print $5
+	}' | sort | xargs
+}
+
+# check_input <object> <expected symbols>
+check_input()
+{
+	local syms
+
+	syms="$(pfe_syms "$1")"
+	[ "$syms" = "$2" ] ||
+		fail "expected PFE entries for '$2' in $1, found '$syms'"
+}
+
+# Only the patched object shows the layout.
+setup
+build_pair pfe_orphan.c -DADD_FUNCTION
+check_input "$orig_obj" ".text.orphan"
+check_input "$patched_obj" ".text.added .text.orphan"
+run_diff
+assert_patched added
+assert_not_patched unchanged
+assert_reloc_count __patchable_function_entries 1
+# In this fixture the input entry is relative to .text.added and the
+# output entry is relative to added.  Check the resulting target.
+offset="$(pfe_offset "$patched_obj" added)" || fail "missing input PFE for added"
+case "$offset" in
+-8) expected="- 8" ;;
+0|4) expected="+ $offset" ;;
+*) fail "unexpected input PFE offset $offset" ;;
+esac
+section_relocs __patchable_function_entries |
+	awk -v e="$expected" '$3 == "R_AARCH64_ABS64" && $5 == "added" && $6 " " $7 == e' |
+	grep -q . || fail "expected a PFE relocation to added $expected"
+cleanup
+
+# Only the original object shows the layout.
+setup
+build_pair pfe_orphan.c
+check_input "$orig_obj" ".text.orphan .text.target"
+check_input "$patched_obj" ".text.orphan"
+assert_checksum_differs target
+run_diff
+assert_patched target
+assert_no_section __patchable_function_entries
+cleanup
+
+# Without a valid PFE, reject a changed notrace target by name.
+setup
+build_pair pfe_orphan.c -DCHANGE_NOTRACE
+check_input "$orig_obj" ".text.orphan"
+check_input "$patched_obj" ".text.orphan"
+assert_checksum_differs target
+run_diff 255
+assert_diff_log "target: no ftrace call site, can't patch"
+cleanup
+
+# A new notrace function needs no PFE from the unrelated orphan section.
+setup
+build_pair pfe_orphan.c -DADD_FUNCTION -DNEW_ORPHAN
+check_input "$orig_obj" ""
+check_input "$patched_obj" ".text.orphan"
+run_diff
+assert_patched added
+assert_no_section __patchable_function_entries
+cleanup
+
+pass "orphan PFE entries do not affect unrelated functions"
-- 
2.53.0

