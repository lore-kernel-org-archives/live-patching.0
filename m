Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233357;
	b=g/ncU6eAkhZW+E6XOW1UxPmvtu4v0Z5DxusB5Jg96/kRVdgZY4cDcY4NxwDpuHhnvT1n
	 DSb1d19ziCp4XbbMC1ZBfkQqBgHbIFy48kHvKCUPKm5qoPW0poo8Plnx02Y76JA9DrX9L
	 bftFrySQjLfCuR+b1ll4iOmsHF8XI1hRnkcaNewOIFCoLfpFd5LTzUwIryMH7gJziNEHk
	 TVzbVfOGEHedpx3SdibCKXf9jsZCxCaIzQ2EsAZkfmXhzjabKJ+NSsROdI3h1elp7tmh2
	 yFRrlDqVUAcMx0KXw5S+btoCuQXysKv8iy66mrCFFk8lJSchfnnYj0KZgC42bAyTZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vH4t7itht61TSBwb1KYFkQHrxjmxljyuXwYgQTskgJc=;
	b=zcpUNMljVizwJWqEgY0Nw2YtWvIcY8+6ngY273KSVmWBM3dxEkBvX7jJ67xBrOY0rjFq
	 qoBPDe/Oll+jyXG3ayO+1z35lGFgHeY0CswO6xg8430DYJU34iUtpQtwyX2G/XefaDA6u
	 85OEZlxJZK0RUmBxE3wfbiCD0YNLe8alr0U6VtY12waUDyLWx5wWdz+8mCNvyqYqjONGT
	 c1y0He96GJKBFfwjhAWU2h8pW/5tZtUhV8tiVeWDurCabJQqHXE8aNEfVRzz0xLglJ6F0
	 nhwC4j84+T14wH1IaHxOYVS3BjU5GsXx2LOtNZWFd9IHBwZeDE1volk/+JNw8ErhKAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkba3BD0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A11606A6AE;
	Mon, 14 Dec 2026 07:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rkba3BD0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 521621F01565;
	Mon, 14 Dec 2026 07:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233356;
	bh=vH4t7itht61TSBwb1KYFkQHrxjmxljyuXwYgQTskgJc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rkba3BD0UTF0Egz5JsXe5wbP0y6WSyJNW5srWMO5qhUbU0boLbm1JYp8lmvOr5slB
	 +UEOWAdkX0LFDT1HlUwkDU+Gt7jzCAuXI/7/vM7o6PPFVGGg5Bi+3959Lo/lcr8IFc
	 AtXTgVKb3uBwUo59RoZO5aodBk9u0Sr1GGpP4m6iPoDTrmvN6o1MsSCEKJLYFOEYWJ
	 SoemzsjE4k+nMfwocfnt0zvlvxI0WbYAjEt5vDgcUw7tr5/FwRZ0wDM5uNPGVeE+5q
	 eACTOgw8kQQlgG2swxSXGYw5ZG3heXs30fF00LRLF+ZGZ5hlQmAjFtoLWKfLUmNsQy
	 KLZrQd1Nn/qKQ==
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
Date: Sun, 13 Dec 2026 23:28:24 -0800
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
Message-ID: <20261214072824.-eKzR9v5PtVeRRopVxFd7ESS5Re68dZIPobKowDXB_Q@z>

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

