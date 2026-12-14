Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233336;
	b=yp3YX+cYRPgdQ2JYtvDsZEYl2LO81dwDKvVm/H4UQAhBo9BkF7yTTmzdtDAUFaS+qwkE
	 oEjzDTrxEW2kxbR6O1JvcoCXdcgNEU3B6b0Ib9o9c81bo8rURrZcqg//iP7MXA2z+u2Kl
	 thS3sGQfwORMWltC5+itWmyl+EHRrBgB2HNvAGsHGRsipxliLBzONva4uriJFAMJlHTbv
	 ehtKYzLsNQrCKJAWe3ZHuKaS3GKY9SmPD6CvYWMpTFaxnBlle/8cFP1cJdB2BdHgWlt/A
	 DnPgoYK6xUF24ORwZ+53IBE9TSHSvoRbd8Ar+YPgC0E7WHKh0rjf4wd22jsUyg3yJww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QJ1kffS4qOn8uOV9rgsEGvJhtFa0aT+EA2Cbn602rPY=;
	b=K8OwWFcaw0hej6VZnxhm2OFg2DP+68MuqKcTKvP5/vDey3RdUUNYY54hYjMM3i5u4zKS
	 1/Znx5M+fI6XFu+j5VzJnmFG0Lrh2u8WeYWZEfwoPhs2J3yjl0LdnYHmt4JWzBMONYYJ1
	 fRCDRbOlP6NEPyiuaeflhFYXcII01pINot+WFGTeQtLUJMbxG3+q2QRL2FTKPKMUytXrn
	 JUi4YLOcEXDjNxEHL8N1ZG1iUhyGb4zI2FDUaDfjczohYKw5gX8FVmfbw52dOA8QWpoEJ
	 0+9G47/NmfDToMyueRM+147UH1NqE5g3bhAGWzqTw2it2cPhYK9kckLXFdo20F24cmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Kzz/yUoB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5644E606A686;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kzz/yUoB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71CB51F00936;
	Mon, 14 Dec 2026 07:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233336;
	bh=QJ1kffS4qOn8uOV9rgsEGvJhtFa0aT+EA2Cbn602rPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kzz/yUoBoARqQEP7jCmGrvaducv12M+4Rc0wec+vRhYrEOsjalVzUBCf9LwdMW+iS
	 lslSqhr3wVU/md5ZmJEt8cUmI6GGiJ8RXNz+UrAFfJ/kzlol83ZHvVOXFynx0JK3cX
	 2S1h2EvIZ5/2bJ4zaUBxHeVDjr4yzYDRv+b5FY+gOivVQm7VQ2edsm8pbmQy4kToTO
	 1hu5AdmZfR7jPx8/SdRsPHyU/UWCwRTMTAgM5WtIIBw+xTIlcQyUBZodUqBZ8OrjF0
	 pr+3WNrm3vyZi2MnksdOPJ4hcHwaCHkEfA03l5js11okiejPW8hp2eZw8v7w1k/BB1
	 CRs5xwOTQl4Dw==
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
Subject: [PATCH v5 03/22] arm64: Annotate intra-function calls
Date: Sun, 13 Dec 2026 23:27:55 -0800
Message-ID: <4524f0abe3c37b32aac63dad33ee0ada42e12475.1797232818.git.jpoimboe@kernel.org>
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

In preparation for enabling objtool on arm64, annotate intra-function
calls.

Acked-by: Song Liu <song@kernel.org>
Reviewed-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/entry.S       |  2 ++
 arch/arm64/kernel/proton-pack.c | 12 +++++++-----
 2 files changed, 9 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 8d17f61d1b5b2..7bfdc8dbfc79d 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -10,6 +10,7 @@
 #include <linux/arm-smccc.h>
 #include <linux/init.h>
 #include <linux/linkage.h>
+#include <linux/annotate.h>
 
 #include <asm/alternative.h>
 #include <asm/assembler.h>
@@ -717,6 +718,7 @@ alternative_else_nop_endif
 	 * entry onto the return stack and using a RET instruction to
 	 * enter the full-fat kernel vectors.
 	 */
+	ANNOTATE_INTRA_FUNCTION_CALL
 	bl	2f
 	b	.
 2:
diff --git a/arch/arm64/kernel/proton-pack.c b/arch/arm64/kernel/proton-pack.c
index 3bcf86154d95c..26a6beb781051 100644
--- a/arch/arm64/kernel/proton-pack.c
+++ b/arch/arm64/kernel/proton-pack.c
@@ -25,6 +25,7 @@
 #include <linux/prctl.h>
 #include <linux/sched/task_stack.h>
 #include <linux/sysfs.h>
+#include <linux/annotate.h>
 
 #include <asm/debug-monitors.h>
 #include <asm/insn.h>
@@ -246,11 +247,12 @@ static noinstr void qcom_link_stack_sanitisation(void)
 {
 	u64 tmp;
 
-	asm volatile("mov	%0, x30		\n"
-		     ".rept	16		\n"
-		     "bl	. + 4		\n"
-		     ".endr			\n"
-		     "mov	x30, %0		\n"
+	asm volatile("mov	%0, x30			\n"
+		     ".rept	16			\n"
+		     ANNOTATE_INTRA_FUNCTION_CALL "	\n"
+		     "bl	. + 4			\n"
+		     ".endr				\n"
+		     "mov	x30, %0			\n"
 		     : "=&r" (tmp));
 }
 
-- 
2.56.1

