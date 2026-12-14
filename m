Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233366;
	b=4ITkk9rZRBn7N34hco2vwvqDD6YHRb6S3z9Bo46ON0MwcE1RAnkwPbHSw8KkQKEu8AMj
	 G2YUIKOYezVRs8HK9QhU9gU+lTUsd433h6c4GbVVPYHo3QunWydvc5m+1YQ7aKT+UFXD/
	 EMK3Zif9JPh4n1bvlF+Gc8H3qzQtmMSFOmABOP2OkwwogCgjS8mHayvDyBEp2eF++3laX
	 rb5RXg9Z3ggUMJpwe/HO5nuDllBXStqy3sRR6+KjD/eOwupOZzPPQeeKxnGkZGT+FSzr7
	 otKkg7960lNRB5QkjKQQ1nUHGifXAAxyDuDPOKqZS1mk297u5XC04uuuPZaG7NzCITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yUH85++ghu8R/vx3BsB9A1Hd6YU+QjFy0Ltxsn4fmUU=;
	b=ZAGxAw3FiHtQixGzqq/Igcjo7SAJwghCD1qlB/WPo5ARvzsVgOAsiy78AtyUoeknTLBa
	 E2u0tNj+psmoUYwi4VPbbHlv6jNMqjhzGJGnlz8KLnoLuR3Lu4RZmbjxuPusc2d0EjN63
	 W4Mg2oEgpdqWaidnjr1sqmrXL2gSxVGtZvd2yY3HHh3BcV7hQ2HDXmlsKyEX2vMPGJtF5
	 GtGpjSAwM9znYxBUk1akGE8ANKZSQSE0MY+DMs3PjdRfEmqUOY9sr1yKd09IlEwLU9QVv
	 byxuBeo+bGQCnT17tgT8vyZnLmMBM0As4VF1vuqp0hpnW0bwSq9tyGpWO9Nn/VRZyGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XeV/Cxl4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11584606D33E;
	Mon, 14 Dec 2026 07:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XeV/Cxl4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28FF71F01574;
	Mon, 14 Dec 2026 07:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233365;
	bh=yUH85++ghu8R/vx3BsB9A1Hd6YU+QjFy0Ltxsn4fmUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XeV/Cxl4fc/676PFVqP4Vpuc29oV6h3FfJ5MAPKywo1XurdfYXj60PxzotsRXXTlj
	 QjTsuQq244p7j1Dy7jfM0t7azTTQgkZjlvaufmFu22iRBDn8Obj8pLPW+okclyMH7P
	 MBXkNNBE+LRJnq9/LqSLQKgSm65F2nsPio8qZHDDAUytqU3s0zY1r1+Dip/XYywSpl
	 LQr5WbVTpoXz42TN3hKkiUj64MojGfduAv8WSDcBjdyMQkOiUnqOo0QX4L2Vn4GPF0
	 NPk4t7zJUIljNs4q3DvueNcQAxHT2cT02qzE80nzNj7cIfYk4fAu79o8bx18Dq9FSt
	 7KcMReeU7BndQ==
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
Date: Sun, 13 Dec 2026 23:28:37 -0800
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
Message-ID: <20261214072837.TpAQC7dtC7OzxzKkmV74X3aYD_rrRKSguVTG2SgKSPM@z>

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

