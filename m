Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233356;
	b=EXeUHrUVZqHuW0UTH+vwmVGmdt8p4IW9BZJcCyvb+/LlyIcYvYMd8YHYa3a7zT5RUjdq
	 YTgx3Jl0LJ8Qa/2t7xj/peXGs5O1Pb9iKGIWmyJraNXA3BPr2v5xKIKb4Pc7FukjS6idk
	 kk1N0+W+Pkf6gtifuGh9JYIJ1q3UkL85vnkUg/axpxaKarGD+KRo12weXBuQQJCPQ8aS5
	 ZszeUNJ3N/ASBmIlnnXaN7/x/n88kOxf77M8HU5kEboMUUVy8Dq69asQbKrUlVNDQLeuq
	 1uVucDxObh5WzQS+Ef1ks52DFCQaDYJj4UDXriYQ2UTfUt6d2Gfdigi1rm5rIrpFBoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mAzZz5rpPeqFVs+aeG1c64GJjqWOwo/JFVOrXEoVUEo=;
	b=q1Bhg2WdE68aIqzDI0O2a4T/fB7PoFsl7RbthhuciS0+BGB2hPE0vHT1XGq88mKTa+YA
	 qSmo94rCU/Q+8AZAgvL15PRjD+cF9OzGOHZ/QlklgSSoYak+h/UOjqxIJLDED1v2cd/rs
	 W07p23EAjlofG/5d54m167Jdr+BdqxMFVMJoFmpaQySb9h42sCKfKyzB5r028ciTlCPu4
	 /vPcCyBTsPpSc5Ji5d5tVEHJ6G9wRoyadWzNz7adPCVDSBCsGxFHHif3P5SHwbVIwP6xi
	 rjaKuBt38hrfsvcqJ5IyXq3pcsztjYVDuPYwlViQuPbX9aubg6m73sE6Q/SGQGRMSDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdZ42olh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9CB606C39E;
	Mon, 14 Dec 2026 07:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QdZ42olh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8711F01567;
	Mon, 14 Dec 2026 07:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233356;
	bh=mAzZz5rpPeqFVs+aeG1c64GJjqWOwo/JFVOrXEoVUEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QdZ42olhiRqCXjbBsUQubb/brVcbBdDwvm23z5cmeUWFSgaMlAMVAK0yvvd7WeKhH
	 Eqg9jGzhaOt/XrwrCotP/BtkeXyHeIzKit5lXo8aeSPp2jXcaVn//cRNgZtUCiIawU
	 LofM4UcaQX17lOorORJDx2STQT6nBU66bt41AbY+s3MH8CpOjT45XcaW5SGibjbK1+
	 EKoyg5hcwqQupVtjV2/QKVLKY9m3nSQdKl9Ue4my3/0RVGqMv1BevJ2jDzNd+s7q2z
	 Whoyml8ihTy+TexDsw2kQPfLGnMAEvq2ldiUYJG2cqg2Egd4IsTiUVPGYvqgLmYyBQ
	 makzWhPEYA38w==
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
Date: Sun, 13 Dec 2026 23:28:23 -0800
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
Message-ID: <20261214072823.GvzjHRDlSIeLCgmK4-GoTf5DwlfkK926-wi826dr-_c@z>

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

