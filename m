Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462287;
	b=1Le90sjfBgqeDfq4Kir3YpHCHVKTh29ofdfrBMkDoRwvoZnDQy3awjLhuJMNi/DJGp8c
	 Bfb1a4VD63I4Cd8OgciUzPuQeBu411rud9oRcQ7Qo/jKuClLF8Ss4UXsWqd7qHh34OwMJ
	 UQexL9QRCul5C1aV8yduVX/zb6YvYCho/kEncQjOFM/TbRZDlDdCWduhTTQCSTs2iJot1
	 ARIzGrtQ3OUkgzMJjnDeFBJ7q0u7/XokTOKMtFJJmnO7XTkfwMluoHRjkiCakwu9CQ9Od
	 Afhq1tInRyijuH1X/GpxYf0nwC+Ms87VAye1lrkGFIbesNoPLLdwfaVJ77NxxnZM5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462287;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rXbl95YP7NaH2Xl0PEWUjmGHlixGhGsTW2Xyj90dGOE=;
	b=NT2lHFllnUHCk/zN4EAt4e2jbvZ61F4UWj+IBIf5oaHHe2a6c8uEqKmErq6B8SWGNrS5
	 mNDefbeLe4YIsC/B5ZdTzVUFvaHuRFM4qh+VDBTK34PoRp75jYlDePmEHV8n48sGKoDO/
	 mUNClZmFEZQLyX/6NMEGlS95B9m5VdrKDhNAJhAMXYGWEVXRJg5eIS2jbwzrlp11SZ816
	 5Y281lPg34NDDFnuoJMBfVSMldphihH3QcvZUxMvpeCYQIvaech1Dl9cZCCA2zDLYX2nU
	 uZLZuNVyi4BKT0fDSWi3qmnCh/6t7elyblcOzYQw7whhYlkA5CQN0DRsNO2ozdId+iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=naWMpI+t;
	arc=none smtp.remote-ip=95.215.58.229
Received: from out-229.mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59B6606A683
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59B6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=naWMpI+t
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fyb6x7pfoUdT5q7tUAmQ2TfTfVFUBDzflGwy1J88Vog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462284; v=1; x=1799067084;
 b=naWMpI+tm74rBNDSbmFxasd1dG7y5VRyREddgFZFftCZLZtsRMDA4wUiZIRwddwad1WaaBQo
 oCtUlgmhe0i8UCLMYAx7px/q3ivwqg6iPabpqpnV395bRSRsdWIag+ykDX6TVFRDCZ8uIGHK4SR
 Pj5AATyE2qpks1HA76kdpTbs=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 81b948f6ca462e61;
	Mon, 28 Dec 2026 12:51:24 +0000
X-Mizu-Trace-ID: 81b948f6ca462e61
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
Subject: [PATCH v4 5/9] objtool/klp: Build arm64 test fixtures with ftrace
Date: Mon, 28 Dec 2026 04:50:39 -0800
Message-ID: <20261228125043.92863-6-dongtai.guo@linux.dev>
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

klp diff rejects a changed function without an ftrace call site.  The
test fixtures are built with ftrace only on x86, so on arm64 most tests
fail with errors such as:

  error: objtool: target: no ftrace call site, can't patch

Build the arm64 fixtures with -fpatchable-function-entry=2, matching a
kernel built without CALL_OPS.  Allow KLP_TEST_PFE=4,2 to select the
CALL_OPS layout.  Apply the setting to both $CC and $THIN_CC and report
it in the preflight output.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/Documentation/klp-test-design.txt | 1 +
 tools/objtool/tests/lib.sh                      | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/tools/objtool/Documentation/klp-test-design.txt b/tools/objtool/Documentation/klp-test-design.txt
index 2082c277197f..eefad8539136 100644
--- a/tools/objtool/Documentation/klp-test-design.txt
+++ b/tools/objtool/Documentation/klp-test-design.txt
@@ -51,6 +51,7 @@ Useful extras::
 
     tools/objtool/tests/run-tests.sh basic          # one test, by name
     tools/objtool/tests/run-tests.sh --keep basic   # and keep what it built
+    KLP_TEST_PFE=4,2 make -C tools/objtool tests    # arm64: CALL_OPS PFE layout
 
 
 Why unit tests are possible at all
diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
index d07eb07d1561..531a7b94920e 100644
--- a/tools/objtool/tests/lib.sh
+++ b/tools/objtool/tests/lib.sh
@@ -140,6 +140,7 @@ klp_preflight()
 #   compiler  $cc_version
 #   arch      $KLP_TEST_ARCH$([ "$arch" = "$host" ] || echo "  (host $host, cross)")
 #   mcount    ${KLP_TEST_MCOUNT:-n/a}
+#   pfe       $([ "$arch" = arm64 ] && echo "${KLP_TEST_PFE:-2}" || echo n/a)
 #   tmpdir    ${TMPDIR:-/tmp}  (each test builds in a fresh directory here)
 EOF
 }
@@ -172,6 +173,10 @@ if [ "$KLP_TEST_ARCH" = x86 ]; then
 	FTRACE_CFLAGS="-pg -mfentry"
 	[ "$KLP_TEST_MCOUNT" = cc ] &&
 		FTRACE_CFLAGS="$FTRACE_CFLAGS -mrecord-mcount -mnop-mcount"
+elif [ "$KLP_TEST_ARCH" = arm64 ]; then
+	# The layout without CALL_OPS by default.  KLP_TEST_PFE=4,2 picks the
+	# CALL_OPS one, for $CC and $THIN_CC alike.
+	FTRACE_CFLAGS="-fpatchable-function-entry=${KLP_TEST_PFE:-2}"
 fi
 FIXTURE_CFLAGS="$FIXTURE_CFLAGS $FTRACE_CFLAGS"
 
-- 
2.53.0

