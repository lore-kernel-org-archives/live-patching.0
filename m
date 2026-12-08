Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712852;
	b=xGc1E63GgjikNivRjzcE840tBQejntP4qi074Eu2M2BaT1inFpxm2x9q6Z/zOnE/GFoY
	 DSHBHxGufpeLKUBxn2zHshi8hwkyeMzgk6fGoEIpXOROUs4RAQeCXQeIL5DCxXF7C5hc8
	 H4hrahwd1NMfAxd9xhrKL5jOlOEgl2IMsRsKe7DAOmvKlO+ke9p7IDfNWIoNCJrYAaxIV
	 yNoTd9fqPY6vqvHTfxgKjcv1qA9jm7lr4ZAnIOQSG93xrbtVXN3aRePjDXuZJdyefsily
	 rsf1nVfVYIXD/0Sk83dSA4Z/950SDTgME3DRC3YQzXLfwVLkqvCib+0y72aDuifI+/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712852;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQl0zRajL/fmUHIf7V27TH9754ejPsWXrbgNVB/Uep4=;
	b=HNJSTz3NrrCIhc4qis1WrEVpM4JT6+9n1CALuRqIwVwNXSeIVOp7HGl1Zuix0B1o6Egu
	 4PrbQg1XyHA5Bsl7Q4kRqE0WdHQCyG43bbEz1rV/TR1ay9ejNWWnf2SRkH3GFxegbgg50
	 mnvoY3LrtJ2PvLtcif1pMoXVL6qd6abgxDLCtYZ7a9woWyh2juIyh205umEW9p2G+oo2f
	 x/vie2BVxxqLpqEQ6gFycbitGXibjOUjjors2DJK/D+JQ+SLvjCHdLOghNT8hUx6R0TG1
	 01fzCW0/kMphZ/cr0iHuUb3iPMbt2CsIO5QtyS08ZTdE6n2xat2EJENEyDTJKSjywsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qC+ovCtM;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDC6606A33A;
	Tue,  8 Dec 2026 06:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDC6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=qC+ovCtM
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712848; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=iQl0zRajL/fmUHIf7V27TH9754ejPsWXrbgNVB/Uep4=;
	b=qC+ovCtMlcvbL0EmkXMaZ5/yldpos29FXkkWtcumxOfsUrXNndYjihnGPCxck9J1RAKozfqGQRr+G1edtlkR6WMBogbSlnSxUwidkXFSSfriYOFHiBt2u9NhgJE6ER0f/74H78ineqjA/2EYqUkyWtZDrqJajkE2TIO1iKxfZBQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R171e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJYT_1796712845;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJYT_1796712845 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:54:06 +0800
From: Shuai Xue <xueshuai@linux.alibaba.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	Guo Ren <guoren@kernel.org>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@rivosinc.com>,
	Song Shuai <suagrfillet@gmail.com>,
	Marcos Paulo de Souza <mpdesouza@suse.com>,
	Martin Kaiser <martin@kaiser.cx>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Wang Han <wanghan@linux.alibaba.com>,
	linux-riscv@lists.infradead.org,
	live-patching@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 13/13] selftests/livepatch: Add RISC-V syscall wrapper prefix
Date: Tue,  8 Dec 2026 14:53:23 +0800
Message-ID: <20261208065323.35358-14-xueshuai@linux.alibaba.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
References: <20261208065323.35358-1-xueshuai@linux.alibaba.com>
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

From: Wang Han <wanghan@linux.alibaba.com>

The syscall livepatch selftest resolves and patches a syscall wrapper
symbol. To use that test for RISC-V livepatch validation, add the
RISC-V FN_PREFIX definition for ARCH_HAS_SYSCALL_WRAPPER.

Without this macro, the syscall livepatch selftest cannot resolve the
RISC-V target symbol, and the syscall-related livepatch test fails on
RISC-V.

Reviewed-by: Marcos Paulo de Souza <mpdesouza@suse.com>
Reviewed-by: Shuai Xue <xueshuai@linux.alibaba.com>
Acked-by: Miroslav Benes <mbenes@suse.cz>
Reviewed-by: Martin Kaiser <martin@kaiser.cx>
Tested-by: Martin Kaiser <martin@kaiser.cx>
Signed-off-by: Wang Han <wanghan@linux.alibaba.com>
Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 .../testing/selftests/livepatch/test_modules/test_klp_syscall.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_syscall.c b/tools/testing/selftests/livepatch/test_modules/test_klp_syscall.c
index 08aacc0e14de9..9baa2a5f84c95 100644
--- a/tools/testing/selftests/livepatch/test_modules/test_klp_syscall.c
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_syscall.c
@@ -24,6 +24,8 @@
     #define FN_PREFIX __s390x_
   #elif defined(__aarch64__)
     #define FN_PREFIX __arm64_
+  #elif defined(__riscv)
+    #define FN_PREFIX __riscv_
   #elif defined(__powerpc__)
     #define FN_PREFIX
   #else
-- 
2.39.3

