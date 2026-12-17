Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478995;
	b=WF4RPFOPiFqrNQOiqkTMCA9DB2pU6Z4ToTLErxD2J8qIIYYtL8qnaghkYEu9HubXVgH0
	 qgsFhWSqB2z+MYsLI8H8YA1K0BLL83rp4v2IZJWp7mcDEcnjWH6CYF97YGQa/vxIUA23h
	 +jylXMrKZO8fmazjn5Pme/n/R84qm4rDTzlm3he8tprxJIhQmV0osjDUiZZNH9E5RKHG6
	 ii2apIpIcBZs98r/0AH6b1Tri7VBm6vn7Xb6fp2bb2AjdLVMjaEDH7VbbDWcjm75Tnith
	 iK8pI/EmvuBik5WZA+Y1swU5F34Id1GoT3P0Z9cOFHTzVyQx/2QHbcOlMFfHmG3GkOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478995;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2S+qQSsA1lMBcwfhz4GMuImGq0nNLCDbtIzipK1VkDg=;
	b=Xys6fyPV1JFsrHiCq8bn34zAspmLruLoaiRY1BU89IF6/8kYzwV6erB9+u4zA+7TfSbT
	 m6ZHmUnJD1CXyqBxXxyY2bQ7gKRKT1bnjDoTinZKIiEyoZzcq1d5TH86hmLO6NzI9UZ+I
	 HfJB3aoWkoTrXqrt1wFw3xbp3GJx0XQCtcLT7GxJyDd9u5P1N4+rIlul2U6Sd/gl384vT
	 VmIZ5ppcMRGL0gl/xvgenK9XXkd3Pd4wSuD0V+e27wSRlHQgeYVfwGUqKfReIGSp1fer/
	 lMR5/kf8zXT7r4SxFYaa1/FDPk+5HDi3ooQrsxY7DmDJTsc4K9Mg35H5GR4+AKIfAMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhEcXkvc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0DA1606A31D;
	Thu, 17 Dec 2026 03:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhEcXkvc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B8461F00936;
	Thu, 17 Dec 2026 03:43:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478995;
	bh=2S+qQSsA1lMBcwfhz4GMuImGq0nNLCDbtIzipK1VkDg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZhEcXkvcuTyFP8C+SFSulkEd5MCM17v+nP7UWJfvL0oYjIOsHdEeauHf3N3GJ++cf
	 btkWnZLWAuNeSPZQYI/kGR2tV26PQ3Dyxs+5O4KQhmJ59KTsFQz6x/pqizB5sIzYqa
	 bGdD7I9xeI1UEvgRFHmOuD1qYZTWj3VTeB7vlnzU6mhe/8t8iKuqEKb1FNKW8YhRvn
	 yXjtrTbDbv93hEum1RoC8181Urkst5RxHexufXdCW6MHqmDpfky/5upzi28l6+7uZj
	 SsFNQxjjRoVAtvfe/5piwtLS5fEYV5zu7l7YL8gl33D0QVSoMBwzEAVrHlIe6n1CRj
	 VTj3AVrQW8bWw==
Message-ID: <sashiko-outbox-274417@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 5/5] selftests/livepatch: Add cond_resched() and
 freezer transition tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dylan Hatch" <dylanbhatch@google.com>, "Josh Poimboeuf" <jpoimboe@kernel.org>, "Miroslav
 Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Song
 Liu" <song@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Shuah
 Khan" <shuah@kernel.org>, "Rafael J . Wysocki" <rafael@kernel.org>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Sebastian
 Andrzej Siewior" <bigeasy@linutronix.de>, "Thomas Gleixner" <tglx@kernel.org>, "Clark
 Williams" <clrkwllms@kernel.org>, "Pavel Machek" <pavel@kernel.org>, "Len
 Brown" <lenb@kernel.org>, "Jiri Kosina" <jikos@kernel.org>, "Ian Rogers" <irogers@google.com>, live-patching@vger.kernel.org, linux-rt-devel@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261217032833.1541166-6-dylanbhatch@google.com>
