Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334804;
	b=Yd7mGiC3rSMk5QwcOYlG+k7Uace7X4F4o8ctCJLcPUJw4rZ2DhhV+mExKJeS5XIWnlL+
	 ZU3WV4HjL+pbBql6B3DmazXHXmR/i+G3dgqj40eJ1zh/KvTreqI7QjLiXigqEbhevuvkZ
	 uGVzn5TxxPFxuYqfuNwpVNPdu9auR6t+b58HDADrNPwo2XP19agAiv7tTiXhMtHEiydq5
	 pVq3wlh34ag9nsxXn8QuhO6jN9Aqjigv/d+nSnkH3TuczouxQ6jpqeMBxwuynCydnRLmK
	 A98un3mEApe1hxYmy2xo82jTSHkU796xXon9lQOLPz95sbOSQzx+VX4zgJbeY2RevXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334804;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KE/IO0UTZLOICCt5N8ms17hzoXVle5R+FkPMdQVTJEQ=;
	b=nNZhGrlFmpD0VvByj1hO1nvqMZ0DISXvdDqdZe0UqEzmxH1cToK1wOTQl/rNHPGfMDYU
	 GLhJSUdr2uyBBNvhO8eW6exoxIwHKcmkveXHDJDt+4RPjbsdpz43PfrdGG7Gm6K0cKnxL
	 XrqcrME69O/oPMnUjwnT582uLxQd7BxCQ26t0a/3OXhaoKEPPIjOFM00Wc+qsvXAaPuJl
	 gMdWQeDTljebUWshOYRRxhP9RR+OT+mKMsoDta8EYOkRc7o13Ou4tiGfZwcQZsRdFGNK4
	 aHYDlny0ishv8nR3T2g5SikpVqac5qNEwmLbvkMkx7xuIBJ3k1KSBLvoeZOOGIFMEXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=sdH1UTfx;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8395A606A31F;
	Tue, 15 Dec 2026 11:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8395A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=sdH1UTfx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=KE/IO0UTZLOICCt5N8ms17hzoXVle5R+FkPMdQVTJEQ=; b=sdH1UTfxmQ6h
	XPLOHVr1OLvLNLFEtCl5K9Chrvia7xDn62ibvYhWz5L81eJuUSnS1UAOUhd2hTj5G1m4Wri4INhVV
	l4k9BVi5Fwn+o2bMMXEtavLaGIJarcovGuTZgGLk+sZljZCd2QPnM+dhpqV35nt9legcRoj/0tVu4
	z5ARFPbSUHqeCeCXrq/I+YKdlJdnBErOzwayc1scNt/zQEUYcVt4LyawI5N1lrbzVJ08FrGpp6siy
	2LRlNdEr8VluOIehDbHeQVT7W2TSaYMmHSBed1oc+7UIPYJGYwpr1o7LKutTf+Teq8ZXxSqDcW8S3
	wG0QKXDEJx4FlJ3UKEIqgA==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs0-00HAGc-2z;
	Tue, 15 Dec 2026 12:39:32 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/6] objtool: Add ibt_ignore_sec() helper
Date: Tue, 15 Dec 2026 14:39:32 +0300
Message-ID: <20261215113937.976071-2-efim.shevrin@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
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

validate_ibt() skips sections which reference text addresses, but not
to branch to them indirectly.  Move the list of these sections to a
helper so that klp diff can use it too.

No functional change.

Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/check.c                 | 57 +++++++++++++++------------
 tools/objtool/include/objtool/check.h |  2 +
 2 files changed, 33 insertions(+), 26 deletions(-)

diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 931c5c412f1..f8cce269781 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -4613,6 +4613,36 @@ static int validate_ibt_data_reloc(struct objtool_file *file,
 	return 1;
 }
 
