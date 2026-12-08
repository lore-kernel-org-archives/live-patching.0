Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712849;
	b=0WY5eBYmbIcEYvCK5RJ5FDBbNti49vtMKT4TIVFB7N8/eeKAP6a6R9KqyIhBQS5HT6gJ
	 nKMBbok+yVApS0ml1RengbVyXVrkjxv9bd58RsRMPAp81J0G2/Vg4AxY5OF9IOLcM+8ri
	 4ujvzJxFPHV+hcYycHytE2kyNnUt6Bnu0vN9GILWFrie/ycyb/FzCexNNLcGALIWPnsCs
	 MhSeKuKhk2V6KMZp26+du0zG/LZ4dEecrvMYVPczWFzAMyvMQuPyjgh28+EWN14XQvUny
	 gl3RCZL6YX9wMQnOI/98lcNJ0QdaIjUGeCX8CtQjBpq34JR90QF4VH6mBagrZB6S8bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712849;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kv//m5qEE7Na5gdK7R/i34LWfc3+He/tDfFEickPBFg=;
	b=Gc4F31xv2f00XG7nOCGziN6V0NLkDlw54kT4EpFdrSLZS0ITjBKlYfYbpYQr5PjUk85I
	 FPki+gfjE1rbaDFXu4qhsm7SsPYelyYAi5qjjdUA7wjOXdXDXYHB501jbMup9ytrf3upF
	 zUuv5rk0xRVYCl/NQ8KxggEpFU/TGAvpQ960EOvuMSeR53wrhwWwiBuJIL6KsOCZiNhZb
	 rwIy1uZ2CQWouUXDtomDgls5sUpEf2BZHREZiJuk+OYR3ffv7zrZqRYl8t7Eb6Zxb6+9J
	 TlV5kWkBsP89I3XkpDpdFlsPF/AJgIQ7SsvcBk2ZNJxVDRSA6onMoIknmClcNeLamcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E9xzGGhj;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB47C606A335;
	Tue,  8 Dec 2026 06:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB47C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=E9xzGGhj
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712840; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=kv//m5qEE7Na5gdK7R/i34LWfc3+He/tDfFEickPBFg=;
	b=E9xzGGhj6wEGTx/hqtB5g9dMVxT410l9iRO/DyXnm/PdeV7sq+WgFkEEIboZgBcd0QEjuUXZFxjdg8T8BXu4Vz9rI2T56xWWiy8GVJ1dayP8Nvvt4UH+KxS7PGVJUOvk5JAeaztFaLGuUcWLlrODa4vW6ty9hocK6h2yWzsJDqI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R441e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJU4_1796712837;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJU4_1796712837 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:58 +0800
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
Subject: [PATCH v8 08/13] riscv: rethook: add metadata frame record in arch_rethook_trampoline
Date: Tue,  8 Dec 2026 14:53:18 +0800
Message-ID: <20261208065323.35358-9-xueshuai@linux.alibaba.com>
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

When a kretprobed function returns to arch_rethook_trampoline(), its
epilogue has already restored s0 to its caller's frame pointer, while the
real return address in that caller lives in current->rethooks until
rethook_trampoline_handler() recovers it and writes it into regs->epc.

Currently arch_rethook_trampoline() allocates struct pt_regs and calls
arch_rethook_trampoline_callback() without initializing S_STACKFRAME or
updating s0.  Unwinding from inside arch_rethook_trampoline_callback()
therefore sees a return address inside arch_rethook_trampoline (past the
exact entry address checked by is_kretprobe_trampoline()) paired directly
with the caller's s0, causing frame-pointer unwinders to skip the caller
of the probed function and allowing arch_stack_walk_reliable() to report
the trace as reliable.

Initialize PT_EPC to arch_rethook_trampoline and build a
FRAME_META_TYPE_PT_REGS metadata frame record in the trampoline pt_regs
with s0 pointing above it before calling
arch_rethook_trampoline_callback().  Normal unwinding can then transition
cleanly through pt_regs to the recovered caller PC (which
rethook_trampoline_handler() stores via instruction_pointer_set()), while
reliable unwinding recognizes the KUNWIND_SOURCE_REGS_PC boundary and
rejects the trace as unreliable.

Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/kernel/probes/rethook_trampoline.S | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/riscv/kernel/probes/rethook_trampoline.S b/arch/riscv/kernel/probes/rethook_trampoline.S
index c3aa8d8cf5aff..a682f5c69ae52 100644
--- a/arch/riscv/kernel/probes/rethook_trampoline.S
+++ b/arch/riscv/kernel/probes/rethook_trampoline.S
@@ -6,6 +6,7 @@
 
 #include <asm/asm.h>
 #include <asm/asm-offsets.h>
+#include <asm/stacktrace/frame.h>
 
 	.text
 	.altmacro
@@ -82,6 +83,21 @@ SYM_CODE_START(arch_rethook_trampoline)
 	addi sp, sp, -(PT_SIZE_ON_STACK)
 	save_all_base_regs
 
+	/*
+	 * Initialize epc and a nested pt_regs metadata frame record so stack
+	 * unwinders treat arch_rethook_trampoline as an exception-like
+	 * boundary instead of silently skipping the probed function's caller.
+	 * rethook_trampoline_handler() overwrites epc with the recovered
+	 * return address before invoking kretprobe handlers.
+	 */
+	la t0, arch_rethook_trampoline
+	REG_S t0, PT_EPC(sp)
+	REG_S zero, (S_STACKFRAME + FRAME_RECORD_FP)(sp)
+	REG_S zero, (S_STACKFRAME + FRAME_RECORD_RA)(sp)
+	li t0, FRAME_META_TYPE_PT_REGS
+	REG_S t0, S_STACKFRAME_TYPE(sp)
+	addi s0, sp, S_STACKFRAME + STACKFRAME_RECORD_SIZE
+
 	move a0, sp /* pt_regs */
 
 	call arch_rethook_trampoline_callback
-- 
2.39.3

