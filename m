Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478128;
	b=GcqplI2faBm+59BEfKaDDhSQ4/2+Xwj3uAHjNIHN3u40emEk9MS1pXelJkuSUeZ/7xCq
	 DeiE8krRvWQb1q18VxGpBppms+9hOKVLUTf5C6OweWZpvM8kld9X/NZGJwn/l2iAajbO2
	 rPd1cd46noQXYqKEmuNJXKcVTfzOsmbjk8ZBlDSJPAf0X98/dyv48SO88Py8PfhqlwS78
	 yIyrzYY7khyoAvdWg4xUxq/PInqEkB2lGkeFtzEhX3QeNFcpP/OA6yWYxkXC3eJp23/GG
	 +L5rMaF4Ie8CWI9/ATMjE4o8RJLN9JHcXfOvl2n9kdIkRyUjHeNtEIOLFBlhpfQyjGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
	b=pcCZbITx046ZjDFIYOa6qlUfaVXhrt9nwCkUAHDwsnYPMc5VWKaZT7c5exyebJLYi7xn
	 NDtNmtFM+iOdfG/SFSPemHlhFaTiJXnHmbIEY3Zws5mUK/KSsj6mGy1mEws9HfO5q065D
	 zcq9mZNjBa9wkCHNW8bIs0luOSZ+jLLJiLhj6CRQB3c3J2sd+Yb00TBxVKHEMiBNn9imC
	 +vD6os3kSZym8AkvYAgnbHIY6Te/k3FOPejWel44rXBvG1ofxzm8Pf72BxHuHqyYfer4c
	 8CaI+wMl7gEwminBOpYWS9Lb02gjIEfXTpkUzrZT8argcI2XPPShkZMPP+uyvO793aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RaOeQPlW;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5525B606A68B
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 03:28:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5525B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RaOeQPlW
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so211061a91.3
        for <live-patching@vger.kernel.org>; Wed, 16 Dec 2026 19:28:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478128; x=1798082928; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
        b=RaOeQPlWTaucnM6F3hNExuAavMiPBeTM5+K44RSEmScA4bhhA2FgzNASbgQmRRdcte
         QSeqVoxvV7c8XPvV/Arp2ry+s5STTzNabf8MCZH2JQiGubrrSAU/N/JT2zWFk1TAH645
         BRKtkLqJfNbByETYrPeGkdrPBF5o0rmN3yZ3AH0nfLdnLPTETid3DGlXQVL5mYDVCAXO
         E3quSky1NVRSn8Nwm73yTsg6/DtVwXOC4iOzBNX6V7Q103Tx50SeIK8l8Dzn2w/ZhTki
         HOY+jUYaJ6QdBo2AlRkmlk4wsyi8pf9ZrjgKkSqdf2S88W0nw8wdOnYEu0lIUeQAOrPB
         Rc0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478128; x=1798082928;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jQnQIswc9tNDcTTqp+yTy94Prv50jrQQbYVG8ctewsc=;
        b=HCfw6xrtafi2/JjdgzCh3bxRooazpmXkl/IiDFEOTwzvjdNCTgdST2XbNgwDD2VzJ7
         FjTXWZ8yrTr1E36G+39ehBU4oMZDE6YRUzbDpGs1lS3FkHBaW983TvJB3sdykM+t3A/V
         KAnGhqvljmG8r4ZeYOf3ZYemEr5+OAilKpq1zbSpMgnh7p7aAm5y0ZVOMi1jrcTNlrsY
         9qDlunaDQygsq35HV2If6K4Rjgw0ZpHi3l/cRZm8eggmGMVYfg1IXSDtnStDIZZkMtJE
         4eyY0x0purOZy0TNgZfMRScWtgmz1DP0ODUoKfRPBGBj2/ERUmhXMAN+KxoylqXUWw2u
         mTlw==
