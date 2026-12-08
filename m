Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695965;
	b=VuW0O1lj2V/NduqXQ2xx5Zz7KT4XEwbU+NpxrsfTWtZnC4KO6prkbDC6Ih65tU5maGiA
	 C1mZXy80yWCVtGxEw1LYKB1NCoxOHtjKkjSlqYkY9ppD+QFiABT0qDMD9/IEQV1YbHW7D
	 aIKXg+caiIrDD+4gkp/beSV3jo9KsIldmcEJrFldzbuEp9L2yX1Qcxfz8tE2VDb28u25Y
	 9m+p5qpBIqa689KwtZsU/WSZvnLzLmBjW3lWvU3kbPrXwqkJgiL+cjPGi1LfhYbkkgrWd
	 icHf64I+nG2WaPpCcoT44VOFGJOdVWl7qOdWk0ZMBAqzwFMMtOzWs77tlNiZ/fbCjbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695965;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UHHEXs6aUMSirpbOR1bZ6+E15sv7x7usy011u0s2IcI=;
	b=ErOA6jGn8kQbqmtKT1GPpcCPAaCvj8ax/Hdco/05M/fPEzzaF1NnHoBIZxCl/8Jj+59f
	 ArZOMNyBVnGIc+mLmFGBap50ArpnusRdVbK+fSn9g++kdsF+Eo5BkJ6O2k+o/qQAUXkZY
	 sEXIZSkaGTiJMAkCS5i0e0+taXHmu2Hec5WrMTWZPMGKDUJ8F2bhohmAO1bj9g977Jc33
	 PUKF0AzdpEh8VtH6y4y3AF2zGBO/4R9qFbA5KsyfhX9VBq2T7QFIBx+3/7hyCxMgCqTZQ
	 oPGQTNhPIQoPWzN323UiW409Q2pdBaoWxARj93Cc804bvMsr1+aOA16pzfc+nnPeSRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUpEa1LP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4655C606A31D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 02:12:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UUpEa1LP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA291F0092B;
	Tue,  8 Dec 2026 02:12:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796695964;
	bh=UHHEXs6aUMSirpbOR1bZ6+E15sv7x7usy011u0s2IcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UUpEa1LPRw9lZ+FGFWvev5S95a6DTPH2r7bO/ubQtOxplaRHMZDyGlzSqVpzS/dW2
	 LCoGh9aZ85zjjZg7FCsBZrMrTudd6/Lvs0FUUKwwMJ9ymD0HeE9Y0sMUAACUEiNw6Z
	 Bv/+Ms6bUfYzI2FIy6qZRZdhCNLhpoiyoGsnXIF2CBycmXXXpTV1TYklVU346uyRUH
	 F7pkxYe+VopieCFYLFnbBhoQFqCOIr73/87O6JRP7jz9CnGbJLdtjx2ZZWjcjCWrGE
	 G/bGOJ1IovIqIoHtA7ws08Xl9JZG2huaVSiWhgdgJNvCxbuBQYFBYhx8hd31ysucfg
	 wooEaqqiwsSNw==
Message-ID: <sashiko-outbox-255597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] selftests/livepatch: Test functions with .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com
In-Reply-To: <20261208012153.999193-3-song@kernel.org>
References: <20261208012153.999193-1-song@kernel.org>
 <20261208012153.999193-3-song@kernel.org>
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
Date: Tue, 08 Dec 2026 02:12:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] livepatch: UAF and NULL deref on old_cold/new_cold in
  klp_check_stack_func()
- [Low] selftests/livepatch: missing test_klp_cold modules masked as
  skip
- [Low] selftests/livepatch: permanent hang in test_klp_cold_mod_init()
--

commit fb2e85d06cefe6927e4c6a207c2629a9e65dee2b
Author: Song Liu <song@kernel.org>

selftests/livepatch: Test functions with .cold parts

This commit adds livepatch selftests and test modules to verify that
patching and unpatching transitions wait for tasks sleeping in calls made
from .cold function parts.

> Add tests for the stack check with functions split into a hot and a
> .cold part, as Clang does with CONFIG_AUTOFDO_CLANG=3Dy:

[Severity: Medium]
Can klp_check_stack_func() hit a use-after-free or NULL pointer dereference
on func->old_cold and func->new_cold when a target module unloads during an
active transition?

In the preceding commit "livepatch: Check .cold parts of functions in the
stack check", __klp_sched_try_switch() runs locklessly from __schedule()
with preemption disabled and reads func->old_cold and func->new_cold in
klp_check_stack_func().  Concurrently, unloading a patched target module
runs klp_cleanup_module_patches_limited() -> klp_free_object_loaded() ->
klp_free_cold(), which immediately kfrees those arrays without waiting for
concurrent readers:

