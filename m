Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796694844;
	b=o3A1kzPIFgvDYmXFGkegv/0LjRjupwm//vGh9Op5Q0vfCrIcIVm021LxCZMN9rLfXBpS
	 IGkHozKhnW5Ed2y9jbXqLnFn+Va9CxOhDB1ZtQ8G4MH2cPde/eACOsjuPNkW2olkUZjf7
	 2pKh1SWV2JXpzanIr5ftQdnCPhny7gM1VJQ4iRzQeUVCYIQ5AWr6McwnwJ0EJvUe9NwNh
	 c0L6iOvEqYoEC1reu8K07OGVGRPhcVwl+ir2XWWuqh/RZ4qYOH9g+cmQCXL0BkRSBOcX6
	 Jw83suL1sPW516wjRxxEogk8uQ7NP3TQD3fB2RR41PcsD2WarwoE4cgp9qV8idty8Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xcioO5WjNDfJR9ow05CtQcFS8WE78+xVbJN5o7iFNBU=;
	b=drgiPTd3dpBWhPDb2ltr/UNK4dE/AJmwh5Pd2F++J2HaScXxRVweG44VJ6FkPN5BDLMT
	 zKBHx6go2/H5CbZhpklzsHTVoroUBp1T0ELMJbfwyh2ip2lkdGl6EThmifZblYEo3Nr7+
	 VFbF6oM/wFWW/wB+BIx5CjxkFn005kUukKoFMHm07HOlWNT1AlfMfDR0bqK7OVtmjcScI
	 7onakkEFi9VyjBthbEwIW6f5rMCcY5/cwKtbmxHhShDq1f0mDVE4dEnV2SVhz4n7OJlUe
	 XMCXzip7vF2EIcWrvKf/RffnF+qEFtB3fAR7ZCGAWwcyQYclUrmOEqYwmCUKxhgsdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zec8fOQC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1257A606A32D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 01:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zec8fOQC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA2A61F00936;
	Tue,  8 Dec 2026 01:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796694843;
	bh=xcioO5WjNDfJR9ow05CtQcFS8WE78+xVbJN5o7iFNBU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zec8fOQCYACNFaN0ISt798+yoqIWXDWUQQ2wICuIOarZPZCBy/a7XsXohm6iScRrL
	 QutSE0azb82fqo7H5xSL02o5dcKY4B8+dD6zP7UKgb3hbuN8cC9aL7hvBPsKzQ8z0c
	 6GI0SfB8HFfTic9Y+7w1PVT45RMdpXPUgJUs5fA/FkJbelM5QvuWVy8exMOrn3nq3v
	 AmimMk9MAk4vIyBn2xoIrN6m8EyqrlD/HTrDYQCmV7q20QyXDPPOKpmyr0NUpuy158
	 j/FZubIZ2L3puRYua6dlATTAzTiWv+EJO2Uh7dXcr1vwgRCUh7gPSsX7Urs0ZUD9Iy
	 8FAu8teYylIAw==
Message-ID: <sashiko-outbox-255576@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] livepatch: Check .cold parts of functions in the
 stack check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com
In-Reply-To: <20261208012153.999193-2-song@kernel.org>
References: <20261208012153.999193-1-song@kernel.org>
 <20261208012153.999193-2-song@kernel.org>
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
Date: Tue, 08 Dec 2026 01:54:03 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] livepatch: UAF and NULL deref of cold arrays in
  klp_check_stack_func()
- [Medium] livepatch: missing barriers publishing cold arrays in
  klp_module_coming()
- [Medium] livepatch: klp_find_cold() misses GCC 8 .cold.<N> split
  function symbols
- [Low] livepatch: missing Fixes trailer for stack-check .cold bug fix
--

commit 44f0fc3a3e115d8e50f27355ce704341165f234f
Author: Song Liu <song@kernel.org>

> livepatch: Check .cold parts of functions in the stack check
>
> With CONFIG_AUTOFDO_CLANG=3Dy, Clang's machine function splitter
> (-fsplit-machine-functions, or -plugin-opt=3D-split-machine-functions at
> the ThinLTO link) moves the blocks that the AutoFDO profile says are
> cold out of a function and into a separate "<func>.cold" symbol.  The
> function enters its .cold part with a jump, not a call.  When a task
> sleeps in a call made from the .cold part, or is preempted there, no
> return address on its stack points into <func> itself.
>
> klp_check_stack_func() only checks [func, func + size), and the size
> from kallsyms covers the hot part only, so the stack check misses such
> a task:
>
>  - When patching, a task in the old <func>.cold is switched even though
>    it is still running the old function.  It finishes the old code after
>    it was marked patched.
>
>  - When disabling a livepatch, or replacing it atomically, a task in the
>    new <func>.cold, in the livepatch module, is switched.  The transition
>    completes, the livepatch module can be removed, and the task later
>    returns into freed memory.
>
> GCC creates .cold parts as well, for blocks it predicts never run, such
> as ones that call a __cold function.
>
> When the object is loaded, look up "<func>.cold" in kallsyms for the old
> function, and the same for the new function, using its own symbol name.
> Check those ranges in klp_check_stack_func() as well.  Kallsyms doesn't
> say which function a .cold part belongs to, so when a static function
> name isn't unique within the object, record every "<func>.cold" with
> that name.  That can make a transition wait longer than needed, but it
> never misses a task.
>
> The ranges are freed together with the rest of what
> klp_init_object_loaded() sets up, in klp_free_object_loaded().  When
> klp_module_coming() fails, call klp_free_object_loaded() for the object
> that failed as well, instead of only clearing obj->mod, so that they
> don't leak.
>
> Propeller (CONFIG_PROPELLER_CLANG) can also create "<func>.__part.N"
> symbols, which this doesn't cover.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Song Liu <song@kernel.org>