References: <20261217032833.1541166-1-dylanbhatch@google.com>
 <20261217032833.1541166-6-dylanbhatch@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 03:43:14 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] selftests/livepatch: test-cond-resched.sh fails without
  exception unwinding
- [Medium] selftests/livepatch: nohz_full TARGET_CPU triggers early RCU
  FQS resched
- [Low] selftests/livepatch: armed signal traps can skip global cleanup
  restoration
--

commit 17496d7cd4b338ed37c3351be765e46c06e746fb
Author: Dylan Hatch <dylanbhatch@google.com>

selftests/livepatch: Add cond_resched() and freezer transition tests

This commit adds a livepatch kselftest script (test-cond-resched.sh) and
helper module (test_klp_cond_resched) to test livepatch transitions while
CPU-bound kthreads or user tasks spin in cond_resched() or freezer loops.

> diff --git a/tools/testing/selftests/livepatch/Makefile b/tools/testing/s=
elftests/livepatch/Makefile
> index a080eb54a215d..14741d8da4209 100644
> --- a/tools/testing/selftests/livepatch/Makefile
> +++ b/tools/testing/selftests/livepatch/Makefile
> @@ -11,7 +11,8 @@ TEST_PROGS :=3D \
>  	test-ftrace.sh \
>  	test-sysfs.sh \
>  	test-syscall.sh \
> -	test-kprobe.sh
> +	test-kprobe.sh \
> +	test-cond-resched.sh

[Severity: Medium]
Will adding test-cond-resched.sh to TEST_PROGS break make run_tests on
supported livepatch targets that cannot reliably unwind across in-kernel
exception frames?

Every livepatch architecture enables CONFIG_PREEMPTION=3Dy by default via
PREEMPT_DYNAMIC, so _cond_resched() is a no-op and the kthread and
usertask subtests enter __schedule() via preempt_schedule_irq().

Because arch_stack_walk_reliable() rejects in-kernel pt_regs frames on
arm64, powerpc, s390, and x86 with CONFIG_FRAME_POINTER=3Dy, load_lp times
out after 60 seconds and exits 1 instead of skipping.

CONFIG_LIVEPATCH also does not depend on CONFIG_HAVE_RELIABLE_STACKTRACE;
when it is disabled, klp_start_transition() skips klp_resched_enable() and
all four subtests time out.  Skipping unsupported configs with a reason,
or splitting the freezer and cond_resched subtests, would avoid failures.

> diff --git a/tools/testing/selftests/livepatch/test-cond-resched.sh b/too=
ls/testing/selftests/livepatch/test-cond-resched.sh
> new file mode 100755
> index 0000000000000..9b06bc5aadb9c
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test-cond-resched.sh

[ ... ]

