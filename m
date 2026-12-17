Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478124;
	b=YXGMDmcX8hngDwt790PsH0pRI1T3qvikwxLurejgAs3LP7+T3OQvillMubdFJnaDv2aH
	 fKCb1VkobocogoXIWGCbidymvR8moZVPfwiSFnk5aa/bFl9nLj2MtNo5rqtQivEa4YS9I
	 +48YMx5TnE+1Ez1LQLnjdSBzdp4z0eKZTD8LQMQGc6EWZkZlfR7JYH78bvi79PMH3sI7M
	 zbtE3yPNQkRoPyb5ycE6UH9+vEiNbGPP+2YOSA5PrsnVUdTFr+NnN8aGah5MlgFH8Kldt
	 xAPpFeyG5k/q1la5oF40bN2IWZDHGUFbnfdekc6mRW5ydh0Vw+ZxJ1P9wSodX9pyOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
	b=cNX9q/mDn8CKMJyLQ0It6H9kSQ/TnyWLEjZWHwiBYCV3qlIi1MLBnzJJA1b140k9iuR4
	 uU5qyfaTv86Tl2wI1viPORoqD995owpJgCio8uyWgA7vxHPYfxKeBQ8NDtjeAf1IfiKl0
	 Z5ID2xsWwypQdhpn3pHvaqGvKbqIzZUlTuzH0/ayfP8R97vbh7uaVD75zBP2oZ4J9Hs7Q
	 c1qIdn75c0fxSqplKur/5HmGi3MmNj/80W5HwGrPCDL/oHzg1mM2zvOhVM3ya34iFZ/CG
	 2Xro82nX+BYvx98vCFNmfTTFhIP7fcc7LhT+UJJ9bDe8W+r3AESu48Sb7haewqbbBsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TfcJv8z4;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DABD606A321
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 03:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DABD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TfcJv8z4
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e6cea06b1fso273929b3a.1
        for <live-patching@vger.kernel.org>; Wed, 16 Dec 2026 19:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478123; x=1798082923; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
        b=TfcJv8z4m4kb4L5UVs9bnZxq+kCStCkfaM2DH312NxQORy5766w57LAuFmVKbT2glf
         z/trX+iswy6x24MifZu+vLY/VlBuC8+cuniYNO3AggS+D7q612aSr1TqulAIVQWRZk2G
         l7v5hAUe6uOR5tg+PDbY9KWjfjxItejJe+ak9tBS3by+rNB7YJKKmCXRG1Pso2+yYKyW
         2AqRRclQslDv0IpvnjLpwOeOA96jNCNFy3koUdWYQ2uMgaLd8lSoD6WDw+fSAQX+7Gj1
         uMSsQXTBVDJ44JAh3kLyPXQRwjQvwnXyj4TAxrh06oFO9qfcJJoZNXurTXaReD6TU3jZ
         Bngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478123; x=1798082923;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UfYhrZqUZ3EysmaritD5dtJN7G/nJkzJRDFaSuiN9LU=;
        b=uD0rnhLWe2gDuZkFeT0a15UsC3So5lBsfQ/+U8Hv+phpqHehLXJaEHg9bt/OTnQNt/
         ZWZeiEUvCexlGtW3RhFxoI1kTJFK2ajWiSwV4+dGkd1wYC5BCrht6ibhaTMaT1pARQip
         Eyd8/awAGOL5W5rD4l3G6kc7P8P73hQZjFR7xnvaRXpzGNRfdxEsnqkIxRfEX0OLs2xs
         H6Q2Yv8yX0LAknbqEzn2JuqSQtA3RXXEVlzCTQA8+fJArMGLglZvVpKYnfCWK6CNMTHN
         LR6/t0m0TRNoLfgolgmfDReVG4fd5xEQjkcXhOm7Kf0PsR2rMyPGajFkSoSPDTQdeHw+
         8vcw==
