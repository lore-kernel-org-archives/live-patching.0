Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462295;
	b=VQR6kp1qwI5iX3xQFhTuyrs+SCsGFx/z3d7jhylVtgvd9RF5BTYWRbLU9Oi9r+6X6Yp3
	 nV0taRYHmPmC8c7/ma2PrrsOytMx4onIkqZnNVzFtTtr17cH3qJuKOW7jrepV7M9BZmVp
	 z7MS2S7rmV2x2wi0JyrAx9hWNzdV9z82R1LEbVdAWiCjw+236w2eMee1gzwZbWGsEu9vZ
	 3c9ClTA5w9LQVMj6e7OzyomECC+O7IyYj2yDr4v+8iWK8yIQs2lHxgR5XlIa8NzR4+tKB
	 mln2iBR5f8MlTdfWeeFpWKz5IxRW61Vhup3fa2K9Bao/eYyvoIjHDF/TGBDuzJ7kuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462295;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UFo4dvrw1q5ekhMDddqG8yn48wiZ7HygDpiWEIQSvQc=;
	b=DjSvReTBj6vPLpWf1b1th3qYEeC30Eb4CPj06EOwMZQLsnZAkGHbrll0M29pRHjxSyRP
	 G/fpB1Ge/tXyYQT2We6AMns2dLCGTH2s7Vg3gAkhAYTa5KrwbT8D/3aNyW6DimbdCbkxQ
	 ssxTso6zK8YQicmrfW1EyBnHKd6cUO0Vp9HFDlNYibFW/6Yec+Ti/lTWz6O0ow5AHQrEi
	 93uT5TUPoopPzfP4NnP9GWFhCPs3mNcylMVdU571zvIIoO3PnpDtuTjwIOlAeKQoh8AZb
	 uRsU4gEqiDrxFmIOmbFGaxR/mm77f+whbAkfFwh97HLVIAMFGlFtA5sytLQqZDA32kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ofImJKQb;
	arc=none smtp.remote-ip=95.215.58.238
Received: from out-238.mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB309606A682
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB309606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ofImJKQb
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LpD3cW5pNv9tvBuIkCDhA9DmH2LREiCX4mhF0iTNPkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462292; v=1; x=1799067092;
 b=ofImJKQbB23caL8CpyYz8iLa+xWDoZJNhwRwuyZG7E0DlWq5HsYbIM9UQzES/AEcLf3ISBJb
 /ycnkYNjbrSZ/6CGUU1d4QEbKfm6SmXgJ/iLb9wYS9CcG9xLmff9jdDIOi7UjfwPBzrYbTiITyv
 U4MPx0SMCI2Lk3TF+aH0zjto=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 99885b51084fc196;
	Mon, 28 Dec 2026 12:51:32 +0000
X-Mizu-Trace-ID: 99885b51084fc196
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
Subject: [PATCH v4 6/9] objtool/klp: Add test for mixed arm64 BTI offsets
Date: Mon, 28 Dec 2026 04:50:40 -0800
Message-ID: <20261228125043.92863-7-dongtai.guo@linux.dev>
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

With BTI and without CALL_OPS, PFE offsets can differ within an arm64
object: +4 in a global caller which starts with BTI C, and 0 in a static
helper without it.

Either entry can come first, depending on the compiler.  Change both
functions, and check that klp diff accepts them and keeps the PFE
relocations at caller + 4 and helper + 0.

Verified that restoring the old convert_pfe_reloc() makes the test fail,
as only one of the two PFE relocations is kept.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 .../tests/arm64/fixtures/pfe_mixed_bti.c      | 26 +++++++++++++
 .../objtool/tests/arm64/test-pfe-mixed-bti.sh | 37 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
 create mode 100755 tools/objtool/tests/arm64/test-pfe-mixed-bti.sh

diff --git a/tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c b/tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
new file mode 100644
index 000000000000..e0277fcd259c
--- /dev/null
+++ b/tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+static int helper(int x);
+
+/* The externally visible caller gets BTI C. */
+int caller(int x)
+{
+#ifdef PATCHED
+	return helper(x) + 2;
+#else
+	return helper(x) + 1;
+#endif
+}
+
+/* Keep a direct call so the compiler can omit BTI C on the local function. */
+static __attribute__((noinline)) int helper(int x)
+{
+#ifdef PATCHED
+	return x + 2;
+#else
+	return x + 1;
+#endif
+}
diff --git a/tools/objtool/tests/arm64/test-pfe-mixed-bti.sh b/tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
new file mode 100755
index 000000000000..53f3cff12991
--- /dev/null
+++ b/tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
@@ -0,0 +1,37 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# CONFIG_ARM64_BTI_KERNEL without CALL_OPS: PFE offsets can differ within
+# an object.  The caller starts with BTI C, so its entry is at +4; the
+# static helper has no BTI C, so its entry is at 0.  Change both, as the
+# compiler decides which entry comes first: each must be accepted as
+# traceable and keep its own PFE offset in the output.
+
+. "$(dirname "$0")/../lib.sh"
+
+setup
+cc_supports -mbranch-protection=bti || probe_skip "compiler lacks BTI support"
+build_pair pfe_mixed_bti.c -mbranch-protection=bti -fpatchable-function-entry=2
+
+assert_input_section __patchable_function_entries
+for obj in "$orig_obj" "$patched_obj"; do
+	entries="$(in_relocs "$obj" | awk '/\.rela__patchable_function_entries/,/^$/ {
+		if ($3 == "R_AARCH64_ABS64") print $5, $6, $7
+	}' | sort)"
+	[ "$entries" = $'.text.caller + 4\n.text.helper + 0' ] ||
+		probe_skip "$obj lacks the required +4 and +0 PFE layout"
+done
+
+assert_checksum_differs caller
+assert_checksum_differs helper
+run_diff
+assert_patched caller
+assert_patched helper
+assert_reloc_count __patchable_function_entries 2
+for entry in "caller + 4" "helper + 0"; do
+	section_relocs __patchable_function_entries |
+		awk -v e="$entry" '$5 " " $6 " " $7 == e' | grep -q . ||
+		fail "expected a PFE relocation to $entry"
+done
+
+pass "functions with and without BTI C keep their own PFE offsets"
-- 
2.53.0