> +	for ((i =3D ${#USABLE_CPUS[@]} - 1; i >=3D 0; i--)); do
> +		c=3D${USABLE_CPUS[$i]}
> +		if [[ "$c" !=3D "$RUNNER_CPU" ]]; then
> +			if [[ -z "$TARGET_CPU" || -z "${IS_HK[$c]:-}" ]]; then
> +				TARGET_CPU=3D$c
> +			fi
> +			[[ -z "${IS_HK[$c]:-}" ]] && break
> +		fi
> +	done

[Severity: Medium]
Can preferring a non-housekeeping CPU as TARGET_CPU cause the kthread and
usertask subtests to fail check_result on nohz_full systems?

Every CPU excluded from /sys/devices/system/cpu/housekeeping is configured
as a tick_nohz_full_cpu() by housekeeping_setup() -> tick_nohz_full_setup().
While the spinner runs in-kernel on TARGET_CPU, an RCU FQS scan triggers
rcu_watching_snap_recheck():

kernel/rcu/tree.c:rcu_watching_snap_recheck() {
    ...
	if (tick_nohz_full_cpu(rdp->cpu) &&
	    (time_after(jiffies, READ_ONCE(rdp->last_fqs_resched) + jtsq * 3) ||
	     rcu_state.cbovld)) {
		WRITE_ONCE(rdp->rcu_urgent_qs, true);
		WRITE_ONCE(rdp->last_fqs_resched, jiffies);
		ret =3D -1;
	}
    ...
}

After jtsq * 3 (~300 ms), force_qs_rnp() calls resched_cpu(TARGET_CPU),
transitioning the spinner via __schedule() -> klp_sched_try_switch() well
before SIGNALS_TIMEOUT (15s).  klp_send_signals() never logs "livepatch:
signaling remaining tasks", so check_result fails.

[ ... ]

> +	if [[ -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]; then
> +		echo 0 > "$SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled" 2>/dev/null || true
> +		loop_until '[[ ! -e "$SYSFS_KLP_DIR/$MOD_LIVEPATCH" ]]' || true
> +	fi
> +	if [[ -e "/sys/module/$MOD_LIVEPATCH" ]]; then
> +		loop_until '[[ ! -e "/sys/module/$MOD_LIVEPATCH" ||
> +			       $(cat "/sys/module/$MOD_LIVEPATCH/refcnt") =3D=3D "0" ]]' || t=
rue
> +		rmmod $MOD_LIVEPATCH 2>/dev/null || true
> +	fi
> +	if [[ "$ENABLED_OPID" -eq 1 ]]; then
> +		echo "!sched:opid" >> "$RV_DIR/enabled_monitors" 2>/dev/null || true
> +	fi
> +	if [[ "$CHANGED_OPID_REACTOR" -eq 1 && -n "$ORIG_OPID_REACTOR" ]]; then
> +		echo "$ORIG_OPID_REACTOR" \
> +			> "$RV_DIR/monitors/sched/opid/reactors" 2>/dev/null || true
> +	fi
> +	if [[ -n "$ORIG_WQ_WATCHDOG" && "$ORIG_WQ_WATCHDOG" !=3D "0" ]]; then
> +		echo "$ORIG_WQ_WATCHDOG" > "$WQ_WATCHDOG_FILE" 2>/dev/null || true
> +	fi
> +	if [[ -n "$ORIG_WATCHDOG" && "$ORIG_WATCHDOG" !=3D "0" ]]; then
> +		sysctl -q kernel.watchdog=3D"$ORIG_WATCHDOG" 2>/dev/null || true
> +	fi
> +	echo "$ORIG_FAIR_RUNTIME" > "$FAIR_RUNTIME_FILE" 2>/dev/null || true
> +	sysctl -q kernel.sched_rt_runtime_us=3D"$ORIG_RT_RUNTIME" 2>/dev/null |=
| true
> +	cleanup
> +}
> +trap cleanup_cond_resched EXIT
> +trap 'exit 130' INT
> +trap 'exit 143' TERM
> +trap 'exit 129' HUP

[Severity: Low]
Can leaving the INT, TERM, and HUP traps armed during cleanup_cond_resched()
skip restoring the global scheduler and watchdog settings?

cleanup_cond_resched() runs up to two loop_until waits (120 seconds total)
for MOD_LIVEPATCH teardown before restoring kernel.sched_rt_runtime_us,
fair_server runtime, the lockup and workqueue watchdogs, and the RV
monitor.

If a second signal arrives during those waits, bash invokes the armed exit
trap inside the EXIT handler and aborts cleanup without re-running EXIT,
leaving the host with watchdogs and throttling disabled.

Disarming those traps at the start of cleanup_cond_resched() (trap '' INT
TERM HUP) and restoring the global knobs right after stopping the spinners
and unloading MOD_RESCHED would avoid leaving the host degraded.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217032833.1541=
166-1-dylanbhatch@google.com?part=3D5
