Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233338;
	b=jkCmoh7ZcjsSemCgI5hXls3vtWwzEHdWfTHPCUsWVhUWKi0Do1vqqsKmMaMHuSdY+n0G
	 YQX7cHsf3HnIpmYqgWRb4jtnUTICECHOQwIVvYz/G4PDtvAdDdMnrnOngMir+Ra0GW+5N
	 ttCGOLldrrSRsl2/nh0CLWafIAIZAGLyTqVaaA0XeKQLPL21usaeJsX52xqRFRd2sNqoF
	 e4ofYYLPNQBYxOhfNEiaW/Av0lWtvuo+NKGwJ9WIIlxJofq2NjA3gdshnXBYTHETcYTTV
	 oNpAeBKeR5xPlbqGZrWpcbq84IDLwRKulbDhnat5QR6A6jAgN03yomwoi6F8Z0x2mQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=;
	b=TrurqeN/h0oqu28WeFLx1AbveqHuYUHd4dya+fLyUBX3E/ny6eHwhTCpV9e/cKvtSzL2
	 ED/b1qYHewXn5dAAhjBWKFuptAY5C0P0G0pN7LEctETjvX152pT40kscA2dbttiObtl60
	 WiwlMQlCBdMxssYKJTancSkpxyGuN8164ZTHYYgTBOWpi6Lvb6dtsw7VaZxEcJ70yxyJg
	 wxI+tnDXKY936H+Yg5/2hUnV26PH1J+aeSPa4MREDAC7qEADb+GPXrlo8hUB5L/Vgdx43
	 09adRD5F5HY2J0sO8z61gUue4hQpS8U6REfbGdTbVzNkDMW9Q0KLLdxggA+WFU9rBrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKuw1HnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0198606A6AC;
	Mon, 14 Dec 2026 07:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XKuw1HnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F7201F01570;
	Mon, 14 Dec 2026 07:28:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233338;
	bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XKuw1HnDBlEBn8ZUmwkC3O4LSEYeYqIKQWoP/Cas11avrUUSf2uP26dmL0VL0nDJM
	 PcKC4jtRVReCMYc3nmizlLnVvIKkOezXi/tYAMeFHB0AG/6KH1JhJ68+fR6reZIquG
	 EH3yvBRoRNfF7A42xYEktPkx3YPT+w2N44mOOE10hP96KNVR1sTCDPPjjVyOkUVAbT
	 c/4XADT/cBhzA3/dbF/lv6saqM15LNnGzNMtQ9cr9SSERAnWN4sxAiEtAvAr9Fww65
	 JxAMVsOqy+3RSJWvmr5LjhucIBzoMw62zs+sEU2u4UiA4NWRazvjUgOT0EwBZZWWfY
	 6lp0WymdMtMoQ==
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
Subject: [PATCH v5 06/22] arm64: vdso: Discard .discard.* sections
Date: Sun, 13 Dec 2026 23:27:58 -0800
Message-ID: <b7b69645ed227fe198d735801b6ff1c7e31e52ca.1797232818.git.jpoimboe@kernel.org>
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

In preparation for enabling objtool on arm64, add .discard.* to the
vDSO's /DISCARD/ section so objtool annotations don't cause orphan
section warnings or leak into the final vDSO binary.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/vdso/vdso.lds.S | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kernel/vdso/vdso.lds.S b/arch/arm64/kernel/vdso/vdso.lds.S
index 6334ca0a76734..343ffb7f90669 100644
--- a/arch/arm64/kernel/vdso/vdso.lds.S
+++ b/arch/arm64/kernel/vdso/vdso.lds.S
@@ -38,6 +38,7 @@ SECTIONS
 	/DISCARD/	: {
 		*(.note.GNU-stack .note.gnu.property)
 		*(.ARM.attributes)
+		*(.discard.*)
 	}
 	.note		: { *(.note.*) }		:text	:note
 
-- 
2.56.1

