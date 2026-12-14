Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233339;
	b=EOT9M9cqVWFDHfZCxfK445Sai/SbCSoyXKSLxQ8RHPHbJbPSh8UOPC01m+zPdllhCmvs
	 ZJJ88SVNvcyxKO1s7mhZJrWZNHG/i9QHBx9A4Sxz6T+vewLtXapGIvondJIZc/8tDmG/V
	 9WhKZwuEkIPz3GhhXhuqNIYfLCk2MlMEsDGJ+hB1rDxm6NwKHeIAdkF78l5f6ESZIwM38
	 7m5Bi12evSDLWtTkLqG4/7FKWD1IJ5JzGHSTan/MoZ7X9TOs1LODKfJWStn+wPLAZG3jp
	 mIHizLizt53vPKNysMOxVAbZqc9DQfowchm3jHELr4zYRCck88UR1viaXbxQGjRe5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mAzZz5rpPeqFVs+aeG1c64GJjqWOwo/JFVOrXEoVUEo=;
	b=D28aZwNeDuHlKKrBYt/L4MN8OoR7Pr1PzOnmEgWD2yzpCgQUaOnTlsBpniUJt0e++Kca
	 SghmkAxdVFD0jdkEur1cQ/w4J5h2sFH6iPnHDYrdceSSaH1PChVxBum2PpeNTenMDxfcv
	 CdhU9C5uA6KQIr9KoXHPSAadRPitwQWBCUUFZHuhq9JruA7apip8EkPi/ZEoqZrGmfdDJ
	 2g9WY2EHs7EMDCJ06UUsi/ykjpiXNUdBiFQGJ3riA0pxzdfIcf2mDrrAfZdMSJGF+lVLH
	 oaDGAB90G8dBsF3j7pdeokGs6jS6FpIJv998rV5eSYkF69eYUlyrXMCYzCMGzcHUDlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODcRSQdr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40C5606A698;
	Mon, 14 Dec 2026 07:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ODcRSQdr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31861F01563;
	Mon, 14 Dec 2026 07:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233339;
	bh=mAzZz5rpPeqFVs+aeG1c64GJjqWOwo/JFVOrXEoVUEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ODcRSQdrRi0PeHv6hULB32rG4HsDKvmN2tcDHudnZ2YXin0PCGJlB5ONAja/r+vf7
	 KfBO+HT9nLbh/OHXPRdPGijg62btm7cbZ57tEHBoSARPTfbroAmP86/chxZAHS7t2+
	 10BMDE2vOIdrqMdjltPJw1X6jgIL3vsUmF3yi9LCEchH30pO5FpxV8zwzFxkq+KsZR
	 1duFSYfE+rfPs5ikPggubIuyY2Lj4/pXShB6Di/f/cPZgyzJsh0yMqOtYrNul2bEaL
	 DCLRETugRkogbcJuf/K78DLCHdXLI3OkJUxviSXHq9InQmQW2/JJESHkvG6FZkseYw
	 J16wwmEc60hQw==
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
Subject: [PATCH v5 08/22] arm64: Remove unnecessary empty alternatives
Date: Sun, 13 Dec 2026 23:28:00 -0800
Message-ID: <6d230fab226e2f47e8227006eaa6d145a822b041.1797232818.git.jpoimboe@kernel.org>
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

The code in arch/arm64/mm/cache.S creates three empty alternatives, all
from calling the dcache_by_myline_op_nosync asm macro.  If \op == cvau,
it creates an empty alternative for ARM64_WORKAROUND_4311569.

Since orig_len == 0, the alternative patching code mostly ignores it,
though it does do an unnecessary clean_dcache_range_nopatch().  It also
triggers an objtool error ("empty alternative entry").

Clean it up by moving the .ifnc check outside the alternative emit.

Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/include/asm/assembler.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/assembler.h b/arch/arm64/include/asm/assembler.h
index 020670814bda6..7793a3482a0de 100644
--- a/arch/arm64/include/asm/assembler.h
+++ b/arch/arm64/include/asm/assembler.h
@@ -369,13 +369,13 @@ alternative_else_nop_endif
 	add	\start, \start, \linesz
 	cmp	\start, \end
 	b.lo	.Ldcache_op\@
-alternative_if ARM64_WORKAROUND_4311569
 	.ifnc	\op, cvau
+alternative_if ARM64_WORKAROUND_4311569
 	mov	\start, \tmp
 	mov	\tmp, xzr
 	cbnz	\start, .Ldcache_op\@
-	.endif
 alternative_else_nop_endif
+	.endif
 
 	_cond_uaccess_extable .Ldcache_op\@, \fixup
 	.endm
-- 
2.56.1

