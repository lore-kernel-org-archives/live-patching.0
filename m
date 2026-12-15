Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.85
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344458;
	b=sRtvYZn9IVXPsZSvR2qGdlqnZ9OMd/P7YwIg8CuuQdU1+z8/uBrYjHpf5pCE/+DWjofx
	 qSKxIxXbcD2hbZgviIkcJ1EaN2IVMPv0RbETheCHrjvGYu9qv1Lo5eWsH8CqAUBP0J4UD
	 0VoYbuhwgRsNmRXaVC720poUkfcKXmySZjdGz4GhTHFEJHIxqJSN0L8vfYD/xPVyp9iJw
	 oVUi6Bg6b7vYlnrFZK2+wo6fxCSOksx1ISclK/OlH1hIjOnkDtZe4RPpga7yrdmqZkJqA
	 P76j103l6XkgCsJsavmelXwQtIaXr8ELrrfqbxVDfXCs3mNcL3hOR9KzZDXjNmZCsLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344458;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VuePtBniSDPZPeeEq6C54oOdcNvTr9D9YsEaTfKkEh8=;
	b=gqe6VK0XRpJNiX7EAfnGi0szJiVk8mkoIcqpalTrvzvqnfe2gBnAJCm/GCo6aYNeMxnz
	 IbnNUxcuE5OPj8rx8y4o+KEqM/Iw6MwB/ll8KMvbICls6gqtPmQP50q9ZfDE6XNl9d2wJ
	 2S39PkTwB2WNNXMZLtsll+sTAqbQ5Qe025RExiO0Neck0h58v2KsTRMfcguYtS1STaamv
	 T7ObuntdgtEphqELQt/Tc/pwhXhEX/FeYr95LKxs9QCfaenHGAj7L/CLeypjCGptlz4r8
	 eaSBaL7D2A4LOhdhY9RogaL/ziV9h3Olhzjhm6OsZCfrrtSdaDOWMSJOrp61ze/B4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNvmSsKm;
	arc=none smtp.remote-ip=95.215.58.85
Received: from mta1.migadu.com (out-85.mta1.migadu.com [95.215.58.85])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F4EC606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F4EC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VNvmSsKm
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3Hr7CRp9Na+QBR0tt9n1MXsDemSYmHqokISpF4NYCo8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344455; v=1; x=1797949255;
 b=VNvmSsKmFV3BajicvqEfgkilugoUXLVEJnnjDBv/nwvaOyKCswGNAsKN1qpqirJ6fRfZQVRX
 KPcv4eo0u1b5JqiPE2ROeyW8STDuA9ETwR1TiAKTeAfjjm5Krg91IAyx5Lv/NjGRB6nNuRsB71f
 qyh5V1xCUq2dFcQVYn8UzXnA=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f2c1519a43d4625d;
	Tue, 15 Dec 2026 14:20:54 +0000
X-Mizu-Trace-ID: f2c1519a43d4625d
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
	linux-kernel@vger.kernel.org,
	WangYuli <wangyl5933@chinaunicom.cn>
Subject: [PATCH v5 08/19] objtool/LoongArch: Add arch_adjusted_addend() for KLP support
Date: Tue, 15 Dec 2026 06:19:05 -0800
Message-ID: <20261215141916.16384-9-dongtai.guo@linux.dev>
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

Implement arch_adjusted_addend() to return the relocation addend value.

Co-developed-by: WangYuli <wangyl5933@chinaunicom.cn>
Signed-off-by: WangYuli <wangyl5933@chinaunicom.cn>
Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/arch/loongarch/decode.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/objtool/arch/loongarch/decode.c b/tools/objtool/arch/loongarch/decode.c
index eaf248a82979..e4b968b1dd80 100644
--- a/tools/objtool/arch/loongarch/decode.c
+++ b/tools/objtool/arch/loongarch/decode.c
@@ -378,6 +378,11 @@ int arch_klp_convert_reloc_to_got(struct elf *elf, struct section *sec,
 	return 0;
 }
 
+u64 arch_adjusted_addend(struct reloc *reloc)
+{
+	return reloc_addend(reloc);
+}
+
 bool arch_pc_relative_reloc(struct reloc *reloc)
 {
 	return false;
-- 
2.53.0

