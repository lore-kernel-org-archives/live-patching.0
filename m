Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233354;
	b=PiZriO7+dak5PyeNdNvClDUIy7irSj6gn18RpZ14iOkhc/4bqsIFTMNhQ5VyqL1mXupy
	 m3n+dlcdC0eGhi1cP4Dmgwc2iNoN4ZrgdZOY0rEGkHmDNawpq+UkmVChOHlufZOjeHJSr
	 31qQF4pDPFxHPD3taA/l01DftYwRzkiMwy6T+5gjDoJTWCTwaFSS4/IFE6i6pPP4cyaPp
	 P1+ayH+3KCH/EteiLr/boRTgzNMqm2hTJDu3h1trxqNpRQXybQeWBUhUP7oNhae4R2vqk
	 PGt2CYLcvwUAZcCAx3s4yTufocJLphlM74QzWSIQ0roxb/tnSXQEdQbaaqJbajleGTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gU2b3YTNGbWEQOZqXzED8x+S/r1dGgZscPyxyiV/EOk=;
	b=LGe0fk9gSPPDYAvKhCsbbN0GepL3PQPvOQJtY0+8Z71OafjlQA6hXclzsQZUjhzFhh7i
	 5H+wh4uRIf0oPBQ9A0vDzddRkaZsAlExm0JjttMp1bdMCssg4gBEend6Lawy6od1tIOyO
	 cnhH7bVTlWvQ2S2A5lcLekWQy5Loi4xDi2IdwnwtTJ69Chmhu9+QNZMVfpYjeNh2npD9P
	 Rp5C4Eui+MUM9ckwQ6XBsyV6uKmvp2TrX+iEAG79ZIeKOw7KQ98Ry/Tmqgby14/9uo69y
	 IFE3vpgljvO2LL2xF3Gfrr8NmYack4jLrkg+S8uL5bJgM3vgyfJGGNhbu7yBJiMIy2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPslnQo4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA9160A6F75;
	Mon, 14 Dec 2026 07:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DPslnQo4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A2261F01572;
	Mon, 14 Dec 2026 07:29:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233354;
	bh=gU2b3YTNGbWEQOZqXzED8x+S/r1dGgZscPyxyiV/EOk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DPslnQo4W2rV/y+mptQwduRjUWcBTPaCyCmo7i6pQWDNiy98VTGpaj5sp7Ml7wImJ
	 A6mHqdaWmfWltuu7lAojP2LvB9XxpeUpzTZXcsGpGxrbQgGm4uKHHLEjU0Yia+GK7a
	 Qlpr9tg3v+69wSX1UD8hgigYgTPa1GsjFaXT/BsbXRVIIbYdHh/xeFAavf5eZLaCfU
	 6fGvT6moPEA6Oj+M2MtxHTUd+KnlV6jEL8QViVYllDvzzihgAB7Vg9PycLZtsSNdIw
	 bkrk4Xp7GHgw2ypQs4lTJtMconRxfn0JOcqW5zgw1aKPLU5Uy24csmq0V6dI9gCnim
	 0VU9fSFMGJIpg==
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
Date: Sun, 13 Dec 2026 23:28:20 -0800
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
Message-ID: <20261214072820.Air6hHri_uAwTWfP3_786zbNP-56j-rGE-Zrdz6Ot2E@z>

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

