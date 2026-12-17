Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478130;
	b=ypuYpwxfokh/lYIjsbOaRiKUvsWfzqVOFvvwIoHLFe+IybLVj6w6owCSFQW4gOW5dErE
	 0M6B+JzjFkSPNJYARVrcOQuOd4f0/RtfzwIeM4TVXpmCu5V92G2nRoa2qqaTs81wX3zLg
	 rJwPlhdXgzB26AoTLUaBiS9in8nmX/MNfJz7PFsNp53gOT3qbKdx5EgDf8dCj/aXx91fN
	 SLDzMqZaEW2G+0G1csrsp6dUKmpzcnP9q/yaOzzHSByEPAWn3uJJAeO+U2ZtY9XjDMPf/
	 7dZch8HYjD4cBzX2KBX5SEJTHqPRQRkWzB5BlF7z63wtTxSa9C1RctobPqPpR7Woukw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=+eyLAsfERB5K1AVHdsIMwqWQbog2pafH52Fr9PUMBlI=;
	b=i3+z3fUAYUPqhDHfP7H4mw6tApRPCyaqzTHbrD5or4l+gJNSRVfyY28DJ/MdpzPtF8Nq
	 vh5Iger2tuYk/ObBNEVThYzrFbsCF5E3jFWCudl2jUxTvnHpTvS4B7YcIhSlcDDYj8M8q
	 d/282tSPQAJTiRVCe1KWu4i38omLX52TEG5OxBZU+j/qniFmztjhGp5MVgr9bwo7i5S7C
	 nJsEtOHcUpHfPTJfRH0PSNVHrbR+FVEdb8GIOE+CCJoVYgpeLvg31lHsXbGHIyXMAwq+f
	 ev72RtVNCJBCUuJh+K2D5ga14wxJoMRz5ZHY2OpgMg5U4WBHj1hUZtF4VjzYHxY0dZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GrjTAI3Q;
	arc=none smtp.remote-ip=209.85.214.199
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2FF606A699
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 03:28:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD2FF606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GrjTAI3Q
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f531930252so4274715ad.2
        for <live-patching@vger.kernel.org>; Wed, 16 Dec 2026 19:28:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797478129; x=1798082929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+eyLAsfERB5K1AVHdsIMwqWQbog2pafH52Fr9PUMBlI=;
        b=GrjTAI3QjEZFAO4mH2d3HzSKsjbj0eVNMt0T9bDaMSYBnSedkF+InkccK8tX6J7T6A
         bzc596/tNczeOeXEbBn1IlzNPiQMW71a4zGYX8UCF4VreTrOXGz7/MuK17QrJ/7mkP/S
         gXtNpu2NOnvCZCd0YpdhU0nSzJ1zf1cI1T4hCdaIsPsXPpj8nou+AvBCvMsEgXpun9ed
         zcKp27UUHlW5wZVqJcL342r61Ay+SsUvee8NPJfH5RqcfInsQTIqsMtn4jVmF1JlUnrx
         PKIdpmkgJb+4EbRtj8nQuSCeLTbVgJ6lUKvrrT8hUgNq7rZpfdC0F3aeixxlSj8yE+Ft
         V2rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797478129; x=1798082929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eyLAsfERB5K1AVHdsIMwqWQbog2pafH52Fr9PUMBlI=;
        b=Jb4QFw8+HrMxAbYz0KFXLkS0h05yw/wJZqNA7sfxku7uHxeNANAX9IbaVJdTg009CJ
         UB4wXfZip1qCO3dOpI11F/RSrH5jQf0jCQ8F6n+sqTwjjgYhh5z6K3cowvB8Ep0tmZyK
         kjpVhbd5cFzkbJRsv2vdNhUtvf0xx5KtSrrFTU1W89IR7yHpQx2uxy93Yxx26KPlqQ8B
         +24cYVJsxUhLiJwlx0xUUKjv5VHUmsb14dPboCDgso1BIupnXgPbSt94iwxhs1a5npAU
         EA0Pyky3662D7zFYFAa2UTnmYviwlvCQnbEr4PYp4yz/vS7Pm8FYyKg7SFiscqTHU6om
         Tj7A==
