Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571454;
	b=pEmk0nTI9U6l4Mer9PTQRdcSYaKC9Ac36wId5c405jrLihNfOyyecxjJx/X8o+Oo+jr2
	 sx6VtSyS2igCPPLawNXLUGkIx0+z/pJE3bIGQmOKp8Hlks3XPilBNkprSuPejEVVQT95A
	 BahrGEr426yzmCposxEcgM6r1mJ1D2pUFhlW3gkwXPIXIqvMf3VOo1iaJ7zH0LpIzBjzU
	 Cf339AiXKOiXDDY9JLI/odCEHqeGq9v2+SOS3ACJaA9MhvXKy6dXha75oUkIyzPVzqkXL
	 RNAfHEMI9bOlR9KlBwb5nlPguriB+OlIghR3aqiS7hW8/jRASQiWVgyMwKirfvWsWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571454;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Cu5fhhqsNpPNhwsKnl2JASOS+lxm/gtzv9jNSIJHjz8=;
	b=xVnIR9yBLpLKgrcuCRB1r5l69jo0imAjk+Jy9Ka9qHhPG8NIo5mC6AhugsNMgKlqU4dV
	 M6MpWK/sHX+6iqER3NAJvRBNVxOl2A01JAvAuJTpwZBi3WPiI8JS6T7j0xlQ6A6MbSlA0
	 l48SbWoIuFAIQczk79F5WWQ25e8RMVvpsoblG9t014GxbfD3hbDU9sN18BzML3tSBpi8w
	 R6Do9C3rQTeribJ+SoO6mepnoXpwYcOKkvStBk4hp1I+mrhciGAO3WPDNDxxgpkegYEUS
	 wFcr4Zwa63dPh3hM6g+2KlH6ta3XgJ9DXTF/ip4CLbxICFbdfqsyK/1cRwiS+Fhdp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZFjVhmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA856606A31D
	for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 05:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZFjVhmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E43301F000D9;
	Fri, 18 Dec 2026 05:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571454;
	bh=Cu5fhhqsNpPNhwsKnl2JASOS+lxm/gtzv9jNSIJHjz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KZFjVhmGPt4Q82ffuCyiyyFLsMce7SJhe/psZu4o9/LR1BybXtwgddoY2Hr7cIxxV
	 FpsfxsOMdy4P1GOV1ymgZLijkj8j1oGWE9vDb/uuQVYzuxyYwvBYJt1FfpcpnUyE70
	 wq5sbnY8GAgEMxFnLGyDBEXYgfWp1irkNedigVnczvHwlG+SNh3VwLQ+fdv04PK1y5
	 2rD4Ff/IQkPf4eRBSaMmUsfeILMRefvlvPlVigteF6qzp4HeIAyL/gDnTWXzzk9LlJ
	 /tSyUqmQYcMo1Sy1xEIswmDBNiZWYUVrGEZCGO8jR6/LbonA6qqB+bcrk4lxuennYE
	 8BAyZFDOn+RlA==
Message-ID: <sashiko-outbox-276762@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 1/5] livepatch: Allow user to specify functions to
 search for on a stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261218050926.1846111-2-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
 <20261218050926.1846111-2-song@kernel.org>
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
Date: Fri, 18 Dec 2026 05:24:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] livepatch: klp_check_stack() inspects stale old_func/old_size
  when unloaded
- [Medium] livepatch: klp_check_stack_func() misses patched stack_only
  functions
- [Medium] livepatch: data race on old_func/old_size in
  klp_check_stack()
--

commit 099d08930b612da6e96365190cd982cd08b90ffb
Author: Miroslav Benes <mbenes@suse.cz>

livepatch: Allow user to specify functions to search for on a stack

This commit adds a stack_only flag to struct klp_func so live patches can
specify functions to search for on task stacks without patching them, and
tracks stack_only entries from other enabled patches during transitions.

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 2351a19ac2a9e..172a9ec12bbd3 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c

[ ... ]

