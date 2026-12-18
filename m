Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571585;
	b=gEXMsLeNCgNWCtofkz6bA24tTl1r60tcIIu0L4PqFvLVH1feYfJRBkRSzn03FACJazME
	 BQNu+GFTIo4LgHk5si+jU2fPRuj5EL9ZRs21uiQTzn0W7Qo7SLPdAoy9YKccva9k7JhUb
	 6qPreLyj0Rmr86nV+FbV4hgan4ltcjNJfIqRmuAkGXiPs5mO55W0TmXy5GNsyBNlmiktH
	 LPh2kNr6IbOV+zTvrYuUor1a5vib5PoSCJ9x5we+p/g4cQIGiww0SkvnbEgXdSkuXCEVk
	 q0waFrgPIUYf1SQICx9bdqVsAomTGadV/QDVtYglc8I6ASVDCOy2B+bYVAf9cU2GEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=r9iz48iT0iltT+Y4sbaiMG/qiECUJjFma/vOKXknoqE=;
	b=KlHqJSiScEQNIyr8RL7wTV2dFE2wvwnHMVIB7rCNVaUJ14r+KBeSBNr1QcEU/g3+1N2b
	 ymjk5+5FsFwj8LJHTbcWar44UZDHSTGSLDd0dbrCfuNcntYjxidSmDgPx95NmPY1Fgm/L
	 8iGL3LCVjmir0Vre5A+nMGiBi4S6wlJSRi/ije2hjwKZKPDkOylxtAbAaXIZrZUkJencH
	 bXgtscpCwIBhJqhpWB5bNJRYGciyQtVLr/ybRgWIT5zQsS80o9osN1eT6dq5Ic6pyw1UP
	 4IoCmWT4I0apVYirevtz+RmZaDyvtBJjvQIKNML+6s14yQeXK8ArNJkPxWn+bxmebiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfMTCpcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB8F606A31D
	for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 05:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mfMTCpcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9FF1F000D9;
	Fri, 18 Dec 2026 05:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571585;
	bh=r9iz48iT0iltT+Y4sbaiMG/qiECUJjFma/vOKXknoqE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mfMTCpcEducYrCuOR/t4ntOVydtdlR1zDH+WZfgqu3lEQnYmY0Ufpd3Y1fWz7NWCL
	 SlV11L3kKGeuM5m1MnoQvyJryF9BCiZn17F8jbiK4uWdaHmgl3fMkIlUrnUCo1UYVK
	 D5/JUPgk+yKLfHhDeU7hhgc/LikNTijYp/XfyImrDtgBYuIP+v+0EuLNalPMF8UGXV
	 THj2UkKOx5gXQOSSAKNsdX5zODfTYm//Lrs+i1EIlPXFI9Taa3GQukRa2JgTIHQ5vG
	 C9zxBVv6IJiFzGUmfeittxLxaZLenBeH3CsCfI0MUR6g60Q9FUwKbjH6SG40js0DWN
	 YFB34fjrAZASQ==
Message-ID: <sashiko-outbox-276765@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 5/5] selftests/livepatch: Test functions with .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261218050926.1846111-6-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
 <20261218050926.1846111-6-song@kernel.org>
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
Date: Fri, 18 Dec 2026 05:26:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/livepatch: load-time call_again=3D1 causes UAF on
  load failure
- [Medium] selftests/livepatch: toggling call_again deadlocks under
  mod->param_lock
- [Medium] selftests/livepatch: call_again sysfs write races with rmmod
  causing UAF/hang
- [Low] selftests/livepatch: test-cold.sh leaks workers and modules on
  error/signal
- [Low] selftests/livepatch: CONFIG_PROPELLER_CLANG overrides
  test_klp_cold.bb list
--

commit 0f590a8ac57604ce1de70d061836953afe090b1b
Author: Song Liu <song@kernel.org>

selftests/livepatch: Test functions with .cold parts

This commit adds a livepatch selftest and three test modules to verify
that livepatch transitions wait for tasks sleeping in calls made from
compiler-split .cold parts of original and replacement functions.

> diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testi=
ng/selftests/livepatch/test-cold.sh
> new file mode 100755
> index 0000000000000..87444d2692440
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test-cold.sh
> @@ -0,0 +1,372 @@

[ ... ]

> +function check_transition_blocked() {
> +	local transition=3D"$SYSFS_KLP_DIR/$1/transition"
> +	local i
> +
> +	for i in $(seq 30); do
> +		if [[ "$(cat "$transition" 2>/dev/null)" !=3D "1" ]]; then
> +			release_worker
> +			echo 0 > "/sys/module/$MOD_TARGET/parameters/call_again"
> +			die "transition finished while a task was sleeping in a .cold part"
> +		fi
> +		sleep .1
> +	done
> +}

[Severity: Low]
Can test-cold.sh leave kworkers spinning and test modules loaded if a test
fails or receives a signal?

setup_config() only installs a cleanup() trap that calls pop_config(), so
if load_lp_nowait() fails, a loop_until() times out, or SIGINT/SIGTERM
arrives while block_transition=3DY or call_again=3D1, the script exits with=
out
releasing the workers or unloading MOD_TARGET and the livepatch modules.
Even check_transition_blocked() leaves the modules loaded after calling
die().  Since test-cold.sh runs early in TEST_PROGS, leftover modules or a
stuck transition will break subsequent livepatch selftests in the same
run.  Extending cleanup() to clear both parameters and disable/unload any
loaded test modules would avoid this.

> diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/to=
ols/testing/selftests/livepatch/test_modules/Makefile
> index 6204332cad2e7..7b076b496c841 100644
> --- a/tools/testing/selftests/livepatch/test_modules/Makefile
> +++ b/tools/testing/selftests/livepatch/test_modules/Makefile

[ ... ]

> @@ -19,6 +22,19 @@ obj-m +=3D test_klp_atomic_replace.o \
>  	test_klp_state3.o \
>  	test_klp_syscall.o
> =20
> +# Clang only splits functions when it has a profile.  Give it a list that
> +# moves all but the entry block of the test functions into a .cold part.
> +# With LTO, the code would be generated at link time, without the list.
> +ifdef CONFIG_CC_IS_CLANG
> +CFLAGS_COLD :=3D $(call cc-option,-fbasic-block-sections=3Dlist=3D$(TEST=
MODS_DIR)/test_klp_cold.bb)
> +ifneq ($(CFLAGS_COLD),)
> +CFLAGS_test_klp_cold_mod.o +=3D $(CFLAGS_COLD)
> +CFLAGS_test_klp_cold_patch.o +=3D $(CFLAGS_COLD)
> +CFLAGS_REMOVE_test_klp_cold_mod.o +=3D $(CC_FLAGS_LTO)
> +CFLAGS_REMOVE_test_klp_cold_patch.o +=3D $(CC_FLAGS_LTO)
> +endif
> +endif

[Severity: Low]
Does CONFIG_PROPELLER_CLANG override CFLAGS_COLD here?

In scripts/Makefile.lib, _c_flags appends CFLAGS_PROPELLER_CLANG after
CFLAGS_$(target-stem).o for module objects.  When
CLANG_PROPELLER_PROFILE_PREFIX is set (or on Clang 19 without a prefix),
scripts/Makefile.propeller sets CFLAGS_PROPELLER_CLANG to a competing
-fbasic-block-sections=3D option.  Since Clang applies last-option-wins for
-fbasic-block-sections=3D, test_klp_cold.bb is ignored, no .cold parts are
emitted, and test-cold.sh skips on Propeller-enabled Clang builds.

> diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold=
_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
> new file mode 100644
> index 0000000000000..d0fa72ae636b8
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
> @@ -0,0 +1,144 @@

[ ... ]

