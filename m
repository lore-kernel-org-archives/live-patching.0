Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712843;
	b=I7BUf2Gm115sADV8RpiLtsm/CEsHnYjAU7goC1JYRW+zE0E2V6bQIfl0pY4SzxRf3e9E
	 mm2m8WZCXPKhg8dADq3e8tur/kdu8AKMh7Vzrx+l9j3d2T2pLYq9IrIOULHOrKkf0TGu7
	 p826rQZ7Smc4WMOGo0wPqSgJb4pCHAGOfDVF9i41q0Lss75slvYfu1FdPb8dEDVKVfGQC
	 nSONcP+gn0vgf3eT/13QRY+z/6Zg7525J3Bc/ooYenepxid44K/eGnBjNcYIxOW8cMTWz
	 ur82n5EVk9pkVkuXkbU5o4Tq7kxuCd2VcrEwyO1KR6D9eRzQBBY80XvxzmbZUMuBZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712843;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2A9V2exbnBgPswvDOvyTu8fZ+pzZT9SXFXdNepbTpHk=;
	b=pi7tyO6XjAnNuHtjOZIav4Fsy6EWsQ0h84qivvkajdRzmkDo7paY+/m0VLU+DP5VHP5Y
	 wdMitPZRVbLiYOIb0NSNJPXhF3euPUUHtb8WGvNSrmmLQdFl2ywxRHQDBX4DcPB4dNF2w
	 PGEPR/m2yGeiCjMiPS7Jq08oeQUKB1DiVXLB4IPKQ5NfDFnqP+KmWac1/3pt44m3x9/Iw
	 YqrdIE3eXApVjPqWtYmTeRwIVhzUilRzfdpqmsN7S+fghzgZBk4YZYFq5c+5/vQNrL1+H
	 BaSBKRDYLjkIZMY2ZmgQS5ASBslolnyiGcFvBdmyDim/XODfADdyXoR6Tient6yCp6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DzvyXwC6;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765C7606A32F;
	Tue,  8 Dec 2026 06:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765C7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=DzvyXwC6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712839; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2A9V2exbnBgPswvDOvyTu8fZ+pzZT9SXFXdNepbTpHk=;
	b=DzvyXwC6RXTfQLfraM2q6QZ4eXie/DD/wOwAW6euzKHowN6s3phf4mpCK+A38gs6cmqsy3HONv8QzZHE5kMbuuYkse1muzwlX8lX93MtJuMzRdCCpKdGx+EEzPF6qFSZ1294ko+mWJZIg06hiu24w/xvVJPCnj/AyCG60UGW0Ds=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R211e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037026112;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJSv_1796712835;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJSv_1796712835 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:56 +0800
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
Subject: [PATCH v8 07/13] riscv: ftrace: maintain valid frame records in ftrace_caller and return_to_handler
Date: Tue,  8 Dec 2026 14:53:17 +0800
Message-ID: <20261208065323.35358-8-xueshuai@linux.alibaba.com>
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

Frame-pointer unwinding across RISC-V ftrace trampolines currently loses
frames or reads uninitialized stack memory:

  * In ftrace_caller() (mcount-dyn.S), SAVE_ABI_REGS saves the traced
    function PC (t0), return address (ra), and caller frame pointer (s0)
    into struct __arch_ftrace_regs without creating stack frame records
    or updating s0.  Any ftrace callback called from ftrace_caller()
    therefore links directly to the traced function's caller fp, causing
    stack unwinders (including reliable unwinding for livepatch) to
    silently skip both the traced function and its immediate caller.

  * In return_to_handler() (mcount.S), SAVE_RET_ABI_STATE allocates
    FREGS_SIZE_ON_STACK bytes, writes only ra, s0, a0, and a1 at low
    offsets, and sets s0 = sp + FREGS_SIZE_ON_STACK.  The 16 bytes at
    s0 - 16 are never initialized, so unwinding from inside
    ftrace_return_to_handler() reads uninitialized stack memory as a
    struct frame_record.

