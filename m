Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334805;
	b=M6/GU4PyQyVmbdHx/xqi80zlAt/ZjrdcoT4gltpyaUA3PvL77pj55pjKvwToBTEkAH7T
	 7qfyh1D2XKI/Azbb2rI1WEoPerf0luCS/L+Lwv6uZVSjJXqTvescFdb2wOecU6ZbEy2No
	 RYZRSOtCaM0zkvDY6bKh5sx+DJIpJvsyopQ1BD9GrLfpb/71Qy7GwlWSp1BrtFw1wfDoJ
	 6JWoY3A0VRmbvnaP7xWMViIwN+crJ5jOnIxeaxYPkHvswaX52JfWZj3s6dWv5Vk8RIcB9
	 fZEB5wcCihJlbAF5OwcTMr8jfkeardAonXjOHWlnFSFY731cdyZFj0gR4DrlZ6pDH7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334805;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v3ruQzX7H8wWaM79nyDlnK7Y0Nb1QKEpdWwvjBDpPKU=;
	b=WK+tGqbqNKRy0YUZ6lgo2GpXbHOxSPN+f+0SXrpGgiMnHkNd2veybclQIUdekMi9u67k
	 63amlqgLu/BBtcJy18pLcH+Vj7TnpYTot5MTZUzSPpHaSi0oyhlHA9j8Id3YdoE+9Z/rm
	 /YUOJUr6WZmPDFHVBhrDYe+Q6zlbRBJSbeS75Z0FaqiTt2tAh7lI3ulcc98uxPsUDU1kk
	 5k00kbtSjB7BcRBqOIg+vGu1AZqro8SsNjtuSVvfcU4yitjveghTVWt9qFEMOgss5Y1hC
	 PsP0VcTKNfc52Yhvst9Xxtnrn8n7A65cGjGQdZ3VDiXsZdddQlAPzt6Cxx+WBv8T7mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=T7z29Dls;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36251606A33C;
	Tue, 15 Dec 2026 11:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36251606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=T7z29Dls
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=v3ruQzX7H8wWaM79nyDlnK7Y0Nb1QKEpdWwvjBDpPKU=; b=T7z29Dlsf+Cq
	2I7jn68+Y/hiCj/LBYWwf45AJGcUD9rRJNIWQUDgqWEMHeeu5YH5E/d7VBW34A5C5DbnZSWwYCDlM
	ulX6rtueDVg4YwERD0yBFS0afCI669uvK8V7+CwgLR4wqU+QJsF7F5Pb8yqDWxiOgDgrHTLmSA8Gd
	gJI7s4Y4qJ57QAECyOFbXKTQNAWH0sFe9xahhjXL1Rai43rM8bx7cC67/XxdT99hyhYeeuVXJJZLL
	ziPFQ/gnjfKyaMkpn5jS1eHxOiGInQs4mT+meIZGtgqurT5lrFBsxKNt+KCYrYWp9icyvXN8U3Gb9
	maWmnskwlmP72fQS0ZXF7A==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs2-00HAGc-05;
	Tue, 15 Dec 2026 12:39:33 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/6] objtool/x86: Add arch_reloc_takes_addr()
Date: Tue, 15 Dec 2026 14:39:33 +0300
Message-ID: <20261215113937.976071-3-efim.shevrin@virtuozzo.com>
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

Add a helper which tells if a reloc takes the address of the start of
its symbol.  A reloc in a direct call or jump does not.  Other relocs
in code, like "mov $func, %reg" or "lea func(%rip), %reg", and relocs
in data do.

To see the opcode, make scan_for_insn() return the decoded instruction
instead of only its length.

klp diff will use the helper to find where patched code takes the
address of a function.

Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/arch/x86/decode.c      | 53 ++++++++++++++++++++++------
 tools/objtool/include/objtool/arch.h |  1 +
 2 files changed, 44 insertions(+), 10 deletions(-)

