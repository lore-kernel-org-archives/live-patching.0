Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304091;
	b=0rh1Zx/Sbzvy8ZGO/119EAptkDeY6OBphXwQtoozW/pd7tQU7koZIKc2mf1O7RRURzxG
	 eOnpOOAlgA0mUgk5I2963H4w9lF/qOPwCgKzWivSEpqE/7uhODW7qpwwxZq4H4d2rzb2K
	 bN98qlAj9MB2r+4bQ6g9w6O7N0blEYmKXQZqkd4t0LeAiXlmQJj3q6ZTGwzu4XmpPykmk
	 3OF7qiXFwC45EZJmxiK3aJEoMxcSFGPajfexxhQ/kfrKoo/ytkKwnRhRMncp6WuVlwuK7
	 V7xwClCqMpXd+MYyoPrGvIQQ5PS0FvsHzoC7I1Frap7JYlveuGGMr9mcXQmaGinykTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304091;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BpZNOZ7smLL7u84mcFyuwLRnFu5caLICiGKvLI1fJeA=;
	b=oXYvaYObBZPp5ipL3FVEY8HxUWE0WyDKlQCuCMCikN6paYdL2TT6mtZ/LDWflGPa4NtC
	 M/hbwoIaTjCjg58YUdssglTkrn16RG3b9o/xz6QClc0ixDIlJsJ4Vudnib5MGhpLBD/kD
	 0TegFemR5lm697GermNh+ocq5KMNBqDI6HIO7FHvFdtdm25zTa9OOb/dbt0ZzL2OauOtr
	 nyiw4gigB2LvOVDsYNJMcf2OxCOwxAy6EYsjfJcOljBzLaEaFP0f/k1JPHJH8kRsZGSST
	 oLImj2STSOsi5csvAq6e2C2d96uwKf/nOBzUiEIelcMox9MFuFrDn3nV4KIejyXL4DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7V+sBCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB51C606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 03:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7V+sBCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64A651F01564;
	Tue, 15 Dec 2026 03:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304090;
	bh=BpZNOZ7smLL7u84mcFyuwLRnFu5caLICiGKvLI1fJeA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I7V+sBCfBFcMdCbI4qpCJA2NMIfY2tfvxwsekGw9YVWk1yaQYScKDTsMcP7sSjtJt
	 35d2oCewctkN9+N684QGmeJ1lsPXdv5mpkgui/dSR34/OLPgeDs9STyg9T9PuJyErG
	 +F+leOjQa7qxEz6E5UWmIounYRHQBojY1nNx56rrtGCS9dANBJzuX/QPCcE7EUXqb1
	 E/XnMRxtoLfaqG4b3r589t5MwxgX3F/SP15phqmgqNMuNI3evgyXW3djtA/rDAFdsf
	 +WdNWfHAHsd3ZxERC/l4sdl/xx6ApJAmTMubm8qF0ejcEj5v7YSWeqNI5KHbpKE8Xw
	 Yr9ngnaZgn81g==
Message-ID: <sashiko-outbox-269903@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] livepatch: Allow user to specify functions to
 search for on a stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261215025125.3778187-2-song@kernel.org>
References: <20261215025125.3778187-1-song@kernel.org>
 <20261215025125.3778187-2-song@kernel.org>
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
Date: Tue, 15 Dec 2026 03:08:10 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] livepatch: klp_for_each_func_static() omits stack_only
  sentinel check
- [Medium] livepatch: klp_init_transition() skips prior stack_only funcs
  unless replace
- [Medium] livepatch: data race on stack_only func fields vs module
  coming/going
--

commit 60726b7a0760de50fb3526bacf0cab92b8911db3
Author: Miroslav Benes <mbenes@suse.cz>

livepatch: Allow user to specify functions to search for on a stack

This commit adds a stack_only flag to struct klp_func so a livepatch can
specify code ranges to check on task stacks during transitions without
patching them, and collects replaced patches' stack_only new_func ranges
during atomic replace transitions.

> diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
> index 517fe427ff92d..78987861ccc65 100644
> --- a/kernel/livepatch/core.c
> +++ b/kernel/livepatch/core.c

[ ... ]

