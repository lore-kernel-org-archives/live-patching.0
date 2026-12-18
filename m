Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570586;
	b=o+v93TJszmAXgJmX4XN0LonwEXFePGDc4ycrmIvKnrTsuaAdSMJBsEO1D83RJPYTmR3f
	 185W6y29OvzbV6wQjRjzvs0GrcT5FOUXX9baN9N6BrB/APNRJ6hKqkNhG5/U/EDgQewa6
	 x084nu4v+aSuXhaq7Fw5P4IpYsfaNPty3hhPvalsicY5oujTCWEyHFHDFzdr57aipDByz
	 TKvyrwRMdLvdtVgGwSj+ZbH4WyGFKC6BRsm2JuzmX7KiTZTtcorl/TKrc2jO+6piUNuAi
	 X2UAjaxUeLCy2pM82jMemMCzYwWogNKpnrXVtzQeL17sWbf1Wpb36GNqbcKVnjaJyqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=03MwXhW5QQS6EK/VI30mQZqHLEm8SzMsfLI0G926YvI=;
	b=bBbsW9MUvt1qjqTxapCCYGsAs/+DjcwpC4qAtfMsyVghjx0jMwNkE8ReAtLdV+a4/u3t
	 4Fj8ol1GNt8WEBQA/o4wkkRg/nedTFPR01Qz7+UtqHISM67wfyHxWYybE1Elx6dfUXMtv
	 JV+VIFDdwHTYRluAUIpvVwClgUTRXbySfCkJlCSYV43CPz/ewIDi3CctLH7XiGcvsd5uu
	 PHb/+ZVWzaHTc5Be17xb2RRx8xuNyWE6/nn6ZcN1PgUYx+Tdr2+ZaDWII+gFdZdKZ6nGz
	 7r+KVWNVa10NdbNomIUQ+Bv7Oy7qqHYrISVylcJZf0QUz5DHhe3Ema3IflvxUgnW/0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBNGmicq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6A4606A32F;
	Fri, 18 Dec 2026 05:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RBNGmicq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E1DB1F000DD;
	Fri, 18 Dec 2026 05:09:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797570585;
	bh=03MwXhW5QQS6EK/VI30mQZqHLEm8SzMsfLI0G926YvI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RBNGmicqLW/4Y/C0H+Fcc6RZx1DUtsbvLIldvpYbrOkEZARb2CK5LZk7DNfxPybN+
	 5FSY9xa6ilSouh1LYFqiGHQkbJvZWQOQapZs/3VIe/1r0rqsRHGgWDqfChw8f/Ztj+
	 cJGg+bqEBzBawXdNVCqYqXvoweXhXysO7bx+gQTWI5cUIV1k1Rq7g/D3vP83CkzKYr
	 19/mHKHx3DMbybIYKj/ICzoeqYZ4kfsNGEf39t5GWIiIwqVZUqY6ejVH7hjQisPI9E
	 AC5v2s7Cf5ugAnZXUaC2KAagtm2eoyVFgiF0ELmFIdg2VeaG7oThxSOvjSAbRvW1+3
	 ObnX/f2qauS5g==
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
Subject: [PATCH v5 3/5] objtool: Don't take undefined symbols as cold subfunctions
Date: Thu, 17 Dec 2026 21:09:24 -0800
Message-ID: <20261218050926.1846111-4-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261218050926.1846111-1-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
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

