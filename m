Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233352;
	b=wTxcXoLzj1GSabH4oRFyblKT59BxPk4i/CeAu1cWF7IhJ6RaniSAEhiGVkqYixb0ircE
	 ihRK9+T66Ueq8Utg2pC3JbDorPRmgajrXnudkmII8rvdRVvjZOVtbky4uYTmFeNeSkI2u
	 QsW/P3CWRDx29xAuZ/JPlfAQqs9wA/0gC42Yo/FF4TlAhwSzkEWgn0lyHMt4No/OzvSi5
	 kB+P9sXVqU57yZZ11zBuVJEBUHVhVw7vocVkv/athUcJLC3/4MCcZrBUOXTHn/9JYPxNm
	 br9IVw0stbvVK90L8ZMElih4nX7Zj/PRIVvs9dIPEfmeA5d3dp8WKuKbs/0Nk/QHKew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QJ1kffS4qOn8uOV9rgsEGvJhtFa0aT+EA2Cbn602rPY=;
	b=ive384LCIcVfae0de1SvA9WcE1q7O0B1WZZKzj6JlruG3hDne3ACbQfwjrJKTZeyHzau
	 WAa8abZjR/EefC0+hWvxdlqdRkb6LX+avXIjpMwMhDWQpgDmfOqKukaBY4shyUfblGT+Y
	 x7vYz6TGzTLUFDeOLlF/6oBMW4qIOn+Eb3BXWDxlLYTdZc6bec55RGiqDwOzqe67/qOb3
	 lNP3zbGiot0ybqk0/dXP12GEwb0nNW4ks+SNTgeG7POifjOmzSXIUze0Mo6VV3/1LWKYV
	 BkEKQACrIV+Z1c+gMzGEzxmdCpkeoOgLrJRTpnQhvlAiNmiCzNWIuo6es8UKOSUkNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQcllJqe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C401460A6F50;
	Mon, 14 Dec 2026 07:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EQcllJqe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219C11F01824;
	Mon, 14 Dec 2026 07:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233352;
	bh=QJ1kffS4qOn8uOV9rgsEGvJhtFa0aT+EA2Cbn602rPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EQcllJqewx9JZ4MblGC7xnyuLlf04+XNA1zUNdskIqQkPHUOA6vWLo4i/0m5m/EXQ
	 NxuDbhxQEcME2j/2+kNpgVRrMDzqwQ1eh+krtRp+5eVXEWwb7I/EO3ZZp/e1QQbsuk
	 oEqdY2xnoMeNO3ENVUZWEUTwvBRVwijSsucwO7xU6UXBb7jMiqI0YfmyNcAl7bLfVH
	 w5a2clWCpCfGJRTTMkvoTDQfXEwSaCC2iERsY5rHGUXO1UHpcuK1fkfA2PN5uA0IZ6
	 uz5P6moPC0qhVsSeCcm5vFFhHJQ4RDKYH+eLRUWG+4L0J9oyBVawkJoOFsAE/ytsB0
	 UanrLBDQtFHgw==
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
Date: Sun, 13 Dec 2026 23:28:18 -0800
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
Message-ID: <20261214072818.dcyz-GLOUT4jyiQqq8AjM2LHcc7ajoJYROi7TPFVMGs@z>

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

