Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233341;
	b=nGPTU2IM//r/X1nFF6d3bgzYnuBBKxdeW2eX74PZIRfEx3PMlkFhSWnRVn7NVuRgJZAK
	 nKSs4jwyUoq4QiiTdxtY7v6iH8mv8RnB16zmt02+mbWRSQsgExbui4r5fdZvflZ8s6uu5
	 k00AYPER9OC1AwZ9Z7rFWNiNAevw0pBZXdCcZNive6SAbDwzBDD6/On+060lGP1J2sNGq
	 3bmN4MAzE7715QA7XEwLXkdwaurZD0aalpm8adxtTR1FbvKggVlN9yksxls27TKX8++5z
	 xCAQ0U0pW8ya3zedWL2+abJ6lT61+O/YbxNFQ8yFh3mnpPtgmANB56vhiZqU9Pswycw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=;
	b=AO+qbBdWq7ozWYrxho1TLI2EhbFAM3qBGZfzUne+KL+jgOQJ09Adksm0Brjnaz1wRmmE
	 8h9R96dQ15AUADZ1uTE0GDdTmaE0gwF+mmJhy6woWPpfU9FdD5mzBBQDo3+nJhnjFipC7
	 Uo7Z1kNPuQZcNiivUT1GIvBKqQveHLqQo7SXcn368bKqbY5e5X7bQ+uJlFX3Gp3wUZaLa
	 GCOSAiAkGPfCrBbEeUkyvqBO5gIeyHLSXkXwnbroykGbZcfszdxbfttfwFltUKKw1RZrs
	 KsG0p/Kq7grRe7xOS/hGDDwF0sqBQgh/qONnfh+/kNprGclFguFWjQn9hs2ecvvL/QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlfrbjB5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E00860A2611;
	Mon, 14 Dec 2026 07:29:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LlfrbjB5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC671F0156E;
	Mon, 14 Dec 2026 07:29:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233341;
	bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LlfrbjB5Bp5SvvH/SHM0h2PqOGx2d5dMl/1bnsUHzkJ42658NQMS46rnIfPDUnBVa
	 xzLeCxLeIa+HImnT5qfPUJUk4P9oJmjwkgR6vU4Qfp9b/pmkuZJVaJUwCSrpgZFHrz
	 y2w7OBDX1V/pxjSH4Q8mNHBKeJxprmNq6zmqrA4JNZqhV0ESPUYjXv1UivZknA7yPj
	 whPKNNQUwHBeGAFA7KOG2Pqms7Yc21y4cbckAJeGo7wG3ynPF0DXoVO74ENZB+7UOB
	 pmN5mr6BCMFL0avaxIsEtKkzjzgZCVjwBi0clcgnE5Di8hBpOmqVI/8GbPzEae4M/i
	 tKea+8buvByXQ==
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
Subject: [PATCH v5 10/22] objtool: Allow setting --mnop without --mcount
Date: Sun, 13 Dec 2026 23:28:02 -0800
Message-ID: <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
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

Instead of returning an error for --mnop without --mcount, just silently
ignore it.  This will help simplify kbuild's handling of objtool args.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/builtin-check.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/tools/objtool/builtin-check.c b/tools/objtool/builtin-check.c
index 75b11dc85010e..b89c7dc7983f3 100644
--- a/tools/objtool/builtin-check.c
+++ b/tools/objtool/builtin-check.c
@@ -145,11 +145,6 @@ int cmd_parse_options(int argc, const char **argv, const char * const usage[])
 
 static bool opts_valid(void)
 {
-	if (opts.mnop && !opts.mcount) {
-		ERROR("--mnop requires --mcount");
-		return false;
-	}
-
 	if (opts.noinstr && !opts.link) {
 		ERROR("--noinstr requires --link");
 		return false;
-- 
2.56.1

