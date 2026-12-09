Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849785;
	b=1klP+uW6dqNZiuGyR0smm7vSQvvbD/Cnmm3dV2yRJJPgBqCkoZm1SGbtQ/X9IiOgFB9/
	 XZ6pT1r4LoGpxwm/eaNEADM5tD08ABa99YmE+X2A+//EQOz/0EQ/qRGMM8FrFwH9crJLZ
	 th88hzVDyolt9M7OGOiiuKMZ7XWG3SIYmsyyQ0XJ6y/utNb0ty7tAsKuoskUgSkYX/bjf
	 6WzE+2RcB44sinJlr2Nlu2v2a+qWYkOoZa0bJmcO4SmBkbWRkwzPUTLG9djrOG7u+78u8
	 2vLEtkjCWsqao67mSSvqBkJPt+UPVzPn3OY98HRxNIy7h3VleGgoxIOZac0y44xcO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZnPI6d17bAPiJAX9XznOGhuNNmAOU276PT5cNH4WVaE=;
	b=tg8DTwlX3sAIyBarRCXNM2xYTCn1ROFdMOljOm7hXPtxiOqqbzCW1Hobu4KO25uxQtKw
	 50lqn0cGCvSCDivWG250Ri8Kxfhdyrb2vh00qfW0bAa71alJPlD3WtPBQsnotAteSaLVr
	 rgu7KEKDAvgmKZH5if1E2wpuYATeQ5nf1lBvMY7LeH/lw2ShrVM+nsc9ftf3Fc4lsq7gt
	 5hpSjCcVOSuMCBQUCqmO2hH1IkJuwY+kUfCyHEw5FebEGso1M/dq6O+nmXb5WWAUeOLiy
	 LU9q5OPBCGIM/zbDE14HSQydBInebOmp159G4eYMF88SlPaEUzGoxreVy2ASEOH34cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/lbdpRz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F29CC606A31D
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 20:56:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/lbdpRz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656761F00A04;
	Wed,  9 Dec 2026 20:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849784;
	bh=ZnPI6d17bAPiJAX9XznOGhuNNmAOU276PT5cNH4WVaE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/lbdpRzKRT6T0/pPESGtPHh43N5CmT7L9kcZH7FfEpB4SInx+iKdqyVDiqcT3KMc
	 Vv+0IHDXAz3JKg8jVTt+2BihuIhRdDiD5cqto8O17fRFZtINhpLdwXkYtJOejM2WFt
	 +e/cpETpJG5iwzGZ3YW+uHyrrykvFkQ+T0HCHpsUBz4OksLAlCFua7yP5R2kJk8mOh
	 TGPGLhrMLVc2TvR+KTYeBdB3d3HXtkm36CHuxLeium3Db096MEosXFUM41+qAVo3i5
	 oytCbdqV9Kegyd9m5SkCtf3b7EgQlIe9DWBrO0v7EX4qMc5T4N4/WuMkoevbDp43TL
	 8sZ4yMtKI/UnQ==
Message-ID: <sashiko-outbox-259676@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] livepatch: Check split-off parts of functions in
 the stack check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, "Dylan
 Hatch" <dylanbhatch@google.com>, "Andrew Morton" <akpm@linux-foundation.org>
In-Reply-To: <20261209203906.800579-3-song@kernel.org>
References: <20261209203906.800579-1-song@kernel.org>
 <20261209203906.800579-3-song@kernel.org>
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
Date: Wed, 09 Dec 2026 20:56:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] livepatch: klp_find_parts() records freed or non-core module
  init symbols
- [Medium] livepatch: klp_find_parts() uses high-order kcalloc() for
  walk.targets
- [Medium] livepatch: klp_find_parts() repeats linear module kallsyms
  scans per part
- [Medium] livepatch: rcu_dereference_sched() in klp_check_stack_func()
  fails on RT
- [Low] livepatch: missing Fixes trailer for split-part stack check bug
  fix
--

commit 2e0920659ca8a888bf68731763b766a7a69771fd
Author: Song Liu <song@kernel.org>

