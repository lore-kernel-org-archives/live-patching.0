Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344548;
	b=Z0m+bN8Wkx0Ku3VuP+Uw2RMLWYiI+h2haGaFfr6BvDCKhRyJ4B/myayBnDxGuFFviLl7
	 3xLHfM7nIG2ArZWeNOz12VHo7HT/KEZzGaA4L3nGkE5ESU7gBwqd6aLpPQpDmrgGzDaVk
	 Z2ujrIXrwAT6HTWs+MNRmdexWjdtT2ksvNhempQu6h4cuf0uyAjsb/HyKunQOSP1/xClG
	 7bOvPuaAYn1Mb1p+mpk3TeMgBCHegNUlDYaewzvwloNX9jUNlM074xcUwXNvy8tFOZXCT
	 tOr4McKdxpX1640tXa98vFhoPreMr+XtdRP1ko7GxojPoypxrt7vRNgfRlDAtKFaUTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344548;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WglO8TmZ7llKFkHEAE/2UAHpMXVQHWFyrDoFmb1Iu3c=;
	b=YSj0higMP7vd/m5EhC3RJQsWdmTPS4+5ynHLvC7W1nBHiNwcUUd7BpabTdHYlqQIzWN+
	 aSsPic4YHzHlczz5dc6ZhKLwe3NNoYaS5VPhCASgxGQ+VvUaTqZSsHdSuPZi7YE6H4hR+
	 8RIGCJJNGf66nxYROk5MSI7Ndhaa9WxSXaSxxPdrHdOreQzTDGAWW3/F1E/ry1rhgSeYx
	 QeoI25t8srdr1uU6JvziY+09WALfsN5sjLS4FWDVmRxRb9DEZ25ecCMzHyiZJXhwTCb4x
	 zYqv1mkHLhdZPn6fiA0csF3+CUShImVLaxvcCsl3rnNcSkuAxA17LCpVtKYKY1XgNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jGrEn1tY;
	arc=none smtp.remote-ip=95.215.58.210
Received: from mta1.migadu.com (out-210.mta1.migadu.com [95.215.58.210])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E46606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E46606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=jGrEn1tY
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWMHaLZPBXwlro0YhtuwdiHH2VScTldPMBp6rMveE+M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344545; v=1; x=1797949345;
 b=jGrEn1tY+F8ZN/XfCiUow4zO+ClccaFhv8Po0SV9MLe2n3MiI6ZCr200Ar3aI/C+1NWUM2wg
 gc9hoMEa1LVevcQYQNLR2Q2woOIUrExCnUm9qKQcxNzdkS09XOIVEtnoFhI6XrzPsc+hNuNbeeI
 DWyX5NgJgi9itx3rTnF9b2SI=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2ce52d5def030333;
	Tue, 15 Dec 2026 14:22:25 +0000
X-Mizu-Trace-ID: 2ce52d5def030333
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
Subject: [PATCH v5 19/19] objtool/klp: Adapt the klp test fixtures for LoongArch
Date: Tue, 15 Dec 2026 06:19:16 -0800
Message-ID: <20261215141916.16384-20-dongtai.guo@linux.dev>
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

jump_label.c and static_call.c print the key's address with "%c0".  x86
needs the c modifier to drop the '$' of an immediate, but LoongArch GCC
rejects it on a symbol operand:

  error: invalid 'asm': unsupported operand for code 'c'

LoongArch prints the operand as a bare symbol without it, as its
<asm/jump_label.h> relies on.  Use "%0" there.

The ThinLTO tests build their objects themselves rather than with
build_one(), so they miss KLP_TEST_ARCH_CFLAGS.  On LoongArch the static
variable in thinlto_local.c then gets a direct load, which klp diff
rejects.  Pass the flags there too.

Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/tests/generic/fixtures/jump_label.c   | 13 ++++++++++++-
 tools/objtool/tests/generic/fixtures/static_call.c  | 13 ++++++++++++-
 .../objtool/tests/generic/test-thinlto-ambiguity.sh |  3 ++-
 tools/objtool/tests/generic/test-thinlto-local.sh   |  6 ++++--
 4 files changed, 30 insertions(+), 5 deletions(-)

diff --git a/tools/objtool/tests/generic/fixtures/jump_label.c b/tools/objtool/tests/generic/fixtures/jump_label.c
index ecd3c06912af..18166bc45674 100644
--- a/tools/objtool/tests/generic/fixtures/jump_label.c
+++ b/tools/objtool/tests/generic/fixtures/jump_label.c
@@ -28,6 +28,17 @@
 #define MODNAME "vmlinux"
 #endif
 
