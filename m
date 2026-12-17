Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467048;
	b=BB+Va9t2VQKEqUi07OUBvnw+azdmYDM+6x+z3b0whJuwW8oUCB4VHshTtrLUh0YlURkt
	 G08hlyiZbqQNZWJ81gZvF8PqOsHiZn9I1IzTWhYyCVRlrI1IFyQf/5SWZjve3Ez3Jw2VD
	 2njTfTSRg+mcnM1oYfnOLfxON0akM4fD2/kwF4zPs20KstNJyHQyQA5Xx2Y94ss2oHkaJ
	 MGiXQM+VVg9/bIRBI6MB7wyaV5DrOcmdW9WfkIZGlba3+p5p5uxi8q1O1MQVgWUn4iWli
	 PA94LyAjJfo3+wdMsQIzu3eltvxHoQ085g4huDHN7YtGYGfvyhh1e+gYN794BMnccRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=03MwXhW5QQS6EK/VI30mQZqHLEm8SzMsfLI0G926YvI=;
	b=VgIF2YDR1TgWish9P99m6Nw6GH7WiytgTOcHBTQqp6Q1joddqrk2l0irE2sRgHzJi2hY
	 O3v+hQEccVNwdHv7YF7mYTLk20k4wvNiP+l5Y3htbr5QLf92EOWR3ylAmrouQ0pL6Ybr1
	 7PRSmpMb5J5SZsS7s2blw7H2999jRc+ApH+SdDqekUzoEVnLQG0ULrfmONc6ZbjhkhhO+
	 zDpcFcZBTlC/EDaojPrGhF0mn5fBbjLAoJpeN2UNWrOtLODk/Ro25IB2m8+zQKkCPMAGs
	 llEAJT4svEdliiobzKe8RiahRjwMl8knl+tn9l1FAIZZO6XylOPW4Wn9FYrfIf/z3fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnbZHloQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D510606A321;
	Thu, 17 Dec 2026 00:24:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fnbZHloQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26C891F01564;
	Thu, 17 Dec 2026 00:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467048;
	bh=03MwXhW5QQS6EK/VI30mQZqHLEm8SzMsfLI0G926YvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fnbZHloQ6Ra1iEwX/cWHYvKKczQOpsH/M8BnfUnCPLjVcZzSb9B9vSjG6DJYU3m8W
	 gBI55G2utbZ+eF67x0EmiyKPjer+6UOZyNg3HrJ2FnljeKtugwjGLQMtr95J47eaO1
	 G3pkrISXB+YPqX7oWj8tr5dhQO70I5RUOPU90jkC1r/CPuNmnd7shxRSuiMxXmx2c2
	 GJG+Nq2nuhXkECgwAWkrPH3YV0tfTB6xIYqHpmO1vDPKQOe/R2LIQ3k19juscwshFI
	 jQKHQC9WUn+2ZtPPaplEChuh8pF6yMkOy9eNcAHO9uPvEBs0ihzTLL7Rs+qXJ+GqbD
	 QJw/FS7PJOyNA==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	peterz@infradead.org,
	dylanbhatch@google.com,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v4 3/5] objtool: Don't take undefined symbols as cold subfunctions
Date: Wed, 16 Dec 2026 16:23:42 -0800
Message-ID: <20261217002344.3758609-4-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261217002344.3758609-1-song@kernel.org>
References: <20261217002344.3758609-1-song@kernel.org>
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

objtool takes any symbol with ".cold" in its name as the cold
subfunction of a function, and fails if it can't find that function:

  test_klp_cold_patch.o: error: objtool: livepatch_test_klp_cold_func.cold(): can't find parent function

But an undefined symbol isn't part of the object, so it can't be a
subfunction of anything in it.  This one comes from a weak reference to
the .cold part of a function, which the livepatch selftests for .cold
parts use, and which stays undefined when the compiler doesn't split
the function.

Only take defined symbols as cold subfunctions.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 tools/objtool/elf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec1..742b41e2980b 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -556,7 +556,8 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	if (strstarts(sym->name, ".klp.sym"))
 		sym->klp = 1;
 
-	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
+	if (!sym->klp && !is_sec_sym(sym) && !is_undef_sym(sym) &&
+	    strstr(sym->name, ".cold")) {
 		sym->cold = 1;
 
 		/*
-- 
2.53.1-Meta

