Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233352;
	b=eTlKrvFceRQEUw1FiJkmom0n+50vfkonbkmNHXfl14VMkR2PTydlJebObTlArQNsFrXq
	 Bt5zbWJY9dUSgwrTBHZHiG2GM0OWD0as9g2zlt3ry81GL8E/Qp8hK1zLZvMuME8yYUW/c
	 Z1Hhv6fgIy3Bj6qIUH2pb/LQEaVjpVY9lan6oFkT6FmVn46zN2yQdNQYOwwzObP8yByeX
	 EMRQalaLC9/xspmK8KXQ7EE3VHazRInuGKYvvAnM54+s/aVpx1waMkuw6GVi5BEpcbVJY
	 t531WYY0G2JZ2cO/WZZafRzGQzkHKTQFmn0UffcBHWKlstdH1BWYT0eeAvbVmC5bvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=;
	b=B5MSphxyY9x/02Y6XwrgXtA1Hsit130Hbv+SCWv57klGbzQa9fFxh81/hOI6+FsdrX49
	 QcO4TEG5RcNvM0fMjfakP3eWEKx9NhFiXdI9fyC7rVVu21IvyS7Mp/xs3FJbhMTX4bN0i
	 upGr8QhmWp71DKy/KGNYm/RXv59/+DT/TxXvDdV2IpYfLJxu0BhWiTh2h7jzWQKeXSBhL
	 5xAk1JRXMmZl0lmTxMDUq36x3blgi0ogu/CX4ypdu5MN2WpYw6+bfJIrUkAl+jLUhr1cW
	 OXNivMBwSEDJ4LZVW47HSmfVtcXbWJF8g4xAfq+P6MkJNZGqO8TohLRW2L73xl4lXiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4e7Uc+i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BFB260A6F5B;
	Mon, 14 Dec 2026 07:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V4e7Uc+i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 636F41F00936;
	Mon, 14 Dec 2026 07:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233352;
	bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V4e7Uc+iWfkXxTKpleP7maG4pBsHqPI3T5cJrc9HDh2JEYyo9EIp6ybksV7mP0l8W
	 8d0FkMBnhYGJf0OLFhIJiByddhePsu0YFPkxdL4F83FZFGk1jQl1APK7hBYOEriwAy
	 mN4j7l8A6vBF4Tzrexk3AphmfG8nVDWNnuNTInlVgtLBJtVK1CSgGtM1YRIXio9lj1
	 A3+7HQUswrfAC9ttIZQIAwOoZ2sOX+0fEwKimAJ2szY4ZgT621/5ZBkA46ejm3XRyN
	 jREOQk0JJm0DZQThRJyc66w1x/7FMGnm+XSAq5PmjzjVNCrRS1RNvPmqlJEr7hYRfp
	 FoYg4VHOspGuw==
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
Subject: [PATCH v5 02/22] objtool/klp: Fix abs_and_addressable test for arm64
Date: Sun, 13 Dec 2026 23:28:17 -0800
Message-ID: <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072817.1-46a_D5R9g4HvtZLZr124400BxtJc1WigeAOlf7ZXk@z>

On arm64, the abs_and_addressable test fails to build with Clang:

  error: fixup value out of range

The code reference to the absolute symbol becomes adrp/add.  GNU as
emits a relocation for it, but Clang's integrated assembler tries to
resolve it at assembly time and can't encode it.

Drop the code reference for Clang on arm64.

Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 .../tests/generic/fixtures/abs_and_addressable.c      | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/objtool/tests/generic/fixtures/abs_and_addressable.c b/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
index 6392ff99af421..2f8171411f960 100644
--- a/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
+++ b/tools/objtool/tests/generic/fixtures/abs_and_addressable.c
@@ -25,6 +25,13 @@ extern char abs_sym[];
 __asm__(".globl abs_sym\n"
 	".set abs_sym, 0x1234\n");
 
+#if defined(__aarch64__) && defined(__clang__)
+/* Clang arm64 assembler can't handle adrp to an absolute symbol */
+#define ABS_REF	0
+#else
+#define ABS_REF	((int)(long)abs_sym)
+#endif
+
 int helper(int x);
 int helper(int x) { return x + 1; }
 
@@ -37,8 +44,8 @@ __asm__(".pushsection .discard.addressable, \"aw\"\n"
 int target(int x)
 {
 #ifdef PATCHED
-	return helper(x) + (int)(long)abs_sym + 1;
+	return helper(x) + ABS_REF + 1;
 #else
-	return helper(x) + (int)(long)abs_sym;
+	return helper(x) + ABS_REF;
 #endif
 }
-- 
2.56.1

