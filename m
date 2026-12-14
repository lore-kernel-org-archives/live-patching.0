Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233347;
	b=FWoHDDFH03aRzkJ9jTQa4zRpPO+kuT8CP0/1NsBmdQJwQlLMUxgHWJUGrcmNb/WcdteT
	 BDGnkygdOg6tV4ljEU1Hkd9i7gR3dHgtiTu0PKgvZTMkJfPGcKAS5KDu/kXVOK65rguYo
	 0TjG0QXOPV364CpZcWo+HQkVgGEUhHE/y7k+lnm5m9kMp+JxFoaUTxXsHrN+o+Eum2zpD
	 FhwvaWjObww60Oq3IyX+io3QMR1eF+lqxEiMXaQ4hdNeWx4urFI1s7xQs/0botD4p+r0p
	 tY0u72k6WLJ1sNa76llN2XzGPUYrnegUEx/Rr4duJZHoDxaSkOLqbgdjJmCirpIxq7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=;
	b=SsF06ND4zCzWG/hWpnA0Mq/1JCTHjP/aDGTBPCy4uSAcHqGEueM9kFQCtIlGIiKNeJ6M
	 MGXPfTOv3aWBPTCK74c+NwrgDg/JZm2cu+oJNOU02hVgr8RHvIicM9MKmNVvNuiEQ/bKD
	 iZWw1D7uPUQ7IJyigFHC0j6NuhkIFWBIwGObPpwCTdzqDvoDn9N2zlM4UfWn+JENVRNsG
	 nBDZHK+34Op5KDR/hhgbtGI1OTW8j8mOPjf2pnetQyph/Yrhc6cWUEaa/E9LvR3RHsfIH
	 D1/mU5S4J0+cK1AAyD1Z/Us/EhbA3CtA+UZlKusr/y/Fsz9jpC7ErZdToHqe2B0kxbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuOYVUYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305D760A3833;
	Mon, 14 Dec 2026 07:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LuOYVUYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751821F0156E;
	Mon, 14 Dec 2026 07:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233347;
	bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LuOYVUYu/QP8hp4hkjAkvGSgph5LclB7mKjXojIERGR5RZXgGtJOMLPpNKFU5WXY8
	 t9g7/ED4BPBmStA1hYD2SQKuN4EHxhcHfSGizSGhynzBBL0yj2AKY71FSmN5juHTpM
	 Ho7LXdj9LSb3jsB4xH8xP4kZF/7ME05Z+2Cx8DRLNNZRrfQgBCYel49fseMfldRK7g
	 6OULstVJBYVcG+EHuJKfvhnOHeBOxbCy/jYZZeBMRSJEqypBEREwisravy6FVrC+a5
	 KfISm/yPo2byY+YkVCnd0gnbmaeBc3TP+U59SkQ0kQ6kSou7A4Bl5Nh++6nJgPchQW
	 Q5/IWRMbvXLIA==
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
Subject: [PATCH v5 18/22] objtool/klp: Don't correlate arm64 mapping symbols
Date: Sun, 13 Dec 2026 23:28:10 -0800
Message-ID: <ed576313f93a6eee0d55ff02318f5f08568b0d50.1797232818.git.jpoimboe@kernel.org>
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

ARM64 ELF files contain mapping symbols ($d, $x, $a, etc.) which mark
transitions between code and data.  There are thousands of them per
object file, all sharing the same few names.

They aren't "real" symbols so there's no need to correlate them.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/klp-diff.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 6c15222864a73..54dedc4f34f53 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -547,6 +547,7 @@ static bool dont_correlate(struct symbol *sym)
 	       is_prefix_func(sym) ||
 	       is_uncorrelated_static_local(sym) ||
 	       is_local_label(sym) ||
+	       is_mapping_sym(sym) ||
 	       is_string_sec(sym->sec) ||
 	       is_anonymous_rodata(sym) ||
 	       is_initcall_sym(sym) ||
-- 
2.56.1

