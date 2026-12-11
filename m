Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004805;
	b=xSkv/EvWp0JWoDbPtcYaziC0KRKO1l+62+2uoKjqoaQV/OpsWd16BB9sJw3NZ8rd+sOF
	 oJwwCVwnsHlSLGNoFBJg48LIZeOj9wsZgnk5bPL6OzursjuzFVVz3CNSlBsIWxyFwU/kx
	 jwqCLX6IbLTMcJ5u7cPInj3wJpjLd1iwB0O/LRwuZehnuF2mk86l5R01mnNIC0ieJM2Ou
	 tbjkArpiXyjt8FXtQkZtXowfu0Ioq+aZ0W84DLHUOsAw5BKIxVTHO0YrKWjuTtaKl1zuv
	 sMh/1ZRMgz8iW/47jFe0VCg22V/FQoXgaZyzwEz/4aNAsOWupPyoOeeaNW5Wv0GNvrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AhDu0uGA2qXgujkyJupAsyIm2gksp9Cs345irpnyAlo=;
	b=NQ/gl4CXbP1EBdFg6wTbsYDNSPDsJuLTaKx5QMMxDEGJKjuzoaR4hGE/ciaSNC53cE+E
	 JmGtEYoghx0iaLh3IXquZRest+z8y63887y/TLJIuSwUHKl9NY1mq0bvzP2AM8FpNjStm
	 /J9nXbreRpvCcC8ikHGo2LHFosPnXVYChTjBeCOPtItawyMt9yUk24E0V76oDtBecb8RY
	 DmDRsGNUYHp03+3ur5G9J0Vwd+tymeG19FLXa5X1sFfrlhzcxueubkepjP4T9nlytjaNQ
	 eHjWrHBuO+FA0hdxY2MD4KloycyWYq/L75qpw3DF0Ygy+bcBVQ4VdjUoQHu1KTAkl3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYFQBGkF;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE240606A33F
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 16:00:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE240606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MYFQBGkF
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b439e37813so490631a91.3
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 08:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004804; x=1797609604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AhDu0uGA2qXgujkyJupAsyIm2gksp9Cs345irpnyAlo=;
        b=MYFQBGkFTqUeycx3E0a2KGvPVcO/x/jkjbZl+hi/hckRh4ViPhE0ZROrHrvto4tJzC
         06i2edmiMmNvKz+QNzCURbslnh+A/4P5Id+REGqU7pYni/Z44mMUK83g1cD3+Ey8P7/d
         Ou1EH1Cq9ghs9fkZR4HKvoyOKf4pwwf5j2nEsYfyQsrGUezpDo6VDiuAejLUPPbUEKBX
         /h7NTOwGwJwHCQVjNhKUxM116KHEfqGUYA/kE6PxK1nSAAj43KZ0ap3w5ROFpKsWOt9B
         DJijz+T2IatDuu4In4lv1wRzaKgb7O4UdpP7ZfEF8tNv/zXaHtac9z2lUSc4PQ7km44t
         Vw2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004804; x=1797609604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AhDu0uGA2qXgujkyJupAsyIm2gksp9Cs345irpnyAlo=;
        b=WgZPS/qfv7pDDb0rCgTUlOgtmsJ0iBgMVPm3fYrOIhlut1gcFIx4NJB3j239bA6iIT
         /uOkfzJ/k8Rf5W10ci5vaSfHxH73gduA7PdF6cXHPV2oLnp78u7tn8juntnOKrGGtiTJ
         Yut41nGFHdXUNsZpqP2h3/7CkLt34KQPynwIR0sf/Gh/AI7gWHy7VSs073krxINQ4ZJl
         FFRujjhSyq9h229kPAhvlQgakfB3Um/TZqxhR5db+/jEOgxdl0AYs7kPN4PoxQDmo4an
         BKOtVqzzZcYdrW2puZXLtACtDl0Q9MfDB5OVlLSSuM/lvq61LKMtPlbcLIC8sgMW12u+
         KYTA==
X-Gm-Message-State: AB4q+uGM+tNog/U3F5jcdbszSs+92Ps0YayuZaCrCY2aFW4kyKD/f4hX
	AVx8n5qZg636O3EyizbFomYo6wBXDIJyJ4OtBsjE0in+Hb/wC4H9ARmh
