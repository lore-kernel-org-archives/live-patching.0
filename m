Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233335;
	b=jYdwkFh5kwqCI00jnh4yHfQwtGx82wVkyQIROSMIK3AcjXzcLe4AI1e58Xh8MIX/aZ+x
	 60BUrfkN5l/C82n3skK7y6fsmXVphfKvcynI3StrdL2O/9xGwCzgcJyIX6fevhJa1CxXl
	 gAfs1/lweZowlIL+IvTaQ36a1Ex0AI2BcGcEBB8AVjmnHd98cVz9CTtPvNYOCjLRIUDk1
	 lUDO78em5NgQ6WDIqrwpsgGsPRyVQBHRRL6OT4bnldda6MYnp3WA2AEzpCmcU98QKIDGd
	 5DCdjLQA2fUu29pP+gvmlRYbtzZzUAVdlataicu4/3y7xAbsW5ajWW6anUHlwPMv7Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=;
	b=QIpl2MOYMQwFJ3nr0jvQMIS9CHIIU1fKboCs6fdg8SSUVX0F9IiDixUQn1xSaiFSIHUE
	 luedUlqWZ/0JEUGqFvxJ/fqOmLOq1L9RyMKaKg1kHoObV3gfo+jQjKTxTWXLEkpXjH4lp
	 URLNPmYSWJyikyNi48pFxVU/7r71v0wW7bP9hHbbsC7hik2eoKsLPSl44JA/vIFCaJ5M4
	 Y8iVdYVFaMZ+hk3ZyFFJpWYkWLysDUVkjuIQzqW9hHlJba7rBOwBVf7bJTUBf2PDS7J5L
	 xzbii5bSTZRKZpQdazAavWDEeAuYgMOaEtlYQYnslbMPx9rAODtAZDBB6V0o8bdNeeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVgYt6RZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E219606A329;
	Mon, 14 Dec 2026 07:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CVgYt6RZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE611F0156C;
	Mon, 14 Dec 2026 07:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233335;
	bh=qIKsrc7lq52p9w5yh3CcncTLUUwcHoz0jgq+E4o0PWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CVgYt6RZeRSAe1IWKyz8O0Ry0X/7eMutOfRoLWqJ6cc2/JsFoZyhOTWQz8a4Wfa0t
	 qFe0sQZsKVHVYF6OVSHd8lbc59FCSd7ojD36R++eh67vWSi/Mkmkythk4L0tmOzsCp
	 GkdsumXJ4jj2z/VgnqSIQn4pAhTW3E8NwoFuFtRaO1NIZdtoCX6Pg15vQwJtY98Ga1
	 GJN3v2IP23aezxvQE2z93bB5OA7W7t0pTWLnB7BPTSezcAQVbLdh9n9YJ+gyhOlbO4
	 PXNh0WHfde6Rlj5IKHvY6PZmG5TGUX+w1IrM4WZjVnalT4ue5zEtG9Qoq6oDdBztVE
	 oIhVCQmcfnjdA==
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
Date: Sun, 13 Dec 2026 23:27:54 -0800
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

