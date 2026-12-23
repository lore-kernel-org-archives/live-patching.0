Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060053;
	b=F1cLQGX4OIV390dS8ZrrT6QCdvtMYNZ95oeLCy5ihQqU6C/ijKWuCfepTSo61+8AtumH
	 uU+4+NZdZgXcx4j9171jFF610gcZE8r6DaobLLoY3CndajZUwQaZKKMwgtnkvd/gzmkSa
	 KUAkHLXUNrM2BoAhjwbWuvz3jrLpBNNw/KebiUTY1A35p+alEEIxjmqRt+ECA+brdTBav
	 IgrXodpYzz2sYTF9KrLbbwlMcEkc97yu8wVNuD6lt2MPhnLlQBk2EoTtBc5vjqwWzqaNo
	 ifCs7g+2qk+13YZVvToK7hHnyyIjCq4rowMs5f89m9loAnbZzPEQ0R2tCiWXJa2fTvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
	b=sZRlwHMb/giSBYPFTsfiN8UH5pf1Eu2lshS9r6sNIwAEdRRoeX/4wOnvbO2bVVpgN6xT
	 l+X4rfExpAx+bCqEXTDVGBo37mDsYPhQfPnD1CuJxwdx7nN5IZLJd16eI6EtSveayAUO/
	 fl17NmYL6G/EUguKEMwYLtCEmiJ/sTH83X/Syl8mt0VimudPh+lk2A6ocJuLuBFswuxt9
	 ndfbH+/o3mWn62fVdMd+gjNpuqTwhoCgcmvj0d5R8vCuvVg0PPrcH6GZthkujTlgGB/Y+
	 rwyWgG+xBzyRwVg7DGLfK35V581SzOYqjxfqSg22QvP9kfce6HjiAHhKzreL1ouehZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mO4psmX/";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A639606A337
	for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A639606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mO4psmX/
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso16991175e9.1
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 13:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060050; x=1798664850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=mO4psmX/g/gEUShDXTp/fvJbzncN7kM4JflRejtVzr/i8sam4eVaOzfYvUZg+gfUj1
         GNexv40IO+TeJhW+PxXCzMXBbeILb5Uc6MGX1NdMC44ledaVng00/F8zbf1APnKPoPrB
         gRX3qEh+cRT2xJyERqifJkyq9jGwa3L8aVgkAiVINgjGpOKqEL5FVkeqkVSzgb0rUsCx
         gdDGM6Vg3+0K3xT//eAT8k3TPCdyjVNr5h5cxHF/eM3WMoT410YVChkk2BWCBFjrjnXO
         lNpbZ6Xe4/zFjxjK1La+5pb5aigh0A7kjl+tKQfim8LW5wGDYyTOsUwbEP+n10HzTDIY
         Auow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060050; x=1798664850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GOyLj/rlCj7e6yoFAHoBt94ZV/wAmNgswMuu/fsyiLI=;
        b=XtgM066ixYd1P+OYxKWAVhBJ48q50p/IdK9h8s5J2y/dFkOgU/ObGLZdP3muwa/1Ux
         QVvbRIOB88RY5WNdra14Et59wdWv8T/NbiNw5W0EQz9FwA0Oft5I2DUCNRiPNXh2o8Ja
         jf4oBqevh1k2Nq+aAEgTT2oAJQ8o+XirYk5q9hVQ3U1xZzfWhnqS+bTcFRX33fEL867T
         wcIm2UT5uv5a37AH44l8OLaS7QSleQdBYtykhQyDoailn2Gi3vdfBdNGTd877E2uROO1
         +/AcJ+fgzff35gvuOvY+tChBFzajvsDnAkMmO6Col1d1O2Pi6mGUMgfYu45Mx6CyrMUb
         os+A==
X-Forwarded-Encrypted: i=1; AL+hErH9kI2N+A85H/eoN7+yX54bnDLRhnSMSQ7kZbB3SLyTGsfXdj5zwY5zOeMFq6T9HUv19s2MShi726771lV7@vger.kernel.org
X-Gm-Message-State: AB4q+uHjGIU1k6RaHf1aUGbOyoza2xj7+mma/4hYSYLhmN2tQ2UtLM3t
	vqhVBq/bF9/P+s3hfOxTcfQAHRRRzhGnPYmJY/XhZdcqNHYFsiNsqxnw