> livepatch: Check split-off parts of functions in the stack check
>
> Compilers can move some of a function's code into separate symbols:
>
>  - With CONFIG_AUTOFDO_CLANG=3Dy, Clang's machine function splitter
>    (-fsplit-machine-functions, or the corresponding linker option with
>    ThinLTO) moves the blocks that the AutoFDO profile says are cold into
>    "<func>.cold".
>
>  - With CONFIG_PROPELLER_CLANG=3Dy, Clang's basic block sections put the
>    clusters of blocks after the first one into "<func>.__part.<N>", and
>    the blocks that the Propeller profile doesn't list into
>    "<func>.cold".  Since commit 2566fa7b2f24 ("kconfig: Remove the
>    architecture specific config for Propeller"), this isn't limited to
>    x86 anymore.
>
>  - On x86, GCC moves the blocks it predicts never run, such as ones that
>    call a __cold function, into "<func>.cold", or "<func>.cold.<N>"
>    with GCC 8.  An x86_64 defconfig kernel built with GCC 15 has
>    thousands of them.
>
> The function enters these parts with a jump, not a call.  When a task
> sleeps in a call made from one of them, or is preempted there, no return
> address on its stack points into <func> itself.
>
> klp_check_stack_func() only checks [func, func + size), and the size
> from kallsyms covers the first part only, so the stack check misses such
> a task:
>
>  - When patching, a task in a part of the old function is switched even
>    though it is still running the old function.  It finishes the old
>    code after it was marked patched.
>
>  - When disabling a livepatch, or replacing it atomically, a task in a
>    part of the new function, in the livepatch module, is switched.  The
>    transition completes, the livepatch module can be removed, and the
>    task later returns into freed memory.
>
> When the object is loaded, record the address and size of every part
> of the old functions.  Do the same for the new functions, by their own
> symbol names, in the object they live in, normally the livepatch module.
> Check those ranges in klp_check_stack_func() as well.
>
> The parts can't be looked up one name at a time, because Propeller skips
> the numbers of clusters that end up empty.  In vmlinux, list the symbols
> that start with "<func>." with kallsyms_on_each_prefix_symbol(), which
> doesn't have to expand every symbol name.  A module's symbols aren't
> sorted by name, so walk them, once for all the functions in the module.
>
> Kallsyms doesn't say which function a part belongs to, so when a static
> function name isn't unique within the object, record the parts of every
> function with that name.  That can make a transition wait longer than
> needed, but it never misses a task.
>
> __klp_sched_try_switch() runs the stack check without klp_mutex, and a
> patched module can be removed during a transition, which frees its
> ranges.  So keep the ranges of each function in a single struct
> klp_parts, published with rcu_assign_pointer().  The stack check runs
> with preemption disabled and reads it with rcu_dereference_sched(), and
> the struct is freed with kfree_rcu().
>
> The ranges are freed together with the rest of what
> klp_init_object_loaded() sets up, in klp_free_object_loaded().  When
> klp_module_coming() fails, call klp_free_object_loaded() for the object
> that failed as well, instead of only clearing obj->mod, so that they
> don't leak.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Song Liu <song@kernel.org>

[Severity: Low]
This fixes a livepatch consistency and module-unload use-after-free bug in
klp_check_stack_func().  Should this include:

  Fixes: d83a7cb375ee ("livepatch: change to a per-task consistency model")

> diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
> index 517fe427ff92d..533abccdbf2ac 100644
> --- a/kernel/livepatch/core.c
> +++ b/kernel/livepatch/core.c
> @@ -193,6 +194,260 @@ static int klp_find_object_symbol(const char *objna=
me, const char *name,

[ ... ]

> +static int klp_find_parts(struct klp_object *obj)
> +{
> +	struct klp_parts_walk walk =3D {};
> +	struct klp_parts_target *t;
> +	char name[KSYM_NAME_LEN];
> +	struct klp_func *func;
> +	unsigned int i, j;
> +	char *modname;
> +	int ret =3D 0;
> +
> +	klp_for_each_func(obj, func)
> +		walk.nr +=3D 2;
> +
> +	walk.targets =3D kcalloc(walk.nr, sizeof(*walk.targets), GFP_KERNEL);
> +	if (!walk.targets)
> +		return -ENOMEM;

[Severity: Medium]
Can this kcalloc() turn into a high-order allocation under klp_mutex?

On 64-bit kernels, struct klp_parts_target is 56 bytes and walk.nr is
twice the function count, so an object with 293 or more functions (such as
a large cumulative atomic-replace vmlinux patch) exceeds the 32 KiB
PAGE_ALLOC_COSTLY_ORDER threshold.  That risks compaction stalls while
holding klp_mutex or spurious -ENOMEM failures on fragmented systems.
Since walk.targets is a temporary scratch buffer, kvcalloc() and kvfree()
would avoid physically contiguous allocations.

[ ... ]

> +		} else if (!t->walked) {
> +			walk.objname =3D t->objname;
> +			module_kallsyms_on_each_symbol(walk.objname,
> +						       klp_module_parts_callback,
> +						       &walk);
> +			ret =3D walk.ret;

[Severity: Medium]
Can module_kallsyms_on_each_symbol() record freed or non-core
MOD_INIT_TEXT symbols here?

Because is_core_symbol() unconditionally returns true for livepatch
modules, patch->mod->core_kallsyms retains MOD_INIT_TEXT symbols even
after do_init_module() frees init memory and removes it from mod_tree.  If
a livepatch module has a static __init function sharing the name of a
replacement function with a split-off part, a later klp_module_coming()
passes that freed address to kallsyms_lookup_size_offset() below, fails
with -ENOENT, and refuses to load the module.

Similarly, while a module is still in MODULE_STATE_COMING, matching
.init.text parts succeed in kallsyms_lookup_size_offset() and stay cached
in old_parts or new_parts after do_init_module() frees and recycles that
memory, which can falsely stall transitions if the address is reused.

> +
> +			for (j =3D i; j < walk.nr; j++) {
> +				if (klp_same_object(walk.targets[j].objname,
> +						    walk.objname))
> +					walk.targets[j].walked =3D true;
> +			}
> +		}
> +		if (ret)
> +			goto out;
> +	}
> +
> +	for (i =3D 0; i < walk.nr; i++) {
> +		t =3D &walk.targets[i];
> +
> +		for (j =3D 0; t->parts && j < t->parts->nr; j++) {
> +			if (!kallsyms_lookup_size_offset(t->parts->part[j].addr,
> +							 &t->parts->part[j].size,
> +							 NULL)) {
> +				pr_err("kallsyms size lookup failed for a part of '%s'\n",
> +				       t->name);
> +				ret =3D -ENOENT;
> +				goto out;
> +			}
> +		}
> +	}

[Severity: Medium]
Does this loop defeat the single-pass module walk for split-off parts in
modules?

For every module part, kallsyms_lookup_size_offset() calls
module_address_lookup() -> find_kallsyms_symbol(), which linearly scans
the module's unsorted symbol table once per part.  Earlier in
klp_find_parts(), kallsyms_lookup() on func->new_func also repeats the
linear scan of patch->mod that klp_init_object_loaded() just did for
func->new_size, and livepatch modules retain all ELF symbols in
core_kallsyms.  Together these add O((F + P_mod) * S_mod) scans under
klp_mutex, blocking concurrent module loads/unloads and livepatch sysfs
operations.

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 2351a19ac2a9e..0c9ae1b13963a 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -206,6 +222,7 @@ static int klp_check_stack_func(struct klp_func *func=
, unsigned long *entries,
>  				unsigned int nr_entries)
>  {
>  	unsigned long func_addr, func_size, address;
> +	struct klp_parts *parts;
>  	struct klp_ops *ops;
>  	int i;
> =20
> @@ -216,6 +233,7 @@ static int klp_check_stack_func(struct klp_func *func=
, unsigned long *entries,
>  		  */
>  		func_addr =3D (unsigned long)func->new_func;
>  		func_size =3D func->new_size;
> +		parts =3D rcu_dereference_sched(func->new_parts);
>  	} else {
>  		/*
>  		 * Check for the to-be-patched function
> @@ -227,6 +245,7 @@ static int klp_check_stack_func(struct klp_func *func=
, unsigned long *entries,
>  			/* original function */
>  			func_addr =3D (unsigned long)func->old_func;
>  			func_size =3D func->old_size;
> +			parts =3D rcu_dereference_sched(func->old_parts);
>  		} else {
>  			/* previously patched function */
>  			struct klp_func *prev;
> @@ -234,6 +253,7 @@ static int klp_check_stack_func(struct klp_func *func=
, unsigned long *entries,
>  			prev =3D list_next_entry(func, stack_node);
>  			func_addr =3D (unsigned long)prev->new_func;
>  			func_size =3D prev->new_size;
> +			parts =3D rcu_dereference_sched(prev->new_parts);
>  		}
>  	}

[Severity: Medium]
Can these rcu_dereference_sched() calls trigger a PROVE_RCU warning on
CONFIG_PREEMPT_RT?

On PREEMPT_RT, klp_try_complete_transition() holds
read_lock(&tasklist_lock), which maps to rt_read_lock() and acquires
rcu_read_lock() and migrate_disable() without disabling preemption.  When
task =3D=3D current, klp_try_switch_task() calls
klp_check_and_switch_task(current, ...) directly instead of via
task_call_func(), so klp_check_stack_func() runs preemptibly and fails the
rcu_read_lock_sched_held() check (panicking under panic_on_warn).  Using
rcu_dereference_sched_check() with lockdep_is_held(&klp_mutex) or
disabling preemption around the current-task check would avoid the
warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209203906.8005=
79-1-song@kernel.org?part=3D2
