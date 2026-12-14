Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233353;
	b=DkScVrfbGuFaAnxiF1wWdTCM0ILWdKB0Nffg8Io9b4gi1hUMGEuthfv1Jhj6EagE94/L
	 YnigEUAhIPXjOk1NgZGfUgr5EySu2SoI91Ce9r5BjuV7fk7oCSmsc0djVDhcSUApHF7Fa
	 JSno7Q86tw+1pl1AcvTgEJMGeeyJQSA8s5FAmA3fbfHewaUiSZqyWDwhoT9XAFXIIbhJR
	 6ScxeY/9WL9yXN2N9uPCMoFcqWMMXY0GGEX4yEy63evzWLMe/81Lk8xfMrX5AOprV8Mtd
	 O5GJstOZgkSY+NLvlLBbPmE+QkzOnfWnYPgmvUzTwAtqddbnoMT99rmamH/DDGsaWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	b=jxq2sm/zH6p7WpgalcpRb6EmgoY80tv7nZagyg7MXNWCwvwHSp/3C8mpxFjIy2Qyoan7
	 U13zJIn7yS7rawgUu25+P9Wb9hA8hSDJjyXj9LS62o0y+RkjODW8LTBOuceuP9akqf/wa
	 zXkrUfY3avaMVAdPdK1P+78gtrKsT6QMB+UcPwq0ADpUF3fuJ2J/asM6IeVNUEJ+yJggY
	 pJNuIdC8bIHzl4ZCHc1qWJ31uHw5jic5iFbu2omyze8iC4e8ZUQl2Wil8PgiaE/r2bhjR
	 jvWt3tyDfQNM3GrTwo3W3i77nNeMP5CGZVW4hzdU28HQy73Y+eL+KesnLVBsIBj6mgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAMVDXNc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C790060A6F6B;
	Mon, 14 Dec 2026 07:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SAMVDXNc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CA91F0157C;
	Mon, 14 Dec 2026 07:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233353;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SAMVDXNcbKKCNzdGtHFKqTRDAusEQdEPUq6bCAmrhqydCbEcr7JeDTpUGpixA/CWl
	 T0xNZmt+vHoKw0pZBd5f4SIXlT1o6ZMPvoJQdBLxijp4xqoCj1ehA50G/lqYd05SK3
	 p4O4iE1Kir43nyWTnM+KUleiUQM+2WHeuTDbryffCBIuEdqGj9wtr371PD3ZTsuMyY
	 ceqC3/C5NHOy15mIg2DSB30S7sWt9S1f3aKGmVL6unmmKAd7I/IaqiL3Cs7eseKXMd
	 OOWoHgO/nVUtBGYCl/zq9AqyrO9Evr2UE0amb/799mE9g3RIF5ID+x9mopeViP3lmU
	 pTZvg49xux/rQ==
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
Subject: [PATCH v5 04/22] arm64: Fix EFI linking with -fdata-sections
Date: Sun, 13 Dec 2026 23:28:19 -0800
Message-ID: <edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072819.vx7pvMzcS41lQXbEVQb0AyOoz3N7fojAso5xYiuewfk@z>

When building with -fdata-sections, the .init.bss section gets split up
into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.data.

Acked-by: Song Liu <song@kernel.org>
Reviewed-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 arch/arm64/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/kernel/vmlinux.lds.S b/arch/arm64/kernel/vmlinux.lds.S
index c95243a8b24ec..402e3d3fd0b4a 100644
--- a/arch/arm64/kernel/vmlinux.lds.S
+++ b/arch/arm64/kernel/vmlinux.lds.S
@@ -289,7 +289,7 @@ SECTIONS
 		INIT_CALLS
 		CON_INITCALL
 		INIT_RAM_FS
-		*(.init.altinstructions .init.bss)	/* from the EFI stub */
+		*(.init.altinstructions .init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	.exit.data : {
 		EXIT_DATA
-- 
2.56.1

