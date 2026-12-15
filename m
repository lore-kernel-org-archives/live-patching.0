Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334806;
	b=ABIia2vhDPE5sdo0N9J2WQGIra3n4M1bXssK8ft67j+jTw+R4+oaUYw32v9JLr4VQD5A
	 +cpqylskldaG8PkiHfaMZIoYaH26XXTpG05X9g8m4h6KVHRjbdDC3slGuMusBn5tdPq1P
	 MCOJqLAftHNvpuW8felNwIfWgcVbdHGmVRIQgHa9XhvCSad6aKyONQtQOLv0Bh3M04uj3
	 n4URSm8+xDa5o4BcwUuQgw8WfqZgnx3inqobH5Fea+R8gwequeNcTeFjYQR9CJe7KZkW7
	 2/3NXUhPfWzAtZvCxKaZVY3Y3S+HwFQ2ZcNYcP9DikKqEIoatI+FRw/KKJtDChf50OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334806;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=V0AwQebRQmmuA2zbpewuyulRYCM06bL/WFAwoeoMEOE=;
	b=Cp+7gHfez75HvqgQ1W+ju0BBMjZtFBnxaxHO+2yHlggnOkqP1Zi5Hsx4mcqsTPiZdmtd
	 sv20G9KvADpssYDiYOseZyt2ubyHcklGiCt6lx4ysjFQaKAGS5Dx9lWdfVfwrLntpRcbx
	 2fJgq4vZ9zKuiCiHmg9+LSR2dlFwdE69j3dxgwShHnH+bSqie84tbDkaGCH9oP5pcniXd
	 ZJtWtuS7ozmf23q+8B/fUt765BMK9yHXVemnt52TvDT+KmYDWb6Kmn27MMvf1wGwSHyru
	 QOIGVZAnIVvuTmFtDcsOdMCkDNlIOZXUNBLHRDBP4ACGeMuwErDdxzXFhiNU1/RGh4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=YUX5W7BT;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36223606A33B;
	Tue, 15 Dec 2026 11:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36223606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=YUX5W7BT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=V0AwQebRQmmuA2zbpewuyulRYCM06bL/WFAwoeoMEOE=; b=YUX5W7BTdSU4
	HqIpcmTUVDpdXaI0veDsitr9DQH/mTG2Jw2h4WE4mpKSUa503qcPpqx8ilL2rg4V0WAXw3W7158Ik
	Hyi6J76AactvW7rxus0E5CRd6WnqHRoZoG6CqllzPHbcVqg1CIGZ8Nxstxxc0vM8FypnjTJE9uSNH
	fTMg3IVLTt5JTiQwHKbaEub/1y4mikx0O6I4+DsEkvQ5+ldjDQDkQAcLcSNsY119tobQj2rdXZiUI
	wjnZsO4baS5ZG1hOEmGtbNZi65NJmgFH873/u2dXm1Ao0OMtZugXvad5kPR6eOkLNYvRg/vlIgx/r
	/PFfBHfcO3eaHSIC7Ewjwg==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs4-00HAGc-0F;
	Tue, 15 Dec 2026 12:39:35 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/6] objtool/klp: Add test for the address of a function with a sealed ENDBR
Date: Tue, 15 Dec 2026 14:39:35 +0300
Message-ID: <20261215113937.976071-5-efim.shevrin@virtuozzo.com>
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

Test that klp diff rejects a patch which takes the address of an
unchanged function whose ENDBR is sealed, and accepts the address of an
unchanged function which keeps its ENDBR.

Without the previous patch the test fails: klp diff accepts the first
patch.

Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/tests/x86/fixtures/func_addr.c  | 62 +++++++++++++++++++
 tools/objtool/tests/x86/test-ibt-func-addr.sh | 43 +++++++++++++
 2 files changed, 105 insertions(+)
 create mode 100644 tools/objtool/tests/x86/fixtures/func_addr.c
 create mode 100755 tools/objtool/tests/x86/test-ibt-func-addr.sh

diff --git a/tools/objtool/tests/x86/fixtures/func_addr.c b/tools/objtool/tests/x86/fixtures/func_addr.c
new file mode 100644
index 00000000000..3241ee939e5
--- /dev/null
+++ b/tools/objtool/tests/x86/fixtures/func_addr.c
@@ -0,0 +1,62 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Patched code which takes the address of a function.  A PATCH_<name> knob
+ * makes the patched arm() take the address of one more function.
+ */
+#define noinline __attribute__((__noinline__))
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+#ifdef PATCHED
+#define K 2
+#else
+#define K 1
+#endif
+
+int (*ptr)(int x);
+int (*ptr2)(int x);
+int sink;
+
+/* Changed.  The original arm() takes its address, so ENDBR stays. */
+noinline int callback(int x)
+{
+	return x * 3 + K;
+}
+
+/* Changed.  Only called directly, so objtool seals its ENDBR. */
+noinline int sealed(int x)
+{
+	return x * 5 + K;
+}
+
+/* Not changed.  Only called directly, so objtool seals its ENDBR. */
+noinline int quiet(int x)
+{
+	return x * 7;
+}
+
+/* Not changed.  open_ptr keeps its ENDBR. */
+noinline int open_fn(int x)
+{
+	return x * 11;
+}
+
+int (*open_ptr)(int x) = open_fn;
+
+void arm(void)
+{
+	sink += K;
+	ptr = callback;
+#if defined(PATCHED) && defined(PATCH_QUIET)
+	ptr2 = quiet;
+#endif
+#if defined(PATCHED) && defined(PATCH_OPEN)
+	ptr2 = open_fn;
+#endif
+}
+
+int caller(int x)
+{
+	return callback(x) + sealed(x) + quiet(x) + open_fn(x) + K;
+}
diff --git a/tools/objtool/tests/x86/test-ibt-func-addr.sh b/tools/objtool/tests/x86/test-ibt-func-addr.sh
new file mode 100755
index 00000000000..285fccaca09
--- /dev/null
+++ b/tools/objtool/tests/x86/test-ibt-func-addr.sh
@@ -0,0 +1,43 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# With IBT the original of a function can't be called through a pointer if its
+# ENDBR is sealed.  A patch which takes the address of such a function, and
+# gets a klp reloc to the original for it, must be rejected.
+
+. "$(dirname "$0")/../lib.sh"
+
+# check <expected exit status> <-DPATCH_... flag>
+check()
+{
+	local expect="$1"; shift
+
+	setup
+	cc_supports -fcf-protection=branch ||
+		declared_skip "compiler has no -fcf-protection=branch"
+
+	# CONFIG_X86_KERNEL_IBT; -fno-pie -mcmodel=kernel is the kernel's
+	# code model, where "ptr = func" is a mov with an absolute reloc.
+	build_pair func_addr.c -fcf-protection=branch -fno-pie \
+		-mcmodel=kernel "$@"
+	run_objtool_check --ibt --link
+	has_input_section orig.o .ibt_endbr_seal ||
+		fail "no .ibt_endbr_seal in orig.o; the fixture tests nothing"
+
+	run_diff "$expect"
+}
+
+# quiet() is not changed and its ENDBR is sealed.
+check 255 -DPATCH_QUIET
+assert_diff_log "can't take the address of quiet()"
+cleanup
+
+# open_fn() is not changed and keeps its ENDBR.
+check 0 -DPATCH_OPEN
+assert_not_patched quiet
+assert_not_patched open_fn
+assert_klp_sym open_fn vmlinux
+assert_reloc_sym .text.arm .klp.tombstone.open_fn
+cleanup
+
+pass "address of a function with a sealed ENDBR rejected"
-- 
2.47.1