[Severity: Low]
This fixes a livepatch consistency and module-unload use-after-free bug
where klp_check_stack_func() misses tasks in .cold parts.  Should this
include:

  Fixes: d83a7cb375ee ("livepatch: change to a per-task consistency model")

> diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
> index 517fe427ff92d..3000347eca94c 100644
> --- a/kernel/livepatch/core.c
> +++ b/kernel/livepatch/core.c
> @@ -193,6 +193,135 @@ static int klp_find_object_symbol(const char *objna=
me, const char *name,
>  	return -EINVAL;
>  }
> =20
[ ... ]
> +static int klp_cold_find_callback(void *data, const char *name,
> +				  unsigned long addr)
> +{
> +	struct klp_cold_arg *args =3D data;
> +
> +	if (strcmp(args->name, name))
> +		return 0;
> +
> +	return klp_cold_match_callback(data, addr);
> +}
> +
> +static void klp_cold_walk(const char *objname, struct klp_cold_arg *args)
> +{
> +	if (objname)
> +		module_kallsyms_on_each_symbol(objname, klp_cold_find_callback,
> +					       args);
> +	else
> +		kallsyms_on_each_match_symbol(klp_cold_match_callback,
> +					      args->name, args);
> +}
[ ... ]
> +static int klp_find_cold(const char *objname, const char *name,
> +			 struct klp_cold_part **cold, unsigned int *nr_cold)
> +{
> +	struct klp_cold_arg args =3D {};
> +	unsigned int i;
> +	int ret =3D 0;
> +
> +	args.name =3D kasprintf(GFP_KERNEL, "%s.cold", name);

[Severity: Medium]
Does this miss GCC 8 .cold.<N> symbols?

GCC 8 (the minimum supported version in scripts/min-tool-version.sh) names
cold split partitions <func>.cold.<N>, such as target.cold.0, rather than
<func>.cold.  Because klp_cold_walk() does an exact match via strcmp() and
kallsyms_on_each_match_symbol(), those symbols are never recorded, leaving
tasks in .cold blocks undetected by klp_check_stack_func() on GCC 8 kernels.

[ ... ]

> +	*cold =3D args.cold;
> +	*nr_cold =3D args.nr;
> +out:
> +	kfree(args.name);
> +	return ret;
> +}

[Severity: Medium]
Can a concurrent __klp_sched_try_switch() observe a non-zero nr_cold with
a NULL cold pointer on weakly-ordered architectures?

When a target module loads during an active transition, klp_module_coming()
populates cold and nr_cold via plain stores in klp_find_cold(), then
klp_patch_object() publishes the object with a plain store to obj->patched.
Concurrently, __klp_sched_try_switch() checks obj->patched locklessly in
klp_check_stack() and enters klp_check_stack_func():

CPU0 (klp_module_coming)          CPU1 (__klp_sched_try_switch)
klp_find_cold()
  *cold =3D args.cold
  *nr_cold =3D args.nr
klp_patch_object()
  obj->patched =3D true
                                  klp_check_stack()
                                    if (!obj->patched)  (sees true)
                                    klp_check_stack_func()
                                      reads cold =3D=3D NULL, nr_cold > 0
                                      klp_addr_in_cold()
                                        cold[0].addr  <-- NULL deref

Without smp_store_release(&obj->patched, true) paired with
smp_load_acquire(&obj->patched) (or publishing the array and count together
in a single RCU-protected structure), a weakly-ordered CPU can reorder the
loads and dereference NULL or uninitialized heap entries in __schedule().

[ ... ]

> +static void klp_free_cold(struct klp_func *func)
> +{
> +	kfree(func->old_cold);
> +	kfree(func->new_cold);
> +	func->old_cold =3D NULL;
> +	func->new_cold =3D NULL;
> +	func->old_nr_cold =3D 0;
> +	func->new_nr_cold =3D 0;
> +}

[Severity: High]
Can klp_free_cold() cause a use-after-free or NULL pointer dereference in
klp_addr_in_cold()?

During an active transition, __schedule() calls __klp_sched_try_switch() ->
klp_check_stack() -> klp_check_stack_func() -> klp_addr_in_cold() without
klp_mutex.  When a patched target module unloads concurrently,
klp_module_going() -> klp_cleanup_module_patches_limited() calls
klp_unpatch_object() and immediately calls klp_free_object_loaded() ->
klp_free_cold() with no grace period or klp_synchronize_transition():

CPU0 (klp_module_going)           CPU1 (__klp_sched_try_switch)
klp_cleanup_module_patches_limited()
  klp_unpatch_object()
                                  klp_check_stack()
                                    if (!obj->patched)  (sees true)
    obj->patched =3D false
  klp_free_object_loaded()
    klp_free_cold()
      kfree(func->new_cold)
      func->new_cold =3D NULL
                                    klp_check_stack_func()
                                      cold =3D func->new_cold
                                      nr_cold =3D func->new_nr_cold
                                      klp_addr_in_cold()
                                        cold[0].addr  <-- NULL deref

If CPU1 loads func->new_cold before it is cleared to NULL,
klp_addr_in_cold() dereferences freed slab memory instead.  With stacked
patches during a KLP_TRANSITION_PATCHED transition, the same race also hits
prev->new_cold when klp_cleanup_module_patches_limited() unpatches and
frees an earlier patch while klp_transition_patch still has obj->patched
set.

Deferring reclamation with RCU (for example via kfree_rcu() on a single
RCU-published cold descriptor) or synchronizing before freeing would avoid
this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208012153.9991=
93-1-song@kernel.org?part=3D1
