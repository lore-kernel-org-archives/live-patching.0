Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848755;
	b=NVE/hpENFaEFm/6/N8BeVzuv2TcexhMNBM8wCsrdcrLYMGvMfSrwE9RmVp4YNl8Ugdkk
	 xOsmwn3GHXG0zxMZlOfLdNDKFwXnJlVwOC/iscTf2TPYs7wIAGfCsqgqpX3etxEIWyMU3
	 s6n5G9bKkOH1P++eXvI8BnwklOTFwmxbKsnE1m5E6KTch0iHZAdk2AcBlP8zHtARJMNAd
	 aCjRHmOo4w72Bd51/pU1xPW86DXScfwPdg5Ttu12IDjDw0LdDPbNThPbH5xxjo6OXatHO
	 BIPWlqYwKUbYh9toFeC1VG/kNrXX1S6PrDUv31truE5eM/UmrJR/LXGK80XVYH4p74Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1Tw7/icUR0xklH1x8xl+xG0sa2jfQ5JG3KllZG2mer4=;
	b=N7ZJ6cMZhU9XF2UmE9WQfV9dEdAmwSlhfngi0QlQ3GpM8ohUZh4DsmX2ERVpyHw1DwEn
	 lvjPbqgaDdqVjATOiloAggBhBkfLbL0AU3nLltJjMelLxgdze7CVAkSRE7fqe4LWvAM0B
	 ijBP2/woFXfOdlcbOabF746DgUdDFAtfg7q0GRwCCUk0JxcmK74c8+GmUeZgq96fiF1cT
	 8MF46aCecH5U07JPp3jrzHOrTwc+wU3izeW36Fr9vYsJJLwy7GCg8tkeevEXx38NSPQ9O
	 khk3WaqfYflIjCz46qb6D+RAbanzkF11SISYkZ5M57HOvcyi8VyheHR5zITcDTUqCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIzo5IDF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA542606A33E;
	Wed,  9 Dec 2026 20:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIzo5IDF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B46821F00A07;
	Wed,  9 Dec 2026 20:39:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848754;
	bh=1Tw7/icUR0xklH1x8xl+xG0sa2jfQ5JG3KllZG2mer4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OIzo5IDFjDkP7K3TS1ME35D6ZsmFvUDzgG6hhajAy4R73PKN/1qmo7zx/B+n12Kgd
	 kiBOIPSPne8a381rkwuTv1jFvhBv7KdywRe+LlwZMYkcpAszfrftNn89EkLxKVAzDg
	 NjXOoFPgXRF/7wG4ic0Tlvd0LvS0setlVgKPUTv1MAcTdiqe1r3jt7us4r3Dil/4w3
	 iKe2fAOrBgi8u+aaNQSI0Dy1ITaXu4bLJuGK8+ZgBijx85GNHOygqu3giLtsDffSgN
	 AoTWetptbDMQSo7A7Iu5T9luZ32Ei02lA/JZA8uyBQzSq4QmtTD5wMS1rAIcm+w5os
	 cj57PH8Cw2aLw==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	Dylan Hatch <dylanbhatch@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Song Liu <song@kernel.org>
Subject: [PATCH v2 1/3] kallsyms: Add kallsyms_on_each_prefix_symbol()
Date: Wed,  9 Dec 2026 12:39:04 -0800
Message-ID: <20261209203906.800579-2-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261209203906.800579-1-song@kernel.org>
References: <20261209203906.800579-1-song@kernel.org>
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

Livepatch needs every vmlinux symbol whose name starts with "<func>.",
for each function it patches, to find the parts the compiler split off
the function, such as "<func>.cold" and "<func>.__part.<N>".  The
numbers in the names can't be guessed, so kallsyms_lookup_name() can't
find them.  kallsyms_on_each_symbol() can, but it expands every symbol
name.  On an x86_64 kernel with about 300,000 symbols, that adds about
60 ms to enabling a livepatch.

kallsyms_seqs_of_names lists the symbols sorted by name, so all the
names that start with a given prefix sort together.  Add
kallsyms_on_each_prefix_symbol(), which finds the first of them with a
binary search, as kallsyms_lookup_names() does for a full name, and
calls a function for each of them.

Test it in the kallsyms selftest against kallsyms_on_each_symbol(),
with a few fixed prefixes and with prefixes of random symbol names.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/kallsyms.h   |  8 ++++
 kernel/kallsyms.c          | 42 +++++++++++++++++++
 kernel/kallsyms_selftest.c | 86 ++++++++++++++++++++++++++++++++++++++
 3 files changed, 136 insertions(+)

diff --git a/include/linux/kallsyms.h b/include/linux/kallsyms.h
index d5dd54c53ace..fcba5c5c4593 100644
--- a/include/linux/kallsyms.h
+++ b/include/linux/kallsyms.h
@@ -73,6 +73,8 @@ int kallsyms_on_each_symbol(int (*fn)(void *, const char *, unsigned long),
 			    void *data);
 int kallsyms_on_each_match_symbol(int (*fn)(void *, unsigned long),
 				  const char *name, void *data);
+int kallsyms_on_each_prefix_symbol(int (*fn)(void *, const char *, unsigned long),
+				   const char *prefix, void *data);
 
 /* Lookup the address for a symbol. Returns 0 if not found. */
 unsigned long kallsyms_lookup_name(const char *name);
