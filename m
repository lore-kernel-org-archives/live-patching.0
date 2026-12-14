Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233341;
	b=A+2EUAS4BGjDBghE/zwOKxmOCB2DA36HPsg2+t40xhCbCe1nT10ZLaKHyXPlfpu7lYx0
	 dYVY+7vkIXk+HVyZ9vy+PMvNzFtsLMeaM8/jT06KFNLipatkRDoH/NKVNTkbgSsoJsI+w
	 poc5LlJSOBoTLSYAw0PaLRm+n84Gnd0kk5m0j8Us8+OsG9a3S2RsKDpQE90T61hUpk6KG
	 qTxvvSJnrjDJejlyyHTXFy9lb/kj/c6mIvbGKz7nuzyLye1CdVDGdeBXTRBeCDOnoLcel
	 T9Kbc+hZSAD6RwnxvDdW7WekwnsizRYtmz2hmiPBEIQj+lGPKwNnwBekWfMLSEIQLzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vH4t7itht61TSBwb1KYFkQHrxjmxljyuXwYgQTskgJc=;
	b=gUFdx5EGRXSV/OJ8UWPPB4R2VEdtjnDWWq3O4JXaHVDadskNMziEp9B/R68kejiph8GV
	 ch2afQAzJzzXZ/g0iGVOW2hoVd7FvXFriXlnI4KAl+11pwCY/rjtMBdPpIVYOw8p3o7u4
	 sXhvRYL+/IiFaalQAE+mh4v3D6uC4cuqXbY6RuE+uczHWrXIIH/HhdE0T85RiZYP4Odee
	 3cUHuCP5mEOV/DQXr/4G+2UPp5Mtay1rxNC75mhDxOwIirHKB+9YLMzKYkQTrtg5zs8q3
	 CDNPrLKg37yIsGJjQAtiUoTQbTXiQJ1yl/CKdeh2z6BJ2p+wKv8+/HJjkx5HZ2YKuig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0Yzeruq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 274EE606A33C;
	Mon, 14 Dec 2026 07:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G0Yzeruq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04D61F01806;
	Mon, 14 Dec 2026 07:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233340;
	bh=vH4t7itht61TSBwb1KYFkQHrxjmxljyuXwYgQTskgJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G0YzeruqpSsN95ShP/GH1qukCXrVoH/9tLDVD1Y8emjE0vYcpolZ+Jj/z/Cq2NdOZ
	 H0/G2K3O+vrioWDMo4U3XdKJpbZx7bfP5JWJ9R+Tjf3dNzyNU5dMKhMymcJtTNBd6b
	 6LTznWdF75EhR6UbDuei8knEPyAAiDZLcwqUZ0wQEdNjvuqeMrmCVLz3maHmPPMNRG
	 TpS94rXFonSsX9F6Ksm6cgrkS0fg+Wi+mALI0S8mfehxfoloCF7+rsTupSqwuUddgz
	 UpWbwu1WqdfWIPChfzcBDQOIkB6gMwW17S7UxHlzzy59D6nqA5YqXsL5jSkugeNof4
	 +Kt265N3XCF3w==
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
Subject: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Date: Sun, 13 Dec 2026 23:28:01 -0800
Message-ID: <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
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

Data embedded in .text pollutes i-cache and confuses objtool and other
tools that try to disassemble it.  Move it to .rodata.

Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/lib/crypto/arm64/sha2-armv8.pl b/lib/crypto/arm64/sha2-armv8.pl
index 35ec9ae99fe16..e0ee2d5367e72 100644
--- a/lib/crypto/arm64/sha2-armv8.pl
+++ b/lib/crypto/arm64/sha2-armv8.pl
@@ -207,12 +207,13 @@ $func:
 ___
 $code.=<<___	if ($SZ==4);
 #ifndef	__KERNEL__
+	adrp	x17,.LOPENSSL_armcap_P
+	add	x17,x17,:lo12:.LOPENSSL_armcap_P
 # ifdef	__ILP32__
-	ldrsw	x16,.LOPENSSL_armcap_P
+	ldrsw	x16,[x17]
 # else
-	ldr	x16,.LOPENSSL_armcap_P
+	ldr	x16,[x17]
 # endif
-	adr	x17,.LOPENSSL_armcap_P
 	add	x16,x16,x17
 	ldr	w16,[x16]
 	tst	w16,#ARMV8_SHA256
@@ -237,7 +238,8 @@ $code.=<<___;
 	ldp	$E,$F,[$ctx,#4*$SZ]
 	add	$num,$inp,$num,lsl#`log(16*$SZ)/log(2)`	// end of input
 	ldp	$G,$H,[$ctx,#6*$SZ]
-	adr	$Ktbl,.LK$BITS
+	adrp	$Ktbl,.LK$BITS
+	add	$Ktbl,$Ktbl,:lo12:.LK$BITS
 	stp	$ctx,$num,[x29,#96]
 
 .Loop:
@@ -286,6 +288,7 @@ $code.=<<___;
 	ret
 .size	$func,.-$func
 
+.pushsection .rodata
 .align	6
 .type	.LK$BITS,%object
 .LK$BITS:
@@ -365,6 +368,7 @@ $code.=<<___;
 #endif
 .asciz	"SHA$BITS block transform for ARMv8, CRYPTOGAMS by <appro\@openssl.org>"
 .align	2
+.popsection
 ___
 
 if ($SZ==4) {
@@ -385,7 +389,8 @@ sha256_block_armv8:
 	add		x29,sp,#0
 
 	ld1.32		{$ABCD,$EFGH},[$ctx]
-	adr		$Ktbl,.LK256
+	adrp		$Ktbl,.LK256
+	add		$Ktbl,$Ktbl,:lo12:.LK256
 
 .Loop_hw:
 	ld1		{@MSG[0]-@MSG[3]},[$inp],#64
@@ -648,7 +653,8 @@ sha256_block_neon:
 	mov	x29, sp
 	sub	sp,sp,#16*4
 
-	adr	$Ktbl,.LK256
+	adrp	$Ktbl,.LK256
+	add	$Ktbl,$Ktbl,:lo12:.LK256
 	add	$num,$inp,$num,lsl#6	// len to point at the end of inp
 
 	ld1.8	{@X[0]},[$inp], #16
-- 
2.56.1

