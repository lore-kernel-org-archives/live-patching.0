Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344469;
	b=eOOiz4GCNCPyCBy44OKWm1c30GBgAD29cKFWBhZkCmEF6zS/MdsxILURWSm+fms2kbLA
	 UOCdXgfjShGE4aggXPqk79xV7VQrhTcDLMZ+ppAolKpZeGpUQVsHlA9aCazbWSOIPbJqV
	 NaYqMc04F4hDW5kIzaCkjOrewGSA5N9C1zo+PbjM1m8SZMe2jdIcNX58mLt0KBx08fSB7
	 gfroP7QAmQUE6LU5DbYQuqXqb/q8AXkbIORJDrSYv8vJNJgzTXYXooRCRC2HKdr4VIhyY
	 LNm5iGkrtYND071WRcA5h7YmbyREgG9jdvSEkbHuFiKWheO9Nc79BfuexDULTmQmOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344469;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EWcRZhKhQu5o1aPhK6+YBxDVS33fjnpStAXcCWEpvl4=;
	b=nRTTifDs3khhnSNP0oOzr0mDm1pTO2YV5Q817r4Ju/4KMsUIwDxvpCR4VBw8TiFn13uw
	 WtTpcChNc0uUByrjQbdqlKJ0QRFNY5IZRGKeeOtxqMwcuHzE88BhJ/QhQSpxwuwZzdIDf
	 vuvmQGFm2G0dMM+wIkw1jsLxO6Vd13j87hJ7n9PCNa93Xp/9PTy6P/l9UmqX3qdEr4GAx
	 wAq1lr3sFqfDcs2/1rLNy9CViHBOIT7XhBCvDrFJw5mJt93R1IJtERts6JqM/eoHQGKWe
	 lq0UEJK0NttoaphP5M+ljrZZVkYMs/putpV1LXJhPgci6hFSnKrzWaAxVnX+w4e0i6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q2z2rprz;
	arc=none smtp.remote-ip=95.215.58.102
Received: from mta1.migadu.com (out-102.mta1.migadu.com [95.215.58.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA70606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q2z2rprz
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=pmxWuISWsrJ9V8Xa4ga+31UiRpn2OdGOZrqC7q3qLKM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344467; v=1; x=1797949267;
 b=q2z2rprz9kx3UeUn70ysudbhLfkbsrsQymSF9glPWbNLRsk72lUyNN8YJYkSwjjWuK6ZICwm
 vBSf/XPvnWj4YF3tEWErUdVEbap4h/6vje7k8q8Nb11APrNNiJcwKIw5VFPaR9ahkRvvkFYHCvZ
 Ol7fbF6+dD+YXlKBy7nldO7g=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b8138abfe4895a50;
	Tue, 15 Dec 2026 14:21:06 +0000
X-Mizu-Trace-ID: b8138abfe4895a50
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 09/19] objtool/LoongArch: Enable inline alternative cloning for KLP
Date: Tue, 15 Dec 2026 06:19:06 -0800
Message-ID: <20261215141916.16384-10-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

An ALTERNATIVE() emits its replacement instructions into a .subsection 1
placed after the patched function.  When objtool clones the function into
a livepatch module, clone_inline_alternatives() clones that replacement
block too, but only for architectures that define ARCH_HAS_INLINE_ALTS.

LoongArch uses the same .subsection layout as arm64, and its alternative
macros now mark the replacement with ANNOTATE_DATA_SPECIAL (see "LoongArch:
Mark special sections for KLP support").  Define ARCH_HAS_INLINE_ALTS so
the replacement is cloned; otherwise a livepatch for a function containing
an ALTERNATIVE() fails to build with "can't find new instruction".

Reproduced by building a livepatch for a function containing an
ALTERNATIVE() (the base-vmlinux test).
Link: https://lore.kernel.org/all/ak7QBSm3mmDlB-4u@redhat.com

Reported-by: Joe Lawrence <joe.lawrence@redhat.com>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/arch/loongarch/include/arch/elf.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/objtool/arch/loongarch/include/arch/elf.h b/tools/objtool/arch/loongarch/include/arch/elf.h
index f3df4d02fd85..a1b7a4deab4b 100644
--- a/tools/objtool/arch/loongarch/include/arch/elf.h
+++ b/tools/objtool/arch/loongarch/include/arch/elf.h
@@ -58,6 +58,7 @@
 #define R_TEXT32		R_LARCH_32_PCREL
 #define R_TEXT64		R_LARCH_32_PCREL
 
+#define ARCH_HAS_INLINE_ALTS	1
 #define ARCH_HAS_PAIRED_RELOCS	1
 #define ARCH_HAS_KLP_GOT_RELOCS	1
 
-- 
2.53.0

