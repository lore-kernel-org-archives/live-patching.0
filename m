Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478120;
	b=fYS4n11gE79CVjSVn9Z/k6i/rr7EwadjuWu61fblNN2EgFS9Wa8Wkmjt5+zILUKyKUNH
	 HCg/GKVWG7a1vYSumS5xrA+9kbhiDnn42IGwJnsHAJjhzbXnTKcsEUv3uDXhLONN3MJHy
	 keH04aVfBlvCcW1UMp5xJaCJHSOKzH3QGn1jx8Fi0vz+J6w0Dt/Sf619exE4Kgj/HSfgm
	 27BupFiD4kRXVrU71i4inF7gbxv7EV5d8rZmqyujr2JpsuoR55Pz/WdJzqLculHl5kSZQ
	 afGRm475gsD6deThj0j8WPF6uCOY4i8pEdQOYVOqeitfRVZhRaTVsrM9cZiH7/jq5pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
	b=bTHrkx6H/nM9COVQPdwvCMlhj4ohbn0gf2JZQ72nUfycXqYZLDHWWExr5MP3wU8ZLQe8
	 JoRoPkFSAxQzbDYwUu5ziPlTQyUqCln3trR70A2iLqUczByGg6+wxCIu/OwW3dfhi7pk/
	 t2GDVQZJuUEeaOG4rmo2bG7IxDT1svqj7AIUaxpE2vh0KQmBPvRb6i4Bq1W3jwRzyCqxa
	 GnIWHkr9Andrxyvo1Y7ajGbexmPRWGj7TUgU9+1FwUF6jE/i6r6/QjYRtLq+M1ohhZFJG
	 xfRkcC6XQGnl5eUuMUe6MQFO+fhGQQ8usogttzmLHvqdUM4spJZ7NzmUwUKXe5/iV3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ER0odqfJ;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FDB8606A322
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 03:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FDB8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ER0odqfJ
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so331001a91.2
        for <live-patching@vger.kernel.org>; Wed, 16 Dec 2026 19:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478119; x=1798082919; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
        b=ER0odqfJKmu7w/esNFNPRJV5YDJZz3zht85otknPsSZVKRfeIbz3x1w4LEK6nmr7tZ
         39bGobI5qsj9bjwbe01xsnaCwZVqmieVlfzqOkToPwHIpye7SQ+b3XcjeA0VUNmMhltg
         gYVaQOjzpXpjUGnjUPSY1EEyyZtklZKWchmXAWbS9jl/pBlFe+wnFEoilOGWG2Zss4XE
         O3OOVqz2JAgIFayvzGjh8WU71l1Bec6lSo/tIlshsNfSXqv26mwigdnX6iGB3Wkh7zDY
         NH7ZBjTiaGM++s4Umk9Z9NLGbvfrXlvE+C4kAt9+lQWkK131Bd01kFt4l95j10lAhvOy
         ErgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478119; x=1798082919;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uJuBj6NXgNdOEqKpI/nyTsOv4148vUIGvzK9fipzoMU=;
        b=TDb5z8ELHwxmKJcxiDYv4+Cr4GHYgnCCX6yFwI+vkrWBJqLOI3Yh1xfXAdr9b7c43R
         K124Sv1E/+jSKvyryAnAS0swLMlk5oXAlZiJ+dQxiVoY7qcX94czfbMEXquNM8oalJvP
         wFZ4qt+EF2eGojIYKKKeBkhG8RYVLSAnvCt7m2n2XGnN2w6+4hyNeKq1Yp9THrH7ooHx
         NcusAo1VRdMjGLgC6JIvDvWfQTEUXc4KjwYUr1qbjnpJ0e0N4+qGyHP9GE/Mp+z0dcP6
         QM9WlbKRzqxZhcDyfi7ql1gqCs4j7Z0o67K8UpnAxndFle7Ja76M/uDtJJ1VqQ3YLD/q
         LXLQ==
X-Forwarded-Encrypted: i=1; AL+hErHNJfVpjjy5Ph0C/umNMZBAX43KZtZsKQnNhQ4yaAvVHeuBvYA5YbUwv3jDfq3feCGfpT02mt5yINmywSuR@vger.kernel.org
X-Gm-Message-State: AB4q+uF15nUfHrBjioIdzb5MK6rkvshwBkb8fiywjidKGg+GCy1L9ham
	uFpBcaUhobygHb9JD37wVGKCmOlk1sSX9kXdu99fQSCAeGiLpARR2bNmvYCtiw8TwlbB8tyVoOY
	n+/3t4kI/AMjGMBEBxjTBx5tZfA==
X-Received: from pjbev9.prod.google.com ([2002:a17:90a:eac9:b0:3b0:97c3:9009])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:39ab:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b9701cc36dmr357238a91.12.1797478118499;
 Wed, 16 Dec 2026 19:28:38 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:28 +0000
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217032833.1541166-1-dylanbhatch@google.com>
Subject: [PATCH v3 0/5] sched, livepatch: Fix transition stall for CPU-bound tasks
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