X-Forwarded-Encrypted: i=1; AL+hErHgIZ04c3Vy010Hh6xN2U187dPQdor3JrAFloPjv8Jd5bjLnvIoOJS0nwv/zVhsZv6Zl/qzM0tAFLt8zNjo@vger.kernel.org
X-Gm-Message-State: AB4q+uFFJ4ZkB+ou7SRcgGhV/Dn8jF2qT3v6ITVS6HIK9+nuk3GgvCWb
	N+VxlANfNupFqiEYCJvzO/KL8Sip1HlZTXktO/6QYw5Fgh+IIXAbmF/hvydCULJuLZr8Y4DDgKn
	fPXQ1Z8249e69fxUJVWdiZmqQJQ==
X-Received: from plgv8.prod.google.com ([2002:a17:902:e8c8:b0:2f5:335a:b2bd])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d4c4:b0:2f4:66a0:905e with SMTP id d9443c01a7336-2f548b6207dmr6179285ad.15.1797478128747;
 Wed, 16 Dec 2026 19:28:48 -0800 (PST)
Date: Thu, 17 Dec 2026 03:28:33 +0000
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
Message-ID: <20261217032833.1541166-6-dylanbhatch@google.com>
Subject: [PATCH v3 5/5] selftests/livepatch: Add cond_resched() and freezer
 transition tests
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

Add a livepatch kselftest (test-cond-resched.sh) and helper module
(test_klp_cond_resched) to verify that livepatch transitions complete
when sole-runnable CPU-bound tasks spin in kernel loops on an isolated
target CPU:

1. './test-cond-resched.sh try_to_freeze' pins a freezable SCHED_FIFO
   kthread spinning in try_to_freeze() and verifies that
   klp_try_to_freeze() transitions it immediately without waiting for
   klp_send_signals().
2. './test-cond-resched.sh kthread_freezable' pins a freezable
   SCHED_FIFO kthread spinning in kthread_freezable_should_stop() and
   verifies the same immediate transition via klp_try_to_freeze().
3. './test-cond-resched.sh kthread' pins a SCHED_FIFO kthread spinning
   in cond_resched_tasks_rcu_qs() (enabling the RV sched:opid monitor
   via tracefs when available) and verifies that klp_send_signals()
   reschedules and transitions it via __schedule().
4. './test-cond-resched.sh usertask' spins a normal userspace task
   (!(PF_KTHREAD | PF_USER_WORKER)) inside a kernel cond_resched() loop
   via /proc/test_klp_cond_resched without checking signal_pending(),
   verifying that klp_send_signals() forces it through __schedule() as
   well.

Note that try_to_freeze and kthread_freezable run in normal process
context without an in-kernel interrupt pt_regs frame on the stack, so
they pass even on architectures or configs where
arch_stack_walk_reliable() rejects in-kernel exception frames. In
contrast, because _cond_resched() is a no-op under CONFIG_PREEMPTION=y,
the kthread and usertask subtests enter __schedule(SM_PREEMPT) via
preempt_schedule_irq() with an in-kernel interrupt pt_regs frame on the
stack; passing them therefore requires arch_stack_walk_reliable() to
support unwinding across in-kernel exception frames (such as x86_64 with
CONFIG_UNWINDER_ORC=y), and on arm64, powerpc, s390, or x86 with
CONFIG_FRAME_POINTER=y they expose the lack of exception-boundary
reliable unwinding.

Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 .../selftests/livepatch/test-cond-resched.sh  | 387 ++++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   1 +
 .../test_modules/test_klp_cond_resched.c      | 235 +++++++++++
 4 files changed, 625 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cond-resched.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c

diff --git a/tools/testing/selftests/livepatch/Makefile b/tools/testing/selftests/livepatch/Makefile
index a080eb54a215d..14741d8da4209 100644
--- a/tools/testing/selftests/livepatch/Makefile
+++ b/tools/testing/selftests/livepatch/Makefile
@@ -11,7 +11,8 @@ TEST_PROGS := \
 	test-ftrace.sh \
 	test-sysfs.sh \
 	test-syscall.sh \
-	test-kprobe.sh
+	test-kprobe.sh \
+	test-cond-resched.sh
 
 TEST_FILES := settings
 
