Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233337;
	b=qnkyGeh4PT0d88nmYCqipLbw5NHiIidii7WI03Ejyf86V9jX5lEiGFXb60ld4WVLevi2
	 JNHYkW9C5wjWdAawt/yzOeQxjt/avnMsCq4uwHIoUVbNHiPCKvUWIzkKrl31nk6fkiFsg
	 LbBermcHnUb9TPJasfSBSFZlKCLbN/5GdTzZBSxDSR1KK3TVtFqVRkwWzkXb9GTl8gRkx
	 mFV2I1kIWz4FzgK6g67piWDdt7zXJqiTW50x+v2+BHnQFDxSkA/1ACcnnToAPL3m0SYX/
	 7IAMYt1wvDt+umaV1x4r0rnxEck8YaQ1uLZFVrtH4rAqlYdS2nr8EgOS3UJ56NJIknA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gU2b3YTNGbWEQOZqXzED8x+S/r1dGgZscPyxyiV/EOk=;
	b=bduvKx9YBLoPz7+bjhXZLxabCYjKMIsxXfAX25l+LRY+a/IbXgMhf4/e2dMq8Dp0qpng
	 JAPUVQ090Xey/RNgGq90OUIdGv0ENxy6fuO1jIWjQui1nnS1/7Gsg+Mk1SiiU06oledJM
	 DWZzKi0ubGqMg26bkt4KtPf023QPCUDi59OEEybhNzno7jJKh2Xrycd9ipJjyLBmELa39
	 LMn3uX2uZ0oU0UmtHhFpMxCRzZS89YsH0kmgkKAF9XZKDkQVf2wSJp4GLtld1rtOIli8Y
	 1x2vYX9idWfi4+SUGtfsKARr+grEF0N6OpBqhE95xvj4471B086cgAx1RReCcgX5D3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/lnyz7p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C363606A6A3;
	Mon, 14 Dec 2026 07:28:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/lnyz7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBC241F01579;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233337;
	bh=gU2b3YTNGbWEQOZqXzED8x+S/r1dGgZscPyxyiV/EOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l/lnyz7pr/yAoAI7Im0LpmfFHP4ZSa+2+dxlcbr3aa+98gPHc6f5RMVSdOClP4e5t
	 R9CCzsBXreCx54+fzBcQhPNPphZIWi4r67CaEpFCULkXra3giXq9r3ktsoNPTHWzXJ
	 +1Wsps3oYxrIAR1lzxLsQdnNUqDZhkx6ZGqYQHqSpN2UT8GyYf5QUmHrEjjvXcAM7W
	 Zk3DNqnrtrLsaVFOrJ/El35uert5wuouhGnwGn5/hKPNNJV5lv+BcLviHqyWaxJLOp
	 doqsPx4nlrFOJrjj22bcPE0KYoahCeBEzQkJ7KGvgVI/+sgL+t0DDqoT2E+XAMPbLS
	 LodrAOPlXlwpA==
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
Subject: [PATCH v5 05/22] arm64: Rename TRAMP_VALIAS -> TRAMP_VALIAS_ASM in asm-offsets
Date: Sun, 13 Dec 2026 23:27:57 -0800
Message-ID: <411d228149173948c96f7c34d07d5e35994ddf36.1797232818.git.jpoimboe@kernel.org>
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

Rename the asm-offsets TRAMP_VALIAS macro to TRAMP_VALIAS_ASM, following
the naming convention already used by PIE_E0_ASM and PIE_E1_ASM.  This
disambiguates the asm-offsets-generated constant from the C macro of the
same name defined in fixmap.h and vectors.h.

This is needed by a later patch which adds new includes to asm-offsets.c
that would otherwise conflict with the C version.

Acked-by: Song Liu <song@kernel.org>
Reviewed-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/asm-offsets.c | 2 +-
 arch/arm64/kernel/entry.S       | 8 ++++----
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/asm-offsets.c b/arch/arm64/kernel/asm-offsets.c
index 9d603317eeb99..ae9afeb0dfbfe 100644
--- a/arch/arm64/kernel/asm-offsets.c
+++ b/arch/arm64/kernel/asm-offsets.c
@@ -154,7 +154,7 @@ int main(void)
   DEFINE(ARM64_FTR_SYSVAL,	offsetof(struct arm64_ftr_reg, sys_val));
   BLANK();
 #ifdef CONFIG_UNMAP_KERNEL_AT_EL0
-  DEFINE(TRAMP_VALIAS,		TRAMP_VALIAS);
+  DEFINE(TRAMP_VALIAS_ASM,	TRAMP_VALIAS);
 #endif
 #ifdef CONFIG_ARM_SDE_INTERFACE
   DEFINE(SDEI_EVENT_INTREGS,	offsetof(struct sdei_registered_event, interrupted_regs));
diff --git a/arch/arm64/kernel/entry.S b/arch/arm64/kernel/entry.S
index 7bfdc8dbfc79d..089bb899c671a 100644
--- a/arch/arm64/kernel/entry.S
+++ b/arch/arm64/kernel/entry.S
@@ -102,7 +102,7 @@
 	.endm
 
 	.macro	tramp_alias, dst, sym
-	.set	.Lalias\@, TRAMP_VALIAS + \sym - .entry.tramp.text
+	.set	.Lalias\@, TRAMP_VALIAS_ASM + \sym - .entry.tramp.text
 	movz	\dst, :abs_g2_s:.Lalias\@
 	movk	\dst, :abs_g1_nc:.Lalias\@
 	movk	\dst, :abs_g0_nc:.Lalias\@
@@ -638,10 +638,10 @@ SYM_CODE_END(ret_to_user)
 #ifdef CONFIG_QCOM_FALKOR_ERRATUM_1003
 alternative_if ARM64_WORKAROUND_QCOM_FALKOR_E1003
 	/* ASID already in \tmp[63:48] */
-	movk	\tmp, #:abs_g2_nc:(TRAMP_VALIAS >> 12)
-	movk	\tmp, #:abs_g1_nc:(TRAMP_VALIAS >> 12)
+	movk	\tmp, #:abs_g2_nc:(TRAMP_VALIAS_ASM >> 12)
+	movk	\tmp, #:abs_g1_nc:(TRAMP_VALIAS_ASM >> 12)
 	/* 2MB boundary containing the vectors, so we nobble the walk cache */
-	movk	\tmp, #:abs_g0_nc:((TRAMP_VALIAS & ~(SZ_2M - 1)) >> 12)
+	movk	\tmp, #:abs_g0_nc:((TRAMP_VALIAS_ASM & ~(SZ_2M - 1)) >> 12)
 	isb
 	tlbi	vae1, \tmp
 	dsb	nsh
-- 
2.56.1

