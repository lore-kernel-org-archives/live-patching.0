Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233360;
	b=dWZ5lELscMGMU4LLtKTswb6QmrSMK3DJqpBQHsPljFNoTOcb2Sw/q3gj07TwPqi4FcsA
	 BgiPdkJ6cRVOJ7D46YgTe+kjYqS53zsQkM6qz0PuwGYF3E/YahhrBqlrwgQd29uUV14dw
	 /WBwy2LtIRh9fXl/MOfiYRrsMBtkdscfo5bSg+1hsbBQzEdm0MrjXK5qxFC4boOIYipmC
	 09OoJjk8fLj1BZ+MHFrSJLSbjG3/60U0PVmcQjSRiVjUL8FfJiE/zPxdNS2GkImKQRT3t
	 +sPV9FUyXxsMFbNBP+rq+7gVcM4oYY9mh+/J7ZRiLKwWPe26ieBHeRmAQ2t0T0KXtOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nsJhLUutQPWL8Ijz+TYGPqMfIoAwME0w7cI3KFDvguo=;
	b=hZEa092wdBDuXoHhdBFJ1H0kW8PCv3Xe/+HRSOWmuQe+NXdbFwkcsqVBNuUq8RksbTcp
	 YHY97q4v3FFaGKrbkzY5O2+3qCvBm8bnxAnxoK0uotJikh/tgGNFTg5PDQGTDV4elJkSj
	 MLH2jJf9gSF5iLKn6U8mhc4Yl5UBNSYJb2ba/sE5JGmydgBzk5xKhvwKEMHT1hoT6jr1u
	 5lF7eyQuuKBRAT2o71wvo0NHMhJcEnHY+LyhrcBFU7geJ6InyPywgdumhLSbajQQQbOpZ
	 HQk56I6uTu/g/QnFTiuDVkYXBV0H/CEsYG4PTLiMwMksg858O3AkvCknBnCLWh1jG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kx2KFB/G";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E793606A693;
	Mon, 14 Dec 2026 07:29:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kx2KFB/G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0F3B1F01572;
	Mon, 14 Dec 2026 07:29:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233360;
	bh=nsJhLUutQPWL8Ijz+TYGPqMfIoAwME0w7cI3KFDvguo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kx2KFB/GbQySVc+J9syMS/E3sYW6LFektuWKNcz9qI+fAf2bUgFi2ML+CPaxsxrdG
	 y9GJQ4ulUj7u6AletT1SceCB4AYGVB12HjRwy07iPFMJHUu0qdnCVa/mwVI1ezPYre
	 tQPBAtfYLEZcZsOKBO3n1wZfAIZL5d6+zspBwJSSJLz/RqDxpPA+fs33U3gUZIAR9t
	 rHTp+wCPBXPdqrhdj/Q0JMOoFsYyKYRZBDETj155I40gSlqs46RrlY7ZC8n/IRhaK5
	 2qh2+M6dre8Oxvt2e0dhBLsE8+Ih4+i6a1kB4t9uxpApiBEXhp/1hMBRQf8lzpEt3f
	 GAN47R6OuNqzw==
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
Subject: [PATCH v5 14/22] objtool: Reuse string references
Date: Sun, 13 Dec 2026 23:28:29 -0800
Message-ID: <250e72a3868f6302566a9b41f8bcca6499a98e24.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072829.9imwcjm5OEh8fTGgAD07LRFwqOLkR7ZfksfHozrU2Qo@z>

For duplicate strings, elf_add_string() just blindly adds duplicates.

That can be a problem for arm64 which often uses two consecutive
instructions (and corresponding relocations) to put an address into a
register, like:

  d8:   90000001        adrp    x1, 0 <meminfo_proc_show>       d8: R_AARCH64_ADR_PREL_PG_HI21  .rodata.meminfo_proc_show.str1.8
  dc:   91000021        add     x1, x1, #0x0    dc: R_AARCH64_ADD_ABS_LO12_NC   .rodata.meminfo_proc_show.str1.8

Referencing two different addresses in the ADRP+ADD pair would corrupt
the memory access.  Avoid that by detecting and reusing duplicates when
cloning string relocs.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/elf.c                 | 34 ++++++++++++++++++++++++-----
 tools/objtool/include/objtool/elf.h |  3 ++-
 tools/objtool/klp-diff.c            |  4 +++-
 3 files changed, 33 insertions(+), 8 deletions(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index 8bf225d70d918..f7dda8ce95d23 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -1379,9 +1379,32 @@ struct elf *elf_create_file(GElf_Ehdr *ehdr, const char *name)
 	return elf;
 }
 
-unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char *str)
+int elf_find_string(struct elf *elf, struct section *strtab, const char *str)
 {
-	unsigned int offset;
+	char *d_buf;
+	int i;
+
+	if (!strtab->data)
+		return -1;
+
+	d_buf = strtab->data->d_buf;
+
+	for (i = 0; i < strtab->data->d_size; i += strlen(d_buf + i) + 1) {
+		if (!strcmp(d_buf + i, str))
+			return i;
+	}
+
+	return -1;
+}
+
+/*
+ * Add a static string to the strtab section.
+ *
+ * Returns string offset on success, -1 on error.
+ */
+int elf_add_string(struct elf *elf, struct section *strtab, const char *str)
+{
+	void *data;
 
 	if (!strtab)
 		strtab = find_section_by_name(elf, ".strtab");
@@ -1395,12 +1418,11 @@ unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char
 		return -1;
 	}
 
-	offset = ALIGN(sec_size(strtab), strtab->sh.sh_addralign);
-
-	if (!elf_add_data(elf, strtab, str, strlen(str) + 1))
+	data = elf_add_data(elf, strtab, str, strlen(str) + 1);
+	if (!data)
 		return -1;
 
-	return offset;
+	return data - strtab->data->d_buf;
 }
 
 void *elf_add_data(struct elf *elf, struct section *sec, const void *data, size_t size)
diff --git a/tools/objtool/include/objtool/elf.h b/tools/objtool/include/objtool/elf.h
index 092c7c8baaa04..34572d8fccc6b 100644
--- a/tools/objtool/include/objtool/elf.h
+++ b/tools/objtool/include/objtool/elf.h
@@ -189,7 +189,8 @@ struct symbol *elf_create_section_symbol(struct elf *elf, struct section *sec);
 void *elf_add_data(struct elf *elf, struct section *sec, const void *data,
 		   size_t size);
 
-unsigned int elf_add_string(struct elf *elf, struct section *strtab, const char *str);
+int elf_find_string(struct elf *elf, struct section *strtab, const char *str);
+int elf_add_string(struct elf *elf, struct section *strtab, const char *str);
 
 struct reloc *elf_create_reloc(struct elf *elf, struct section *sec,
 			       unsigned long offset, struct symbol *sym,
diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index e7ebbc153addd..b5010ac738dd9 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -1593,7 +1593,9 @@ static int clone_reloc(struct elfs *e, struct reloc *patched_reloc,
 
 		__dbg_clone("\"%s\"", escape_str(str));
 
-		addend = elf_add_string(e->out, out_sym->sec, str);
+		addend = elf_find_string(e->out, out_sym->sec, str);
+		if (addend == -1)
+			addend = elf_add_string(e->out, out_sym->sec, str);
 		if (addend == -1)
 			return -1;
 	}
-- 
2.56.1

