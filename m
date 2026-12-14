Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233336;
	b=ff6lcftGpW7tUd9YfyEPTKrVtaOkQC1rgj0eaV/7tkr095/1u9rhQpw6Udho0OZsB6CC
	 GDe5ecvMmUl5ClQV7FqR7uEyr218jAu6yflJ/AFz1OUW2tBgEcyhPusVBIG2pkRYdvlpp
	 bL+2GsFSxc9Zl2CR9xssOdG+VseZMXnJsDME6taso+BQ0UQCBntKEgzc2SBkoODdjysqU
	 wd54+u2zhoBi1xO3A8zvD47soRClL1JOrkuGxiGtMx2EDkeUJNeSEoft3GI5nbiA08YuM
	 KBnUfFJSzQm54NKtPk5YYLO0XmPap1+m4yI+dzu8dLDD2vylAqa1t3RiYZrDGLdbzlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	b=bl0aBi+8jC/CAy2p7MdNw0OhJWjNncGrura/mTtdT4nkYqmYj6KZoiY74kP3heQs0vHb
	 FYZxohWidhVTCKUA+GNof0ZrXhmJ7msv3JkQ5Ypxma8j4Q6AZhbp1mdSNUFRQVCRQH4L5
	 ZRhVFH/LpKs/G6g+UmvBo+KEujMp9SZK1vJOD+/c0eC9HjggkfVOcrlKfQD+9c2rA3+Vk
	 jeVq+vP/Pc7hFZN4EyRnqG4C4ykuwnaNH1QfHUoG4+2Am9RumqEvzJKpsior16p4plraJ
	 DUDIKrgzMPFxxUKZuzrz6v3ZEgBxqE5kiZOyL73cb+VxpuzKDtruoc6xITsWkm8iIwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Bt/DN5DM";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7292606A32D;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bt/DN5DM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23FF21F0156B;
	Mon, 14 Dec 2026 07:28:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233336;
	bh=udO2g5iieN/47pKr/Nl846aC/A+1EJxpCvWGuqHW6wk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bt/DN5DMPtVHxF3d4a0+/2ZapN5ArRSF7sYO9CF8rUXhwTu7mHk9UoIztWzvNj6yD
	 dAFGk9hUOoMhT8Otks4djLehCmATn32JNub9zk5mZe8eVDI3uPbG3BqqfD0VE/ck5v
	 tyJ/PU8pd2SpVsd/8CtC2Jm1b3VCYODvDrxxFnW074eOB+dkW8vn1znELFbrU4wImQ
	 JovDkFIIF3/oSGAJox38oDQGgI8KlQNe7VN1VKZ0hTecXQMc+j85ih7OFKmN0j3DXx
	 82yrI/yhkYmPZ6r0H5JQafGceTWHkAXxGmd9aCI+Ts4O/PkVeTs9h0nzDOtC6Sy6Ai
	 3pIsQALBHi1mQ==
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
Date: Sun, 13 Dec 2026 23:27:56 -0800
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

