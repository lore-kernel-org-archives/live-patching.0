Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363206;
	b=rjoASD/ObmQcNpwV76cRSS53o8j4pSFmS+/2yvm/lZL55qb0wY8k0cmK34EDK+yQI/oc
	 S1GdBWTXPjKQUXtG7XcuLCCXV+T9PqujeDONKlxmbCIVtnv0sFVruMNhfYEykgMrW9wTz
	 Id/6YH4pAZmhfpKcdBON2vEJ2S0i9I47G58/xZgM1cU6iqyMKz52dZU0Znr2QkNMjpH/4
	 /jXvRboL05C3mqZGu06X9R1F0BKX8OBF+tXsiK/pVltKz91gUc6tNnMb4Y7bBZ1Xw7pWJ
	 dQt8X7Eqd48PVlGFj5Cxsb/fkDcz9ym4YfRggTUPnD+h+4rh6coq1K5ZMIlebLRePYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363206;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A79O6wUOgUwYHePjbWfn9aQiYuuCVkPdDojIWWLEPcs=;
	b=B9uo2Gzo+aTGlfileOZ0B/3auNC6lzxphmMkdb+fcBkJu8mj1o3rjvBeCXm3dcYT97OW
	 GkX47/lMbc9YiTaTUF5bEYMOSFkqAlvpOPJtK7GMcIp3QuRLCjDRkX9mkFivBlu9207SD
	 n6Wogjwjat6pf1Nn8SfNw5CdyQKOWhBn+mGhc86rd9JhuXw26OpxqEUTKui4169wE3wkh
	 /s5y13c1+dQSeN60LO34PsYmGaR3vhFyiIsNY79Kgm6U0Nf+Bx+8GiptHcZu8tevWw0bj
	 uh20Km4rwx3A8TU/96TAKY1U/FgxWoI617T4uKllnUPvnoQPf822ldAOHD/MlZmnGRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Plo7MK/W";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304B5606A33D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Plo7MK/W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18AE81F01565;
	Tue, 15 Dec 2026 19:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363205;
	bh=A79O6wUOgUwYHePjbWfn9aQiYuuCVkPdDojIWWLEPcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Plo7MK/W6RE315oLcUIlh7nE0rgUlLfziRtekaX/4MxWQZW1QJKFNVln9UTxSNLdh
	 Egr+vwPpgZcRfagEeUWgMuVuE68WajkDzMWkljt57wGY+SYKKKfAK7TcHRq6ReYork
	 Igwsx9PFhjA0MErwZO4W2tZG3iD40Zamts1hIlyL2SOXyaJYnOMjOVFd9j1CWaHUoI
	 s2+iKtkAGMlUmaI33Dwpg7R2vdAl96jU316hU+nzCn3YX2FcxmYna/Hqx7OKPRtT2e
	 T2NIz+WMr5IwyHHPBJb1Dh06fhxL/7CfUXZKtPQiJD7RyBlS2pOWOCMABIMuLF6cbw
	 oI+Uk/8E166qA==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id 90F241980047;
	Tue, 15 Dec 2026 14:33:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 14:33:23 -0500
X-ME-Sender: <xms:ApYha60-j9DaybdWy7EwicNGDHUQPh5VLVON1kGxnbIwYj3Kskj01w>
    <xme:ApYha5xpc1oxZRK93Mbg_Lck8rfYxjZKt9KcL5fyFYrYP9ldZvB1P9VNlEZ3Dggue
    iy9jOHLas1xXtvCfj63d3-NgTZeiFlvzeiyRBi5buk71LU28_etx5Kt>
X-ME-Received: <xmr:ApYha2wCxFFfdoyOkGR1arBwj6dfjmCHCa7dpnQr8ba7K26lLXUYwjBJnA>
X-ME-Proxy-Cause: dmFkZTF2qjvpkEe/eGQ/ugVx9dWKeB0Se1E8KX51qiiXfYO5AjOvPnFd5XI9ofZMzelnlX
    hnbDaJjuZPeY5Let7+i+L85qRL5A3gL9gZ5bjAjq0wk7yu9ZbwjBrgiEZz9orJ2yfQB0Uf
    aMg/62elLipLYMMu4W6k1NkRnadU/es5zoL5+jCtpBlTttAL7990Cix6rD6nNSnIb1EQ7l
    P6Mvl3Pyz12P1qJ72EWp/tR7j+gQuj8bbXMnT4EbWOLzhc7vvcNTqFnlVNQTI4kir+Wyxk
    HCknbyZ58BPAoYICj1bQoTLqS5A//2P+AZuECIDQQvhRtKyoX+ltw70FZFftoSddzLZJhN
    83F4KxlVMyyXSUXJ0YydjkrdbeiML86tk5NYIUTn57qzGKo/J9UkO2mafOOSwbBL2VjULc
    +mz1Yoct3meK4KHfNq1Lt5eeudjL4t2+4ICHuS8M0vYEbUin5cVmN/l/AO0bOrlNAm7fCY
    btR7RsQ36MUv2RHUs67T8ONbpkf/pbhdqRtSnk0uhVC/B2OQPEEbq2U1pAeD7F4G1BZDQu
    MqVeQmh0u64ScwqX46jQsQDAxbmOa/x0IrDa970AFpmJW+THImd3lb8UjplrZwOSATQ+CJ
    WEhGIClHWROiE+BE9F8lUh25RtsYEI/Z1NwYECv/zytRGLboilDp+SVzCGIw
