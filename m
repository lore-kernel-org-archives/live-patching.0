Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233359;
	b=onEJ2Yg87PvlPmm0KYCgyQkY2Bi2qxpgjLWy170QZ+UMTtTetQ514NjbkggErA/BnVwi
	 CdgV6x8xYwrgsPFtt/T43k1yMfjH1N2rj8bm8DXaOdWcjzN4g7ABxT4JduejAg27B3wmG
	 xpHyOfFtccmq+2gnsh/YJxehrSuQq6TWws8dpAMf14A5IDJ5FSNJcXJ1eW5wx1cPptwCv
	 O0sYFGEqaYrblKpzz+JcE79nbs4Tb2CYNf8qSLhSGe7nhGuofgksOlft6maywoZoycvJD
	 W9MtPbJV8y8gAmHG6z6sw++OYem+XyzhoBgv25euJF3JZVE/aJ91Mw7tZswdHv9iW9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=;
	b=pjySDS+SaKvnVu0cPhesWtGbs9S+eV/FXapFY81SfaqMviA50Qcr/hy4cFhmDqcUnDbh
	 OGAafOROinwXSnc0M3Fh75HLSXmuEDl1qWJv/6PD7TlEAHziU6/R07Qt2AK74RwGVoWih
	 kakkYMsU3GeVpNB1COimoVmvaQY4C4qXc2wc0KJMG6fiHd7+nGg3YlElEPwPttA7zyYfX
	 2VEKGxWcjUIuPanZ0gwMtpvpVMo4XIaFXlVz2gvpn+rmL783yJYwNxI8AbG1xAigApgyo
	 c4cMfn9Z2u7hTDNpTapko4YR9ZwD6kiZpM3Y+BMCjnDsjIg31GiJdLEzLSsTkdQzSZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aq/PNDTF";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297A1606B324;
	Mon, 14 Dec 2026 07:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aq/PNDTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5951B1F01564;
	Mon, 14 Dec 2026 07:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233358;
	bh=6sQTrkiYyHcWfa1PUzI98Af3len0YQ1EaIhNKlBHtw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aq/PNDTFBlutVjyUru7GkL4LyJMqARyT3pISuaqIEFksSsMsV5eZgd0KuDJRkX0RJ
	 TCPTVQP47SjnV6Cw/52jvzxbjRAy85vnTTYgddGYtS5yTdpcpAtflD4O9ttjjXSYE+
	 W/4Cqd1XopGb/meFTTjiGLoMp+FExgFrtyb1ZSI0s4UgcgMpEaj5Scakf7+A/kzsC/
	 BYxmFR1HRRTJ8Ag+zyUywsMrP0fasc8uyQTLX96wgKaeL1eCcFKHAlKeBe1CQFCyUf
	 YzBT/U1+GtVPEC2ExL1DwVGoUYKKqdmjqWxBoMmPJ9U1NcUC8OY2gJNV6lDuW7hgYN
	 v70wLEs4bnRpQ==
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
Date: Sun, 13 Dec 2026 23:28:27 -0800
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
Message-ID: <20261214072827.skvWHhqPycML7nORvmWNeUMMOjNz4ttgbqX_MGHzLTY@z>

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

