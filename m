Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303940;
	b=a0SwvE1U7OCFll7OIMaLqb1a5NzedtQdU8EoN7aNhxhwhYoYj7x9TJPoiMfNTf2v5Kt0
	 88eF3eF7OmCYbf0doRkitsTUYDKPABbbFZcvqYiD6LImB4JQeVLdRvJ6HGvD9DZxevDrE
	 /jJjRxdTDhi5PIxo7AlOyH/kz/ZCfZFVyqRhplFr9GIfsyxBHC5nsUeU89HyyrU4wuBwv
	 YE13GI9tf4EnLIGb1CkxsJ5PCZoycNHqarDgI81IUGVu9BPKuJTB2ibL6skKgWt7ifOW1
	 rQWefcglHZlBooaY+4HLpgIQ3seqcigJNCeLe0RgsivQ6jf/2ViY5Adcx3JW1DdFOJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q6ZN1mDe+XOVF5kr2s1Z1j8q15Ab4Im+g5VCkueyrFs=;
	b=2G18b+bYc7d5Z5WkMJKEDDygNgL2S810+7ddH6AnbX45v6yyAyDhvMhLDn+d1kgniPBt
	 NNFbQsAKGOCq4nGRX28qSYAOhqxKd7gzYCWlWvE1CPgqOYW3QnzJXubmlROiFTlR6edCw
	 Vt1XfHTB5lLzhcgp8PFykrX0HDM1jFsBag8b8stjzY9itANXBllcosPWrTRIZR3IOD2IB
	 1lPkZ7/dRYm/dfzAyYDXc8LNiN7Oa+tZ/EsFiUaXduvDyNKY1iQrdtCK0R5a7/1OjtjVx
	 kmSDv/CUtto/86YgDdGUkCJYBsdE96qp5Yws2uphXh/scyEH7EATIED4TvhOvddKmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olqt3ZBk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF03606A31F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 03:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Olqt3ZBk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DC21F00936;
	Tue, 15 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797303940;
	bh=Q6ZN1mDe+XOVF5kr2s1Z1j8q15Ab4Im+g5VCkueyrFs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Olqt3ZBk4c+zH8WmzhADes7/qJIidaplQb5QS0IXTjTI1b0Ccs5eZxY2vvfLvk38Q
	 vURkBv0CKI4HheR1Sju1YfrW3gvWKB8xg7j8WhSKf0bU+dgF7OyOYce7gjNuuK2Kp2
	 NNUTKUjROmcyeIBhzbqZE6vWtbBR7C0/il9qSY+YSabBmHN+HsOm3jupiSxZF04229
	 RdKQqIPcUK70lgYQZK/yzbRdqzY1VbaIjEekyc/0VO8xMmyi4n/PN7BuTg1WkDs02S
	 euWnNMVbAOeBqrQlxfmJbhjpmpaTz3H46I8mlbio8n0h3wZ55p6092fawz34YIRPLs
	 PmAQE6UEHyUQg==
Message-ID: <sashiko-outbox-269884@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 3/4] objtool/klp: Add stack_only functions for .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261215025125.3778187-4-song@kernel.org>
References: <20261215025125.3778187-1-song@kernel.org>
 <20261215025125.3778187-4-song@kernel.org>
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
Date: Tue, 15 Dec 2026 03:05:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] livepatch: stacked non-replace transition misses prior patch
  .cold functions
--

commit 03d03984f9121f60e4a70ac25fb2a5945ebf1926
Author: Song Liu <song@kernel.org>

objtool/klp: Add stack_only functions for .cold parts

This commit adds a stack_only field to struct klp_func_ext, copies it in
scripts/livepatch/init.c, and updates objtool klp-diff to emit stack_only
entries for the .cold parts of changed functions.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 34da55e456097..625688cb3e758 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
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
> +		if (!is_func_sym(sym) || is_cold_func(sym) ||
> +		    !sym->clone || !sym->clone->changed)
> +			continue;
> =20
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

[Severity: Medium]
Does this miss the previous livepatch's .cold part when stacking a
non-replace livepatch (klp-build --no-replace, which sets patch->replace
to false) on top of an earlier patch?

When patch1 patches foo() to foo_v1() with a stack_only entry for
foo_v1.cold and a stacked non-replace patch2 also patches foo() to
foo_v2(), klp_init_transition() only collects prior stack_only entries for
replace patches:

kernel/livepatch/transition.c:klp_init_transition() {
    ...
	if (patch->replace && state =3D=3D KLP_TRANSITION_PATCHED) {
		ret =3D klp_init_replaced_stack_only(patch);
		if (ret)
			return ret;
	}
    ...
}

During klp_check_stack(), klp_check_stack_func() checks only patch2's
old_func (the original kernel's foo.cold) for the stack_only entry and
prev->new_func (foo_v1) for foo(), never checking foo_v1.cold.

A task sleeping in a call made from foo_v1.cold can therefore switch to
patch2 while still executing foo_v1(), violating livepatch per-task
consistency when it wakes and calls co-patched callees from patch2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025125.3778=
187-1-song@kernel.org?part=3D3
