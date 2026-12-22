Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960680;
	b=ywY6xSFap1luyv6aSFG+J+5x9bZLN7pk23fN3YIego9Y6hcsQ2Zju6Jgig2W5P1BLT9J
	 oFew24N41tgakmni9E3oBUqQQ4IRyhTT5PNm6EqwSDjTKpl4596O15N8B02D3AMxKsf6H
	 RfpnKOnk16LtZKA/uAaLlyRguRE6uvvJVBWT9U+jh0L6K3mZWMCJ1ZsI+IeZVc3UzhiYF
	 QQ1rrC+SyWnV1pSqZyfmhpaBr4IbpRAFyvZa3xaDJYLGBI36gG9qfVDDEiGrQHZ+UkR43
	 XX1UegNKfFUSDFYzhSgPfhhRu+6RV9y73cpg8E+axHOd0tf3u13dLKk9tVd4Us0IkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
	b=NlruzdNUyftwgfl8zi34Lziow2+78dHerymuH/xRnEY3ioiysOH+0AgWSi0SpUYq7TSX
	 2kA67RbMR9+okmyBVwzFon8RJWbdSt4FbvGtjEIxZnrrLiISUVCp8CTZgUsUdsuOun8Dg
	 ZgRzjvgS2MFKTMqBC25/VVAm/Bm4utmSW++UCxvq4xj2cn8AUZS1JOd7S7WfejhnC7tbC
	 xXmx3MRehFn7A+mbqjji6WrV8a4EnWeGO67Ms3OktpAkHLIJfDa90qNFrB6bwCL95yKXp
	 6fjS7s3ExP5iRijfeVQUhe3Gymrqy1Kt2L8bNeB3vJaCI60P+kYBJk/bpvfjCLsMYaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635D3606A33A
	for <live-patching@vger.kernel.org>; Tue, 22 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635D3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UAYJ8Cpd
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef97ca265dso593796f8f.3
        for <live-patching@vger.kernel.org>; Tue, 22 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797960679; x=1798565479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=UAYJ8CpdRU1Vs5lyOvzO+R/gniD39STf6T9uP2+xKi3pArRVeLhTRCNONu2XQ+59Gr
         BW2T0yCvKE5Cw/6TCgILKDWe0sEX31KQ61Q1GtVL16i+ATv3BvxDMat3sSTWZnh2BiBY
         gehn4PXzlzWc4A0ODbP2YQX7Li9w+t7ia3m+s6yIxL64oaC0wC0u5BaXkmTQXaAXZzOm
         iFgsLwZjVR3dZ0eQ/FCexIu/RWGZz3q7AQET5ZKdoJo6a86FgwmFUCnJiq3WRLCvfLOP
         ZNu74jpfsHJGhHLvbOPm/bRdk39rs286bCmsmxC4uihKiOh6YVMKI4jtQcj4fBInrh6K
         DXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960679; x=1798565479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZ4n7uuosMBU7IXZNkuoRvRqUt7ww2VlCIRm3yg0q3U=;
        b=t2Gpy3mvvHKIpryKRWE2uCCPhoUXxJmgrxFK6B1Dz+xSrWZoFt1g1Gz7jStRLTi08a
         Nj63ZzXHaYusYcZrp9a2+5Rtg33QjXNqf0Fz30Ibu/em/nieusVprTi76Fo6vB1fQR0J
         BbkzadR85aUyk1rKxy/mipTrCvZRZPybtKD4d7nk5PaKAuEWcSVJCIaiQ4UwSJEP8m7y
         KXz8T034jU9cV8i1+yaNDcsDB9T7QaZAkMtXjR1k97dL/IQwbuvsj8fKLKb1qkyDFfO7
         2ARLz7SqCwOMXgX3G4S7QTF9WC5uoT7vIfl53m4icb12wuP7xQojNv4CCwhjbRL5Ruk9
         rXeA==
X-Forwarded-Encrypted: i=1; AL+hErHVejZLIejpTXwRxO848clthuJsd2xdgCmWN+Xe1VhFnvpaExte7Jv2NmvXCN3kQl5o06BlFSLiUJQfq/zv@vger.kernel.org
X-Gm-Message-State: AB4q+uGVLwa+h2P0GFjHbYkD5HoGMjuMPWDDQb9XO4lg29012XEfFjMj
	1yO1k+mZdWOAViSP1dOf/uhmhLASTaAaKcmrXy7K2Efom8b0MvRfQFfR
