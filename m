Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233350;
	b=KZpr5Sln4aQc9kscqQtg1Q+C5Oz8f2/9HyR53Al9rv7TZqA+wxu6m9DQlC5Iz2TRnZXd
	 ADjzxKFb42r2lVlij8Qs/kdXuYj2hDb6wZOyC6gyG/a0+znffAfwH4kvLLSBIVZNzBGPe
	 v7ws4DPTQBc2rxQJeB8SmPIVQXC4lsWVY/6xPbcRyQZ4a7EZqyWfcEsdE1tGsWWMp+BgV
	 Ya8qB2GchEt71MfnKvPCytPb19o6lWO34iKNzTRUt8qX5tKhAGtSXpr8ATHQOloWW020/
	 93uemcGH3uxYtRZBK8oxPCkcuG1SZmSdNuxgvwOTKxzT6CYUeQDpayJe5a6xIF8bxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yUH85++ghu8R/vx3BsB9A1Hd6YU+QjFy0Ltxsn4fmUU=;
	b=Xi7lfj8Ry367nReqQcH8j8Y7cgQQtEIZvxlSLOqtYMI/WKLpVxwSyZpQdj6C8FGDwG3/
	 dIRkFY/J0hS9XBKAk295C9Wgr54aM86XxnCRv2ALdKDhmODF596FSka0CJblFEuK9CL+L
	 OfN/40S2bOHVa+jkLBL73oPH42PPEXCH+MLRqa+qDwrlbAEU51A83YgmM3UC3S4MS3MPz
	 hRY6mW+H++e1aXzmGFiFHl1p821TVCjwCzSerzOVML9A6AjWx60FoNpjcAUfxdRT+VuQ1
	 xGMFksmM1W1nmNwMGlOEACN/i/aaD4KKgvkGld6vVT0PkB70CTfgURYpo3BL1gfEcWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDv4+AJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0653060A2618;
	Mon, 14 Dec 2026 07:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDv4+AJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55F811F01568;
	Mon, 14 Dec 2026 07:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233349;
	bh=yUH85++ghu8R/vx3BsB9A1Hd6YU+QjFy0Ltxsn4fmUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDv4+AJDwWBj9ul7zmZIZwvLZRDdlr28GChScRyCpC2ttyigwrICUGQc4AC2D5Abw
	 PFRyeppTd/wi0ps85VMmnCG/1aKzYyH+2nG1OXRYGFizuM8vdJYNXliKtp0xivn+CQ
	 MXMxu4lS4pT15w12SXBHHoJKyuxmEIMryTgh4Cwc/OUExw4Tq4Iz8CnsaeNC41qVNW
	 ZSe3t5NdbukLWkDtQ5/skXm2sGLr5AMeAC1MW++aetuQxiSwhDOIe81rP6R0xEvkAG
	 LkNU7v5r2YdpfBeRT8JK53pEAKPyRLTnCiY5u46OoPClhgxI9apqZ6ELOCZT1gCDBc
	 a5+dqxJvwZLzQ==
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
Subject: [PATCH v5 22/22] klp-build: Add arm64 syscall patching macro
Date: Sun, 13 Dec 2026 23:28:14 -0800
Message-ID: <be0790732a9e9c69f465b0543b91cc69c5ad02f5.1797232818.git.jpoimboe@kernel.org>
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

Add arm64 support for KLP_SYSCALL_DEFINEx(), mirroring the arm64
__SYSCALL_DEFINEx() pattern from arch/arm64/include/asm/syscall_wrapper.h.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 include/linux/livepatch_helpers.h | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/include/linux/livepatch_helpers.h b/include/linux/livepatch_helpers.h
index 99d68d0773fa8..fe02c7b2f769e 100644
--- a/include/linux/livepatch_helpers.h
+++ b/include/linux/livepatch_helpers.h
@@ -72,6 +72,26 @@
 	}								\
 	static inline long __klp_do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))
 
+#elif defined(CONFIG_ARM64)
+
+#define __KLP_SYSCALL_DEFINEx(x, name, ...)				\
+	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__));	\
+	static inline long __klp_do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__));\
+	asmlinkage long __arm64_sys##name(const struct pt_regs *regs);	\
+	ALLOW_ERROR_INJECTION(__arm64_sys##name, ERRNO);		\
+	asmlinkage long __arm64_sys##name(const struct pt_regs *regs)	\
+	{								\
+		return __se_sys##name(SC_ARM64_REGS_TO_ARGS(x,__VA_ARGS__));\
+	}								\
+	static long __se_sys##name(__MAP(x,__SC_LONG,__VA_ARGS__))	\
+	{								\
+		long ret = __klp_do_sys##name(__MAP(x,__SC_CAST,__VA_ARGS__));\
+		__MAP(x,__SC_TEST,__VA_ARGS__);				\
+		__PROTECT(x, ret,__MAP(x,__SC_ARGS,__VA_ARGS__));	\
+		return ret;						\
+	}								\
+	static inline long __klp_do_sys##name(__MAP(x,__SC_DECL,__VA_ARGS__))
+
 #endif
 
 #endif /* _LINUX_LIVEPATCH_HELPERS_H */
-- 
2.56.1

