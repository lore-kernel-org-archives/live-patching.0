Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286163;
	b=z2kLSMcNooQ7sf2CrdeTo5o05elyOfHhn5CZ9bMzGbvZpFxSHGrEzyFFIbv391zIijSE
	 umpVZF6lvF5WEOjsboJbIgtdsVlLP+/xRQ2FKdOQgretHW5Zu4hsXbKsd2gBP+aBBZe2Z
	 ZP3OJqoGXyNuEruzlIIteChgxhcHVrngFC2XvVhi3bbEGYxAx1WOa9+SRErNyXFsC1s+z
	 QAmd5+Ih+s3lTCoLmb1o+27Y/iFPtow8e46KEkRthMnDLFXJyKmNHZ3ndsWjMYfACKz9x
	 ITRY/1C2shgSpdt8gnkG0ZpWWQQqAL7u4jue0Nub4jmiDfK4fqYZdOFcfRXlzN8fF7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286163;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rXbl95YP7NaH2Xl0PEWUjmGHlixGhGsTW2Xyj90dGOE=;
	b=DhUT9gLLQ+IaAljb2FeTXJs4/pL4X7R61uSQK1HR7TYeRvvgqtS7VKgnmk9nmQyZZld5
	 l1sjn6ntzcXGgoA2UXsVyBTliJzQkGzN3QFP1oPAWR3WeMvUwJo6wu0EjD4tNbn6rXKts
	 Bcj00COtKjNo4CkCLx1JW/2j0rN7+3cPSgU/tFuVLs3Up2GDc5CjsUneGuYOp+o7oXawJ
	 8i+Z3vn3fPSxEak8Qt45sz5cHojuyS7lE+1wSnBeTz9LeEKpbrg8fsgqfd/VT/+wRaoZm
	 Yj+8hVwwlXE44oDM47XaQPHnx+avT+GaS11P/Z+x8n360YxhJCWcbX7Fu0fmpSyu05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ptpq0QSN;
	arc=none smtp.remote-ip=95.215.58.34
Received: from out-34.mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F036606A31F
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F036606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ptpq0QSN
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fyb6x7pfoUdT5q7tUAmQ2TfTfVFUBDzflGwy1J88Vog=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798286160; v=1; x=1798890960;
 b=ptpq0QSNg+Ifpj/pm3BEtg5+cFmvgwkdeDUCGNlCISkDY7RtYxa7BHMAhYfzZ1jfaQxkSG8N
 EozRQtUeuw4lnrqIdpxqkaM9gUxFVXM1+IIQuCQzCRtKHfMIAwZVNR9S6YtJ07sdqJWSeMW6f3a
 UB1EcZUt2Hbg/lmiMMNotL4U=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7ec112683531abcb;
	Sat, 26 Dec 2026 11:56:00 +0000
X-Mizu-Trace-ID: 7ec112683531abcb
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
Subject: [PATCH v3 3/6] objtool/klp: Build arm64 test fixtures with ftrace
Date: Sat, 26 Dec 2026 03:55:20 -0800
Message-ID: <20261226115523.224712-4-dongtai.guo@linux.dev>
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

