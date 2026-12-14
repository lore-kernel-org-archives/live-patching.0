Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233365;
	b=mi94DRC5T38zseQBr+Ak+4yNoYK2rLKtxyVp/J2og3GesYjvPkbtMvuRabxQSQa7SAWj
	 cUp+jpWgpb1mFB1DcHQY263/z2pDOOTmNZwyBhTCA8ll6RUSo4ETwjDHdJvqFKZUojVpv
	 sSHGeRc5uEnz9OmBZdlx1/bZ1StwAGF+cBcJ/ub5MfDGZ2JfY8EMpuwkrEJLxSAWtMbWH
	 g6z06nwg3SJa753Zf/KBqVZ1l/ahJduRHp7tcoJaxE31X5dlncVJLpdh2qYprBCHh+hiq
	 kbXgXYgJyJ5oWV60L/rxAkkV48y9LUp6f32Iq4tU12oudGGtgLaVnSx3J7tSElO+04A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cqngn2W6CRWMqznKrSRambPyAb7kQO/7Mn/6JvjwWOo=;
	b=fTflxxFJnOuCnF1gC5pOXzi2PH+XD5EUc4cDAuGPM/7T2X3yyeHA8OOfrnTC4R+emLEk
	 ag65yrWNbsLtWk0HAygmlN8USbEgYwhuVYeyvZ6Tv5ERGUNYMfe+RwIvtZKSegljLUvaH
	 r0BZ1/D7MIE/yj92EwDuSUHU5u5lEnNnqJBRQi6sgurVzrM5PJezQIVNRUL+SatwI7QgC
	 +92CWDqQujSGkng9JnJbIYBuE01bcGFdF9SGSgfcixKPoi6GoVVfltthacLTy4fRdHs3l
	 OZg4iv4j7G4bdwTJbtStOlLb6k3KKJbE/pRUgXlLU8mo+T8SCcuk/SZOqzhGB9PnT2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVbKbY4E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24EEC606B333;
	Mon, 14 Dec 2026 07:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVbKbY4E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 782001F01564;
	Mon, 14 Dec 2026 07:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233365;
	bh=Cqngn2W6CRWMqznKrSRambPyAb7kQO/7Mn/6JvjwWOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVbKbY4ERwX4huSshKFuEbW4PFua8UNECoBQ6MEluJij3xRjtnicfkaLM8cy6rC4U
	 2H3qjElm4EK2MAE5Sn2nKXx7igQzqOGJ7bDE5sx/9kxRWhg54w5r88YBa5MXRwkW3L
	 Cm0N2PPKwdq0FVd8UlWRHmmECA/H3dUz/buA/zOeA+FiTbnNaKicZnvVTnOT5jqNdp
	 ZOjjVa53OSGsBttYEZ2bg7NmLef9bkG4BFuayjx/KLgdW15M+WzbvORT0Q9dk6NaHS
	 mx1Klb3MLgdWGZKp68TaC5Etoxv+YtJlzcmq02Hy78+EF5zssnh5WrozhbzHb+hHsC
	 XRW+XhmvJPm6w==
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
Date: Sun, 13 Dec 2026 23:28:36 -0800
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
Message-ID: <20261214072836.oIvkpwe9gZiXcc010DeZ4FtfKQHprCQ4on3IuZex6Gk@z>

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

