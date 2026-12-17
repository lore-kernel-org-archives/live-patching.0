Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468435;
	b=dGoV492R/L6pHcVAnB9BAjH+/UnjnS93pn3bnthSR8+YQw9pgQQkPKfN/zlGMJfzaDXT
	 PhxuaxV2LjnaHLIXjrPwhFfEzjfTr/g0a4LTX/PHhP0H2UJZBvBLfXevcJRhmtKLjjKVc
	 Gqgcvuz6s5fFlZKAgzPids5lWMJ3pEZt5xbAvmKmjxrl/xMvArfriu/MzZEnjjBUgjJR+
	 cuZx2jeCplXFxhsI1Z3utD5MfAatR8DiuHGPPG0969UBd0AlssJOi09g+ob9SFK7XO60I
	 /LgcvdVu2NHVQdwLTYVdNrRmNebAbR7d5Q1mWDXQbi817VKtoM/DhaLAM+LXj51WPYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468435;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eM3J5O+IvlqYg0tCcdApb0qHrGjki+4hR9iyFcCKais=;
	b=DD0/C/qr5NtpYmfKoNn8aSbAtEAfeZ53LwaA3l4UQWoCUzOdxJZhVJUDnnqICkOh63eU
	 jhPMIr8aTxuk5bnPIzLDJf7ospylKX/yIuW5apue0g4hEeRo/H5J/c0Ae+ZvFLcX9zjHD
	 2SNdONVIRNJ86IOdBXJHf2rsaGC86zn20octvvTF1AUMUu8Hu32ZV2wdqZFqlDhp1uct0
	 AGQ8Iy5IuYduHuH090f+aMg9m9fAV1jgqkgc35zLsC4b62DbXndumk7BMsKTu0hcErdul
	 GgEp5X5Fd5AKBkafgJrGbhZiJeHFiDbMSNZzdF79PiKZzbDiTqa+cufx6WDwWEAzgMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfhiefUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C26E606A321
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 00:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nfhiefUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A0C71F01564;
	Thu, 17 Dec 2026 00:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468435;
	bh=eM3J5O+IvlqYg0tCcdApb0qHrGjki+4hR9iyFcCKais=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nfhiefUE1jCA88dy9Mc+8dhQm4FYOEMHeYrJTyMDWvl8tChpob4FyppMjVMiN5CN5
	 StyRv+aq3SHgqc8aLSct9gx0Z+1XkDsoROBDnCQNzG9H8muqBJBbmQJL5AZ9NblVrr
	 AX0z/E90Zbm0DxuUjqxpVQEMCzUe5Bcfi9Wqle0M3P0W5egF4bghE8blJ7q0oPYLhf
	 tsTYaXhtEZF6ZmEx1bY+qaS9GntH7hh2Dq5X2OV5tUFVz7PQCGVsc9YSXcwBx08smV
	 6Lzvh0QgIZ+yuE3Vz/EvL4kTAbwS56Zc/Hj7lMK1vbYJSbhTvJLyrM0bybUG3yZxjp
	 jcyeznf9wrH+w==
Message-ID: <sashiko-outbox-274282@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/5] livepatch: Allow user to specify functions to
 search for on a stack
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261217002344.3758609-2-song@kernel.org>
References: <20261217002344.3758609-1-song@kernel.org>
 <20261217002344.3758609-2-song@kernel.org>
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
Date: Thu, 17 Dec 2026 00:47:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] livepatch: atomic-replace reversal skips replaced stack_only
  old_func checks
--

commit 763a0935b95457219994a6ae8b70c71f58ac40b1
Author: Miroslav Benes <mbenes@suse.cz>

livepatch: Allow user to specify functions to search for on a stack

This commit adds a stack_only flag to struct klp_func so a livepatch can
check for unpatched code ranges, such as compiler-split .cold sections, on
task stacks during transitions without patching them.  It also collects
stack_only functions with new code from other enabled patches to check when
patching.

> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index 2351a19ac2a9e..21358d14e4c18 100644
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
> +	for (i =3D 0; i < klp_nr_enabled_stack_only; i++) {
> +		func =3D klp_enabled_stack_only[i];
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

[Severity: High]
Can reversing an atomic-replace patch skip checking the replaced patches'
stack_only old_func ranges?

Suppose an enabled patch 1 patches parent() and child2() with an ABI change
and adds a stack_only entry for original parent.cold.  When an atomic-repla=
ce
patch 2 omits them, klp_add_object_nops() creates nops for parent() and
child2() but skips patch 1's stack_only entries and stack_only-only objects.

If a task switches to patch 2, blocks in parent.cold(), and the transition =
is
reversed via klp_reverse_transition(), tasks move back to patch 1.  Because
klp_check_stack() returns early for KLP_TRANSITION_UNPATCHED and
klp_find_enabled_stack_only() only collects new_func, parent.cold() is miss=
ed.

The task then switches back to patch 1 while still in parent.cold(), returns
to original parent(), and calls patch 1's ABI-incompatible child2(), causing
memory corruption or a crash.

When patch->replace is set, replaced patches' stack_only old_func ranges al=
so
need to be tracked and checked when transitioning to KLP_TRANSITION_UNPATCH=
ED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002344.3758=
609-1-song@kernel.org?part=3D1