> @@ -205,11 +238,19 @@ void klp_update_patch_state(struct task_struct *tas=
k)
>  static int klp_check_stack_func(struct klp_func *func, unsigned long *en=
tries,
>  				unsigned int nr_entries)
>  {
> -	unsigned long func_addr, func_size, address;
> +	unsigned long func_addr, func_size;
>  	struct klp_ops *ops;
> -	int i;
> =20
> -	if (klp_target_state =3D=3D KLP_TRANSITION_UNPATCHED) {
> +	if (func->stack_only) {
> +		/* A missing one has address 0 and matches nothing. */
> +		if (klp_target_state =3D=3D KLP_TRANSITION_UNPATCHED) {
> +			func_addr =3D (unsigned long)func->new_func;
> +			func_size =3D func->new_size;
> +		} else {
> +			func_addr =3D (unsigned long)func->old_func;
> +			func_size =3D func->old_size;
> +		}
> +	} else if (klp_target_state =3D=3D KLP_TRANSITION_UNPATCHED) {

[Severity: Medium]
Does this miss tasks sleeping in a livepatched replacement when a
non-replace patch marks a normal function as stack_only?

If an earlier enabled patch already patches that function, callers run
the replacement on ops->func_stack rather than the original
func->old_func.  A non-replace patch creates no nops, and
klp_find_enabled_stack_only() only collects stack_only entries.

Checking only func->old_func therefore misses tasks sleeping in the
active replacement and transitions them immediately, breaking the
consistency model.  Looking up ops via klp_find_ops(func->old_func)
would catch the active replacement on ops->func_stack.

[ ... ]

> @@ -272,12 +308,34 @@ static int klp_check_stack(struct task_struct *task=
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
> +	if (klp_target_state =3D=3D KLP_TRANSITION_UNPATCHED &&
> +	    !klp_enabled_stack_only_old)
> +		return 0;
> +
> +	/* A missing one has address 0 and matches nothing. */
> +	for (i =3D 0; i < klp_nr_enabled_stack_only; i++) {
> +		func =3D klp_enabled_stack_only[i];
> +		if (klp_target_state =3D=3D KLP_TRANSITION_PATCHED) {
> +			func_addr =3D (unsigned long)func->new_func;
> +			func_size =3D func->new_size;
> +		} else {
> +			func_addr =3D (unsigned long)func->old_func;
> +			func_size =3D func->old_size;
> +		}
> +		ret =3D klp_check_stack_range(func_addr, func_size, entries,
> +					    nr_entries);
> +		if (ret) {
> +			*oldname =3D func->old_name ? : "stack_only function";
> +			return -EADDRINUSE;
> +		}
> +	}
> +
>  	return 0;
>  }

[Severity: Medium]
Can this loop check stale func->old_func and func->old_size values for
unloaded modules when an atomic-replace transition is reversed?

If klp_module_coming() fails after klp_init_object_loaded() resolves
func->old_func and func->old_size, its err path calls
klp_cleanup_module_patches_limited(mod, patch), which stops before patch
and never calls klp_free_object_loaded(obj).

prepare_coming_module() then returns without calling klp_module_going(),
leaving the freed module's range in func->old_func and func->old_size.
Without an obj->patched check, a reversed atomic replace can falsely
match an unrelated module reusing that vmalloc range and stall.

On a normal unload, klp_free_object_loaded() clears func->old_func to
NULL but leaves func->old_size non-zero, so klp_check_stack_range()
checks [0, func->old_size).  Checking func->obj->patched, freeing on
klp_module_coming() error, and skipping !func_addr would address both.

[Severity: Medium]
Is there a data race on func->old_func and func->old_size when
klp_check_stack() runs from __schedule() during a reversed atomic-replace
transition?

__klp_sched_try_switch() calls klp_check_stack() without klp_mutex, while
concurrent module load or unload updates func->old_func and func->old_size
under klp_mutex using plain stores and no ordering barriers:

CPU0                                   CPU1
__schedule()                           klp_module_coming()
  __klp_sched_try_switch()               mutex_lock(&klp_mutex)
    ...                                  klp_init_object_loaded()
      klp_check_stack()                    func->old_func =3D ...
        func_addr =3D func->old_func  <-- data race
        func_size =3D func->old_size
                                           func->old_size =3D ...

CPU0 can observe a torn or mismatched (old_func, old_size) pair (and
likewise against klp_module_going() -> klp_free_object_loaded()), risking
missed stack matches or false -EADDRINUSE results.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218050926.1846=
111-1-song@kernel.org?part=3D1
