Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344518;
	b=21uQUMFMxYwuLBA6XOmyCN/d/YeNvkSjgqRcT+HlQ6GOHSWiaphT5bBzz+Ntd539vRfu
	 ohRAFQ/ZLCX4t6R5RCqWEb3HmFObTAGrKBCPK5zEso/9pFiHZ3/OACMg3ob1lJSEgKvK8
	 3aCIzDRUnT+5HnwbatsFeOE8utk9j+jFBUCynFQOW3AWoijqiBAhQh5MeR0bI0DsN+xar
	 1KxeXDMH7j7YlvHL7IB/zcbbIo1nugKXs+fBVZe42tSIJyM+BOXXJV1fzxij1kJoXYMAu
	 6sJujoztVbqLoA+pyGf3bamM7jIXcRT5tgjmYLiI5aomCEqrfELNx6XnwgytEZOXegA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344518;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uQZTiI/H0zZ6jHOaHv197ndM/avExgyXrmDEA9TRPQ0=;
	b=xrtXPhxGh9V1PAZWSCfhrngYOpauTwbFdi+cbXRqVcJN46LfJRgBt/f1KKOqq1SxHRZq
	 PfExYnaqxf2KBKttU7dLX4I6ZmVvdIHZjjIb3d2OGtw9IVZ1N8JJxM8QBy/23dB9DHcJs
	 yvqGPG0cBJdcWflX90Di5NuJ4bSfShGBWtmHNmFGNUr25FGA5Sow/Fqk+oOVa3OtfhbEY
	 LFWnV/cZr2cY+OyYSw0zOlpZx3jh7b20eDPIQCbC7YHA8iwyIlxq+i2R9Qg8vZrtKCI/W
	 qGSy5DYKG6OXtIsKNbwwa8dMzqm1yCthcjn1ev2fT80yjtjbh+4YScBc1tpg4wpF51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="T5/dYZ/p";
	arc=none smtp.remote-ip=95.215.58.164
Received: from mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591C4606A322
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 591C4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=T5/dYZ/p
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=B7wLLVhFKoxVkaN/aUepcOz0RA7x+SvhVBibnJOOXXk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344515; v=1; x=1797949315;
 b=T5/dYZ/pKkjbkJ5h4I+V5ZXUX2odnfUKreUBR916wm0yEi94j9jtVXRSWUoCW70dClIMUbFo
 xA36E2O2c4tTfWV9LICovt/iMF3y37B5u7AdWM80V0przAGxJ0mjtFJIQZcxI3G+aDWnQrJXYvS
 tYj28Xdmm/98rpvdTorAfPYU=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 46949177f848eac1;
	Tue, 15 Dec 2026 14:21:55 +0000
X-Mizu-Trace-ID: 46949177f848eac1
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
Subject: [PATCH v5 15/19] LoongArch: Fix EFI linking with -fdata-sections
Date: Tue, 15 Dec 2026 06:19:12 -0800
Message-ID: <20261215141916.16384-16-dongtai.guo@linux.dev>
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

When building with -fdata-sections, the .init.bss section gets split
up into a bunch of .init.bss.<var> sections.  Make sure they get linked
into .init.bss.

Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 arch/loongarch/kernel/vmlinux.lds.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/loongarch/kernel/vmlinux.lds.S b/arch/loongarch/kernel/vmlinux.lds.S
index ce097e25881f..6ce88233e190 100644
--- a/arch/loongarch/kernel/vmlinux.lds.S
+++ b/arch/loongarch/kernel/vmlinux.lds.S
@@ -96,7 +96,7 @@ SECTIONS
 #endif
 
 	.init.bss : {
-		*(.init.bss)
+		*(.init.bss .init.bss.*)	/* from the EFI stub */
 	}
 	. = ALIGN(PECOFF_SEGMENT_ALIGN);
 	__initdata_end = .;
-- 
2.53.0