Fix both trampolines:

  1. Modelled on arm64's ftrace_caller(), reserve space for two frame
     records above struct __arch_ftrace_regs in SAVE_ABI_REGS: one for
     the traced callsite ({s0, ra}) and one for ftrace_caller ({fp, t0}),
     and point s0 at ftrace_caller's frame record.  Keep FREGS_S0(sp)
     holding the original caller s0 and restore both s0 and sp in
     RESTORE_ABI_REGS.

  2. Drop the bogus s0 adjustment in SAVE_RET_ABI_STATE so s0 continues
     to point at the caller's valid frame record (matching arm64's
     return_to_handler()), and export return_to_handler_end so the
     reliable unwinder can identify tasks currently executing inside
     return_to_handler().

Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/include/asm/ftrace.h |  4 ++++
 arch/riscv/kernel/mcount-dyn.S  | 24 ++++++++++++++++++++----
 arch/riscv/kernel/mcount.S      |  2 +-
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/arch/riscv/include/asm/ftrace.h b/arch/riscv/include/asm/ftrace.h
index e5026cd8f022f..7a6f3bcc4bec3 100644
--- a/arch/riscv/include/asm/ftrace.h
+++ b/arch/riscv/include/asm/ftrace.h
@@ -239,4 +239,8 @@ static inline void arch_ftrace_set_direct_caller(struct ftrace_regs *fregs, unsi
 
 #endif /* CONFIG_DYNAMIC_FTRACE */
 
+#if !defined(__ASSEMBLER__) && defined(CONFIG_FUNCTION_GRAPH_TRACER)
+extern void return_to_handler_end(void);
+#endif
+
 #endif /* _ASM_RISCV_FTRACE_H */
diff --git a/arch/riscv/kernel/mcount-dyn.S b/arch/riscv/kernel/mcount-dyn.S
index 26c55fba8fec7..e39d6e0145c91 100644
--- a/arch/riscv/kernel/mcount-dyn.S
+++ b/arch/riscv/kernel/mcount-dyn.S
@@ -71,7 +71,13 @@
 *
 * Here is the layout of stack for your reference.
 *
-* PT_SIZE_ON_STACK  ->  +++++++++
+* orig sp           ->  +++++++++
+*                       +  ra   + --+ // callsite frame record (caller ra)
+*                       +  s0   + --+ // callsite frame record (caller fp)
+*  s0 (new fp)      ->  +++++++++
+*                       +  t0   + --+ // ftrace_caller frame record (traced pc)
+*                       +  fp   + --+ // ftrace_caller frame record (callsite fp)
+*                       +++++++++
 *                       + ..... +
 *                       + a0-a7 + --++++-> ftrace_caller saved
 *                       + t1    + --++++-> direct tramp address
@@ -82,7 +88,7 @@
 *                       +++++++++
 **/
 	.macro SAVE_ABI_REGS
-	addi	sp, sp, -FREGS_SIZE_ON_STACK
+	addi	sp, sp, -(FREGS_SIZE_ON_STACK + 4 * SZREG)
 	REG_S	t0,  FREGS_EPC(sp)
 	REG_S	x1,  FREGS_RA(sp)
 	REG_S	x8,  FREGS_S0(sp)
@@ -104,8 +110,18 @@
 	REG_S	x16, FREGS_A6(sp)
 	REG_S	x17, FREGS_A7(sp)
 	mv	a0, sp
-	addi	a0, a0, FREGS_SIZE_ON_STACK
+	addi	a0, a0, FREGS_SIZE_ON_STACK + 4 * SZREG
 	REG_S	a0, FREGS_SP(sp)	// Put original SP on stack
+	/*
+	 * Create frame records for the traced function callsite and
+	 * ftrace_caller so stack unwinding from ftrace callbacks sees
+	 * both the traced function (t0) and its caller (ra, s0).
+	 */
+	REG_S	x8, (FREGS_SIZE_ON_STACK + 2 * SZREG)(sp)
+	REG_S	x1, (FREGS_SIZE_ON_STACK + 3 * SZREG)(sp)
+	REG_S	a0, (FREGS_SIZE_ON_STACK + 0 * SZREG)(sp)
+	REG_S	t0, (FREGS_SIZE_ON_STACK + 1 * SZREG)(sp)
+	addi	s0, sp, FREGS_SIZE_ON_STACK + 2 * SZREG
 	.endm
 
 	.macro RESTORE_ABI_REGS
@@ -130,7 +146,7 @@
 	REG_L	x16, FREGS_A6(sp)
 	REG_L	x17, FREGS_A7(sp)
 
-	addi	sp, sp, FREGS_SIZE_ON_STACK
+	addi	sp, sp, FREGS_SIZE_ON_STACK + 4 * SZREG
 	.endm
 
 	.macro PREPARE_ARGS
diff --git a/arch/riscv/kernel/mcount.S b/arch/riscv/kernel/mcount.S
index da4a4000e57ea..779f16772dc41 100644
--- a/arch/riscv/kernel/mcount.S
+++ b/arch/riscv/kernel/mcount.S
@@ -31,7 +31,6 @@
 	REG_S	s0, FREGS_S0(sp)
 	REG_S	a0, FREGS_A0(sp)
 	REG_S	a1, FREGS_A1(sp)
-	addi	s0, sp, FREGS_SIZE_ON_STACK
 	.endm
 
 	.macro RESTORE_ABI_STATE
@@ -76,6 +75,7 @@ SYM_FUNC_START(return_to_handler)
 	mv	a2, a0
 	RESTORE_RET_ABI_STATE
 	jalr	a2
+SYM_INNER_LABEL(return_to_handler_end, SYM_L_GLOBAL)
 SYM_FUNC_END(return_to_handler)
 #endif
 
-- 
2.39.3