@@ -164,6 +166,12 @@ static inline int kallsyms_on_each_match_symbol(int (*fn)(void *, unsigned long)
 {
 	return -EOPNOTSUPP;
 }
+
+static inline int kallsyms_on_each_prefix_symbol(int (*fn)(void *, const char *, unsigned long),
+						 const char *prefix, void *data)
+{
+	return -EOPNOTSUPP;
+}
 #endif /*CONFIG_KALLSYMS*/
 
 static inline void print_ip_sym(const char *loglvl, unsigned long ip)
diff --git a/kernel/kallsyms.c b/kernel/kallsyms.c
index aec2f06858af..c263bd252906 100644
--- a/kernel/kallsyms.c
+++ b/kernel/kallsyms.c
@@ -280,6 +280,48 @@ int kallsyms_on_each_match_symbol(int (*fn)(void *, unsigned long),
 	return ret;
 }
 
+/*
+ * Call @fn for each symbol in vmlinux whose name starts with @prefix.  Stop
+ * when @fn returns non-zero, and return that value.
+ */
+int kallsyms_on_each_prefix_symbol(int (*fn)(void *, const char *, unsigned long),
+				   const char *prefix, void *data)
+{
+	char namebuf[KSYM_NAME_LEN];
+	size_t len = strlen(prefix);
+	unsigned int low, mid, high, seq;
+	int ret;
+
+	/* Find the first name that doesn't sort before @prefix. */
+	low = 0;
+	high = kallsyms_num_syms;
+	while (low < high) {
+		mid = low + (high - low) / 2;
+		seq = get_symbol_seq(mid);
+		kallsyms_expand_symbol(get_symbol_offset(seq), namebuf,
+				       ARRAY_SIZE(namebuf));
+		if (strcmp(namebuf, prefix) < 0)
+			low = mid + 1;
+		else
+			high = mid;
+	}
+
+	/* The names that start with @prefix all sort together from there. */
+	for (; low < kallsyms_num_syms; low++) {
+		seq = get_symbol_seq(low);
+		kallsyms_expand_symbol(get_symbol_offset(seq), namebuf,
+				       ARRAY_SIZE(namebuf));
+		if (strncmp(namebuf, prefix, len))
+			break;
+		ret = fn(data, namebuf, kallsyms_sym_address(seq));
+		if (ret)
+			return ret;
+		cond_resched();
+	}
+
+	return 0;
+}
+
 static unsigned long get_symbol_pos(unsigned long addr,
 				    unsigned long *symbolsize,
 				    unsigned long *offset)
diff --git a/kernel/kallsyms_selftest.c b/kernel/kallsyms_selftest.c
index 8f6c4e9b3a1c..43d24f5836ef 100644
--- a/kernel/kallsyms_selftest.c
+++ b/kernel/kallsyms_selftest.c
@@ -407,6 +407,90 @@ static int test_kallsyms_basic_function(void)
 	return -ESRCH;
 }
 
+struct test_prefix_stat {
+	const char *prefix;
+	size_t len;
+	int cnt;
+	bool mismatch;
+};
+
+static int count_prefix(void *data, const char *name, unsigned long addr)
+{
+	struct test_prefix_stat *stat = data;
+
+	if (!strncmp(name, stat->prefix, stat->len))
+		stat->cnt++;
+
+	return 0;
+}
+
+static int match_prefix(void *data, const char *name, unsigned long addr)
+{
+	struct test_prefix_stat *stat = data;
+
+	if (strncmp(name, stat->prefix, stat->len))
+		stat->mismatch = true;
+	stat->cnt++;
+
+	return 0;
+}
+
+/*
+ * kallsyms_on_each_prefix_symbol() has to find exactly the symbols that
+ * kallsyms_on_each_symbol() finds with that prefix.
+ */
+static int test_one_prefix(const char *prefix)
+{
+	struct test_prefix_stat all = {
+		.prefix = prefix,
+		.len = strlen(prefix),
+	};
+	struct test_prefix_stat found = all;
+
+	kallsyms_on_each_symbol(count_prefix, &all);
+	kallsyms_on_each_prefix_symbol(match_prefix, prefix, &found);
+	if (found.mismatch || found.cnt != all.cnt) {
+		pr_info("kallsyms_on_each_prefix_symbol() for \"%s\" failed: count=%d, expect %d%s\n",
+			prefix, found.cnt, all.cnt,
+			found.mismatch ? ", found other names" : "");
+		return -ESRCH;
+	}
+
+	return 0;
+}
+
+static int test_kallsyms_prefix(void)
+{
+	static const char * const prefixes[] = {
+		"",
+		"kallsyms_test_",
+		"kallsyms_test_func",
+		"kallsyms_test_func_weak",
+		"4",	/* no symbol name starts with a number */
+	};
+	char namebuf[KSYM_NAME_LEN];
+	unsigned long addr;
+	int i, nr_failed = 0;
+
+	for (i = 0; i < ARRAY_SIZE(prefixes); i++) {
+		if (test_one_prefix(prefixes[i]))
+			nr_failed++;
+	}
+
+	/* Random symbol names, cut at random lengths. */
+	for (i = 0; i < 32; i++) {
+		addr = kallsyms_sym_address(get_random_u32_below(kallsyms_num_syms));
+		if (!is_ksym_addr(addr) || lookup_symbol_name(addr, namebuf))
+			continue;
+
+		namebuf[get_random_u32_inclusive(1, strlen(namebuf))] = 0;
+		if (test_one_prefix(namebuf))
+			nr_failed++;
+	}
+
+	return nr_failed ? -ESRCH : 0;
+}
+
 static int test_entry(void *p)
 {
 	int ret;
@@ -417,6 +501,8 @@ static int test_entry(void *p)
 
 	pr_info("start\n");
 	ret = test_kallsyms_basic_function();
+	if (!ret)
+		ret = test_kallsyms_prefix();
 	if (ret) {
 		pr_info("abort\n");
 		return 0;
-- 
2.53.1-Meta