X-Gm-Gg: AZFdTZdRcZbRr2rpGU4cazcQ2ZNmmQWiPpi4QwrFrU32mJQ8h0igkUiDcwbWohT0Umc
	j8C5D4zkRbmiq6Zg0iYiH8NiGoNFOd0KujZIOGJVBWisLL8HqvlnPMdcjjOsyjokY+jSVnv7wDU
	jmTWgpLe2loFktlrfNu4XuhHR26RJEa6Xi3hEmKZ5gnvHbulK1a4ra5ASMfEAbfPFJAHKdYjU+P
	T9PcqIXJu+m3iaZ3U719nFohjC7+FwomqEo+tScAIyRDKOvo3tIiO5FTdFOivW5NT7oANSM0jJW
	bn8BvcUMjNtZmZXPSXgQwnhnn80/9LymmdQv0jhAi2slyYCP6i+wfrwShPQfbs6sIrbsoGF9dN8
	oZTOizwlES4AFee3WKQjkibymTh634NU91byoZuVOT0HtrHeVM81dwPtdO4Hx0HXxYRh/fvLnwz
	IYGu4UbIIy2DKiQij9v1gwwHKQLqUvDBHka9jQOSao3e5UPGp8fUrSFldvMeUEWhm8l9P0O79oR
	ugFTktudfburOXgPuoPJxotpl0jXs9gojzPdEAYtwwrlIZCPuATCkCPPn7GKQk5bUgswbPORUwG
	ocrbGoJPTc1eljxoe4k/GYh61KXpcxv8Y86fPqJU8IZ7A8pyxnc2a15RqOfZSGm5rbMhSedBzUL
	IoOaLpxnnBw==
X-Received: by 2002:a17:90b:3908:b0:3ac:6fcf:81a2 with SMTP id 98e67ed59e1d1-3b8ba86a207mr2502686a91.57.1797004803727;
        Fri, 11 Dec 2026 08:00:03 -0800 (PST)