> @@ -805,20 +831,30 @@ void klp_free_replaced_patches_async(struct klp_pat=
ch *new_patch)
> =20
>  static int klp_init_func(struct klp_object *obj, struct klp_func *func)
>  {
> -	/*
> -	 * NOPs get the address later. The patched module must be loaded,
> -	 * see klp_init_object_loaded().
> -	 */
> -	if (!func->new_func && !func->nop)
> -		return -EINVAL;
> +	if (func->stack_only) {
> +		/* Either of them may be missing, but not both. */
> +		if (!func->old_name && !func->new_func)
> +			return -EINVAL;
> +	} else {

[Severity: Medium]
Can a static { .stack_only =3D true } entry bypass this validation check?

klp_for_each_func_static() in include/linux/livepatch.h only tests
func->old_name || func->new_func || func->old_sympos.  An incomplete
stack_only entry with old_sympos =3D=3D 0 is treated as the array sentinel =
in
klp_init_patch_early(), silently dropping it and all subsequent entries in
obj->funcs while klp_enable_patch() succeeds.  Adding || func->stack_only
to klp_for_each_func_static() would prevent this.

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 2351a19ac2a9e..e68cfa5ac3f98 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c

[ ... ]

> @@ -272,12 +305,25 @@ static int klp_check_stack(struct task_struct *task=
, const char **oldname)
>  		klp_for_each_func(obj, func) {
>  			ret =3D klp_check_stack_func(func, entries, nr_entries);
>  			if (ret) {
> -				*oldname =3D func->old_name;
> +				*oldname =3D func->old_name ? : "stack_only function";
>  				return -EADDRINUSE;
>  			}
>  		}
>  	}
> =20
> +	if (klp_target_state !=3D KLP_TRANSITION_PATCHED)
> +		return 0;
> +
> +	for (i =3D 0; i < klp_nr_replaced_stack_only; i++) {
> +		func =3D klp_replaced_stack_only[i];
> +		ret =3D klp_check_stack_range((unsigned long)func->new_func,
> +					    func->new_size, entries, nr_entries);
> +		if (ret) {
> +			*oldname =3D func->old_name ? : "stack_only function";
> +			return -EADDRINUSE;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Is there a data race on func->new_size when a target module loads during an
atomic replace transition?

klp_find_replaced_stack_only() collects stack_only entries even for
unloaded target modules whose func->new_size is still 0.  While tasks
context-switch and run klp_check_stack() without klp_mutex, loading that
module populates func->new_size concurrently:

CPU0                              CPU1
__schedule()
  __klp_sched_try_switch()
    ...
      klp_check_stack()
                                  klp_module_coming()
                                    mutex_lock(&klp_mutex)
                                    klp_init_object_loaded()
                                      kallsyms_lookup_size_offset()
                                        /* writes func->new_size */
        read func->new_size  <-- data race

This can trigger KCSAN reports or cause a stale zero read to miss a stack
match.  Initializing func->new_size once in klp_init_func() for non-nop
new_func would avoid mutating it on module load.

A similar race affects stack_only functions of klp_transition_patch itself:
klp_patch_object() and klp_cleanup_module_patches_limited() skip ftrace
registration and unregistration for them, so klp_module_coming() and
klp_module_going() update obj->patched and func->old_func, func->old_size,
and func->new_size without synchronization against concurrent
__klp_sched_try_switch() -> klp_check_stack_func() readers.

[ ... ]

>  /*
>   * Initialize the global target patch state and all tasks to the initial=
 patch
>   * state, and initialize all function transition states to true in prepa=
ration
>   * for patching or unpatching.
>   */
> -void klp_init_transition(struct klp_patch *patch, int state)
> +int klp_init_transition(struct klp_patch *patch, int state)
>  {
>  	struct task_struct *g, *task;
>  	unsigned int cpu;
>  	struct klp_object *obj;
>  	struct klp_func *func;
>  	int initial_state =3D !state;
> +	int ret;
> =20
>  	WARN_ON_ONCE(klp_target_state !=3D KLP_TRANSITION_IDLE);
> =20
> +	if (patch->replace && state =3D=3D KLP_TRANSITION_PATCHED) {
> +		ret =3D klp_init_replaced_stack_only(patch);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Should prior enabled patches' stack_only new_func ranges also be checked
for non-replace stacked livepatches?

Suppose an active patch P1 patches parent() and registers a stack_only
new_func for its split .cold section, and a later non-replace patch P2
patches parent() and child2() with an ABI change.  Because stack_only
entries are not on ops->func_stack and P2's old_name only resolves symbols
in the base object, gating collection on patch->replace leaves P1's .cold
code unchecked.

A task sleeping in P1's .cold code can then transition to
KLP_TRANSITION_PATCHED, jump back into P1's parent(), and call P2's
child2() with the old ABI.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025125.3778=
187-1-song@kernel.org?part=3D1
