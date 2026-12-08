Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712844;
	b=0iTOQjlry+0lV8O3N0JmbPvfp9ku7iaUPswXr6MFv1PZQkvN5eJRvpH8dBRRi+Ke5PcU
	 2MdoKBtS5XAQnq2P4Cop6B6MbOEyR8be5xWJQ76XCbwuy04ru/7DEFLAmnvD3ECIgmHg+
	 5YOxzsxiuijuqoswz/w4SihsZ2MRBEQH9fZLsNeZ8gWepkoVBytlJorTnKVNxkQ3A7cat
	 dxGk+HXon2yx2CcR/ylnbY3aZC6TwO8hF6Hiwe8rSoQR1mMbFwnarjmuydLNQOAYJi4cQ
	 PhY/F/6SJDRjKrdBixL6K8vgSB2Htcc3MDVEbAnY3G5T4B12uOhgv4clhBOXRL23+nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712844;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A49+wH6rCHDjcJdU2sfMGFObgUr5/EGKfArG/G8pWQg=;
	b=s3bhj8DcCFcYrkTvBK5ctdRCdas1t2/+E5PCGe0XVPcsTQiDDDphrTWrD5YC3+YB1hn+
	 C7kAngTNGK9iEFtI0GHnupUN+ZqnuzBIjlEs5fR7LIcbTFuOArM8rmz3hAd03ru6BsHRd
	 BY1EzoVJ4hduAGNTch5/Qf5FMsqxoAtVSfY0Iqg0haYyaDNk1Bc9jwgnm+yKEWtYAhPxF
	 qeNDoNVboLcFGFsIP2S4sJ/a+C0XRaeSLGKP7WGzHNXnqSremglK9SyL4b+liVwqjcXc3
	 kzvNgWnaXU5pBh4sZvSDMVSZPOE1z0bgjnFUoeI3SMHcGYUuFqOqhh5Z++lrarTevbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mA4Q7GOe;
	arc=none smtp.remote-ip=115.124.30.113
Received: from out30-113.freemail.mail.aliyun.com (out30-113.freemail.mail.aliyun.com [115.124.30.113])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3236B606A31D;
	Tue,  8 Dec 2026 06:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3236B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=mA4Q7GOe
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796712834; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=A49+wH6rCHDjcJdU2sfMGFObgUr5/EGKfArG/G8pWQg=;
	b=mA4Q7GOeKTs6DRbqMrldIhKNdag1Byz0ayGnJwQb7ydYHdoO8DVHppaIkHXxXx2geLOY/U5gmmm33dXRJsmyqWI7LuciFHGDW44zwSk2Vb91cXbqv9PYeTB0ASydnCeDdnPGd5rlXJgOuiJexNsNLfiaGB4cOzDNg2iP+h/BOLE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R151e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=27;SR=0;TI=SMTPD_---0XGgbJPw_1796712828;
Received: from localhost.localdomain(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XGgbJPw_1796712828 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 14:53:50 +0800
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
Subject: [PATCH v8 03/13] riscv: ftrace: use the frame pointer as the function graph return-address cookie
Date: Tue,  8 Dec 2026 14:53:13 +0800
Message-ID: <20261208065323.35358-4-xueshuai@linux.alibaba.com>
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

The function graph tracer stamps every shadow-stack entry with a
cookie, ftrace_ret_stack::retp, which stack unwinders later pass to
ftrace_graph_ret_addr() to recover a return address that the tracer
replaced with return_to_handler.  The match is an exact pointer
comparison, so the producer and the consumer must agree on what the
cookie is.  On riscv they don't:

  * The dynamic ftrace path stores &arch_ftrace_regs(fregs)->ra, a
    slot inside the transient ftrace trampoline frame.  The frame is
    popped as soon as the callback returns, so the stored cookie is
    an address that no consumer can ever reproduce.  It has never
    matched anything since ftrace_graph_func() was introduced in
    v6.8.

  * The frame-pointer walker in walk_stackframe() passes &frame->ra,
    the ra slot of a live frame record.  That key matches the static
    mcount path, which passes the callee's ra-slot address, but not
    the dynamic path.

Since distro kernels only ever use the dynamic path, the net effect
is that the shadow stack is never consulted during unwinding:
whenever the function graph tracer is running, dump_stack(), perf
callchains and __get_wchan() report return_to_handler instead of the
real caller.

Switch the cookie to the architectural frame pointer, i.e. the
caller's frame-pointer value.  Every party can reproduce it from the
frame records themselves:

  * ftrace.c stores (void *)frame_pointer on both entry paths.  At
    ftrace entry the frame pointer is still the caller's, which is
    the value the callee later saves in its frame_record::fp.

  * walk_stackframe() passes that value, frame->fp, to
    ftrace_graph_ret_addr() instead of the ra-slot address.  The
    static mcount path has to switch too: its old cookie (the
    callee's ra-slot address) is exactly what the old walker key
    matched, so leaving it behind would regress the static path.

This is the convention arm64 already uses: (void *)frame_pointer
from ftrace.c, the saved fp from the unwinder.

function_get_true_parent_ip() keeps passing the entry stack pointer
as its key; that key is only reproducible on architectures whose
return address lives at the entry stack pointer (x86).  On riscv,
as on arm64, it keeps falling back to the raw parent ip.

Fixes: 35e61e8827ee8 ("riscv: ftrace: Make function graph use ftrace directly")
Suggested-by: Martin Kaiser <martin@kaiser.cx>
Cc: stable@vger.kernel.org
Signed-off-by: Shuai Xue <xueshuai@linux.alibaba.com>
---
 arch/riscv/kernel/ftrace.c     | 6 ++++--
 arch/riscv/kernel/stacktrace.c | 3 ++-
 2 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/arch/riscv/kernel/ftrace.c b/arch/riscv/kernel/ftrace.c
index be8b685144174..0facd824c911d 100644
--- a/arch/riscv/kernel/ftrace.c
+++ b/arch/riscv/kernel/ftrace.c
@@ -245,7 +245,8 @@ void prepare_ftrace_return(unsigned long *parent, unsigned long self_addr,
 	 */
 	old = *parent;
 
-	if (!function_graph_enter(old, self_addr, frame_pointer, parent))
+	if (!function_graph_enter(old, self_addr, frame_pointer,
+				  (void *)frame_pointer))
 		*parent = return_hooker;
 }
 
@@ -267,7 +268,8 @@ void ftrace_graph_func(unsigned long ip, unsigned long parent_ip,
 	 */
 	old = *parent;
 
-	if (!function_graph_enter_regs(old, ip, frame_pointer, parent, fregs))
+	if (!function_graph_enter_regs(old, ip, frame_pointer,
+				       (void *)frame_pointer, fregs))
 		*parent = return_hooker;
 }
 #endif /* CONFIG_DYNAMIC_FTRACE */
diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index 46e81f43dc377..2f8dfc5360ed3 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -96,8 +96,9 @@ static __always_inline void __walk_stackframe(struct task_struct *task,
 		} else {
 			fp = READ_ONCE_TASK_STACK(task, frame->fp);
 			pc = READ_ONCE_TASK_STACK(task, frame->ra);
+			/* the cookie is the caller's frame pointer */
 			pc = ftrace_graph_ret_addr(task, &graph_idx, pc,
-						   &frame->ra);
+						   (void *)fp);
 			if (pc >= (unsigned long)handle_exception &&
 			    pc < (unsigned long)&ret_from_exception_end) {
 				if (unlikely(!fn(arg, pc)))
-- 
2.39.3