+/*
+ * The key's address as a bare symbol: x86 needs %c to drop the '$' of an
+ * immediate, LoongArch prints it bare and rejects %c on a symbol, as in its
+ * <asm/jump_label.h>.
+ */
+#ifdef __loongarch__
+#define KEY_OPERAND "%0"
+#else
+#define KEY_OPERAND "%c0"
+#endif
+
 #ifndef KEY_NAME
 #define KEY_NAME klp_test_key
 #endif
@@ -58,7 +69,7 @@ int target(int x)
 		".long		912b - ., 1\n\t"
 		".popsection\n\t"
 		".long		1b - ., %l[l_yes] - .\n\t"
-		".quad		%c0 - .\n\t"
+		".quad		" KEY_OPERAND " - .\n\t"
 		".popsection\n\t"
 		: : "i" (&KEY_NAME) : : l_yes);
 
diff --git a/tools/objtool/tests/generic/fixtures/static_call.c b/tools/objtool/tests/generic/fixtures/static_call.c
index 4a0c4c25321e..a31850883ea4 100644
--- a/tools/objtool/tests/generic/fixtures/static_call.c
+++ b/tools/objtool/tests/generic/fixtures/static_call.c
@@ -26,6 +26,17 @@
 #define MODNAME "vmlinux"
 #endif
 
+/*
+ * The key's address as a bare symbol: x86 needs %c to drop the '$' of an
+ * immediate, LoongArch prints it bare and rejects %c on a symbol, as in its
+ * <asm/jump_label.h>.
+ */
+#ifdef __loongarch__
+#define KEY_OPERAND "%0"
+#else
+#define KEY_OPERAND "%c0"
+#endif
+
 static const char __modinfo[]
 	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=" MODNAME;
 
@@ -47,7 +58,7 @@ int target(int x)
 		".long		912b - ., 1\n\t"
 		".popsection\n\t"
 #endif
-		".long		1b - ., %c0 - .\n\t"
+		".long		1b - ., " KEY_OPERAND " - .\n\t"
 		".popsection\n\t"
 		:: "i" (&__SCK__klp_test_call));
 #endif
diff --git a/tools/objtool/tests/generic/test-thinlto-ambiguity.sh b/tools/objtool/tests/generic/test-thinlto-ambiguity.sh
index 73740c804d54..4c0eed7ac9a5 100755
--- a/tools/objtool/tests/generic/test-thinlto-ambiguity.sh
+++ b/tools/objtool/tests/generic/test-thinlto-ambiguity.sh
@@ -38,7 +38,8 @@ build_thinlto()		# $1 output object, $2 extra flags
 {
 	local t
 	for t in "" -DTU_B -DTU_C; do
-		$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS \
+		$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections \
+			$FTRACE_CFLAGS $KLP_TEST_ARCH_CFLAGS \
 			$2 $t -c "$FIXTURES_DIR/thinlto_ambiguity.c" \
 			-o "$workdir/tu$t.o" 2>/dev/null || return 1
 	done
diff --git a/tools/objtool/tests/generic/test-thinlto-local.sh b/tools/objtool/tests/generic/test-thinlto-local.sh
index 090c6df75ad6..fcd19d900cce 100755
--- a/tools/objtool/tests/generic/test-thinlto-local.sh
+++ b/tools/objtool/tests/generic/test-thinlto-local.sh
@@ -15,9 +15,11 @@ find_thinlto_toolchain ||
 
 build_thinlto()		# $1 output object, $2 extra flags
 {
-	$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS $2 \
+	$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections \
+		$FTRACE_CFLAGS $KLP_TEST_ARCH_CFLAGS $2 \
 		-c "$FIXTURES_DIR/thinlto_local.c" -o "$workdir/tu_a.o" 2>/dev/null || return 1
-	$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS $2 -DTU_B \
+	$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections \
+		$FTRACE_CFLAGS $KLP_TEST_ARCH_CFLAGS $2 -DTU_B \
 		-c "$FIXTURES_DIR/thinlto_local.c" -o "$workdir/tu_b.o" 2>/dev/null || return 1
 	"$THIN_LD" -r "$workdir/tu_a.o" "$workdir/tu_b.o" -o "$1" 2>/dev/null || return 1
 	record_mcount "$1"
-- 
2.53.0