> +static bool call_again;
> +
> +static int call_again_set(const char *val, const struct kernel_param *kp)
> +{
> +	bool again =3D READ_ONCE(call_again);
> +	int ret;
> +
> +	ret =3D param_set_bool(val, kp);
> +	if (ret || again || !READ_ONCE(call_again))
> +		return ret;
> +
> +	reinit_completion(&test_klp_cold_again_started);
> +	schedule_work(&work_again);
> +	/* Return once the worker is in the .cold part. */
> +	wait_for_completion(&test_klp_cold_again_started);
> +
> +	return 0;
> +}

[Severity: Medium]
Can toggling call_again from 1 to 0 and back to 1 within 20 ms deadlock
under mod->param_lock?

Clearing call_again returns without calling flush_work(&work_again), so
work_again can still be sleeping in msleep(20) when a second write of 1
arrives:

sysfs writer                      kworker (work_again)
echo 1 > call_again
  schedule_work(&work_again)
                                  test_klp_cold_wait()
                                    complete(...)
                                    msleep(20)
echo 0 > call_again
  call_again =3D false
  return 0  /* no flush_work() */
echo 1 > call_again
  kernel_param_lock(mod)
  call_again =3D true
  reinit_completion(...)
  schedule_work(&work_again)
  wait_for_completion(...)  <-- blocks forever
                                  wakes, sees call_again =3D=3D true
                                  msleep(20)  /* loops forever */

Because system_percpu_wq will not run a second instance of work_again
while the first is still active, complete() is never called.  Since
param_attr_store() holds mod->param_lock across call_again_set(), no
later write of 0 to call_again (or read/write of block_transition) can
proceed.  Flushing work_again when call_again transitions from true to
false avoids this.

> +static const struct kernel_param_ops call_again_ops =3D {
> +	.set =3D call_again_set,
> +	.get =3D param_get_bool,
> +};
> +module_param_cb(call_again, &call_again_ops, &call_again, 0644);

[Severity: Medium]
Can passing call_again=3D1 at insmod time cause a use-after-free if module
loading fails?

In load_module(), parse_args() invokes call_again_set() before validating
remaining arguments or calling mod->init().  If a later argument is
invalid (for example, insmod test_klp_cold_mod.ko call_again=3D1 bogus=3D1),
load_module() jumps to coming_cleanup without calling
test_klp_cold_mod_exit(), module_destroy_params() is a no-op because
call_again_ops has no .free callback, and module_deallocate() frees the
module while work_again is still looping in test_klp_cold_wait().  Adding
a .free callback to clear call_again and flush work_again (or rejecting
load-time activation) would prevent this.

[ ... ]

> +static void test_klp_cold_mod_exit(void)
> +{
> +	WRITE_ONCE(block_transition, false);
> +	WRITE_ONCE(call_again, false);
> +	flush_work(&work);
> +	flush_work(&work_again);
> +	pr_info("%s\n", __func__);
> +}

[Severity: Medium]
Can a concurrent sysfs write to call_again race with rmmod and cause a
use-after-free or an unload hang?

delete_module() runs test_klp_cold_mod_exit() before free_module() calls
mod_sysfs_teardown(), and module_attr_store() does not take a module
reference or check MODULE_STATE_GOING:

CPU0 (rmmod)                      CPU1 (sysfs write)
delete_module()
  test_klp_cold_mod_exit()
    call_again =3D false
    flush_work(&work_again)
                                  param_attr_store() -> call_again_set()
                                    call_again =3D true
                                    schedule_work(&work_again)
                                    wait_for_completion(...)
                                    return 0
  free_module()
    mod_sysfs_teardown()
    module_deallocate()
                                  kworker: test_klp_cold_wait()
                                    READ_ONCE(*block)  <-- use-after-free

If the write of 1 instead lands between WRITE_ONCE(call_again, false) and
flush_work(&work_again), flush_work() blocks rmmod forever.  Setting an
exiting flag under kernel_param_lock(THIS_MODULE) that call_again_set()
checks (or using disable_work_sync(&work_again) with that check) would
close both windows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218050926.1846=
111-1-song@kernel.org?part=3D5