X-Gm-Gg: AZFdTZezVuAe0+9N+nkDwVNNUCzf5a3Bd3ikAAb/+bARg65gJvDk7FsuVfYbgM2ccmN
	7fLpqOQR1WAqjOoJzKXZMiKQMRyUYsIJowBFLWW0mEAi5daebawpwcGOIStW+FXYcOs0h6K4tKJ
	DCrDAZCtpB3AZUbDjSth7BOeD62VN4yUYXSxBuXBS0LfT3Zvy3Z7N919oL1Gm4t1qX1KunykDt0
	VG0lIIEKeGv6Pv38MbmmH72Toxe9TUb3uo+HCbKSwljW0HnOwCjhSMGugtZR3yvfJiD2BHqMayw
	yjLpZo2YWOVixD2cvc0HLJV7Sn0so5jkVF0ZRQqcu0ccbJTtbPqmde9rsbBtqe5ltoSchtJ0IVF
	P1f9EK+Ud/sQ0KvfNXNDM+fA85JmKIZUpzrejWA4gfSsM+uYn93OGuosuMh0qjynJYU9ZYRKM7H
	9uhOIHGz/5kjqFD1bP7CWGkt3AciNOINXtBteKmJ/UVt4RvN4jCvmdk2hA9NfVycDLAY8fsAIfL
	zfgOmOPWHofxbokGy6KtBHv9D6p0un91KYT2QOm06Ug3hEoXBWuAxX991jZbahSh7qtbYQZ0UtM
	V0GaNkE1e0+J961AaneyT/AhZunQil4IBHiYS0t6FJ7meLCPSjr+8hrhDpng8nfdXYPwbpdOj8G
	AOLWlZ0L8cdIUUuo4LO//nLW1IcMvgBmcP6uU8G1VMcT0mYRGLKzD3CDztQ==
X-Received: by 2002:a05:600c:4f0e:b0:4bd:b4f1:45b4 with SMTP id 5b1f17b1804b1-4bdcf8a18cemr52940205e9.16.1797960678720;
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm18050585f8f.27.2026.12.22.09.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:31:18 -0800 (PST)
From: Yehoshua P Wallach <yehoshuapw@gmail.com>
To: bpf@vger.kernel.org,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org
Cc: martin.lau@linux.dev,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	peterz@infradead.org,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	hpa@zytor.com,
	x86@kernel.org,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	jpoimboe@kernel.org,
	xukuohai@huaweicloud.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	naveen@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
Date: Tue, 22 Dec 2026 19:30:18 +0200
Message-ID: <20261222173018.679096-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222173018.679096-1-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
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

fail_function is a kprobe with a post_handler, so it is an IPMODIFY
ftrace_ops even when it injects nothing. With a fexit program on the same
function the trampoline has to reach regs->ip itself
(BPF_TRAMP_F_ORIG_STACK). Test the two addresses it can find there,
neither of which has an ENDBR:

 - resume: nothing is injected, so the function continues right after its
   __fentry__ call;
 - redirect: an error is injected, so the call goes to just_return_func.

Without the previous patch, on an IBT kernel (IBT-capable CPU,
CONFIG_X86_KERNEL_IBT=y) each subtest takes a #CP: by default the kernel
BUGs, with ibt=warn the test passes but the kernel warns. Elsewhere it
still exercises the ORIG_STACK return sequence.

The injected value is not checked: it does not survive the trampoline,
before or after the previous patch, which is a separate issue. What the
caller gets instead is arbitrary, so use a system call, whose return
value only goes back to user space. The error is injected through
fail-nth, which affects only the calling task. The test is serial because
fail_function is global and other tests attach to nanosleep. It is
limited to x86, the only architecture it was run on.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..84601cf4b51a
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		return;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (write_sysctl(FAIL_FUNC_INJECT, SYS_NANOSLEEP_KPROBE_NAME))
+		goto out;
+	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
+		goto disarm;
+
+	/* EFAULT, unless the call is redirected */
+	errno = 0;
+	syscall(__NR_nanosleep, NULL, NULL);
+	if (inject)
+		ASSERT_NEQ(errno, EFAULT, "redirected");
+	else
+		ASSERT_EQ(errno, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+disarm:
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("resume"))
+		test_fail_function(false);
+	if (test__start_subtest("redirect"))
+		test_fail_function(true);
+}
-- 
2.53.0

