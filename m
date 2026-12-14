Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233349;
	b=lyPnqUKouhqgTpzGUA8VGlK17ejKa2lEn1uIQhzmIuudXmorGInFUXuRzh5VHXLoFlA2
	 X0EYh2K7O78vzWOWQEpYNCq78pyyRme34oJXu6MSzdpdo87JHwcsF3BRPoCLguTUB7Qf2
	 oCrnBMUXi71M7kH401jqgVOXCwOoqDTctKiF4TCGICI5yJNdrpLR93jXbQwQHUQX1zCd9
	 yht8y/BhsKVL3lmXlGetupYm0xgRM+AwU4bp+qKNOsCywIDqTQjvSM9ww+S35MrlTDEbW
	 NUwrbPVrVriehVoFIZjco91H0/JhPrxf5GbmjmcUobGPlAAeA1q6Ip9y55H0m/dAYPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cqngn2W6CRWMqznKrSRambPyAb7kQO/7Mn/6JvjwWOo=;
	b=yfFuPK8g/21u8B2QyR8ydn5vx7jOWlHJwsdaqUTxShdZP6IMCwJOKqZM+IGRKRvEQ5U4
	 YA82kYrpQhm97oksybXNA9kjWJ2Jaui/l5wdj6mZEByRhwHfUxQJ1BMULNJCWfNo2/QZ7
	 AYuLITBHYlPItxiIQp2nPVnXu16s98VxiA06MtrzsImrLizcEzCfHDmh3+MqpOMePIG8Y
	 XTjDYatjkhIg+WxEkQE1naAg/QGIYLWxctryOd+zai43S/K2TcT5O5ZhR/ybJeabs1p/R
	 fMXLJMZ1kbdyYBDr71KdLfc9LjZNSV7xoESea/AstQeFopZJQv1uKWo8x7sU/pN04LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1ed0TDJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B3660A2613;
	Mon, 14 Dec 2026 07:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o1ed0TDJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A11CC1F01579;
	Mon, 14 Dec 2026 07:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233349;
	bh=Cqngn2W6CRWMqznKrSRambPyAb7kQO/7Mn/6JvjwWOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1ed0TDJCLT9hONh8NSqJEF7zPOUGIZFSIkQUsTRAe0Ur5PMlO8D6ojT2Rlb0S8r/
	 Vk1ZcRJVUC6poYwwy4xXYYr7Z5ad68Vu3ha7U/2nu4E1x3mKstZo2zH2mYbRs3Crd7
	 6pu4VhfqnxcDuYW7gsxPORmUGFLJQd7YhNnKU9AQ9sVuvN9PzqSzmw57r1d5RNtdF8
	 6edQn/sVENH6eekfesMG3xeAYuw/4ZSrmrxdqcZXt3duj7xCSwSexaTY3cOMXGm+7P
	 dUmDt72T9FOmAY0NjpRNDyhGO/TfGB0yyMM2SuDItYCWtwRKe6+5MGo9ZkAfA2HK7Y
	 HIF/a/YHEpu4Q==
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
Subject: [PATCH v5 21/22] klp-build: Support cross-compilation
Date: Sun, 13 Dec 2026 23:28:13 -0800
Message-ID: <7d948a61ef2f091df6aa00e78fc88043cd18a569.1797232818.git.jpoimboe@kernel.org>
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

Add support for cross-compilation.  The user must export ARCH, and
either CROSS_COMPILE or LLVM as needed.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 scripts/livepatch/klp-build | 22 +++++++++++++++++++++-
 1 file changed, 21 insertions(+), 1 deletion(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index a303a15c4d2e7..5c453e683b2cc 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -448,6 +448,25 @@ validate_patches() {
 	revert_patches
 }
 
+cross_compile_init() {
+	if [[ -v LLVM && -n "$LLVM" ]]; then
+		local prefix=""
+		local suffix=""
+
+		if [[ "$LLVM" == */ ]]; then
+			# LLVM=/path/to/bin/
+			prefix="$LLVM"
+		elif [[ "$LLVM" == -* ]]; then
+			# LLVM=-14
+			suffix="$LLVM"
+		fi
+
+		OBJCOPY="${prefix}llvm-objcopy${suffix}"
+	else
+		OBJCOPY="${CROSS_COMPILE:-}objcopy"
+	fi
+}
+
 do_init() {
 	# We're not yet smart enough to handle anything other than in-tree
 	# builds in pwd.
@@ -478,6 +497,7 @@ do_init() {
 	validate_config
 	set_module_name
 	set_kernelversion
+	cross_compile_init
 }
 
 # Refresh the patch hunk headers, specifically the line numbers and counts.
@@ -894,7 +914,7 @@ build_patch_module() {
 	cp -f "$kmod_file" "$kmod_file.orig"
 
 	# Work around issue where slight .config change makes corrupt BTF
-	objcopy --remove-section=.BTF "$kmod_file"
+	"$OBJCOPY" --remove-section=.BTF "$kmod_file"
 
 	# Fix (and work around) linker wreckage for klp syms / relocs
 	"$OBJTOOL" klp post-link "$kmod_file" || die "objtool klp post-link failed"
-- 
2.56.1