X-Forwarded-Encrypted: i=1; AL+hErFQSw9tDdatHOdWEeLpBc/31NkkpZ+9G+9LVmX2H33XhJNV9Cf/PVsH8rJmR04DRVTYXxTM8Uh16+DVk8Rj@vger.kernel.org
X-Gm-Message-State: AB4q+uGr+fZEHw+ZWNedlRPvs7d3G9FdSnVqBbWH5+xLiO/BkoDMCQw5
	TteQR2wj6Ib/J+/CGEgJ2JCWZADjDbcV2XvPRElH3zm7zS3UhWtFh6PEqRdYjDy72KMe14Dp6DU
	zIs3ldbckM+3SEH0qvLJL4tVSSQ==
X-Received: from pjbds3.prod.google.com ([2002:a17:90b:8c3:b0:3b4:f94e:f40b])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:224e:b0:3b8:4e7c:ad79 with SMTP id 98e67ed59e1d1-3b96ff98010mr304675a91.37.1797478127479;
 Wed, 16 Dec 2026 19:28:47 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:32 +0000
In-Reply-To: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217032833.1541166-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032833.1541166-5-dylanbhatch@google.com>
Subject: [PATCH v3 4/5] freezer, livepatch: Try livepatch switch in freezer
 entry points
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
	Juri Lelli <juri.lelli@redhat.com>, Vincent Guittot <vincent.guittot@linaro.org>, 
	Shuah Khan <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, 
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Thomas Gleixner <tglx@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	Jiri Kosina <jikos@kernel.org>, Ian Rogers <irogers@google.com>, live-patching@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Freezable kthreads and tasks checking for freezing call try_to_freeze()
or kthread_freezable_should_stop() at voluntary, well-defined points in
their loops. When no freeze is in progress, these helpers return without
entering __schedule(), missing a clean opportunity to transition the
task for a pending livepatch.

Add klp_try_to_freeze() and invoke it from try_to_freeze() and
kthread_freezable_should_stop(). Because these sites run in normal
process context without an in-kernel interrupt pt_regs frame on the
stack, they complement klp_sched_try_switch() by allowing freezable
kthreads and kthread workers to switch reliably even on architectures or
configurations where arch_stack_walk_reliable() rejects in-kernel
exception frames.

Keep the fast path gated inline on klp_sched_try_switch_key and
TIF_PATCH_PENDING, and disable preemption out-of-line in
__klp_try_to_freeze() (re-checking klp_sched_try_switch_key under
preempt disable so a task preempted past the inline gate cannot enter
__klp_sched_try_switch() before klp_resched_enable() in a subsequent
transition). Because try_to_freeze() is an inline helper called from
loadable modules, export both klp_sched_try_switch_key and
__klp_try_to_freeze with EXPORT_SYMBOL().

Suggested-by: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 include/linux/freezer.h         |  8 +++++++-
 include/linux/livepatch_sched.h | 10 ++++++++++
 kernel/kthread.c                |  3 +++
 kernel/livepatch/transition.c   | 25 ++++++++++++++++++++-----
 4 files changed, 40 insertions(+), 6 deletions(-)

diff --git a/include/linux/freezer.h b/include/linux/freezer.h
index 0a8c6c4d1a829..479e35b4f2cf6 100644
--- a/include/linux/freezer.h
+++ b/include/linux/freezer.h
@@ -9,6 +9,7 @@
 #include <linux/wait.h>
 #include <linux/atomic.h>
 #include <linux/jump_label.h>
+#include <linux/livepatch_sched.h>
 
 #ifdef CONFIG_FREEZER
 DECLARE_STATIC_KEY_FALSE(freezer_active);
