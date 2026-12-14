Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233358;
	b=Ll75WCmh+isNO1dCOIdTAkt6/G6K9j4pulM2NiAZLPcww5yRvFX31SG+H/ZtPBwwAmIv
	 R0wWIzhxdeQB0ikOnfR5cJ74YvOY1Q0LqV7ocfN/JEHP+rME4Si0Kdrxu4N3+4TaTv5Bw
	 40ZhRRaKgzhDoCaw8nyaNeb0r6a86kVZEawHUnAjspbZKUs477MELrTWSMGpG4Ai0z/0c
	 IeQDxj7Kjg4naFfbS1EdDe/bucbl79WAYCB3uiCy+Pm2yotjYvDiuxlpL2a/BADMM1P7H
	 pqGG2AqPgO5kb9Ka660C4pBC39K25KICLTWEaxl99cRx6eUw/7Xi9NQvcwNUeX4dvVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233358;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=;
	b=zM4WkUfGrpua7qeiCKO6dbmGFnCxtsf/0yWaffDCt4S4hUQQWXdWxGGqOoUT+o8qIM0G
	 O99z5sHh90OKzKZRd1T4VJi0oSe4Vk0sbP9B9JaCDvTblEKGCYWaWd/7gxk8S03R8+gvO
	 nYLi8tF7+aE2jgGZOAQEan2KSQOI9F49ZplpC2rWAQafzPzlfRZjdZK03W65tkVPD7PBa
	 MKeEIUpKQHFUAO5nQF4805L/b7xyXjTwsgbTPmto7836q/PSbKCDYiFakSUwih40R1Tsy
	 N+KqD0iN9Z3yh+fiUKLmFl8LYohMSmaS6hbGO9ii24UYHOGTNCXi9FVl27u0VlSso5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bma7WBaT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB91606B306;
	Mon, 14 Dec 2026 07:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bma7WBaT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03CFC1F01569;
	Mon, 14 Dec 2026 07:29:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233357;
	bh=pBiuxL3IsH0yX1t/nRHIhRqz9aokYM+Jkx8fRVc4oA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bma7WBaTtbzho3/JyDZhJkNDQ0AzE6VFE95ZdXiTCyrVDL6P+aXyOI4VDvO9zHdL5
	 3r8hMxu2qcSFBg8esdXuuCai9SouMJL4/M/XL6OLsrH6006v7QdJGiRKRymvwgrQ+5
	 4VHnTvapG4jyfILMfPbs9IEYjsE3AxfcgAZAHmdzgSb34+JxMgtNAROIQdfMwY6qPX
	 muL2OJyAnzm2uNvF/9oI8neZYeQxkIg/zSR3L5VqNJmXahkWdq8+J8H9+6fkLMnCEJ
	 DzwhcKeMbWWv3GBhrUxg12jmHT6RJglIN1hgzZXIjvzO0npzv8N2O5liRCrwPwtjQG
	 QAgGHINbUAinw==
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
Date: Sun, 13 Dec 2026 23:28:25 -0800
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
Message-ID: <20261214072825.vHq-EEYdDW7Gqh9BHaySkY629rZ6BDwZ9JwudF8zXkk@z>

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