X-Forwarded-Encrypted: i=1; AL+hErHJi/RNLkv7EEkwdolUbCgdDnTCXptLC18LBHi0ijAISriG5WqYfkswDTaGN+W+AFkOaASP5qk6Wg5vum65@vger.kernel.org
X-Gm-Message-State: AB4q+uHXZGygwUEw1IWUWJdKvD/RYtpPLov95DvDXZjyg5/4fEaGZ8iU
	6xd8dADb1O4o2T8FMT1r2pHL8QZGrNtK2eLWQBa8htJ8Fn7Yp5aNaIK74A2fM5n6l9mll/cC8Wj
	1r45zhxZwxcxxMGThJ21h7TMqTw==
X-Received: from pffj5-n1.prod.google.com ([2002:a05:6a00:c2c5:10b0:89d:3267:4348])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:3c8e:b0:8e1:ee46:aebb with SMTP id d2e1a72fcca58-8f211328939mr296924b3a.12.1797478123120;
 Wed, 16 Dec 2026 19:28:43 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:29 +0000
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
Message-ID: <20261217032833.1541166-2-dylanbhatch@google.com>
Subject: [PATCH v3 1/5] livepatch: Check old_func in klp_check_stack_func()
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
	Dylan Hatch <dylanbhatch@google.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"

During an unpatch or stacked/cumulative-replace transition, a task in
the previous patch state calling a patched function enters the ftrace
trampoline (ftrace_caller) and klp_ftrace_handler(). After
klp_ftrace_handler() selects the previous state's target (func->new_func
or prev->new_func) and writes it into ftrace_regs via
ftrace_regs_set_instruction_pointer(), ftrace_test_recursion_unlock()
re-enables preemption via preempt_enable_notrace().

On preemptible kernels, this can synchronously enter
preempt_schedule_notrace() -> __schedule(SM_PREEMPT) (or an interrupt
can trigger preempt_schedule_irq() in ftrace_caller before the return
address slot is updated). Until ftrace_caller transfers control to the
redirected target, the stack frame unwound by arch_stack_walk_reliable()
still holds func->old_func + MCOUNT_INSN_SIZE rather than func->new_func
or prev->new_func.

Because klp_check_stack_func() only checks stack entries against
func->new_func (when unpatching) or prev->new_func (when patching over a
stacked patch), klp_check_stack() misses the pending redirect and
transitions the task while it is preempted off-CPU (via
klp_try_switch_task()) or inside __schedule() (via
klp_sched_try_switch()). When the task resumes, ftrace_caller jumps into
the old state's function with task->patch_state already switched,
breaking per-task consistency and allowing klp_complete_transition() and
module unload to proceed before the task enters func->new_func.

Fix this by also checking func->old_func in klp_check_stack_func(). An
unswitched task during unpatching or stacked patching cannot legitimately
execute inside func->old_func's body, so seeing func->old_func on its
stack indicates it is still inside ftrace_caller / klp_ftrace_handler()
and must not be transitioned yet.

Fixes: d83a7cb375ee ("livepatch: change to a per-task consistency model")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261125041900.3243569-1-dylanbhatch%40google.com?part=1
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 kernel/livepatch/transition.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9e..22b2a81df3bd9 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -205,6 +205,8 @@ void klp_update_patch_state(struct task_struct *task)
 static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 				unsigned int nr_entries)
 {
+	unsigned long old_addr = (unsigned long)func->old_func;
+	unsigned long old_size = func->old_size;
 	unsigned long func_addr, func_size, address;
 	struct klp_ops *ops;
 	int i;
@@ -225,8 +227,8 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (list_is_singular(&ops->func_stack)) {
 			/* original function */
-			func_addr = (unsigned long)func->old_func;
-			func_size = func->old_size;
+			func_addr = old_addr;
+			func_size = old_size;
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
@@ -242,6 +244,16 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 
 		if (address >= func_addr && address < func_addr + func_size)
 			return -EAGAIN;
+
+		/*
+		 * A task preempted inside klp_ftrace_handler() or ftrace_caller
+		 * before the return address slot is updated still has
+		 * func->old_func on its stack even after
+		 * ftrace_regs_set_instruction_pointer() redirected it to
+		 * func->new_func (or prev->new_func).
+		 */
+		if (address >= old_addr && address < old_addr + old_size)
+			return -EAGAIN;
 	}
 
 	return 0;
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