diff --git a/tools/objtool/arch/x86/decode.c b/tools/objtool/arch/x86/decode.c
index 1b387d5a195..373187553b3 100644
--- a/tools/objtool/arch/x86/decode.c
+++ b/tools/objtool/arch/x86/decode.c
@@ -98,23 +98,21 @@ s64 arch_insn_adjusted_addend(struct instruction *insn, struct reloc *reloc)
 }
 
 static void scan_for_insn(struct section *sec, unsigned long offset,
-			  unsigned long *insn_off, unsigned int *insn_len)
+			  unsigned long *insn_off, struct insn *insn)
 {
 	unsigned long o = 0;
-	struct insn insn;
 
 	while (1) {
 
-		insn_decode(&insn, sec->data->d_buf + o, sec_size(sec) - o,
+		insn_decode(insn, sec->data->d_buf + o, sec_size(sec) - o,
 			    INSN_MODE_64);
 
-		if (o + insn.length > offset) {
+		if (o + insn->length > offset) {
 			*insn_off = o;
-			*insn_len = insn.length;
 			return;
 		}
 
-		o += insn.length;
+		o += insn->length;
 	}
 }
 
@@ -123,7 +121,7 @@ u64 arch_adjusted_addend(struct reloc *reloc)
 	unsigned int type = reloc_type(reloc);
 	s64 addend = reloc_addend(reloc);
 	unsigned long insn_off;
-	unsigned int insn_len;
+	struct insn insn;
 
 	if (type == R_X86_64_PLT32)
 		return addend + 4;
@@ -131,10 +129,45 @@ u64 arch_adjusted_addend(struct reloc *reloc)
 	if (type != R_X86_64_PC32 || !is_text_sec(reloc->sec->base))
 		return addend;
 
-	scan_for_insn(reloc->sec->base, reloc_offset(reloc),
-		      &insn_off, &insn_len);
+	scan_for_insn(reloc->sec->base, reloc_offset(reloc), &insn_off, &insn);
+
+	return addend + insn_off + insn.length - reloc_offset(reloc);
+}
+
+/*
+ * Does the reloc take the address of the start of its symbol?  A reloc in a
+ * direct call or jump does not.  Other relocs in code, like "mov $func, %reg"
+ * or "lea func(%rip), %reg", and relocs in data do.  Only the reloc types
+ * which the kernel uses are handled.
+ */
+bool arch_reloc_takes_addr(struct reloc *reloc)
+{
+	unsigned int type = reloc_type(reloc);
+	s64 addend = reloc_addend(reloc);
+	unsigned long insn_off;
+	struct insn insn;
+
+	/* Only calls and jumps use PLT32 */
+	if (type == R_X86_64_PLT32)
+		return false;
+
+	if (type != R_X86_64_PC32 || !is_text_sec(reloc->sec->base))
+		return !addend;
+
+	scan_for_insn(reloc->sec->base, reloc_offset(reloc), &insn_off, &insn);
+
+	switch (insn.opcode.bytes[0]) {
+	case 0xe8:	/* call */
+	case 0xe9:	/* jmp */
+		return false;
+	case 0x0f:
+		/* jcc */
+		if ((insn.opcode.bytes[1] & 0xf0) == 0x80)
+			return false;
+		break;
+	}
 
-	return addend + insn_off + insn_len - reloc_offset(reloc);
+	return !(addend + insn_off + insn.length - reloc_offset(reloc));
 }
 
 unsigned long arch_jump_destination(struct instruction *insn)
diff --git a/tools/objtool/include/objtool/arch.h b/tools/objtool/include/objtool/arch.h
index 96d828a8401..c9d1a65ebe2 100644
--- a/tools/objtool/include/objtool/arch.h
+++ b/tools/objtool/include/objtool/arch.h
@@ -88,6 +88,7 @@ unsigned long arch_jump_destination(struct instruction *insn);
 
 s64 arch_insn_adjusted_addend(struct instruction *insn, struct reloc *reloc);
 u64 arch_adjusted_addend(struct reloc *reloc);
+bool arch_reloc_takes_addr(struct reloc *reloc);
 
 const char *arch_nop_insn(int len);
 const char *arch_ret_insn(int len);
-- 
2.47.1