@@ -56,6 +57,7 @@ extern void thaw_process(struct task_struct *p);
 static inline bool try_to_freeze(void)
 {
 	might_sleep();
+	klp_try_to_freeze();
 	if (likely(!freezing(current)))
 		return false;
 	if (!(current->flags & PF_NOFREEZE))
@@ -87,7 +89,11 @@ static inline void thaw_processes(void) {}
 static inline void thaw_kernel_threads(void) {}
 static inline void thaw_process(struct task_struct *p) {}
 
-static inline bool try_to_freeze(void) { return false; }
+static inline bool try_to_freeze(void)
+{
+	klp_try_to_freeze();
+	return false;
+}
 
 static inline void set_freezable(void) {}
 
diff --git a/include/linux/livepatch_sched.h b/include/linux/livepatch_sched.h
index 2ab45b090e3f0..e4e63c898311a 100644
--- a/include/linux/livepatch_sched.h
+++ b/include/linux/livepatch_sched.h
@@ -8,6 +8,7 @@
 #ifdef CONFIG_LIVEPATCH
 
 void __klp_sched_try_switch(void);
+void __klp_try_to_freeze(void);
 
 DECLARE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
 
@@ -20,9 +21,18 @@ static __always_inline void klp_sched_try_switch(struct task_struct *curr,
 		__klp_sched_try_switch();
 }
 
+/* Try a livepatch transition at voluntary freezer entry points. */
+static __always_inline void klp_try_to_freeze(void)
+{
+	if (static_branch_unlikely(&klp_sched_try_switch_key) &&
+	    unlikely(test_thread_flag(TIF_PATCH_PENDING)))
+		__klp_try_to_freeze();
+}
+
 #else /* !CONFIG_LIVEPATCH */
 static inline void klp_sched_try_switch(struct task_struct *curr,
 					bool try_switch) {}
+static inline void klp_try_to_freeze(void) {}
 #endif /* CONFIG_LIVEPATCH */
 
 #endif /* _LINUX_LIVEPATCH_SCHED_H_ */
diff --git a/kernel/kthread.c b/kernel/kthread.c
index f8a7df2d2825f..642333be9631f 100644
--- a/kernel/kthread.c
+++ b/kernel/kthread.c
@@ -24,6 +24,7 @@
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/freezer.h>
+#include <linux/livepatch_sched.h>
 #include <linux/ptrace.h>
 #include <linux/uaccess.h>
 #include <linux/numa.h>
@@ -198,6 +199,8 @@ bool kthread_freezable_should_stop(bool *was_frozen)
 
 	might_sleep();
 
+	klp_try_to_freeze();
+
 	if (unlikely(freezing(current)))
 		frozen = __refrigerator(true);
 
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2616afe650a3c..e6a761915e1f4 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -8,6 +8,7 @@
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
 #include <linux/cpu.h>
+#include <linux/export.h>
 #include <linux/stacktrace.h>
 #include <linux/static_call.h>
 #include "core.h"
@@ -29,10 +30,12 @@ static unsigned int klp_signals_cnt;
 
 /*
  * When a livepatch is in progress, enable klp stack checking in
- * schedule().  This helps CPU-bound kthreads get patched.
+ * schedule() and freezer entry points.  This helps CPU-bound kthreads
+ * get patched.
  */
 
 DEFINE_STATIC_KEY_FALSE(klp_sched_try_switch_key);
+EXPORT_SYMBOL(klp_sched_try_switch_key);
 
 static void klp_resched_enable(void)
 {
@@ -411,12 +414,11 @@ static bool klp_try_switch_task(struct task_struct *task)
 void __klp_sched_try_switch(void)
 {
 	/*
-	 * This function is called from __schedule() while a context switch is
-	 * about to happen. Preemption is already disabled and klp_mutex
-	 * can't be acquired.
+	 * This function is called from __schedule() and __klp_try_to_freeze()
+	 * with preemption disabled, where klp_mutex can't be acquired.
 	 * Disabled preemption is used to prevent racing with other callers of
 	 * klp_try_switch_task(). Thanks to task_call_func() they won't be
-	 * able to switch to this task while it's running.
+	 * able to switch this task while it's running.
 	 */
 	lockdep_assert_preemption_disabled();
 
@@ -444,6 +446,19 @@ void __klp_sched_try_switch(void)
 	klp_try_switch_task(current);
 }
 
+void __klp_try_to_freeze(void)
+{
+	guard(preempt)();
+	/*
+	 * Re-check after disabling preemption in case this task was preempted
+	 * past the inline static branch during a previous transition and
+	 * resumed before klp_resched_enable() in a subsequent one.
+	 */
+	if (static_branch_unlikely(&klp_sched_try_switch_key))
+		__klp_sched_try_switch();
+}
+EXPORT_SYMBOL(__klp_try_to_freeze);
+
 /*
  * Sends a fake signal to all non-kthread tasks with TIF_PATCH_PENDING set,
  * wakes up kthreads sleeping interruptibly, and forces still-running tasks
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

