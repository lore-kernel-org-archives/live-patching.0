Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078700;
	b=nMmo+9yZC2r/SM1m+FLBQkmy1q5aD4p3z6hWvJqjwK/e2U28assAa2ESLFmfeRsB/Hue
	 yViGD1pcWsf3feD2k+k24RAZUsdahKHNrHs8pnMESPnHek/CPOjaJrYlMk6dcnwCgJxpf
	 2SRLrb/1pjDfBvm2mmuktNg9nbcWuqFtkH8Tuw/T6UMwoNBRH96KhSvkfZeQjkHCzVSE3
	 yYIOy4vSrLyJq2vfGszywLXLhfyJlmRP9nCkjHr9NFlrStsndagfcu+eMWGWi+qgMzgs4
	 ar+TrGYiBZkqfpJVm8hBgL0FDjW/j1dt+E8cHwnZV7PYA6ar90QXbXmht2IyvCm7Rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3iF71GEE974oDuz3VTdzz1RyWjzET6jxeFk8zB6z8u8=;
	b=CDp/VJatb0bYfyKdJWkRZL98W5AcnzR1M9twdSixM0165nahlsirq+rNd2N3x0f0vfA1
	 FjrQNB/kEzSqMRIad3VrwSohPhL1hXZS2tuUdBA2hafj4m9vV1OJp8dsG7MANI+6rG5Wj
	 LX48bDConNQJ/0oFJdm7Ead5PvPhi4/6KbA4j40S3SZC/+uHn8Bh8yFwbDu4NMDbGi6zN
	 kc3ZMEueI6aL/Y4YIEagpbNur4DmH/oH/ItGUfS5iFiRaFawba8+cPtI/MPBXfEwqFamJ
	 ynNLwpWvjEmThZHsumYI4K7HzGfS6DOOczE+9zyMxSmmbkcX3cxZYWyvnh9vModQi5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raiau+ib;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E53606A333
	for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 02:18:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E53606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=raiau+ib
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce3fbd1c7a1so1138188a12.0
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 18:18:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078700; x=1798683500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3iF71GEE974oDuz3VTdzz1RyWjzET6jxeFk8zB6z8u8=;
        b=raiau+ibiEc0O6Tu2TPBUPpW08CRCao8BeZaWqrZ7gJEz0b+p08KIlj4FMxK/QDDq2
         zPPYrC+Se999LjLRU4vaq4VvWxNIp5OYXU36KbvKjx/PebnxTT6wvOgSw5ada0M3DLp+
         7ogkqbsbE/+sxQyyLbFcEaCv05P8eh6yxyyW+mtCPcLsiv1xQ4QyaaHbKdi1sMoCoIpm
         fnvxD/O06RX7yv7WfeHUY1A/Has/oo6CTjB69WTRgl9vCgfqUMCt65f80yxSEnPAoPHz
         rIGhYs9r/wGzYnXfmZq9UZLluupspcA+9pz/BwkyoCjf6YLOWQGMeWovBNADmiy9M/vT
         /5sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078700; x=1798683500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3iF71GEE974oDuz3VTdzz1RyWjzET6jxeFk8zB6z8u8=;
        b=hwuaVN6/umcDezbmQmu52ARtZ8mehHMF52/Xf0Axs+WVw3rPJsZ0yLzNvREguWhblx
         NXHqvSvceCmMZtI7UOWezuW8kZ+srSjvuxSD8Ys3UQuKZO1cE0TcTok1XbBwaHx6zJvO
         YH7tze+8Vd+XGxqX5tJzEXGbWmiJ1oSJTEEXbGcg6tI2jOyylt6oJcPUJ4CyuNtZyQ1H
         xOwdCUnRw5+KHT1kDTcTB5MXqB01vI/V4TV8h2Oa1xTqDm2OHx8MCfZzQDRC+gnHR+N9
         xZqAkNQEDwLcEZjjyD5LR5KxCqLX6I1UIXG91JRp1SO/Pllnhn6Vm7lIz+KjxkIZaZZX
         rjgg==
X-Gm-Message-State: AB4q+uGUr/gANOoi/M+XMwpM3ekmQPZvTeH7ihliCU9qWRCRwfYSgs9H
	F0PStVs+pEkW75Kz1sErklC4jFDLFKcunpkt+jm+nmyNoEnpYNUVDroq
