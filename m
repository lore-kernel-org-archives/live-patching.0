Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782276;
	b=YJhOClBDaO5tdY6Rx1RLLUikH4W4Rx0edRE7FpZbH27cqrN+Xea4L91zLw3BSLEw4ydn
	 x9YlnGuCoWcMOIPqpsciSZv0PfPwPQ7h7wb6JIweMP406k9+VlETiz+hpFnTdB8YlWefM
	 XIC7UyzAuz0v/yGs1/bQX7Hsu87K+Xwl70FJnYZTY/kj1dKTtxRretSY/+ZrEeGj/nZgC
	 RknYl+alvK4nc3rTXKMQWU6W483K1mWkJrUbRQ2VCbvovNdi8tli4rozYlPEHTba9/VDs
	 4Y5+OOn+FxHB0QLE3NjfeiHG9kn/tdIJMGXuAHBN1Of81cYx2K6Su09PbOMSAhR5QHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782276;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7mmfzZp/pksn74bdLgiSWNxWnzO3nh1Yk8+JOG1aNto=;
	b=YrS0BQXwIX0q1XUTe3aABrjoN5tojYQJoMbiI81OHYajh+4dY9fGHnxrg/huTJUQ2cmT
	 xVSfQdDFnQpNzQdIggDy/JJ9+tr7p7EnCWkCQi/O6xML0KFIJo/hGl9ZL9DHZ5t81vp/s
	 PNOuE2QznzvwJyYMwlbf+jA4Dm4Um+WA96abT00WBrnzP+fNYjcckTlOeidem5L0CnVOn
	 t7zNyBFAbi+sDw2qdTA072Ngtby8VjUz2Qt6gJJw4XtOD8C627WavHhtvunz4z2LTi2wB
	 PzEbdjAclKBKpFcYOkYEijtHxrZEk64rpfjXTpR9vKbWQG6eTb0E88rBl55r4BGZHAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GSmvmjHW;
	arc=none smtp.remote-ip=95.215.58.97
Received: from mta1.migadu.com (out-97.mta1.migadu.com [95.215.58.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E1E606A333
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 15:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35E1E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GSmvmjHW
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=9fxEdz9eELbWmPNuJXr6/9UwREsIIXOvY3u5vEhQbFI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782274; v=1; x=1798387074;
 b=GSmvmjHW+GG3ASveMuSz5RKZGVkBRNIdusnpf4mO3Z9TMhMAsw7JVKAt10nQOS8xfoyhyjI3
 M/5CHTU/kVbTTGHIWgLOUYTo4DNG3W6+zEFJvoM8I6pSqj2SuoUYOVA76E+JPU7tbmtJ2yYUecL
 rP5NBdR6N7fPOMTefBqZpmEA=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8420101ee9a35db9;
	Sun, 20 Dec 2026 15:57:54 +0000
X-Mizu-Trace-ID: 8420101ee9a35db9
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
Subject: [PATCH v2 3/5] objtool/klp: Build arm64 test fixtures with ftrace
Date: Sun, 20 Dec 2026 07:57:37 -0800
Message-ID: <20261220155739.400833-4-dongtai.guo@linux.dev>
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

klp diff rejects a changed function without an ftrace call site.  The
test fixtures are built with ftrace only on x86, so on arm64 they have
no call sites and 34 tests fail:

  error: objtool: target: no ftrace call site, can't patch

Build them with -fpatchable-function-entry=2 on arm64, which is what
the kernel uses without CALL_OPS.  If $CC already has a
-fpatchable-function-entry option, keep it, so that the CALL_OPS layout
can be tested with -fpatchable-function-entry=4,2.

With Clang 22 and GCC 15, all arm64 tests now pass or are skipped.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/tests/lib.sh | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
index d07eb07d1561..0c704ac5a8a5 100644
--- a/tools/objtool/tests/lib.sh
+++ b/tools/objtool/tests/lib.sh
@@ -172,6 +172,13 @@ if [ "$KLP_TEST_ARCH" = x86 ]; then
 	FTRACE_CFLAGS="-pg -mfentry"
 	[ "$KLP_TEST_MCOUNT" = cc ] &&
 		FTRACE_CFLAGS="$FTRACE_CFLAGS -mrecord-mcount -mnop-mcount"
+elif [ "$KLP_TEST_ARCH" = arm64 ]; then
+	# The layout without CALL_OPS.  Leave it alone if $CC already picks
+	# one, e.g. -fpatchable-function-entry=4,2 for CALL_OPS.
+	case "$CC" in
+	*-fpatchable-function-entry=*)	;;
+	*)	FTRACE_CFLAGS="-fpatchable-function-entry=2" ;;
+	esac
 fi
 FIXTURE_CFLAGS="$FIXTURE_CFLAGS $FTRACE_CFLAGS"
 
-- 
2.53.0

