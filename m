Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233363;
	b=zIBSwaaBQUq011P3MhueRKOJXMijYpyNTl3DDXvj+CdG/blQOreL/jbxLclxz6UQ58nr
	 EoHAJ/OIq4kFS6nQPrMthZR8IxucuOnLZ26mnTPqfxYi7eig6OSMBqcLPhwbX/g8wgeds
	 rmW98xmFk5s/ZO9wpFhsl8bYl5nD0DTBpCsdFfn/fui73qckkIPcFNoNKCYhQ8f0hQceZ
	 26C12URZnl/g4oR41C5LbzMDbQSbDLLPoQyEd6z9MdkcIj8N0pBvxHf5ShLs9BucQ3HJY
	 S+LseKXYUKUx/id+r0BMU8SVEGaSNPpseKhfGF8z6dEHl98DuwAQHweMlfQE7QFIZtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233363;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=;
	b=fpu8KDv6nQYbXkWpH9nO1CledeCpdm18ko3tV4rOo42T0h8Wk9Bzm4OfYg/YyjAQxN5P
	 oQxyWcOuQDXoFeJHvxZkRP9UdUHWkZQmX9mcFRydogO0Va835hUVYNzh9fkXdqJlaJXd7
	 htUMSAGveMjEyLTYmi4GgK7l8amr3iaAxxXQ++DU+JlKxJ2PHzxOedE8gaeQMgp0wkDG/
	 VCWYOtu7ZCGArj9FmP1CMah1Oly/88lNtw8UWneYnpFkKJVR61fZqBRxqvZjiAcpUtNjq
	 ikynWKymgUnxHfOJeMih/EIsCD4BO/gfZqRmjfzfySo63brAQQmHnuztMJkQ7hlJTpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDYcbTI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 372D060A3829;
	Mon, 14 Dec 2026 07:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDYcbTI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70C131F01564;
	Mon, 14 Dec 2026 07:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233363;
	bh=mUDJNuoeVVbX9QUs7PGipw9fsOJ6/uuQmqMbWITIKms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OfDYcbTIL2I3QDobrhkvAi7dMb2ucesbpxuJnMA/m0dwmUhb+HkMNpyXaevzwPgYv
	 yYQOwwfYkFQqL9wgMd5YKwgdj+4Kbz00seqxFhviFBZ1qmIyQkJ4APWEBhYGDJw99P
	 nMDBvet4JE77bQUpmnoik01EeuAaS4tPPOaJPGMRwMCxHVT83S8CiT2NLY9CBt70ei
	 0btpkCLbuyYywqxai35OfhgiUk1gp8CKCRx69leRmecVAc1nzp7lnf96r4R0siIET7
	 glOJ2IISUjvn0k8NtGHRWx4o1g17BdJTIySJmh29cYN951sUmK8Y02BJqOtGpgThwQ
	 /SWZx1EhJT58A==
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
Subject: [PATCH v5 18/22] objtool/klp: Don't correlate arm64 mapping symbols
Date: Sun, 13 Dec 2026 23:28:33 -0800
Message-ID: <ed576313f93a6eee0d55ff02318f5f08568b0d50.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072833.1x8en9gSznoI-89HBzcDZGChBdsspPzNWYkzgy_kv0E@z>

ARM64 ELF files contain mapping symbols ($d, $x, $a, etc.) which mark
transitions between code and data.  There are thousands of them per
object file, all sharing the same few names.

They aren't "real" symbols so there's no need to correlate them.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/klp-diff.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 6c15222864a73..54dedc4f34f53 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -547,6 +547,7 @@ static bool dont_correlate(struct symbol *sym)
 	       is_prefix_func(sym) ||
 	       is_uncorrelated_static_local(sym) ||
 	       is_local_label(sym) ||
+	       is_mapping_sym(sym) ||
 	       is_string_sec(sym->sec) ||
 	       is_anonymous_rodata(sym) ||
 	       is_initcall_sym(sym) ||
-- 
2.56.1

