Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233346;
	b=tF8gTe3KIJVtpjzAueFir0bTkZGej4WXGUUS2zqZD+LJJZX3snlWUAqpxu2yPUxlclf0
	 iMsYMNt8eKTGcc94Nkd0wKBGXUzOJCk/AmWnX/g4mM+Tsg3gtWija+gPgjQ17jyAsl1o7
	 FGs4g9i5ZRZITKLgsewm0D+CuXZzzXMF4QhVeqL9YaP41P1Vtb20ROoZ8JBm6LY/I7J34
	 ggL9JxajmWUV/LE1YYiAjdn+OlhmqY3pM/bNE+ryeyVJu6fKxb6tY4GuBbXuuCfVSXTF7
	 7UcuiHRx/NAI/Wnb6aI4ZgWll5owH8wgQFmJEcECK5aFYlbdCiLAbfRJgnx1cJv+IEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233346;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	b=QeA1FvZh49bD+TjpKu72gPoLTSdJIZVN5zCfpdTRAAbEDIB7e0CRCvoolZ1GQg+s8C8T
	 FQZC4n9pL5DI2ctlE4aupqhkQop4N8mnu/ygsgYYKWJorME6mWyjYhBO5hR6WJVe4w6Cd
	 +LK17Yg+BSslt9QVqw7bUZQD2l/9ZZ5UB6xp1w1Yujee1t9P+ULN/SOyNRhtn2NPWTW3V
	 y/gCcN3TvURjX6JCHND9Bj5P6YkOx/kZdu9SC3//DvyKJPb7UEJt1tC+aoDjCkw6jL1hh
	 DTgptJrUFNhTLGSe0kn2ETE/cle0dZzxUeM+vkRZ0OGqDxlBAx5lsU5V8Tn64feAatQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DomSlUyr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EACB606A32F;
	Mon, 14 Dec 2026 07:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DomSlUyr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1AC31F01572;
	Mon, 14 Dec 2026 07:29:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233346;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DomSlUyrXA4uz3SkzWrlm6YX/jahOmx28+aBoz077SoULWDHrvD/PdNUNnDoIXIKK
	 6e+7AQDRcMV7T3YfTNJeKv1YHoLUTetmW37qAvV206XsIV4/9Uot4k1IZwHrBIyMZP
	 m5rT/lVwyokmvDoqwl2MJIS4D5KXUaspnyxw+5RbamzIl7Xl3hh/Lwo0Zitx18JjCr
	 6UI3i3B91Vk2TM9YvHTioeg6BLLW6wqKx+d0zmOsxCmsdqyz4lDK0ifrGZGOccj6Wz
	 hO3f6iVNoBs95dMc1LcMtGoQyDDDfzKze1wNZT+bP3YS/IcV/eUFnR626NXw4JsI6f
	 ixrx+K6AU1JHg==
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
Subject: [PATCH v5 17/22] objtool/klp: Filter arm64 mapping symbols in find_symbol_by_offset()
Date: Sun, 13 Dec 2026 23:28:09 -0800
Message-ID: <0de7606c072df3439d172560510a9fd9a29791bc.1797232818.git.jpoimboe@kernel.org>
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

ARM64 ELF objects contain $d/$x mapping symbols (STT_NOTYPE) at offset 0
in data/text sections.  These aren't "real" symbols so filter them from
find_symbol_by_offset(), consistent with the existing section symbol
filter.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/elf.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index 2b8d3ab869017..0eed690cb2b55 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -160,7 +160,7 @@ struct symbol *find_symbol_by_offset(struct section *sec, unsigned long offset)
 	struct symbol *sym;
 
 	__sym_for_each(sym, tree, offset, offset) {
-		if (sym->offset == offset && !is_sec_sym(sym))
+		if (sym->offset == offset && !is_sec_sym(sym) && !is_mapping_sym(sym))
 			return sym->alias;
 	}
 
-- 
2.56.1