X-ME-Proxy: <xmx:ApYha18D-GsBBVZeq6lYLKTm0G_-8GoJR8RGmIncesHiBAK-SSolUA>
    <xmx:ApYhaw8XrBBdWGwtr3_NoR33aIMn85KbXSuyUbXIqfsk2zvf9Rxrxw>
    <xmx:ApYha96SUSp8uI33zCHw9-H7BgN_UH7SO10_6sJF1XSWr_6mIoE9Xg>
    <xmx:ApYha5aEwVb1lSD4edckxJpvREsENFniExkD0qM6emCEE_pb_nGkAQ>
    <xmx:ApYha_926rllOTubK_DR0PRHi97stGTFoEUPkd4CxpBQuukJHhtEZUan>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 14:33:21 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Song Liu <song@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 1/3] objtool/klp: Keep what follows the .llvm suffix in demangle_name()
Date: Tue, 15 Dec 2026 11:33:10 -0800
Message-ID: <20261215193314.676198-2-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215193314.676198-1-kas@kernel.org>
References: <20261215193314.676198-1-kas@kernel.org>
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

demangle_name() cuts a name at ".llvm.", dropping whatever follows the
hash.  The cold subfunction foo.llvm.<hash>.cold of a ThinLTO-promoted
function then gets the demangled name of its parent, foo.

If the function is split or promoted in only one of the two builds,
correlation pairs the parent with the cold part or with nothing.  A
changed function is then reported as new, and is not patched.

Today cold subfunctions escape this only because they are not demangled
at all: clang leaves them untyped, and objtool types them after
demangling.  A pending LLVM change types them STT_FUNC [1].  objtool
also has to type them before demangling, to get the hash out of their
names.

Keep what follows the hash: foo.llvm.<hash>.cold demangles to foo.cold,
like a cold subfunction that was not promoted.  find_twin_suffixed()
builds the patched name from the part before the hash, since that is no
longer the demangled name.

Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()")
Link: https://github.com/llvm/llvm-project/pull/237893 [1]
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 tools/objtool/elf.c      | 36 ++++++++++++++++++++++++++----------
 tools/objtool/klp-diff.c |  4 ++--
 2 files changed, 28 insertions(+), 12 deletions(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec1..7e0194efa05f 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -26,11 +26,20 @@
 #include <objtool/klp.h>
 #include <objtool/warn.h>
 
-static ssize_t demangled_name_len(const char *name);
+static ssize_t demangled_name_len(const char *name, const char **tail);
 
 u32 str_hash_demangled(const char *str)
 {
-	return jhash(str, demangled_name_len(str), 0);
+	char buf[SYM_NAME_LEN];
+	const char *tail;
+	ssize_t len;
+
+	len = demangled_name_len(str, &tail);
+	if (!strlen(tail))
+		return jhash(str, len, 0);
+
+	snprintf(buf, sizeof(buf), "%.*s%s", (int)len, str, tail);
+	return jhash(buf, strlen(buf), 0);
 }
 
 #define elf_hash_add(name, node, key)					\
@@ -443,17 +452,23 @@ static int read_sections(struct elf *elf)
 }
 
 /*
- * Returns desired length of the demangled name.
+ * Returns desired length of the demangled name, and in @tail what follows
+ * a .llvm.<hash> suffix, which the demangled name keeps.
  * If name doesn't need demangling, return strlen(name).
  */
-static ssize_t demangled_name_len(const char *name)
+static ssize_t demangled_name_len(const char *name, const char **tail)
 {
 	ssize_t idx;
 	const char *p;
 
+	*tail = "";
+
 	p = strstr(name, ".llvm.");
-	if (p)
+	if (p) {
+		*tail = p + strlen(".llvm.");
+		*tail += strspn(*tail, "0123456789");
 		return p - name;
+	}
 
 	if (!strstarts(name, "__UNIQUE_ID_") && !strchr(name, '.'))
 		return strlen(name);
@@ -483,23 +498,24 @@ static ssize_t demangled_name_len(const char *name)
  * to remove both trailing numbers, also remove trailing '_'.
  *
  * For symbols with llvm suffix, i.e., foo.llvm.<hash>, remove the
- * .llvm.<hash> part.
+ * .llvm.<hash> part.  Keep what follows it: the cold subfunction
+ * foo.llvm.<hash>.cold demangles to foo.cold, not to its parent's name.
  */
 static const char *demangle_name(struct symbol *sym)
 {
+	const char *tail;
 	char *str;
 	ssize_t len;
 
 	if (!is_func_sym(sym) && !is_object_sym(sym))
 		return sym->name;
 
-	len = demangled_name_len(sym->name);
+	len = demangled_name_len(sym->name, &tail);
 	if (len == strlen(sym->name))
 		return sym->name;
 
-	str = strndup(sym->name, len);
-	if (!str) {
-		ERROR_GLIBC("strdup");
+	if (asprintf(&str, "%.*s%s", (int)len, sym->name, tail) < 0) {
+		ERROR_GLIBC("asprintf");
 		return NULL;
 	}
 
diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 95d0d86666d7..7e9e300fb985 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -734,8 +734,8 @@ static struct symbol *find_twin_suffixed(struct elf *elf, struct symbol *sym1)
 	if (!patched_suffix)
 		return NULL;
 
-	if (snprintf_check(name, SYM_NAME_LEN, "%s%s",
-			   sym1->demangled_name, patched_suffix))
+	if (snprintf_check(name, SYM_NAME_LEN, "%.*s%s",
+			   (int)(suffix - sym1->name), sym1->name, patched_suffix))
 		return NULL;
 
 	for_each_sym_by_name(elf, name, sym2) {
-- 
2.54.0