Commit 676e8cf70cb0 ("sched,livepatch: Untangle cond_resched() and
live-patching") moved klp_sched_try_switch() from cond_resched() into
__schedule() and gated it on READ_ONCE(curr->__state) & TASK_FREEZABLE.
This causes livepatch transitions to stall when CPU-bound kthreads,
PF_USER_WORKER threads (such as vhost-<pid> or io_uring SQPOLL), or user
tasks in long kernel loops spin with cond_resched():

1. Even when __schedule() is entered via preemption or an unfreezable
   sleep (such as PF_NOFREEZE kthreads or PF_USER_WORKER threads
   sleeping in TASK_INTERRUPTIBLE), curr->__state does not have
   TASK_FREEZABLE set, so klp_sched_try_switch() skips the task.
2. A sole runnable task spinning in the kernel never gets
   TIF_NEED_RESCHED set during sched_tick(). In klp_send_signals(),
   wake_up_state(task, TASK_INTERRUPTIBLE) is a no-op for a
   TASK_RUNNING task, and set_notify_signal() sets TIF_NOTIFY_SIGNAL
   without TIF_NEED_RESCHED, so the resulting reschedule IPI returns to
   kernel mode without entering __schedule().

During v2 review, it was asked whether aligning livepatch transitions
strictly with freezer points (keeping TASK_FREEZABLE in
klp_sched_try_switch() and adding hooks in try_to_freeze() /
kthread_freezable_should_stop()) would be sufficient. Freezer and
livepatch requirements diverge in several cases:
- PF_NOFREEZE kthreads (the default for kthreads, including kworkers)
  are skipped by the freezer but still must be livepatched.
- PF_USER_WORKER threads (e.g. io_uring SQPOLL) wake on
  TIF_NOTIFY_SIGNAL and return from get_signal() before reaching
  try_to_freeze(), while still freezing cleanly on suspend.
- Kthreads and user tasks spinning in cond_resched() loops while holding
  locks cannot call try_to_freeze(), whereas livepatch only requires
  that none of the patched functions are on the task's stack.

At the same time, hooking try_to_freeze() and
kthread_freezable_should_stop() is a useful complement because those
sites switch tasks synchronously in normal process context without an
in-kernel interrupt pt_regs frame on the stack.

Patch 1 fixes a race in klp_check_stack_func() (pre-existing for tasks
preempted off-CPU and widened when klp_sched_try_switch() runs on
in-kernel preemption) where a task preempted inside klp_ftrace_handler()
or ftrace_caller still has func->old_func on its stack after ftrace_regs
has been redirected to func->new_func or prev->new_func.

Patch 2 fixes a race between lockless __klp_sched_try_switch() readers
and module load/unload (klp_module_coming() / klp_module_going()) by
initializing ops->func_stack before linking ops onto klp_ops in
klp_patch_func(), lazily pausing/synchronizing klp_sched_try_switch()
under klp_mutex when loading or unloading a module targeted by an active
patch, and ordering prior updates with smp_wmb() in klp_resched_enable()
for !CONFIG_JUMP_LABEL builds.

Patch 3 fixes the transition stalls by replacing the TASK_FREEZABLE
check in klp_sched_try_switch() with TIF_PATCH_PENDING and restricting
it to SM_NONE / SM_PREEMPT (skipping SM_IDLE and SM_RTLOCK_WAIT),
kicking still-running unmigrated tasks via resched_cpu() in
klp_send_signals(), skipping exiting tasks (current->exit_state != 0)
in __klp_sched_try_switch() alongside a klp_synchronize_transition()
barrier after klp_resched_disable() when unpatching/replacing, and
adding explicit preemption guards in klp_copy_process() and
klp_try_switch_task(current) for CONFIG_PREEMPT_RT.

Patch 4 adds klp_try_to_freeze() to try_to_freeze() and
kthread_freezable_should_stop() so freezable kthreads and kthread
workers also get clean, exception-free transition points even when no
freeze is active.

Patch 5 adds a livepatch kselftest (test-cond-resched.sh) covering both
the klp_try_to_freeze() path (try_to_freeze() and
kthread_freezable_should_stop() freezable kthreads) and the
klp_send_signals() reschedule path (CPU-bound kthreads and user tasks
spinning in kernel cond_resched() loops).

Note on reliable stacktraces across exception boundaries:
The try_to_freeze and kthread_freezable subtests switch in normal
process context without an in-kernel interrupt frame and pass on all
architectures with reliable stacktraces. For the cond_resched()
subtests, because _cond_resched() is a no-op under CONFIG_PREEMPTION=y,
a sole runnable spinning task enters __schedule(SM_PREEMPT) from
preempt_schedule_irq() with an in-kernel interrupt pt_regs frame on the
stack. Switching the task in klp_sched_try_switch() therefore requires
arch_stack_walk_reliable() to support unwinding across in-kernel
exception frames. This works on x86_64 with CONFIG_UNWINDER_ORC=y, where
all subtests of test-cond-resched.sh pass with this series.

On architectures or configurations where arch_stack_walk_reliable()
currently rejects in-kernel exception frames (arm64, powerpc, s390, or
x86 with CONFIG_FRAME_POINTER=y), the kthread and usertask subtests
expose this limitation and will fail until exception-boundary unwinding
is supported. On arm64, they pass when combined with the proposed kernel
SFrame unwinder series [1]; an in-kernel Minimal DWARF CFI (.eh_frame)
unwinder has also been proposed [2].

This series is also available on github [3].

Ref:
[1]: https://lore.kernel.org/all/20261117020648.323464-1-dylanbhatch@google.com/
[2]: https://lore.kernel.org/all/20261125061523.1540234-1-irogers@google.com/
[3]: https://github.com/dylanbhatch/linux/tree/stall-v3

---
Changes since v2:
https://lore.kernel.org/all/20261125041900.3243569-1-dylanbhatch@google.com/

 - (Sashiko) Add prep patch 1 checking func->old_func in
   klp_check_stack_func() so a task preempted inside klp_ftrace_handler()
   or ftrace_caller before the stack return address is updated cannot be
   transitioned while ftrace_regs still points at func->new_func or
   prev->new_func.
 - (Sashiko) Add prep patch 2 initializing ops->func_stack before
   linking onto klp_ops, pausing/synchronizing klp_sched_try_switch()
   during klp_module_coming() / klp_module_going(), and adding smp_wmb()
   in klp_resched_enable() so lockless readers cannot race with module
   load/unload mutations on klp_ops or obj->patched.
 - (Sashiko) Restrict klp_sched_try_switch() in __schedule() to SM_NONE
   and SM_PREEMPT (skipping SM_IDLE and SM_RTLOCK_WAIT), skip exiting
   tasks (current->exit_state != 0) in __klp_sched_try_switch(), and
   synchronize after klp_resched_disable() before unpatching/replacing
   in klp_complete_transition().
 - (Sashiko) Keep resched_cpu() private (declared in
   kernel/livepatch/transition.h like kernel/rcu/rcu.h) and avoid
   duplicate kick_process() + resched_cpu() IPIs in klp_send_signals().
 - Keep PF_USER_WORKER tasks on the TIF_NOTIFY_SIGNAL path in
   klp_send_signals() so sleeping io-wq workers still break out of
   interruptible waits inside livepatched functions, while running
   workers fall through to resched_cpu().
 - Guard klp_copy_process() and klp_try_switch_task(current) against
   preemption under CONFIG_PREEMPT_RT where tasklist_lock is preemptible.
 - (Peter) Add patch 4 introducing klp_try_to_freeze() in
   try_to_freeze() and kthread_freezable_should_stop() (with inline
   TIF_PATCH_PENDING gating, static-key re-check under preempt disable,
   and exported symbols for modular callers) as a complement to patch 3.
 - Extend test-cond-resched.sh / test_klp_cond_resched with
   try_to_freeze and kthread_freezable subtests covering patch 4, and
   harden the test harness (watchdog handling, PREEMPT_RT/threadirqs/
   rcutree.use_softirq skips, housekeeping/non-contiguous CPU selection,
   cpus_read_lock(), signal/refcnt/RV-reactor/O_APPEND cleanup, and
   klp_patch_pending() + patch_state/deadline loop exit).

Changes since v1:
https://lore.kernel.org/all/20261117045254.1048298-1-dylanbhatch@google.com/

 - (Josh) Drop the sched_tick() hook and instead force still-running
   tasks through __schedule() from klp_send_signals(), avoiding per-tick
   preemption and reliable stack-walk overhead on unpatched tasks.
 - Use resched_cpu() rather than set_tsk_need_resched() + kick_process()
   when kicking remote tasks in klp_send_signals(), and apply it to all
   still-running tasks (including user tasks spinning in kernel mode).
 - Update test-cond-resched.sh to deterministically exercise the
   klp_send_signals() reschedule path for both kthreads and user tasks
   spinning in kernel mode.
 - (Sashiko) Bounds-check target_cpu against nr_cpu_ids before calling
   cpu_online() in test_klp_cond_resched.

Dylan Hatch (5):
  livepatch: Check old_func in klp_check_stack_func()
  livepatch: Synchronize klp_sched_try_switch() with module load/unload
  sched, livepatch: Fix transition stall for CPU-bound tasks
  freezer, livepatch: Try livepatch switch in freezer entry points
  selftests/livepatch: Add cond_resched() and freezer transition tests

 include/linux/freezer.h                       |   8 +-
 include/linux/livepatch_sched.h               |  19 +-
 kernel/kthread.c                              |   3 +
 kernel/livepatch/core.c                       |  15 +
 kernel/livepatch/patch.c                      |   3 +-
 kernel/livepatch/transition.c                 | 167 ++++++--
 kernel/livepatch/transition.h                 |   9 +
 kernel/sched/core.c                           |   3 +-
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 .../selftests/livepatch/test-cond-resched.sh  | 387 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   1 +
 .../test_modules/test_klp_cond_resched.c      | 235 +++++++++++
 12 files changed, 816 insertions(+), 37 deletions(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cond-resched.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