Received: from yafangs-Air ([240e:46c:2210:543:740a:5877:815a:700a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2166014a91.2.2026.12.11.07.59.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:00:03 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v4 2/2] livepatch: Avoid blocking tasklist_lock too long during transition
Date: Fri, 11 Dec 2026 23:59:23 +0800
Message-ID: <20261211155923.77140-3-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211155923.77140-1-laoar.shao@gmail.com>
References: <20261211155923.77140-1-laoar.shao@gmail.com>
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

Problem:

Recently, a latency spike occurred on our production servers because
klp_try_complete_transition() held tasklist_lock(read) for an extended
period during a livepatch transition:

=== [2026-11-15 15:18:08] klp scan held tasklist_lock(read) ~ 3504145 us (comm=kworker/8:2)

        klp_transition_work_fn+36
        process_one_work+492
        worker_thread+83
        kthread+235
        ret_from_fork+31

Holding tasklist_lock for ~3.5 seconds severely blocks concurrent task
creation (e.g., fork/clone) across the system.

Reproducer environment:
  - Hardware: 256-CPU AMD EPYC server
  - Workload: 1000~2000 tasks
  - Livepatch: ~80 patched functions

Solution:

Completely replacing tasklist_lock with RCU was previously discussed [0],
but Petr pointed out that initializing newly forked tasks to
KLP_TRANSITION_IDLE breaks the livepatch consistency model due to
several race conditions [1]:

1. If a transition is reversed (klp_reverse_transition()) while a task
   with KLP_TRANSITION_IDLE is running, consecutive calls in the same
   task may observe different klp_target_state values, resulting in
   calling both patched and unpatched functions simultaneously.

2. Initializing child->patch_state from klp_target_state during fork
   is still racy without tasklist_lock. A task can read KLP_TRANSITION_IDLE
   just before klp_enable_patch() initializes the task list, and get
   added to the list afterward with a stale IDLE state.

Fixing these races requires invasive synchronization barriers, so that
approach was abandoned.

Instead, we can use a lightweight two-pass approach in
klp_try_complete_transition() as suggested by Josh [2]:

  : Maybe klp_try_complete_transition() could iterate the tasks in two
  : passes?  The first pass would use rcu_read_lock().  Then if all tasks
  : appear to be patched, try again with tasklist_lock.

This avoids holding tasklist_lock during the expensive stack-checking
phase when tasks are still busy or hard to transition.

Verification:

Tested on a 64-CPU AMD VM with ~2000 processes (~8000 threads, ~30
running) and 200 patched functions:

- Before this patch
  the maximum clone() latency during the livepatch transition exceeded
  500 ms.

- After this patch
  the maximum clone() latency during the livepatch transition is below
  20 ms, which is within the range expected by the redis side.

Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.com/ [0]
Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/ [2]
Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 66 +++++++++++++++++++++++++++--------
 1 file changed, 51 insertions(+), 15 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index d97b398427bf..f58cfea5c830 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -325,16 +325,17 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 */
 	if (task == current) {
 		/*
-		 * Make sure that the preemption is disabled even with
-		 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping
-		 * lock. Otherwise, __schedule() might try to switch
-		 * the current task also in klp_sched_try_switch().
-		 * The nested klp_check_stack() would corrupt
-		 * the klp_stack_entries[] array for this outer call.
+		 * The current task is checked in the 1st pass under
+		 * rcu_read_lock() which does not disable the preemption
+		 * with CONFIG_PREEMPT_RCU. It has to be disabled here
+		 * explicitly. Otherwise, __schedule() might try to
+		 * switch the current task also in klp_sched_try_switch().
+		 * The nested klp_check_stack() would corrupt the
+		 * klp_stack_entries[] array for this outer call.
 		 */
-		preempt_disable_nested();
+		preempt_disable();
 		ret = klp_check_and_switch_task(current, &old_name);
-		preempt_enable_nested();
+		preempt_enable();
 	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
 	}
@@ -455,12 +456,34 @@ void klp_try_complete_transition(void)
 	 *
 	 * Usually this will transition most (or all) of the tasks on a system
 	 * unless the patch includes changes to a very common function.
+	 *
+	 * To avoid holding the tasklist_lock for too long, we iterate over the
+	 * tasks in two passes. In the first pass, we use the lightweight RCU
+	 * read lock to iterate through most tasks. This pass will cover the
+	 * majority of tasks, except for some newly forked tasks which may be
+	 * added into the tasklist concurrently. In the second pass, we acquire
+	 * the tasklist_lock to handle the tasks missed in the first pass.
 	 */
-	read_lock(&tasklist_lock);
-	for_each_process_thread(g, task)
+
+	/* First pass: Iterate over tasks using the lightweight RCU read lock. */
+	rcu_read_lock();
+	for_each_process_thread(g, task) {
 		if (!klp_try_switch_task(task))
 			complete = false;
-	read_unlock(&tasklist_lock);
+	}
+	rcu_read_unlock();
+
+	/*
+	 * If the first pass succeeded, grab the more heavyweight tasklist lock
+	 * to check any newly forked tasks.
+	 */
+	if (complete) {
+		read_lock(&tasklist_lock);
+		for_each_process_thread(g, task)
+			if (!klp_try_switch_task(task))
+				complete = false;
+		read_unlock(&tasklist_lock);
+	}
 
 	/*
 	 * Ditto for the idle "swapper" tasks.
@@ -692,17 +715,30 @@ void klp_copy_process(struct task_struct *child)
 	 * the thread flag was copied in setup_thread_stack earlier. Bring
 	 * the task flag up to date with the parent here.
 	 *
-	 * The operation is serialized against all klp_*_transition()
-	 * operations by the tasklist_lock. The only exceptions are
-	 * klp_update_patch_state(current) and __klp_sched_try_switch(), but we
-	 * cannot race with them because we are current.
+	 * Note that a _running_ task can get migrated only by itself.
+	 * It can be migrated by another context only under "rq" lock.
+	 * So that the disabled preemption is enough to see consistent
+	 * values here. And no extra memory barriers are needed.
+	 *
+	 * Disabling preemption explicitly is only needed on CONFIG_PREEMPT_RT:
+	 * there tasklist_lock is a sleeping lock, so write_lock_irq() doesn't
+	 * disables preemption. Without it we could be preempted between the two
+	 * reads below and the RCU pass could switch us, tearing the
+	 * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
+	 * tasklist_lock already disables preemption, so this is a no-op.
+	 *
+	 * The only other updaters are klp_update_patch_state(current) and
+	 * __klp_sched_try_switch(), but we cannot race with them because we
+	 * are current.
 	 */
+	preempt_disable();
 	if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
 		set_tsk_thread_flag(child, TIF_PATCH_PENDING);
 	else
 		clear_tsk_thread_flag(child, TIF_PATCH_PENDING);
 
 	child->patch_state = current->patch_state;
+	preempt_enable();
 }
 
 /*
-- 
2.52.0

