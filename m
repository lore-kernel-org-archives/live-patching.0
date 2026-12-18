Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571387;
	b=soyptrYnHvk62YvaYtD3oPhQ1uVZoq7vR6Qyc3e6dv9UqukIyNAMMSdsdWS0k8Cr5R4L
	 CMCZ0SOTGeeMcrLPTuDSCu3xwnWpRd7eaMaGGO017Io2OKGdPyb8YdnBMOZwHbyxWDuJS
	 RrjTw7K3WO7nTVbCMVrkZ42dO7FiYrO5ySw8ZVyW9Q+bbSnN9k1u8ZzM/ZnzbRDVo+Jnj
	 oS6bEUBA72zAksTMo5OH4e2g1qziESOaZ5mVvDy3Qdh8cc5CZdrIJSUIA4mzMTv80WEQ3
	 YnPWwxn4kbkALTsCLcBnZf7tP0uM41HTyyrjht3Mqp5LiyVZTkAtuAQlK3nj3tS61VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XrwusCvrgXw08xK46sAzukfwUeIUxF/dLOYhXIKGuRM=;
	b=2VPOAX0lx9hqLKbLBCYrHgxYlTWXeLacZVYA0m/Z/Ugic/0bVCtRjIMDV8DuXggBA5ye
	 AC9Euy8EC4irNXDPawmohLRUuNZwMNTI7M21X1+9FId69/+kR8cr2IL61uy7bFkX7uwHs
	 OtgkXOPatm6QX1KTrbZorjknqhJrOVOusbJjQBfy5soVtTo063KffCPuOZeB4YVdAmF3H
	 Gp4txISG9YDyvbx5g7JRDngLg6xeFJep3bw3/GTLHWEW0+Q+DJhLeric6RCwMeD73QuB1
	 3EARyJ7jYJJ3/UAlr5XS3xwUFKgaehoEwZKPUKL2hf1VOiUALinFDrwki3E0aQJQz3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/Catl5A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1019A606A31D
	for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 05:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/Catl5A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 424501F000D9;
	Fri, 18 Dec 2026 05:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571386;
	bh=XrwusCvrgXw08xK46sAzukfwUeIUxF/dLOYhXIKGuRM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n/Catl5AkXJ9DaAs7RBlkrOlfUkosf0YTmDW4qLZJGiTbX/civmgfcXJMxaIFBx66
	 kvO2Lgz6sMJ/XBDYniE/SbInHyMwutRLcdkL6EtqCALIBDEEvmm2KH8NtAo2gjjcQN
	 HFKsmQgQH9uHJFFyLwREU6WYB9HcGNgHVQFAL1yLHbX8wkYNBfIEiVJg71/rlqVSYV
	 ezBnNa8noXDb7xuFxGtisUqFIatIElI5TkDJUiUHrCBb6qRCY4CwbAmNC46Y79TJnt
	 Dvcvzxq+dFZ5tXLSAnqpDvatf/HbJFBT+MD9Nr1uBQ+HN49J/K76QlH88tGE+5PIt2
	 7V1LE4I333C0w==
Message-ID: <sashiko-outbox-276760@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] objtool/klp: Add stack_only functions for .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261218050926.1846111-5-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
 <20261218050926.1846111-5-song@kernel.org>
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
Date: Fri, 18 Dec 2026 05:23:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] livepatch: data race and stale old_func check in
  klp_check_stack()
--

commit 840d12134bb2400dcccf86b2901461b60e16c599
Author: Song Liu <song@kernel.org>

objtool/klp: Add stack_only functions for .cold parts

This commit adds stack_only to struct klp_func_ext, copies it in
scripts/livepatch/init.c, and makes objtool klp-diff emit a stack_only
entry for every changed function whose original or patched version has a
.cold subfunction.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 34da55e456097..625688cb3e758 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c

[ ... ]

> @@ -2054,42 +2110,51 @@ static int create_klp_sections(struct elfs *e)

[ ... ]