diff --git a/tools/testing/selftests/livepatch/test-cond-resched.sh b/tools/testing/selftests/livepatch/test-cond-resched.sh
new file mode 100755
index 0000000000000..9b06bc5aadb9c
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test-cond-resched.sh
@@ -0,0 +1,387 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. $(dirname $0)/functions.sh
+
+MOD_LIVEPATCH=test_klp_livepatch
+MOD_RESCHED=test_klp_cond_resched
+SUBTEST="${1:-all}"
+
+case "$SUBTEST" in
+	all|kthread|usertask|try_to_freeze|kthread_freezable) ;;
+	*)
+		echo "Usage: $0 [all|kthread|usertask|try_to_freeze|kthread_freezable]" >&2
+		exit 1
+		;;
+esac
+
+setup_config
+
+if ! command -v taskset >/dev/null 2>&1; then
+	skip "taskset is not available"
+fi
+
+if uname -v | grep -qw PREEMPT_RT ||
+   [[ "$(cat /sys/kernel/realtime 2>/dev/null)" == "1" ]]; then
+	skip "PREEMPT_RT threaded ktimers preempt SCHED_FIFO spinner"
+fi
+
+if grep -qw threadirqs /proc/cmdline 2>/dev/null; then
+	skip "threadirqs threaded IRQ handlers preempt SCHED_FIFO spinner"
+fi
+
+if [[ -r /sys/module/rcutree/parameters/use_softirq ]]; then
+	rcu_softirq=$(cat /sys/module/rcutree/parameters/use_softirq)
+	if [[ "$rcu_softirq" == "0" || "$rcu_softirq" == "N" ]]; then
+		skip "rcutree.use_softirq=0 wakes per-CPU rcuc kthreads"
+	fi
+fi
+
+function expand_cpulist() {
+	local list="$1" range start end c
+	local -a ranges
+
+	[[ -z "$list" ]] && return 0
+	IFS=',' read -ra ranges <<< "$list"
+	for range in "${ranges[@]}"; do
+		start=${range%-*}
+		end=${range#*-}
+		for ((c = start; c <= end; c++)); do
+			echo "$c"
+		done
+	done
+}
+
+USABLE_CPUS=()
+affinity_list=$(taskset -cp $$ | awk -F': ' '{print $NF}')
+for c in $(expand_cpulist "$affinity_list"); do
+	if [[ ! -e "/sys/devices/system/cpu/cpu$c/online" ||
+	      "$(cat "/sys/devices/system/cpu/cpu$c/online")" == "1" ]]; then
+		USABLE_CPUS+=("$c")
+	fi
+done
+
+if [[ ${#USABLE_CPUS[@]} -lt 2 ]]; then
+	skip "test-cond-resched requires at least 2 online CPUs in affinity mask"
+fi
+
+# Pin the test runner (and a userspace busy-loop so global timers such as
+# klp_transition_work stay on RUNNER_CPU) to a timer-housekeeping RUNNER_CPU,
+# and disable RT bandwidth throttling, the lockup and workqueue watchdogs, and
+# the DL fair_server on TARGET_CPU so our SCHED_FIFO spinner remains the sole
+# runnable task until klp_send_signals() fires at SIGNALS_TIMEOUT (15s).
+RUNNER_CPU=""
+TARGET_CPU=""
+HK_LIST=""
+if [[ -r /sys/devices/system/cpu/housekeeping ]]; then
+	HK_LIST=$(tr -d '[:space:]' < /sys/devices/system/cpu/housekeeping)
+fi
+if [[ -n "$HK_LIST" ]]; then
+	declare -A IS_HK=()
+	for c in $(expand_cpulist "$HK_LIST"); do
+		IS_HK[$c]=1
+	done
+	for c in "${USABLE_CPUS[@]}"; do
+		if [[ -n "${IS_HK[$c]:-}" ]]; then
+			RUNNER_CPU=$c
+			break
+		fi
+	done
+	if [[ -z "$RUNNER_CPU" ]]; then
+		skip "no online housekeeping CPU in affinity mask"
+	fi
+	for ((i = ${#USABLE_CPUS[@]} - 1; i >= 0; i--)); do
+		c=${USABLE_CPUS[$i]}
+		if [[ "$c" != "$RUNNER_CPU" ]]; then
+			if [[ -z "$TARGET_CPU" || -z "${IS_HK[$c]:-}" ]]; then
+				TARGET_CPU=$c
+			fi
+			[[ -z "${IS_HK[$c]:-}" ]] && break
+		fi
+	done
+else
+	RUNNER_CPU=${USABLE_CPUS[0]}
+	TARGET_CPU=${USABLE_CPUS[${#USABLE_CPUS[@]}-1]}
+fi
+FAIR_RUNTIME_FILE="$SYSFS_DEBUG_DIR/sched/fair_server/cpu$TARGET_CPU/runtime"
+if [[ ! -w "$FAIR_RUNTIME_FILE" ]]; then
+	skip "fair_server debugfs control ($FAIR_RUNTIME_FILE) not available"
+fi
+
+taskset -cp "$RUNNER_CPU" $$ >/dev/null
+
+ORIG_RT_RUNTIME=$(sysctl -n kernel.sched_rt_runtime_us)
+ORIG_FAIR_RUNTIME=$(cat "$FAIR_RUNTIME_FILE")
+ORIG_WATCHDOG=""
+if [[ -w /proc/sys/kernel/watchdog ]]; then
+	ORIG_WATCHDOG=$(sysctl -n kernel.watchdog)
+fi
+WQ_WATCHDOG_FILE="/sys/module/workqueue/parameters/watchdog_thresh"
+ORIG_WQ_WATCHDOG=""
+if [[ -w "$WQ_WATCHDOG_FILE" ]]; then
+	ORIG_WQ_WATCHDOG=$(cat "$WQ_WATCHDOG_FILE")
+fi
+RV_DIR="$SYSFS_TRACING_DIR/rv"
+ENABLED_OPID=0
+CHANGED_OPID_REACTOR=0
+ORIG_OPID_REACTOR=""
+USER_SPIN_PID=""
+BG_BUSY_PID=""
+
+function cleanup_cond_resched() {
+	if [[ -e /proc/test_klp_cond_resched ]]; then
+		echo 1 > /proc/test_klp_cond_resched 2>/dev/null || true
+	fi
+	if [[ -n "$USER_SPIN_PID" ]]; then
+		kill "$USER_SPIN_PID" 2>/dev/null || true
+		wait "$USER_SPIN_PID" 2>/dev/null || true
+	fi
+	if [[ -n "$BG_BUSY_PID" ]]; then
+		kill "$BG_BUSY_PID" 2>/dev/null || true
+		wait "$BG_BUSY_PID" 2>/dev/null || true
+	fi
+	rmmod $MOD_RESCHED 2>/dev/null || true
+	if [[ -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]; then
+		echo 0 > "$SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled" 2>/dev/null || true
+		loop_until '[[ ! -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]' || true
+	fi
+	if [[ -e "/sys/module/$MOD_LIVEPATCH" ]]; then
+		loop_until '[[ ! -e "/sys/module/$MOD_LIVEPATCH" ||
+			       $(cat "/sys/module/$MOD_LIVEPATCH/refcnt") == "0" ]]' || true
+		rmmod $MOD_LIVEPATCH 2>/dev/null || true
+	fi
+	if [[ "$ENABLED_OPID" -eq 1 ]]; then
+		echo "!sched:opid" >> "$RV_DIR/enabled_monitors" 2>/dev/null || true
+	fi
+	if [[ "$CHANGED_OPID_REACTOR" -eq 1 && -n "$ORIG_OPID_REACTOR" ]]; then
+		echo "$ORIG_OPID_REACTOR" \
+			> "$RV_DIR/monitors/sched/opid/reactors" 2>/dev/null || true
+	fi
+	if [[ -n "$ORIG_WQ_WATCHDOG" && "$ORIG_WQ_WATCHDOG" != "0" ]]; then
+		echo "$ORIG_WQ_WATCHDOG" > "$WQ_WATCHDOG_FILE" 2>/dev/null || true
+	fi
+	if [[ -n "$ORIG_WATCHDOG" && "$ORIG_WATCHDOG" != "0" ]]; then
+		sysctl -q kernel.watchdog="$ORIG_WATCHDOG" 2>/dev/null || true
+	fi
+	echo "$ORIG_FAIR_RUNTIME" > "$FAIR_RUNTIME_FILE" 2>/dev/null || true
+	sysctl -q kernel.sched_rt_runtime_us="$ORIG_RT_RUNTIME" 2>/dev/null || true
+	cleanup
+}
+trap cleanup_cond_resched EXIT
+trap 'exit 130' INT
+trap 'exit 143' TERM
+trap 'exit 129' HUP
+
+sysctl -q kernel.sched_rt_runtime_us=-1
+echo 0 > "$FAIR_RUNTIME_FILE"
+if [[ -n "$ORIG_WATCHDOG" && "$ORIG_WATCHDOG" != "0" ]]; then
+	sysctl -q kernel.watchdog=0
+fi
+if [[ -n "$ORIG_WQ_WATCHDOG" && "$ORIG_WQ_WATCHDOG" != "0" ]]; then
+	echo 0 > "$WQ_WATCHDOG_FILE"
+fi
+
+taskset -c "$RUNNER_CPU" bash -c 'while :; do :; done' &
+BG_BUSY_PID=$!
+
+if [[ -f "$RV_DIR/available_monitors" ]] &&
+   grep -q '^sched:opid$' "$RV_DIR/available_monitors" &&
+   [[ -r "$RV_DIR/monitoring_on" ]] &&
+   [[ "$(tr -d '\0' < "$RV_DIR/monitoring_on")" == "1" ]] &&
+   [[ -r "$RV_DIR/reacting_on" ]] &&
+   [[ "$(tr -d '\0' < "$RV_DIR/reacting_on")" == "1" ]] &&
+   [[ -w "$RV_DIR/monitors/sched/opid/reactors" ]] &&
+   grep -qE '^\[?printk\]?$' "$RV_DIR/monitors/sched/opid/reactors"; then
+	ORIG_OPID_REACTOR=$(sed -n 's/^\[\(.*\)\]$/\1/p' \
+			    "$RV_DIR/monitors/sched/opid/reactors" 2>/dev/null || true)
+	rv_ready=1
+	if [[ -n "$ORIG_OPID_REACTOR" && "$ORIG_OPID_REACTOR" != "printk" ]]; then
+		if echo printk > "$RV_DIR/monitors/sched/opid/reactors" 2>/dev/null; then
+			CHANGED_OPID_REACTOR=1
+		else
+			rv_ready=0
+		fi
+	fi
+	if [[ "$rv_ready" -eq 1 ]] && ! grep -q '^sched:opid$' "$RV_DIR/enabled_monitors"; then
+		echo sched:opid >> "$RV_DIR/enabled_monitors" && ENABLED_OPID=1
+	fi
+fi
+
+function check_rv_opid() {
+	local opid_err
+
+	opid_err=$(dmesg -r | awk -v last="$LAST_DMESG" 'p { print } $0 == last { p = 1 }' |
+		   grep 'rv: monitor opid does not allow' || true)
+	if [[ -n "$opid_err" ]]; then
+		echo -e "not ok\n"
+		echo -e "$opid_err\n" >&2
+		die "RV sched:opid violation detected during livepatch transition"
+	fi
+}
+
+function user_spin_started() {
+	dmesg -r | awk -v last="$LAST_DMESG" 'p { print } $0 == last { p = 1 }' |
+		grep -q "$MOD_RESCHED: user_spin_read: spinning"
+}
+
+function run_freezer_subtest() {
+	local mode="$1"
+	local label="$2"
+	local insmod_cmd="% insmod test_modules/$MOD_RESCHED.ko"
+
+	insmod_cmd+=" target_cpu=$TARGET_CPU spawn_kthread=1 mode=$mode"
+
+	start_test "CPU-bound freezable kthread spinning in $label transition"
+
+	load_mod $MOD_RESCHED target_cpu=$TARGET_CPU spawn_kthread=1 mode=$mode
+	load_lp $MOD_LIVEPATCH
+
+	if [[ "$(cat /proc/cmdline)" != "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	disable_lp $MOD_LIVEPATCH
+	unload_lp $MOD_LIVEPATCH
+
+	if [[ "$(cat /proc/cmdline)" == "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	unload_mod $MOD_RESCHED
+
+	check_rv_opid
+
+	check_result "$insmod_cmd
+$MOD_RESCHED: cond_resched_kthread_fn: spinning in $label
+% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_RESCHED
+$MOD_RESCHED: stopped"
+}
+
+# Test 1: Verify a sole-runnable CPU-bound freezable kthread spinning in
+# try_to_freeze() transitions immediately via klp_try_to_freeze() without
+# waiting for klp_send_signals().
+if [[ "$SUBTEST" == "all" || "$SUBTEST" == "try_to_freeze" ]]; then
+	run_freezer_subtest try_to_freeze "try_to_freeze()"
+fi
+
+# Test 2: Verify a sole-runnable CPU-bound freezable kthread spinning in
+# kthread_freezable_should_stop() transitions immediately via
+# klp_try_to_freeze() without waiting for klp_send_signals().
+if [[ "$SUBTEST" == "all" || "$SUBTEST" == "kthread_freezable" ]]; then
+	run_freezer_subtest kthread_freezable "kthread_freezable_should_stop()"
+fi
+
+# Test 3: Verify a sole-runnable CPU-bound kthread spinning in cond_resched()
+# transitions cleanly via klp_send_signals() -> __schedule().
+if [[ "$SUBTEST" == "all" || "$SUBTEST" == "kthread" ]]; then
+	start_test "CPU-bound kthread spinning in cond_resched() transition"
+
+	load_mod $MOD_RESCHED target_cpu=$TARGET_CPU spawn_kthread=1
+	load_lp $MOD_LIVEPATCH
+
+	if [[ "$(cat /proc/cmdline)" != "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	disable_lp $MOD_LIVEPATCH
+	unload_lp $MOD_LIVEPATCH
+
+	if [[ "$(cat /proc/cmdline)" == "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	unload_mod $MOD_RESCHED
+
+	check_rv_opid
+
+	check_result "% insmod test_modules/$MOD_RESCHED.ko target_cpu=$TARGET_CPU spawn_kthread=1
+$MOD_RESCHED: cond_resched_kthread_fn: spinning in cond_resched()
+% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: signaling remaining tasks
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_RESCHED
+$MOD_RESCHED: stopped"
+fi
+
+# Test 4: Verify a normal userspace task (!(PF_KTHREAD | PF_USER_WORKER))
+# spinning inside a kernel cond_resched() loop (without checking
+# signal_pending()) transitions cleanly via klp_send_signals() -> __schedule().
+if [[ "$SUBTEST" == "all" || "$SUBTEST" == "usertask" ]]; then
+	start_test "CPU-bound user task spinning in kernel cond_resched() transition"
+
+	load_mod $MOD_RESCHED
+
+	taskset -c "$TARGET_CPU" cat /proc/test_klp_cond_resched >/dev/null &
+	USER_SPIN_PID=$!
+	loop_until 'user_spin_started' ||
+		die "user task failed to enter kernel spin"
+
+	load_lp $MOD_LIVEPATCH
+
+	echo 1 > /proc/test_klp_cond_resched
+	wait "$USER_SPIN_PID"
+	USER_SPIN_PID=""
+
+	if [[ "$(cat /proc/cmdline)" != "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	disable_lp $MOD_LIVEPATCH
+	unload_lp $MOD_LIVEPATCH
+
+	if [[ "$(cat /proc/cmdline)" == "$MOD_LIVEPATCH: this has been live patched" ]]; then
+		echo -e "FAIL\n\n"
+		die "livepatch kselftest(s) failed"
+	fi
+
+	unload_mod $MOD_RESCHED
+
+	check_rv_opid
+
+	check_result "% insmod test_modules/$MOD_RESCHED.ko
+$MOD_RESCHED: user_spin_read: spinning in cond_resched()
+% insmod test_modules/$MOD_LIVEPATCH.ko
+livepatch: enabling patch '$MOD_LIVEPATCH'
+livepatch: '$MOD_LIVEPATCH': initializing patching transition
+livepatch: '$MOD_LIVEPATCH': starting patching transition
+livepatch: signaling remaining tasks
+livepatch: '$MOD_LIVEPATCH': completing patching transition
+livepatch: '$MOD_LIVEPATCH': patching complete
+% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled
+livepatch: '$MOD_LIVEPATCH': initializing unpatching transition
+livepatch: '$MOD_LIVEPATCH': starting unpatching transition
+livepatch: '$MOD_LIVEPATCH': completing unpatching transition
+livepatch: '$MOD_LIVEPATCH': unpatching complete
+% rmmod $MOD_LIVEPATCH
+% rmmod $MOD_RESCHED
+$MOD_RESCHED: stopped"
+fi
+
+exit 0
diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/tools/testing/selftests/livepatch/test_modules/Makefile
index a13d398585dcb..1502ff9070b88 100644
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -6,6 +6,7 @@ obj-m += test_klp_atomic_replace.o \
 	test_klp_callbacks_demo.o \
 	test_klp_callbacks_demo2.o \
 	test_klp_callbacks_mod.o \
+	test_klp_cond_resched.o \
 	test_klp_kprobe.o \
 	test_klp_livepatch.o \
 	test_klp_mod_patch.o \
diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c
new file mode 100644
index 0000000000000..1c83c44931128
--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cond_resched.c
@@ -0,0 +1,235 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * test_klp_cond_resched.c - Helper module for testing livepatch transitions
+ * while CPU-bound kthreads or user tasks spin in kernel cond_resched() or
+ * freezer-check loops.
+ */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/capability.h>
+#include <linux/compiler.h>
+#include <linux/completion.h>
+#include <linux/cpu.h>
+#include <linux/cpumask.h>
+#include <linux/freezer.h>
+#include <linux/jiffies.h>
+#include <linux/kernel.h>
+#include <linux/kthread.h>
+#include <linux/livepatch.h>
+#include <linux/module.h>
+#include <linux/proc_fs.h>
+#include <linux/processor.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
+#include <linux/sched/signal.h>
+#include <linux/string.h>
+
+static int target_cpu = -1;
+module_param(target_cpu, int, 0444);
+MODULE_PARM_DESC(target_cpu, "CPU to pin kthread spinner to");
+
+static bool spawn_kthread;
+module_param(spawn_kthread, bool, 0444);
+MODULE_PARM_DESC(spawn_kthread, "Spawn a SCHED_FIFO kthread spinner on load");
+
+static char *mode = "cond_resched";
+module_param(mode, charp, 0444);
+MODULE_PARM_DESC(mode, "Spin mode: cond_resched, try_to_freeze, kthread_freezable");
+
+enum klp_spin_mode {
+	SPIN_COND_RESCHED,
+	SPIN_TRY_TO_FREEZE,
+	SPIN_KTHREAD_FREEZABLE,
+};
+
+static enum klp_spin_mode kthread_spin_mode;
+static struct task_struct *cond_resched_tsk;
+static struct proc_dir_entry *proc_entry;
+static DECLARE_COMPLETION(spinner_started);
+static bool stop_spin;
+
+static void spin_until_patched(enum klp_spin_mode spin_mode)
+{
+	unsigned long deadline = jiffies + 90 * HZ;
+	bool saw_pending = false;
+
+	while (!READ_ONCE(stop_spin) &&
+	       !fatal_signal_pending(current) &&
+	       time_before(jiffies, deadline)) {
+		if (klp_patch_pending(current))
+			saw_pending = true;
+		if (current->flags & PF_KTHREAD) {
+			if (spin_mode == SPIN_KTHREAD_FREEZABLE) {
+				if (kthread_freezable_should_stop(NULL))
+					break;
+			} else if (kthread_should_stop()) {
+				break;
+			}
+		}
+		if (spin_mode == SPIN_TRY_TO_FREEZE)
+			try_to_freeze();
+		if (klp_patch_pending(current)) {
+			saw_pending = true;
+		} else {
+			if (saw_pending)
+				break;
+			/*
+			 * Catch a transition completed (e.g. via
+			 * klp_try_to_freeze() or preemption) before we
+			 * observed TIF_PATCH_PENDING set; klp_init_transition()
+			 * writes task->patch_state without WRITE_ONCE().
+			 */
+			if (data_race(READ_ONCE(current->patch_state)) ==
+			    KLP_TRANSITION_PATCHED)
+				break;
+		}
+		cpu_relax();
+		cond_resched_tasks_rcu_qs();
+	}
+}
+
+static const char *spin_mode_desc(enum klp_spin_mode spin_mode)
+{
+	switch (spin_mode) {
+	case SPIN_TRY_TO_FREEZE:
+		return "try_to_freeze()";
+	case SPIN_KTHREAD_FREEZABLE:
+		return "kthread_freezable_should_stop()";
+	default:
+		return "cond_resched()";
+	}
+}
+
+static int cond_resched_kthread_fn(void *data)
+{
+	if (kthread_spin_mode != SPIN_COND_RESCHED)
+		set_freezable();
+
+	sched_set_fifo_low(current);
+	pr_info("%s: spinning in %s\n", __func__,
+		spin_mode_desc(kthread_spin_mode));
+	complete(&spinner_started);
+
+	spin_until_patched(kthread_spin_mode);
+
+	sched_set_normal(current, 0);
+	while (!kthread_should_stop())
+		schedule_timeout_interruptible(HZ);
+
+	return 0;
+}
+
+static int user_spin_open(struct inode *inode, struct file *file)
+{
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+	return 0;
+}
+
+static ssize_t user_spin_read(struct file *file, char __user *buf,
+			      size_t count, loff_t *ppos)
+{
+	int orig_nice;
+
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	if (*ppos > 0 || READ_ONCE(stop_spin))
+		return 0;
+
+	if (READ_ONCE(current->policy) != SCHED_NORMAL)
+		return -EINVAL;
+	orig_nice = task_nice(current);
+
+	sched_set_fifo_low(current);
+	pr_info("%s: spinning in cond_resched()\n", __func__);
+
+	spin_until_patched(SPIN_COND_RESCHED);
+
+	sched_set_normal(current, orig_nice);
+	*ppos = 1;
+	return 0;
+}
+
+static ssize_t user_spin_write(struct file *file, const char __user *buf,
+			       size_t count, loff_t *ppos)
+{
+	if (!capable(CAP_SYS_ADMIN))
+		return -EPERM;
+
+	WRITE_ONCE(stop_spin, true);
+	return count;
+}
+
+static const struct proc_ops user_spin_ops = {
+	.proc_open	= user_spin_open,
+	.proc_read	= user_spin_read,
+	.proc_write	= user_spin_write,
+};
+
+static int __init test_klp_cond_resched_init(void)
+{
+	if (!mode || !strcmp(mode, "cond_resched"))
+		kthread_spin_mode = SPIN_COND_RESCHED;
+	else if (!strcmp(mode, "try_to_freeze"))
+		kthread_spin_mode = SPIN_TRY_TO_FREEZE;
+	else if (!strcmp(mode, "kthread_freezable"))
+		kthread_spin_mode = SPIN_KTHREAD_FREEZABLE;
+	else
+		return -EINVAL;
+
+	if (kthread_spin_mode != SPIN_COND_RESCHED && !spawn_kthread)
+		return -EINVAL;
+
+	WRITE_ONCE(stop_spin, false);
+
+	if (spawn_kthread) {
+		scoped_guard(cpus_read_lock) {
+			if (target_cpu < 0)
+				target_cpu = cpumask_last(cpu_online_mask);
+			if ((unsigned int)target_cpu >= nr_cpu_ids ||
+			    !cpu_online(target_cpu))
+				return -EINVAL;
+
+			cond_resched_tsk = kthread_create_on_cpu(
+				cond_resched_kthread_fn, NULL, target_cpu,
+				"klp_cond_resched/%u");
+			if (IS_ERR(cond_resched_tsk)) {
+				int ret = PTR_ERR(cond_resched_tsk);
+
+				cond_resched_tsk = NULL;
+				return ret;
+			}
+			wake_up_process(cond_resched_tsk);
+		}
+		wait_for_completion(&spinner_started);
+	}
+
+	proc_entry = proc_create("test_klp_cond_resched", 0600, NULL,
+				 &user_spin_ops);
+	if (!proc_entry) {
+		if (cond_resched_tsk) {
+			WRITE_ONCE(stop_spin, true);
+			kthread_stop(cond_resched_tsk);
+			cond_resched_tsk = NULL;
+		}
+		return -ENOMEM;
+	}
+
+	return 0;
+}
+
+static void __exit test_klp_cond_resched_exit(void)
+{
+	WRITE_ONCE(stop_spin, true);
+	if (cond_resched_tsk)
+		kthread_stop(cond_resched_tsk);
+	proc_remove(proc_entry);
+	pr_info("stopped\n");
+}
+
+module_init(test_klp_cond_resched_init);
+module_exit(test_klp_cond_resched_exit);
+MODULE_LICENSE("GPL");
+MODULE_DESCRIPTION("Livepatch test: CPU-bound cond_resched() and freezer transitions");
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

