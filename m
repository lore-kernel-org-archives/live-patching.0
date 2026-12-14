Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233343;
	b=c/0bci3osZ4h5gTIhIiEKu3vXCewRrmimofNrYza2IKVG+RT33q44xAskFx7rPgjRq5N
	 DCBpgpqos5cHLG37VZOKRbDa0dknc+aKh76duTMJE0gwmtfjtMPwlSR+0z45gVKeRTFwu
	 8qsoMxyoK5SXXL/E36CtHZaVrf/lWxrEWTYFXKbLh8Q9l5ej/kWJvv1Z5K8EtpPJlSqPJ
	 +oqLVY2jiMFVsN8uJlEVD+aSjHN6PU+DA+j3eTIUFGzrMM7bQqZULxK1PKgt8wsp89y1t
	 J7SN9CJTpT7DUo5Bsm2xgjj5t1D59+fqkqOlozst0WTC0UqZZ1X5ldLvWP5u5XZPXKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=;
	b=lfSOqgf3EFaKEN3IhAZTNKOR2K12TeA7Sf3rCklzwiZmKiMBV79N3jGHssIcZ+S/QUeq
	 th4cGRjK2Gf6FH8iU262oQfrpkoHVr8Oaa9Yc9pc8RIwzx+I1mkKAfq00vn47RRSjsNDf
	 Iq8hyjtvubacGAojKfWxjWKXCUfqr4KEWlaZBXePEXXGJjP2CvGQvRUYWuWJXZOwGQkDm
	 BxGhnCG3kIL8FMV1TKrG9iF0vtSMu7930Lm7a/s0WPIXLLP+wLRJddL0uSsRmzHsB3bgw
	 4h/0ylA2MuIMlhiQYEeW0djb/knMFBu5HoPo2S8pFQWy0D+heUz9OigbaqYFwNWpfMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN5lGKDo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E495D606A687;
	Mon, 14 Dec 2026 07:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oN5lGKDo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36FB31F00936;
	Mon, 14 Dec 2026 07:29:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233342;
	bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oN5lGKDoXMw2AVyHN/fJBXkpFsBHHqIWhzgUy7mrxcRwYth84DX88wOGdwOidMCTR
	 kxAY8+fTbZf9eNO9I6bl672QmG96/NMbPPDiQDCQZVLHhcFCK9T7F4Xbo5MC2OIsF/
	 G4O7IcK+Fl4h9bfCos9jP/WGxTaXcJG/JzdWEEZwUQ84mThllEXaqTEodYlhurZ2IY
	 VGoC8juHP33NW9dGmxGCeYOFGdDJgT/hdoJiqFXdUbPAOEX4FllTHUUf935PAb7ksy
	 v2HRlX1IFPTW+PQnBZfAZ3SP7pL9J76+Eg+G8NyCB5oLJd8hn3EwWQnL31myPcO+qP
	 IxcLZl1LccOkg==
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v5 12/22] objtool: Ignore jumps to the end of the function for checksum runs
Date: Sun, 13 Dec 2026 23:28:04 -0800
Message-ID: <13c1a2d39f18c4b6a6e8d57f0487ba282a61eccf.1797232818.git.jpoimboe@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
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

Sometimes Clang arm64 code jumps to the end of the function for UB.  No
need to make that an error for checksum runs, which are only run
manually by klp-build, and for which caring about UB is out of scope.

Such UBs are still reported for normal validate branch runs (for arches
which do that).

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/check.c | 38 +++++++++++++++++++++-----------------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 4ef5bf97d3335..59cf39ced21fe 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -38,6 +38,22 @@ struct disas_context *objtool_disas_ctx;
 
 size_t sym_name_max_len;
 
+static bool validate_branch_enabled(void)
+{
+	return opts.stackval	||
+	       opts.orc		||
+	       opts.uaccess;
+}
+
+static bool alts_needed(void)
+{
+	return validate_branch_enabled()	||
+	       opts.noinstr			||
+	       opts.hack_jump_label		||
+	       opts.disas			||
+	       opts.checksum;
+}
+
 struct instruction *find_insn(struct objtool_file *file,
 			      struct section *sec, unsigned long offset)
 {
@@ -1602,8 +1618,12 @@ static int add_jump_destinations(struct objtool_file *file)
 			/*
 			 * GCOV/KCOV dead code can jump to the end of
 			 * the function/section.
+			 *
+			 * Clang on arm64 also does this sometimes for
+			 * undefined behavior.
 			 */
-			if (file->ignore_unreachables && func &&
+			if ((!validate_branch_enabled() || file->ignore_unreachables) &&
+			    func &&
 			    dest_sec == insn->sec &&
 			    dest_off == func->offset + func->len)
 				continue;
@@ -2593,22 +2613,6 @@ static void mark_holes(struct objtool_file *file)
 	}
 }
 
-static bool validate_branch_enabled(void)
-{
-	return opts.stackval	||
-	       opts.orc		||
-	       opts.uaccess;
-}
-
-static bool alts_needed(void)
-{
-	return validate_branch_enabled()	||
-	       opts.noinstr			||
-	       opts.hack_jump_label		||
-	       opts.disas			||
-	       opts.checksum;
-}
-
 int decode_file(struct objtool_file *file)
 {
 	arch_initial_func_cfi_state(&initial_func_cfi);
-- 
2.56.1