> +	/*
> +	 * A function enters its .cold part with a jump, so while a task sleeps
> +	 * in a call made from it, no return address points into the function
> +	 * itself.  Add a stack_only function, so that the transition waits for
> +	 * tasks in the .cold part of the original function when patching, and
> +	 * in the .cold part of the new function when unpatching.
> +	 */
> +	for_each_sym(e->out, sym) {
> +		struct symbol *patched_sym, *orig_sym, *old_cold, *new_cold;
> =20
> -		/* klp_func_ext.new_func */
> -		if (!elf_create_reloc(e->out, funcs_sec,
> -				      offset + offsetof(struct klp_func_ext, new_func),
> -				      sym, 0, R_ABS64))
> -			return -1;
> +		if (!is_func_sym(sym) || is_cold_func(sym) ||
> +		    !sym->clone || !sym->clone->changed)
> +			continue;
> =20
> -		/* klp_func_ext.sympos */
> -		BUILD_BUG_ON(sizeof(sympos) !=3D sizeof_field(struct klp_func_ext, sym=
pos));
> -		sympos =3D klp_find_sympos(e->orig, sym->clone->twin);
> -		if (sympos =3D=3D ULONG_MAX)
> +		patched_sym =3D sym->clone;
> +		orig_sym =3D patched_sym->twin;
> +
> +		old_cold =3D orig_sym->cfunc !=3D orig_sym ? orig_sym->cfunc : NULL;
> +
> +		new_cold =3D NULL;
> +		if (patched_sym->cfunc !=3D patched_sym) {
> +			new_cold =3D patched_sym->cfunc->clone;
> +			if (!new_cold) {
> +				ERROR("%s: .cold part wasn't included", sym->name);
> +				return -1;
> +			}
> +		}
> +
> +		if (!old_cold && !new_cold)
> +			continue;
> +
> +		if (create_klp_func(e, funcs_sec, str_sec, str_sym, nr_funcs,
> +				    old_cold, new_cold, true))
>  			return -1;
> -		memcpy(func_data + offsetof(struct klp_func_ext, sympos), &sympos,
> -		       sizeof_field(struct klp_func_ext, sympos));
> =20
>  		nr_funcs++;
>  	}

[Severity: Medium]
Can generating stack_only entries for module .cold functions hit a data race
and stale address check in klp_check_stack() from commit "livepatch: Allow
user to specify functions to search for on a stack"?

During a reversed atomic-replace transition (KLP_TRANSITION_UNPATCHED),
klp_check_stack() iterates klp_enabled_stack_only[] and reads func->old_func
and func->old_size with plain loads.  Because __schedule() calls
__klp_sched_try_switch() -> klp_try_switch_task() -> klp_check_stack()
without klp_mutex, those reads race with klp_init_object_loaded() and
klp_free_object_loaded() updating the same fields under klp_mutex:

CPU0                              CPU1
__schedule()                      klp_module_going()
  __klp_sched_try_switch()          mutex_lock(&klp_mutex)
    klp_try_switch_task()           klp_free_object_loaded()
      klp_check_stack()               func->old_func =3D NULL;
        func->old_func                /* old_size not cleared */
        func->old_size  <-- data race

In addition, unlike the klp_transition_patch loop, the
klp_enabled_stack_only[] loop does not check obj->patched and assumes
func->old_func is NULL whenever the module is not loaded.  When
klp_module_coming() fails after klp_init_object_loaded() has populated
func->old_func and func->old_size, the err path clears obj->mod and calls
klp_cleanup_module_patches_limited(mod, patch), which stops before the
failing patch and never calls klp_free_object_loaded(obj) on it.

Those stale non-zero func->old_func and func->old_size values then remain
pointing into the freed module's address range, so klp_check_stack() can
match a recycled address on a task stack, return -EADDRINUSE, and stall
transition completion.  Calling klp_free_object_loaded(obj) on the
klp_module_coming() error path and clearing func->old_size alongside
synchronized accesses to func->old_func and func->old_size would prevent
both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218050926.1846=
111-1-song@kernel.org?part=3D4