+/*
+ * These sections can reference text addresses, but not with the intent to
+ * indirect branch to them.
+ */
+bool ibt_ignore_sec(struct section *sec)
+{
+	return (!strncmp(sec->name, ".discard", 8) &&
+		strcmp(sec->name, ".discard.ibt_endbr_noseal"))	||
+	       !strncmp(sec->name, ".debug", 6)			||
+	       !strcmp(sec->name, ".altinstructions")		||
+	       !strcmp(sec->name, ".ibt_endbr_seal")		||
+	       !strcmp(sec->name, ".kcfi_traps")		||
+	       !strcmp(sec->name, ".orc_unwind_ip")		||
+	       !strcmp(sec->name, ".retpoline_sites")		||
+	       !strcmp(sec->name, ".static_call_sites")		||
+	       !strcmp(sec->name, "_error_injection_whitelist")	||
+	       !strcmp(sec->name, "_kprobe_blacklist")		||
+	       !strcmp(sec->name, "__bug_table")		||
+	       !strcmp(sec->name, "__ex_table")			||
+	       !strcmp(sec->name, "__jump_table")		||
+	       !strcmp(sec->name, ".init.klp_funcs")		||
+	       !strcmp(sec->name, "__mcount_loc")		||
+	       !strcmp(sec->name, ".llvm.call-graph-profile")	||
+	       !strcmp(sec->name, ".llvm_bb_addr_map")		||
+	       !strcmp(sec->name, "__tracepoints")		||
+	       !strcmp(sec->name, ".return_sites")		||
+	       !strcmp(sec->name, ".call_sites")		||
+	       !strcmp(sec->name, "__patchable_function_entries");
+}
+
 /*
  * Validate IBT rules and remove used ENDBR instructions from the seal list.
  * Unused ENDBR instructions will be annotated for sealing (i.e., replaced with
@@ -4637,32 +4667,7 @@ static int validate_ibt(struct objtool_file *file)
 		if (!sec->rsec)
 			continue;
 
-		/*
-		 * These sections can reference text addresses, but not with
-		 * the intent to indirect branch to them.
-		 */
-		if ((!strncmp(sec->name, ".discard", 8) &&
-		     strcmp(sec->name, ".discard.ibt_endbr_noseal"))	||
-		    !strncmp(sec->name, ".debug", 6)			||
-		    !strcmp(sec->name, ".altinstructions")		||
-		    !strcmp(sec->name, ".ibt_endbr_seal")		||
-		    !strcmp(sec->name, ".kcfi_traps")			||
-		    !strcmp(sec->name, ".orc_unwind_ip")		||
-		    !strcmp(sec->name, ".retpoline_sites")		||
-		    !strcmp(sec->name, ".static_call_sites")		||
-		    !strcmp(sec->name, "_error_injection_whitelist")	||
-		    !strcmp(sec->name, "_kprobe_blacklist")		||
-		    !strcmp(sec->name, "__bug_table")			||
-		    !strcmp(sec->name, "__ex_table")			||
-		    !strcmp(sec->name, "__jump_table")			||
-		    !strcmp(sec->name, ".init.klp_funcs")		||
-		    !strcmp(sec->name, "__mcount_loc")			||
-		    !strcmp(sec->name, ".llvm.call-graph-profile")	||
-		    !strcmp(sec->name, ".llvm_bb_addr_map")		||
-		    !strcmp(sec->name, "__tracepoints")			||
-		    !strcmp(sec->name, ".return_sites")			||
-		    !strcmp(sec->name, ".call_sites")			||
-		    !strcmp(sec->name, "__patchable_function_entries"))
+		if (ibt_ignore_sec(sec))
 			continue;
 
 		for_each_reloc(sec->rsec, reloc)
diff --git a/tools/objtool/include/objtool/check.h b/tools/objtool/include/objtool/check.h
index 063f5985fec..b93d9373c45 100644
--- a/tools/objtool/include/objtool/check.h
+++ b/tools/objtool/include/objtool/check.h
@@ -163,6 +163,8 @@ struct instruction *find_insn(struct objtool_file *file,
 struct instruction *next_insn_same_sec(struct objtool_file *file, struct instruction *insn);
 struct instruction *next_insn_same_func(struct objtool_file *file, struct instruction *insn);
 
+bool ibt_ignore_sec(struct section *sec);
+
 #define func_for_each_insn(file, func, insn)				\
 	for (insn = find_insn(file, func->sec, func->offset);		\
 	     insn;							\
-- 
2.47.1