X-Gm-Gg: AZFdTZeY540d+xnXFJYhDNFnbDZsDAfUWLz+fYczeULDPRAbY+ZSwPEW2O05lUvLEVe
	08sXyuXKLTpBittlBysljsfIAmg6z+7SLMXnPtgC7IvTRhNOY0fe/BBLqLuF5rOyTpAkczEV0Kb
	KkpcktPDn1oHCkb4FwtgK6zqwJPRxyju8Ho91+d0IBhB3XA+m8RxjZbo+zB9stPAlXi+ZrMwa5b
	B+FevOKyZWPAk18oGRXuv9IXQxOQg3KMfRM4lu3MandV7Firh+jKkT9FBbApAkOferlgk8rPWzS
	4fSvcy29ZXZ2Oy93SVnMo/4nFPSRVILIaNhS+a+KH7WXyws+Q32d64l4a8gwHJuYD2FsfvLSdIz
	21A+ilfjGTAbKQn+4Dzlne/fF26Ozpt62al7ZqXeLlLql68EoV7aWFLsxI9BbFmdGiGn4BQq/fx
	VljZUEl022HtXLkqTDmIR+ZtTwyBgF0WrLhDeyaZUdnzh/GjXBy4sVDRL/IEoVW6UB5q3yPXiWV
	MK/1+6b7+lQe/OjupgwNru4UuFAvhwGMh3ifN+QqYt01QsWwJJGyJLZ9hdBzm872uZIIH+0HgY+
	I+xL0xVwZTYi7YUkvlhu3CSJoBaU+PHRvLzJtJ/eXHBAJ54Abi3yW5WQ4MEXqpJIJZqMeeGJMYw
	+8QB6pESlhyPp3U2kHAWlujYgzEWvaVjq
X-Received: by 2002:a05:6a20:c915:b0:42f:b585:c6da with SMTP id adf61e73a8af0-430dd51ddd1mr6908426637.27.1798078699685;
        Wed, 23 Dec 2026 18:18:19 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:41d9:d74d:bef7:e815])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm12286895a12.14.2026.12.23.18.18.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:18:19 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v5 2/2] livepatch: Avoid blocking tasklist_lock too long during transition
Date: Thu, 24 Dec 2026 10:17:59 +0800
Message-ID: <20261224021759.37443-3-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224021759.37443-1-laoar.shao@gmail.com>
References: <20261224021759.37443-1-laoar.shao@gmail.com>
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
  20 ms, which is acceptable for latency-sensitive workloads.

Link: https://lore.kernel.org/all/20250227024733.16989-1-laoar.shao@gmail.com/ [0]
Link: https://lore.kernel.org/all/Z8CRXxfI24E9_IHC@pathway.suse.cz/ [1]
Link: https://lore.kernel.org/all/20250213013603.i6uxtjvc3qxlsqwc@jpoimboe/ [2]
Suggested-by: Josh Poimboeuf <jpoimboe@kernel.org>
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 49 ++++++++++++++++++++++++++++++-----
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index ed3310f3507c..68ca44eb706a 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -455,12 +455,34 @@ void klp_try_complete_transition(void)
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
@@ -692,17 +714,30 @@ void klp_copy_process(struct task_struct *child)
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
+	 * disable preemption. Without it we could be preempted between the two
+	 * reads below and the RCU pass could switch us, tearing the
+	 * flag/patch_state pair. On !CONFIG_PREEMPT_RT the spinning
+	 * tasklist_lock already disables preemption, so this is a no-op.
+	 *
+	 * The only other updaters are klp_update_patch_state(current) and
+	 * __klp_sched_try_switch(), but we cannot race with them because we
+	 * are current.
 	 */
+	preempt_disable_nested();
 	if (test_tsk_thread_flag(current, TIF_PATCH_PENDING))
 		set_tsk_thread_flag(child, TIF_PATCH_PENDING);
 	else
 		clear_tsk_thread_flag(child, TIF_PATCH_PENDING);
 
 	child->patch_state = current->patch_state;
+	preempt_enable_nested();
 }
 
 /*
-- 
2.52.0

