Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303754;
	b=3PMxy5tZ30CMQw0Ctb5nqkmQtHjRjIJHz6JQDkHNpRzrxLklkmKJVH5Kj7fVRAHapFXF
	 gs+c3P6G62PzHWC1pSrCeN34Xp4euCWiqk2CDtzlRSlGuS75XrQeCWXgwMpsARr9WuK9S
	 iVUjWUASivS5KtefZNu+dpftLn6ifoBn39J9PUnlqj2EVHcyGwdLOMCh1vwskH32VnpIa
	 fEQ9OAW/ZobUCRouDPsWU6NOcvgoLye1Zye+e73s8gagNUelBnWZkhTVhPTdMFB6XgGAc
	 g11E6+2INUAue8bzoMzcPA4aH0/+fMk6pWyVz61OlwtepZ/IpiJpZy6RMqLl5w02KZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303754;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=67M5wGLIuy0ucA/evoY1OWErzRGQ3USvHLy3QqzCias=;
	b=HmuJH7tPuwAsouE42yAhBEgMMlQcjkGNG7rDTrBzeLWL3GNsorT5Q25+f3aGx6SURbsi
	 XgRHFzHYwsp8/F0UyVqJvwzsA5nPZTxYaJh/F3YjV+uTJHiUeixozPVhSwe1OFxMZuZgP
	 08boZu3kM9CBBy8z9YsNaAjIYv2+Vg9vL26PSPRNo59MmM3+vUn75jKuckLpm9o3e+LbV
	 79YjeTlzay+T91Li5V7p+ldextC2McqyEckSvSng5I08UMivGjv+nZ9RyFPav0WeQMtfk
	 NBsp0D+NY3wto/xWOE5BdSrrBlqlOJ+M0Jd7FmnfkS6tx6HZwt++0xU1V3vgIIc+jvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIGmnKVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89AEF606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 03:02:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIGmnKVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08B01F00936;
	Tue, 15 Dec 2026 03:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303754;
	bh=67M5wGLIuy0ucA/evoY1OWErzRGQ3USvHLy3QqzCias=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hIGmnKVuIK7gBE3lTg1JPqmOtUTMKP58Q5yPrbCIlBt70AzdFM8zvAxx+MhjbscQN
	 +ScplvmQz11jpyqQeNGNjBo5pVcqbkzee/mFTZ7/ZRs7KZgDcssr9q1SdLfLh9l7ph
	 GdwB25oBHjdE/d3pzXNlhkVY2N7mENARF52fX+r/Sg9IYH2VnKGDF/PdAr4BTaZVWV
	 SmhLgu+aHbNauV+G3pkXhE9C+7KZYCZymIxCZ438K7RMzjVkyuPbFF6FFHOlwVcMSw
	 W3Uqdt9WhEvWS0ZdMUQ8wN8Fr+XXdLQZOm4L/9saN1Rq+VTi7G07hKHxCsauHN7vTj
	 r7bfF7zHX5QnA==
Message-ID: <sashiko-outbox-269877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/4] selftests/livepatch: Test of the API for
 specifying functions to search for on a stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261215025125.3778187-3-song@kernel.org>
References: <20261215025125.3778187-1-song@kernel.org>
 <20261215025125.3778187-3-song@kernel.org>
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
Date: Tue, 15 Dec 2026 03:02:33 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests/livepatch: test 3 fails to verify stack_only nop
  suppression
- [Medium] selftests/livepatch: work_started completed before
  child_function() runs
- [Medium] selftests/livepatch: missing flush_work() in init when
  !block_transition
- [Low] selftests/livepatch: indefinite TASK_UNINTERRUPTIBLE wait risks
  hung task
- [Low] selftests/livepatch: writable 0644 init-only module params read
  unlocked
--

commit 69404021b27937f17632402e330760a5415d4ba0
Author: Miroslav Benes <mbenes@suse.cz>

selftests/livepatch: Test of the API for specifying functions to search for=
 on a stack

This commit adds selftests and test modules for the livepatch stack_only
API, covering non-blocking transitions, transitions blocked by a function on
the stack, and atomic replace on top of a stack_only livepatch.

> diff --git a/tools/testing/selftests/livepatch/test-func-stack-only.sh b/=
tools/testing/selftests/livepatch/test-func-stack-only.sh
> new file mode 100755
> index 0000000000000..3d2613f75a476
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test-func-stack-only.sh

[ ... ]

> +# - load atomic replace live patch which patches a function in vmlinux. =
No nop
> +#   function should be created for stack_only functions
> +# - clean up afterwards
> +
> +start_test "atomic replace on top of a stack_only live patch"
> +
> +load_mod $MOD_TARGET
> +load_mod $MOD_TARGET_BUSY
> +load_lp $MOD_LIVEPATCH2
> +load_lp $MOD_REPLACE replace=3D1
> +disable_lp $MOD_REPLACE
> +unload_lp $MOD_REPLACE
> +unload_lp $MOD_LIVEPATCH2
> +unload_mod $MOD_TARGET_BUSY
> +unload_mod $MOD_TARGET

