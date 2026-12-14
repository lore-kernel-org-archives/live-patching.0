Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233362;
	b=CHolcFV7aGmxeK8u9cq91u7WYU8jrP5NZ4VVu+i52SaHRc4it1bse09z/bC1USrb2r/n
	 rqfz+d94dAVBgpxFI0UADNAGsHVkRz0ciPVBzXpdjUGE6Hhrvc5w3Gr8awVPok1FdJ7xl
	 BWvMQoWFXrVN3l6W1+qBpUj583te5KnE9GmHkrlXbeLLe146saTNqn8GWnlg9HWH3AoDy
	 FGIntpoetxF7ehPM7qm9r4gc+llftSkI6b/C+8VxP9t7KOmelSuz54wsPA77y+eeyGE5g
	 Yrftxihfcwj+GI2arsSjj1gEg1nVjQc654s4BgYzi3sacYdt4d7+7EsFNwGlmVOVBzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233362;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	b=DbQWTirpim6NSCiJ2YWveA1AWQjXlAs8ZhQvDrNNCdUDDkhgAwG5bS+LI/IFZkjJSebp
	 Tq53C0avGpgG3J+vRMPfD0e1Yu4MP+yt5dfKXl5viSm71LaH40YCV0MFD9ijPk8b/XuyH
	 e0G7UsiNS5NpkUe/Rm9wDeRR6Gy92V7MccBNVS7zD/9+xqGNDYPvqsiBekRSpXdIlhvAM
	 VKQOxwixPNLL/b6J5dnaemvhAEk2z7r1pkJKHhBcA3UkGLRLNGdI7QyXkCeq/FPkQJfIV
	 2j5vqvkUo4XgJ9z1xmwejramdVIEHAl0rnuZUBVDoWta2sjnXEy9iE3rsRTM7HlZjKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoyXFPc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80C21606BD3B;
	Mon, 14 Dec 2026 07:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZoyXFPc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69071F01566;
	Mon, 14 Dec 2026 07:29:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233362;
	bh=qMR9urgQwBZIeDCWcPohDU8NknsVjQIgyq7Y+iwhkWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZoyXFPc+g8GBHmR0AqEwMc4lgpyzTcboSiJ+jQZDqW3d+thiEvdm6in0HW6ndyTE0
	 t5bIZDJgEbwuXChhVJWcPziqLoola/sEtGHIBPL8y0Yi4XbBQjijjnho5mZO+U8Ge8
	 XaB2zQ1qQ6JB9PsjZYfTyBiw8InP0uZWceFkQOi4iimEEtOLNzUDNNPFwStJlM4VAN
	 cNAv1kDYxAwzBPDhGyUZLybQB7wjyASESx5i6dwt1Rp/2eKpW2gZNErZROshm54CVm
	 Hfwys6N7iwJlf2dAXE6mQ1KeLNitgBPmwwd15jnj0wO4o2sN9KWyJzY1yc2bHScMP8
	 pYLd3BetNIg2w==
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
Date: Sun, 13 Dec 2026 23:28:32 -0800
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
Message-ID: <20261214072832.cRkL2SFVKg-GjU1jF4UOpBL9vxD_68Adv6KJHUkA_cU@z>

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

