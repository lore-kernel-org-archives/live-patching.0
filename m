Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233344;
	b=ViU9aZusaJDKqcp2PeMJ5jHKCAz/vrBDDNraXKaO/lt4YMmhDImG/6H9ZyG8yKP8Hvhm
	 QNIh3yiF5ND8IfxAmw+/h5H1r1IrwhGD5X/Evxqxse01mnVe+1w433gbQDA8ls3fuBYsH
	 upubzqxRejfYzDHiQgLoUew/zPN07IBmpqKvo789deZWVncYkF1Sgb23d29WiS1hiNMYa
	 JTfpYcl1AaCbIaXZ90i7Yz3augz/+p6NlKivKpSlTaHZ6iNU8TdPEoO2QBh/SebzdsLeF
	 zCKAnipXcp1VmSRgTiMNLKDN7QlBQOzFB9ccXmANQN4LNc34Ajoe9D/+VTCO2hg2NdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nsJhLUutQPWL8Ijz+TYGPqMfIoAwME0w7cI3KFDvguo=;
	b=dzPCTiuu+Kxv31gBiyWajMtqYDq34B2gGgtURPFtG3Jeo2gyNIfXl71caIiBFhvVn+Jo
	 fB2/UngnrWvh6e/It/RKMoDgHPu17EZYWIvru+x6DAzea42j+5eyQRaEJov+dOjuKJzba
	 r6mUrjJUTR20qx/XNxPRm9KesoF/Bp1zy75K5DL4aKr5jSlL3w4Vpov+2qRwnZQZu5M0g
	 aTHseAOd7e9+pq+ywNVCqDEZwkhJy4g1BkNpDfZn7Wbv4l2mFIQRSch6feUwLvDCWK5g0
	 QLG9E5Ws1Knc3k7VSGf3LipIhBozjaEEc9paa2nCMsBEVsosaj2C8Ayhy1APmjw3uKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe0EfEeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF9A606A327;
	Mon, 14 Dec 2026 07:29:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe0EfEeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A33711F01565;
	Mon, 14 Dec 2026 07:29:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233344;
	bh=nsJhLUutQPWL8Ijz+TYGPqMfIoAwME0w7cI3KFDvguo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fe0EfEeFfuYcYxXbH+UffUFDwJZNhI6IpcwV4x+tC0aWzFaNYET3RrckGrSrjzSZK
	 8e8Migt8G/6aslvTnvW3pl4yfbZK7vhxSk3CMBhOgd0+5/slfaJX6KJMc+s3zWguVj
	 a/xsdXsJBP/mi57rXAgc3ETkE9jtbETZXMTT8/oHkr+hKe4BtqpJqEpUOjHyYdiaZM
	 v0nypF2JZAmzvxoFFP9Q1k7CQwkvJfTTkYoDp6egiWldMCmtXeD4xaUIabqDezoBDt
	 rCCYx26cfo04bK16tztsrtKkSnlX9Rm7k3KH5sVz3yKUO1nEj10U5AZT48ou3eY3a9
	 BFoFHmh8jPFzA==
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
Date: Sun, 13 Dec 2026 23:28:06 -0800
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

