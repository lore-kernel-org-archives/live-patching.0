Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462270;
	b=wlyC0NtluB4KW0DrB133uTHwGHWhPI7lwwncjChoqGZKEu8PCtqMUuEoEeR++vwM+jNx
	 QOolN6gmkEfMGGOKSbQDR/Z49FfT3MCU+CrRzK4LKWGxawodoeE2tDCI3KL4sVzIIXU65
	 3PyCNZhdl+C8jS2YmK6K4YuqwM0bRNqYUhON9aFQs5qHMJSyRdPwiwGCpPad3vINrlYfQ
	 vT6A8Ef3Za8GDAZqa+AiITG46KKnbsedoKZbzqp6Yjxq1leKuyyeeBNQj7wO0cX7kVYZk
	 nhFRKHTFNQEJBR3OkaKMvCxVr06OUqIKrS4pk66lXV+jSoP92iaSyNyQyES5CNCV0kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462270;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6ysUnrdCR80x2bbQyZ554KOfq/69mwZrp4rIvnqV3ys=;
	b=MBnVZyubw0vRJKKxky/Uq7NZGH/iX+lAvSGr7uFXNpukuRYdpU3jNvURfTt+Jir6hZ+z
	 iBX3+7w9ckYLVb9e4088/YZWIPihN4HP1Ptp9e7Xp5WBre0fJ6m743WHZ0c/yZ2gxnIJD
	 mnbThPwTqcoVHIz9XYblsVtIBXkfJunTpCmwiq/1Zb73vksZWk5cBmniIaMhZS3JZWcon
	 4tlwueBvp1PbzDd1zxiPQs/lDZKQIidkfe/tZoMBJl9vvFM6oNJSTIwWUaxCEbpDr3+Wv
	 klJBL0a5BtFXvdBB1VrHnhB5EcU08SpHhE7AHKaOu3N7h//oMeslTDU7OP+NGwWW4+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KvIAj+fp;
	arc=none smtp.remote-ip=95.215.58.217
Received: from out-217.mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 987D4606A684
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 987D4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=KvIAj+fp
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=vdvEy/s9r7fUNIhxAdWHa0t0JSa4HBF655vPvDJP/2U=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462267; v=1; x=1799067067;
 b=KvIAj+fpv9UCK7yy1fKD3F7IIwnOTARu0IjY2LbcI7rYc0IWF9rq35170gwDial0L6/DtyQG
 aTiI2IlTUfYEq6WA9yC0jOu67k7P9wGumM1WjcOjje9UL1POOcTfUzKAzM+JcXBsRU+gpHr55G0
 nCw35Jmtt+DB2ddXdeON0J08=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4e036af9e5468d81;
	Mon, 28 Dec 2026 12:51:07 +0000
X-Mizu-Trace-ID: 4e036af9e5468d81
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/9] objtool/klp: Skip PFE relocations without a target
Date: Mon, 28 Dec 2026 04:50:36 -0800
Message-ID: <20261228125043.92863-3-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

When a linker discards a section, a relocation to it can remain in the
object.  ld.lld -r turns it into R_NONE, or keeps the relocation type and
clears the symbol.

read_pfe_offset() and convert_pfe_reloc() look up the function for every
__patchable_function_entries (PFE) relocation.  The cleared symbol is in
section 0, along with the undefined symbols, so the lookup can match an
undefined function.  With arm64 CALL_OPS, read_pfe_offset() then finds
offset 0 instead of -8, and klp diff silently drops the prefix and the
PFE entry of a cloned function.

Skip relocations which are R_NONE or refer to an undefined symbol.  Check
for both, as R_NONE can also refer to a defined symbol.

This was only reproduced with hand-written PFE entries.  In the
compiler-generated objects tested, the PFE entries were discarded
together with their functions.

Fixes: ce2b335e152b ("objtool/klp: Add arm64 support for prefix/PFE detection")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 49442f65ae9d..50667d906aae 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -261,6 +261,16 @@ static int read_sym_checksums(struct elf *elf)
 	return 0;
 }
 
+/*
+ * The linker can turn an entry for a discarded section into R_NONE, or keep
+ * the relocation type and clear the symbol.  Such a symbol must not be looked
+ * up, as it can match an undefined function.
+ */
+static bool pfe_reloc_has_target(struct reloc *reloc)
+{
+	return reloc_type(reloc) != R_NONE && !is_undef_sym(reloc->sym);
+}
+
 /*
  * For non-x86, detect the offset from the function entry point to its
  * __patchable_function_entries (PFE) relocation target.  x86 doesn't need this,
@@ -297,9 +307,14 @@ static int read_pfe_offset(struct elf *elf)
 		has_pfe = true;
 
 		for_each_reloc(sec->rsec, reloc) {
-			unsigned long target = reloc->sym->offset + reloc_addend(reloc);
+			unsigned long target;
 			struct symbol *func;
 
+			if (!pfe_reloc_has_target(reloc))
+				continue;
+
+			target = reloc->sym->offset + reloc_addend(reloc);
+
 			/* arm64 func */
 			func = find_func_containing(reloc->sym->sec, target);
 			if (func) {
@@ -1444,6 +1459,9 @@ static int convert_pfe_reloc(struct elf *elf, struct reloc *reloc)
 	unsigned long target = reloc->sym->offset + reloc_addend(reloc);
 	struct symbol *func;
 
+	if (!pfe_reloc_has_target(reloc))
+		return 1;
+
 	func = find_pfe_func(reloc->sym->sec, target, elf->pfe_offset);
 	if (!func)
 		return 1;
-- 
2.53.0

