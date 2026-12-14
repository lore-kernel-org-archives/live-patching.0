Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233355;
	b=zSGr1lwmyd2TzOGzyK7apDdKnagAOkEk1IkZFKrGBQ783Pu+nyK0SnurNop3Sha5VIbb
	 WT+SmJ/z5fZWl+ub8dkGGfPIoov+wWJLOd6xCrvrghVwj+fn+i7/QcL8jTUcSr3g4EU7y
	 lltwAKDz//8YrDeJqpOBQMCZibtOHPzNgKBJmJnD+lzQWaasD0jmuQ781gA3TYS7poT6t
	 LHfpMqLDKke93B4wMZ2LN1N5bTpnCzkeE6MTCaFM1v/fpLz70f0q79N8mRCmtC22ULBPB
	 upPHBHTaneGGFWQxviSqEtoNGDQzkO1YiGrK3Ffz6Q719Ok00ny01YlYYENRrBegRRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=;
	b=SQntfcCARDicUoDs/qcQjVPmEx/q7eFgPh06rl/PKZjFeBJ9UDRL1WPnoi5hp08sORdC
	 q+Izb7hDu8ZcNey7XbB8xw2Id+Pyfv2kqPlCi4vgraTwGms0vFOR5CEmWb+ADrbsjPHqn
	 rouhllFBdW8R+wjEMZtvrtz45W0eWO9o9OzdLPv9KX9rbsbisFyNBigqBPC+1FtGQzqQS
	 +ZtQ4uITfyK2gomiItsAOf7QDvFevJ0giGcvadbuh+JJmWfSq6d/61/l8wwj6alVx6Swa
	 ZH86ggJjKwgRCiwIJM3bgp7eEFCfPwRBvMCpDlyK+d9vKpjhwAS2mXwNy0AN6cj6doA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMlQVYdh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33688606A6AD;
	Mon, 14 Dec 2026 07:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dMlQVYdh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E3F31F01567;
	Mon, 14 Dec 2026 07:29:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233354;
	bh=jkGBhtY89B6Wa5t28BHeC+ihA0FXntGdlSUtrLQSf2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dMlQVYdhpSFbIuWioMN1WJKp51+8RJCcRbZf5l5keCDKMatffESEeNGJwm8vyb6G2
	 T3vYSNOFAVgRFNIxAXLVEDY+nmNAStICMkrrYnG+xvT5P1juuvEwg6b1QIcL2c1DLP
	 jMP8l/aDdDjWLOt5m4vhdljsDPDh+TSsK56uSo/byYeRKtTDZsqVO91Iy+GmCCumfu
	 MlHQwHo2kXmRa8OxQ4m08YjT2GWDNimPSXwdTQMUoqCSvQDSCvzk8TU1hArLoS2RZb
	 vE5nC+a90M/WG3rS1nBD3zIcfKnFkGABvmiXSEpem7VyrmYpNn3QzIDnaY5pj1LQNv
	 4JdsFVhxUSYIw==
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
Date: Sun, 13 Dec 2026 23:28:21 -0800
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
Message-ID: <20261214072821.SOOq5ZrU3GytV-ZNQNfBPX5NwKmrWWVWKRJ0cSvY7wo@z>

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

