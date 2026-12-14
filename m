Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233361;
	b=ri/hIBlbLXpt8gd+GuavWU1wU/tnmav6x58ah2MlI7ZVdgR+mPYIIimd9dcD32Je4b30
	 avBBkNDVe/lSQGSs75Znol3HMxGFwLh7KKfPlGV5XSwiQk5kGiX1AYI8S9Lk3Z+s7lcz4
	 D/EuGiRJ+DhFOG5XSMADe7Oh7i/owsCEodGpPw0TS9RPlXRWNf7DSrpYb0ma3amEenKKB
	 ItgYSw5sjFp9847SFSqSXrsFmGDAWTcm9LAT/o/aID0TUi9AlYY3bA0fZS5HG68JIbAEV
	 po0vhQ8cHFnupF1NQl19zMebqIuGP4Q9xKqj2IbUeB2nDUlJQ8uNEjTeFLJc8P21vEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JDGqJMk7nRmTzjCXLwordJuH/LEFDjg4U1pOunjx/rg=;
	b=j5aENkxaJ1vTe6GLHzpzKxfRlInKu+ws8iPNDAhAy9sydmgfKYwSNo8jLEGqAdrtNuOH
	 mmUDXIvp9vt7h575KcNG1lSAnivaw1RNMbYJhfyfWvz7pFGp/RVOFtZwHwslryM8OjdmK
	 5dYP7hKmzPQvrw9nLRCwtWA6keRGA7dfZFp5wvoz1yvKR90zuQGv0I7tu974Djekv0B5h
	 3yH24+MgdtyV3wcmUvG7orajSU4W6fEfOGZrI4+M0mcV3UVQK3NcEWxNXio4UWhoP6kpA
	 O2qJBVaQp1+toc7oGrPu/lAgWtP9lHNz++obsGr6GpU829DAhFk1fJYHwIwSGim5Uxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcpThVZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BAA5606BD14;
	Mon, 14 Dec 2026 07:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcpThVZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60FCF1F01576;
	Mon, 14 Dec 2026 07:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233360;
	bh=JDGqJMk7nRmTzjCXLwordJuH/LEFDjg4U1pOunjx/rg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OcpThVZ1S+v5tNh8IpX6F06sID1l6mV+e+OpBcYQfAhrrdrUqaDsfeHjrQFahqcli
	 0Nk+o+hlSBhXnol7rTUb+lKiayWvad68BRL4CRsCIVpaiNBTuXEqxJxYGVV992zfVX
	 VGHZFlFOo1OYdnCKN1NAB0qtw5LURacgdvOa22XhAaOMWS50fTUUTGE6ET5GuUzEoa
	 OxJtL3QHgRIjcfTr/gea5UU8dSbl51Ue5nJ4L+O0TJvRRFXzv26L80K4nB4DQTwEja
	 GUGH1dJRAiBdyas5M+ZaKIbDlbo3E0i8RswCZP6dknFZib1m/t28y3pOeKbp3nr8J6
	 aRyUVl2bKKhjA==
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
Subject: [PATCH v5 15/22] objtool: Prevent kCFI hashes from being decoded as instructions
Date: Sun, 13 Dec 2026 23:28:30 -0800
Message-ID: <9fbf28099385484207d2b92d6d2a53b63a1bfaa3.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072830.hrx0mohlMgWRR6mho60yNi_IL9IhQc6RcZQ0iGezNUM@z>

On arm64 with CONFIG_CFI=y, Clang places a 4-byte kCFI type hash
immediately before each address-taken function entry.  Since these
hashes are in the text section, objtool tries to decode them, leading to
unpredictable results (e.g., ""unannotated intra-function call").

arm64 toolchains use mapping symbols to annotate boundaries between code
and data.  Use those to just mark such "instructions" as NOP so objtool
ignores them.

Acked-by: Song Liu <song@kernel.org>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 tools/objtool/check.c               | 14 ++++++++++++++
 tools/objtool/include/objtool/elf.h | 23 +++++++++++++++++++++++
 2 files changed, 37 insertions(+)

diff --git a/tools/objtool/check.c b/tools/objtool/check.c
index 59cf39ced21fe..16bd06c3cd571 100644
--- a/tools/objtool/check.c
+++ b/tools/objtool/check.c
@@ -437,6 +437,8 @@ static int decode_instructions(struct objtool_file *file)
 
 	for_each_sec(file->elf, sec) {
 		struct instruction *insns = NULL;
+		struct symbol *map_sym;
+		bool is_data = false;
 		u8 prev_len = 0;
 		u8 idx = 0;
 
@@ -463,6 +465,8 @@ static int decode_instructions(struct objtool_file *file)
 		if (!strcmp(sec->name, ".init.text") && !opts.module)
 			sec->init = true;
 
+		map_sym = list_first_entry(&sec->symbol_list, struct symbol, list);
+
 		for (offset = 0; offset < sec_size(sec); offset += insn->len) {
 			if (!insns || idx == INSN_CHUNK_MAX) {
 				insns = calloc(INSN_CHUNK_SIZE, sizeof(*insn));
@@ -487,6 +491,16 @@ static int decode_instructions(struct objtool_file *file)
 
 			prev_len = insn->len;
 
+			/* Use mapping symbols to skip data in text sections */
+			sec_for_each_sym_from(sec, map_sym) {
+				if (map_sym->offset > offset)
+					break;
+				if (is_mapping_sym(map_sym))
+					is_data = is_data_mapping_sym(map_sym);
+			}
+			if (is_data)
+				insn->type = INSN_NOP;
+
 			/*
 			 * By default, "ud2" is a dead end unless otherwise
 			 * annotated, because GCC 7 inserts it for certain
diff --git a/tools/objtool/include/objtool/elf.h b/tools/objtool/include/objtool/elf.h
index 34572d8fccc6b..6dfb695ec2df9 100644
--- a/tools/objtool/include/objtool/elf.h
+++ b/tools/objtool/include/objtool/elf.h
@@ -297,6 +297,26 @@ static inline bool is_notype_sym(struct symbol *sym)
 	return sym->type == STT_NOTYPE;
 }
 
+/*
+ * ARM64 mapping symbols ($d, $x, $a, __pi_$d, etc) which mark transitions
+ * between code and data.
+ */
+static inline bool is_mapping_sym(struct symbol *sym)
+{
+	return is_notype_sym(sym) && strchr(sym->name, '$');
+}
+
+static inline bool is_data_mapping_sym(struct symbol *sym)
+{
+	const char *dollar;
+
+	if (!is_notype_sym(sym))
+		return false;
+
+	dollar = strchr(sym->name, '$');
+	return dollar && dollar[1] == 'd';
+}
+
 static inline bool is_global_sym(struct symbol *sym)
 {
 	return sym->bind == STB_GLOBAL;
@@ -509,6 +529,9 @@ static inline void set_sym_next_reloc(struct reloc *reloc, struct reloc *next)
 #define sec_for_each_sym(sec, sym)					\
 	list_for_each_entry(sym, &sec->symbol_list, list)
 
+#define sec_for_each_sym_from(sec, sym)					\
+	list_for_each_entry_from(sym, &sec->symbol_list, list)
+
 #define sec_prev_sym(sym)						\
 	sym->sec && sym->list.prev != &sym->sec->symbol_list ?		\
 	list_prev_entry(sym, list) : NULL
-- 
2.56.1