X-Gm-Gg: AZFdTZeLGiOASxn6/MQ946BtzPpAJDmz6pKH1XHuOr5h5Y4kz8KI+OpttKVTNZJSeMM
	b3eS1yWGqvkD2bRlva6qy1F7Wu2Ftn5UyfL3/fXn/FV2C9uLn2Ai9enU8OJ4nACxvyUpIUrr8ah
	b2qiiWWQwYUb5MPB+BHBUXEXxjBN4t1qAd34bUuU9DtzoGgLgw+KS8LjBD5VsMeGMCJ1Xytm/9d
	q4h3gHVROgSa9r0Zp0Je8dAAe7SB1L9R62d9pZ3lPLZLFFm56VnxQJc4fKZWXeMjuQ9uo7mtlI1
	3YAdRWhvjES2aXLHTyeInfv05r2OY07Z6bXEvdhlWKsD1xPXuE7NwfO1bws3a1wuet/icZ+uIWa
	i8SeCCCdpsmoS9JyKJgNy3H87hcB9wOo8hrnjevAt+Bwq66+223wO7oTNcrblwQ8YA4wfZOhzN2
	p5i52Xp4sLhFdzDZEzidPXXd5eRC3EZilCOQ564bqSDmo8+flhmAWzjyGOmU3R5UrLj+ppG9fBF
	udlEAoSk6kARk6vAINpp3qdqIceaZiOayiyolzYwZ63ROPtlJrtRuJsQ+kIkBs7vik/rJotQ1jS
	NLfi85jeoZd0+x4yX5H8A10tEoC/PBeubdCjZYV55lj2Y2YLFGeayJ3NJxDatGm18fqESbzGTpp
	9+5l1hBoHCJudVKeqTWL14MkW7KwYXxwEQZpu/TzmKrnnejd3ufvF1Cbw
X-Received: by 2002:a05:600c:a47:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bdcf8b79d0mr132011595e9.6.1798060050504;
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
Received: from ypw-gentoo.ts.ypw.org.il ([46.121.7.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm1579529f8f.5.2026.12.23.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 13:07:30 -0800 (PST)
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
Subject: [PATCH bpf v2 2/2] selftests/bpf: Test fexit together with fail_function
Date: Wed, 23 Dec 2026 23:06:52 +0200
Message-ID: <20261223210652.17483-3-yehoshuapw@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223210652.17483-1-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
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
fail-nth, which affects only the calling task. Any fault type can consume
it, so it is written right before the system call, through a descriptor
opened in advance, and reset right after. The injection logs a
FAULT_INJECTION stack dump, which is expected.

Arming fail_function fails with EAGAIN while something else holds the
trampoline lock, so retry that a limited number of times.

The test is serial because fail_function is global and other tests attach
to nanosleep. It is limited to x86, the only architecture it was run on.
Going by the code, the redirect subtest would not pass on arm64,
loongarch, riscv or s390.

Signed-off-by: Yehoshua P Wallach <yehoshuapw@gmail.com>
---
 .../bpf/prog_tests/fexit_fail_function.c      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c

diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
new file mode 100644
index 000000000000..7db8c298a9c0
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
@@ -0,0 +1,86 @@
+// SPDX-License-Identifier: GPL-2.0
+#include <sys/syscall.h>
+#include <test_progs.h>
+#include "fexit_sleep.lskel.h"
+
+#define FAIL_FUNC_INJECT "/sys/kernel/debug/fail_function/inject"
+
+static int arm_fail_function(void)
+{
+	int fd, i, ret;
+
+	fd = open(FAIL_FUNC_INJECT, O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open inject"))
+		return -1;
+	/* EAGAIN: the trampoline lock is busy */
+	for (i = 0; i < 100; i++) {
+		ret = write(fd, SYS_NANOSLEEP_KPROBE_NAME,
+			    strlen(SYS_NANOSLEEP_KPROBE_NAME));
+		if (ret >= 0 || errno != EAGAIN)
+			break;
+	}
+	ASSERT_GT(ret, 0, "arm fail_function");
+	close(fd);
+	return ret > 0 ? 0 : -1;
+}
+
+/*
+ * fail_function is IPMODIFY even when it injects nothing. With fexit on the
+ * same function the trampoline has to reach regs->ip itself, which has no
+ * ENDBR. An injection makes the return value garbage, so use a syscall.
+ */
+static void test_fail_function(bool inject)
+{
+	struct fexit_sleep_lskel *skel;
+	int fd, err;
+
+	fd = open("/proc/thread-self/fail-nth", O_WRONLY);
+	if (!ASSERT_OK_FD(fd, "open fail-nth"))
+		return;
+	skel = fexit_sleep_lskel__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "open_and_load"))
+		goto out;
+	skel->bss->pid = getpid();
+
+	if (!ASSERT_OK(fexit_sleep_lskel__attach(skel), "attach"))
+		goto out;
+	if (arm_fail_function())
+		goto out;
+
+	/* Any fault type can consume fail-nth: no other syscalls while armed */
+	errno = 0;
+	if (!inject || write(fd, "1", 1) == 1)
+		syscall(__NR_nanosleep, NULL, NULL);
+	err = errno;
+	ASSERT_EQ(write(fd, "0", 1), 1, "reset fail-nth");
+
+	/* EFAULT, unless the call is redirected */
+	if (inject)
+		ASSERT_NEQ(err, EFAULT, "redirected");
+	else
+		ASSERT_EQ(err, EFAULT, "resumed");
+	ASSERT_EQ(skel->bss->fexit_cnt, 1, "fexit_cnt");
+
+	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
+out:
+	fexit_sleep_lskel__destroy(skel);
+	close(fd);
+}
+
+void serial_test_fexit_fail_function(void)
+{
+#ifndef __x86_64__
+	test__skip();
+	return;
+#endif
+	if (access(FAIL_FUNC_INJECT, W_OK)) {
+		printf("%s:SKIP:cannot write %s\n", __func__, FAIL_FUNC_INJECT);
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