CPU0 (rmmod target)                   CPU1 (__schedule)
klp_module_going()                    __klp_sched_try_switch()
  klp_cleanup_module_patches_limited()  klp_check_stack()
    klp_unpatch_object(obj)               /* saw obj->patched =3D=3D true */
      obj->patched =3D false                klp_check_stack_func()
    klp_free_object_loaded(obj)             cold =3D func->old_cold
      klp_free_cold(func)                   nr_cold =3D func->old_nr_cold
        kfree(func->old_cold)               klp_addr_in_cold()
                                              cold[i].addr
                                                <-- use-after-free

Because this happens inside __schedule() with preemption disabled, it can
oops or panic the kernel.

There are three related races in the same code:

- klp_free_cold() clears the pointers before zeroing the counts, so a
  concurrent klp_check_stack_func() can observe cold =3D=3D NULL with
  nr_cold > 0 and dereference cold[0] in klp_addr_in_cold():

kernel/livepatch/core.c:klp_free_cold() {
	kfree(func->old_cold);
	kfree(func->new_cold);
	func->old_cold =3D NULL;
	func->new_cold =3D NULL;
	func->old_nr_cold =3D 0;
	func->new_nr_cold =3D 0;
}

- With stacked patches, klp_cleanup_module_patches_limited() frees an
  earlier patch's func->new_cold before unpatching klp_transition_patch,
  so klp_check_stack_func() can follow prev =3D list_next_entry(func,
  stack_node) into freed prev->new_cold while the transition patch's
  obj->patched is still true.

- In klp_module_coming(), klp_init_object_loaded() populates the .cold
  fields and klp_patch_object() sets obj->patched =3D true with plain store=
s,
  so on weakly-ordered architectures __klp_sched_try_switch() can observe
  obj->patched =3D=3D true before the .cold array contents are visible.

Protecting the .cold arrays with RCU (or deferring kfree until after an RCU
grace period) and pairing release/acquire ordering with obj->patched would
close these races.

> diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testi=
ng/selftests/livepatch/test-cold.sh
> new file mode 100755
> index 0000000000000..a16fe4aceb483
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test-cold.sh

[ ... ]

> +grep -qaF "test_klp_cold_func.cold" "test_modules/$MOD_TARGET.ko" &&
> +grep -qaF "livepatch_test_klp_cold_func.cold" "test_modules/$MOD_LIVEPAT=
CH.ko" ||
> +	skip "test functions have no .cold part, build the test modules with GC=
C 14 or newer"

[Severity: Low]
Can a missing or unbuilt test module be masked as a GCC-version skip here?

If either test_modules/$MOD_TARGET.ko or test_modules/$MOD_LIVEPATCH.ko is
missing, grep exits with status 2 and falls into skip, whereas the other
livepatch selftests fail via die() in is_livepatch_mod() when a .ko file is
absent.  Checking that both .ko files exist and calling die() before
running grep would keep missing test artifacts distinct from a compiler
skip.

> diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold=
_mod.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
> new file mode 100644
> index 0000000000000..fbc355b3c171c
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c

[ ... ]

> +static __noipa int test_klp_cold_func(bool *block, struct completion *st=
arted)
> +{
> +	if (READ_ONCE(*block)) {
> +		test_klp_cold_wait(block, started);
> +		return 1;
> +	}
> +
> +	return 0;
> +}
> +
> +static void test_klp_cold_work_func(struct work_struct *work)
> +{
> +	test_klp_cold_func(&block_transition, &test_klp_cold_started);
> +}
> +
> +static int test_klp_cold_mod_init(void)
> +{
> +	pr_info("%s\n", __func__);
> +
> +	if (block_transition) {
> +		schedule_work(&work);
> +		/* Return once the worker is in the .cold part. */
> +		wait_for_completion(&test_klp_cold_started);
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Can test_klp_cold_mod_init() hang permanently in wait_for_completion() if
block_transition is cleared via sysfs while the module is initializing?

load_module() exposes /sys/module/test_klp_cold_mod/parameters/block_transi=
tion
in mod_sysfs_setup() before calling do_init_module().  If 0 is written
between the block_transition check in test_klp_cold_mod_init() (which also
lacks READ_ONCE()) and the READ_ONCE(*block) check in test_klp_cold_func()
or livepatch_test_klp_cold_func(), the worker returns 0 without calling
complete(started), leaving insmod stuck in uninterruptible sleep until
reboot.

Calling complete(&test_klp_cold_started) in test_klp_cold_work_func() when
test_klp_cold_func() returns 0 (and reading block_transition with
READ_ONCE() in init) would prevent the hang without affecting the .cold
split.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208012153.9991=
93-1-song@kernel.org?part=3D2