[Severity: Medium]
Does this test actually verify that no nop functions are created for
stack_only entries during atomic replace?

Both stack_only functions in test_klp_func_stack_only_demo2
(parent_function and busymod_work_func) are ordinary ftrace-patchable
functions, and neither is on a stack because both target modules are loaded
with block_transition=3D0.  If klp_add_object_nops() erroneously created nop
functions or a dynamic klp_object for them, ftrace patching would succeed
silently and klp_complete_transition() would call klp_discard_nops() to
unpatch and free them before load_lp returns.

Because the test only inspects dmesg via check_result(), it passes with
identical output even if the stack_only checks in klp_add_object_nops()
are removed.  Stalling the replace transition and verifying via sysfs that
those nop objects and functions do not exist under
$SYSFS_KLP_DIR/$MOD_REPLACE (or keeping a stack_only function on the stack
during replace) would catch regressions in nop suppression.

[ ... ]

> diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_func=
_stack_only_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp=
_func_stack_only_mod.c
> new file mode 100644
> index 0000000000000..0876c7bcc671d
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test_modules/test_klp_func_stack_=
only_mod.c

[ ... ]

> +/* Controls whether parent_function() waits for completion */
> +static bool block_transition;
> +module_param(block_transition, bool, 0644);
> +MODULE_PARM_DESC(block_transition, "block_transition (default=3Dfalse)");

[Severity: Low]
Should block_transition use 0444 instead of 0644?  load_module() exposes
sysfs parameters before running module_init(), so a concurrent sysfs write
via param_attr_store() causes a data race with the unlocked read in
parent_function(), and writing 0 at runtime cannot unblock
wait_for_completion(&finish).  The same applies to func_stack_only in
test_klp_func_stack_only_demo.c, which is only read during init.

[ ... ]

> +static void parent_function(struct work_struct *work)
> +{
> +	pr_info("%s enter\n", __func__);
> +
> +	complete(&work_started);
> +
> +	child_function();

[Severity: Medium]
Can completing work_started before calling child_function() cause flaky
failures in Tests 1 and 2?

Once work_started is completed, module init returns and the test script
immediately loads the livepatch module while child_function() has not yet
run:

insmod / script                 kworker (parent_function)
wait_for_completion(...)
                                complete(&work_started)
init() returns
load_lp / load_lp_nowait
  logs "% insmod ..."
                                child_function()  <-- logs after insmod

Because check_result() does an exact dmesg match, child_function logging
after the livepatch insmod fails the test.  In Test 1, the livepatch can
also redirect child_function() to livepatch_child_function() before the
kworker calls it.  Moving complete(&work_started) after child_function()
avoids both races.

> +	if (block_transition)
> +		wait_for_completion(&finish);
> +
> +	pr_info("%s exit\n", __func__);
> +}

[Severity: Low]
Can this indefinite wait_for_completion(&finish) on system_percpu_wq
trigger hung-task warnings if the test aborts early?

The cleanup trap in functions.sh only calls pop_config and does not unload
test_klp_func_stack_only_mod.  If the script exits via die() or a signal
while block_transition=3D1, the kworker stays in plain TASK_UNINTERRUPTIBLE
indefinitely, inflating load average and tripping CONFIG_DETECT_HUNG_TASK
(or panicking with kernel.hung_task_panic=3D1).  Queuing the work on
system_long_wq and using wait_for_completion_state(&finish, TASK_IDLE)
avoids hung-task detection and loadavg inflation.

[ ... ]

> +static int test_klp_func_stack_only_mod_init(void)
> +{
> +	pr_info("%s\n", __func__);
> +
> +	schedule_work(&work);
> +	wait_for_completion(&work_started);
> +
> +	return 0;
> +}

[Severity: Medium]
When block_transition is false, can returning from init without
flush_work(&work) race with Test 3?

Even if complete(&work_started) is moved after child_function(),
parent_function() still logs its exit message and returns asynchronously
after insmod completes:

insmod / script                 kworker (parent_function)
wait_for_completion(...)
                                complete(&work_started)
init() returns
insmod $MOD_TARGET_BUSY
  logs "% insmod ..."
                                pr_info("%s exit")  <-- logs after insmod

Because Test 3 expects parent_function exit strictly before the next
insmod in check_result(), this causes intermittent failures and can leave
parent_function() on the kworker stack when subsequent modules load.
Calling flush_work(&work) when !block_transition, as
test_klp_callbacks_busy_init() does, serializes the output and work
completion before init returns.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025125.3778=
187-1-song@kernel.org?part=3D2
