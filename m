Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782280;
	b=17x9UO+XeqocesChmbm4cDyKLmbr/mNyS6M9nbAdCbZtBRKK20dY3+TFAwhUBGqYgIYx
	 QCsCEwnsh0ht/kZPhB7lkOBZmrj6FVU9DySgZjnMyx/77Of5zt51AQFTVEac2hhme5/15
	 +IU6iGvAoGhI1Fa7kUdF4WGdihza+C5QHAoMoeFh2tMZzCv7AdOVWjoWDC0qk84C7QqXh
	 vSe+oueaTGT6o6O16TDM1ondzwHMWA7+eeY0vstvtMUPakg9E1+XYGEK7lqtMZLNG1Aai
	 cjsHvoXb6/bA0q+wdL10YZna8uslFMOE0Kwdx2DyFn9BBXVeaYQa5sXOs9m5Gh429mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JY3GtdYDvfEjz+2mkeAwMmsfOV05v2ZoOhPDRePdbdg=;
	b=NUPcDDpmhtzUC/pvzGUe4TuzlNzuFQDnx434cpo/Nu0CycUa0tdO+wDGggAudZ8y3O2i
	 lX3pZMoEVopSJwwcVXbAC8oz5/WezTWdacN2SthIfr/GZHjq8fOMjWcpyzYTAtYjfFWa+
	 vhjHPh7O6TyLqzXrtkR1mYexYI1P02BtSFMntCMo0SYTvRRKpVmvzV5wiHvkGq5msogT5
	 g9kwkI4OQxaVIf0bTYT1bcG/SD6ExBZJcNW0kNK0wrNlfvfOj2QzYPqJf+GdUPnRCgw0c
	 VcD9lGrj9VE3E9nO2aTmaKXk0cEKLlJobmbQ1T+XXqKcpeP9pf3DJmrGpF14DQwXCqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FfKUsv90;
	arc=none smtp.remote-ip=91.218.175.113
Received: from mta0.migadu.com (out-113.mta0.migadu.com [91.218.175.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543A6606A32F
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 15:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FfKUsv90
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1OkRHoVmGQtsnSovmB9FdvUNl1lF5PKSH+LLuJowBU4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782277; v=1; x=1798387077;
 b=FfKUsv90GsVVvmKTLqH2j2JJ+Qn/dT1bg35HhpHvGbayQetcJ3sJQBIyKPCXgY6LzlLa4Bk+
 3iHYRC+NHmmVSUo7LhqWVtT4J2badu/DGMLQMxUmoUR/QWhT/Li77saImUa6IZQ3kQr99Uu3T4h
 3AeD10YaqaRs0KvNDHDaMDUA=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 993b56ffbbafa177;
	Sun, 20 Dec 2026 15:57:56 +0000
X-Mizu-Trace-ID: 993b56ffbbafa177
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
Subject: [PATCH v2 4/5] objtool/klp: Add test for mixed arm64 BTI offsets
Date: Sun, 20 Dec 2026 07:57:38 -0800
Message-ID: <20261220155739.400833-5-dongtai.guo@linux.dev>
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

With BTI and without CALL_OPS, PFE offsets can differ within an arm64
object: +4 in a global caller which starts with BTI C, and 0 in a static
helper without it.

Either entry can come first, depending on the compiler.  Change both
functions, and check that klp diff accepts them and keeps the PFE
relocations at caller + 4 and helper + 0.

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
index 000000000000..8698ebdee70b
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
+for entry in "caller 4" "helper 0"; do
+	section_relocs __patchable_function_entries |
+		awk -v e="$entry" '$5 " " $7 == e' | grep -q . ||
+		fail "expected a PFE relocation to ${entry/ / + }"
+done
+
+pass "functions with and without BTI C keep their own PFE offsets"
-- 
2.53.0

