Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468086;
	b=l1oWUxiccEl5uUwLa6ASr5+GkcRSgN1CL8RxlGYL7yjvISxUt5B922xZmSfJf6s19d0n
	 PrtJRJMIjCcWLOATbXc6zR5r+bCPBp8gLqsM4XpHz4zhwRv/vUSOzstu5oOrmh7ScbW5B
	 gBWRwQEv/5TcwhhB25QFC6/PXgfccAunypWyUXeQecEcEDRRT/gKRT3eg5pvzlbVeDj2S
	 1bnOjF2cjTPOtSs1/c5zY20rZ3BvVf9BvHr0S/MqqvmWrSHb0A5MFHQQ6rsJCngjWisUk
	 nIAxj0uliOkPhBBIEPYQSWUJlQJvkTg4mFWM9kIT+n2auJn+okuU4GanlAM2PnkSyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468086;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AuzQDyY9YL4n5pJwxI5OeHlIEmIgkUcWU5+Pwo9pNVU=;
	b=qRi8/BhRDd6+xXO14TILsZLoZ4r8kTMvPPEkqslbA1ZTFtHSZ6/SOU5kY6tVqZmZtQ1F
	 FN1jcjj2gdb8wOtDzj+NR8ndd+o/YNBakXnpLQV9lpBJJNDMj4s2CqDqcu1+aC0prmxmw
	 smYOEzscQLRbeuJ6nBW6e+GGgbdn1BK/6qCm3q6wkreyMTxpo6Cc4+SPmLMAiFuMUSmT4
	 aDwvaZe6cBKt8FzeudpG4yNEx3jNNeCy7dyvNom8nKCaOp2tiwg19i853J4V5erM0WH6k
	 ckHKusvo0ZhoKSB7pGOmxsuV76WjG0cGaimg6bVXPmr8z8V+iLSLd43j2N6S21KcS5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGntES+Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8E2606A329
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 00:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGntES+Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92B961F01565;
	Thu, 17 Dec 2026 00:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468086;
	bh=AuzQDyY9YL4n5pJwxI5OeHlIEmIgkUcWU5+Pwo9pNVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EGntES+ZF70asVEWzQBeZFLj/tUXw6GTcN5lWK4NinUJ+x4Gqelm/mO4QK77rvHCG
	 rIihwDpKZlo45GYkCalLVMqyEXWFlFS2VjBVnoJxYFhU9jgq5PRtjYPtSQC2dVnOXm
	 jsaBDSJsB0Q06mhDnsY5Cgqi69JWm231GULfs1VVzzjWcob1kcSWsBrFeBt3xS3BFE
	 4pxGm1qxnMHorjeufuj3yknkd+dNcZa4ihVq9rtqJF2jsuB6WMWovAKcoxUhasJZK2
	 cMs+7Nur3ERZ0ps6/e9ZP7sRCub/ud/UlIiDmHj7fJsj4EO7hOz0OyO765vKrfICgK
	 nsCNtuwzezI8w==
Message-ID: <sashiko-outbox-274277@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 5/5] selftests/livepatch: Test functions with .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261217002344.3758609-6-song@kernel.org>
References: <20261217002344.3758609-1-song@kernel.org>
 <20261217002344.3758609-6-song@kernel.org>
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
Date: Thu, 17 Dec 2026 00:41:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests/livepatch: PROPELLER_CLANG breaks
  test_klp_cold_patch build
- [Low] selftests/livepatch: test-cold.sh leaks worker and modules on
  error/signal
--

commit 3fc2e25af2d64181366b030a79f3bf96e95383cd
Author: Song Liu <song@kernel.org>

selftests/livepatch: Test functions with .cold parts

This commit adds a livepatch selftest and test modules to verify that
patching, unpatching, atomic replace, and stacked livepatch transitions
wait for tasks sleeping in calls made from .cold function parts.

> diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testi=
ng/selftests/livepatch/test-cold.sh
> new file mode 100755
> index 0000000000000..91a36965ece25
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test-cold.sh

[ ... ]

> +function check_transition_blocked() {
> +	local transition=3D"$SYSFS_KLP_DIR/$1/transition"
> +	local i
> +
> +	for i in $(seq 30); do
> +		if [[ "$(cat "$transition" 2>/dev/null)" !=3D "1" ]]; then
> +			release_worker
> +			die "transition finished while a task was sleeping in a .cold part"
> +		fi
> +		sleep .1
> +	done
> +}

[ ... ]

> +load_mod $MOD_TARGET block_transition=3DY
> +load_lp_nowait $MOD_LIVEPATCH
> +check_transition_blocked $MOD_LIVEPATCH
> +release_worker

[Severity: Low]
Can test-cold.sh leave the test_klp_cold_mod kworker spinning and livepatch
modules loaded if a command fails or a signal arrives?

setup_config() only installs a trap that calls pop_config().  If
load_lp_nowait fails (such as -ENOENT when test_klp_cold_patch has no .cold
part) or a signal arrives before release_worker runs, block_transition stays
set and the worker spins in msleep(20); die() paths also leave modules load=
ed.

Because test-cold.sh runs early in TEST_PROGS, leftover livepatch modules or
a stuck transition can break later selftests in make run_tests (such as
test-func-stack-only.sh).  Extending the cleanup trap to clear
block_transition and unload the test modules would avoid leaking state.

[ ... ]

> diff --git a/tools/testing/selftests/livepatch/test_modules/Makefile b/to=
ols/testing/selftests/livepatch/test_modules/Makefile
> index 6204332cad2e7..6ceef48e7b9d8 100644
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
> +CFLAGS_test_klp_cold_patch.o +=3D $(CFLAGS_COLD) -DTEST_KLP_COLD_LIST
> +CFLAGS_REMOVE_test_klp_cold_mod.o +=3D $(CC_FLAGS_LTO)
> +CFLAGS_REMOVE_test_klp_cold_patch.o +=3D $(CC_FLAGS_LTO)
> +endif
> +endif
> +
>  # Ensure that KDIR exists, otherwise skip the compilation
>  modules:
>  ifneq ("$(wildcard $(KDIR))", "")

[Severity: Medium]
Does enabling CONFIG_PROPELLER_CLANG break the test_klp_cold_patch.ko build?

When CONFIG_PROPELLER_CLANG is set (with CLANG_PROPELLER_PROFILE_PREFIX, or
on Clang 19), scripts/Makefile.propeller defines CFLAGS_PROPELLER_CLANG with
-fbasic-block-sections=3Dlist=3D... or =3Dlabels, and scripts/Makefile.lib =
appends
it to _c_flags after CFLAGS_$(target-stem).o:

scripts/Makefile.lib:
ifdef CONFIG_PROPELLER_CLANG
_c_flags +=3D $(if $(patsubst n%,, \
	$(AUTOFDO_PROFILE_$(target-stem).o)$(AUTOFDO_PROFILE)$(PROPELLER_PROFILE))=
$(is-kernel-object), \
	$(CFLAGS_PROPELLER_CLANG))
endif

Clang honors the last -fbasic-block-sections=3D flag, so CFLAGS_PROPELLER_C=
LANG
overrides test_klp_cold.bb and livepatch_test_klp_cold_func() is not split.
Because -DTEST_KLP_COLD_LIST stays defined, test_klp_cold_patch.c emits a
strong reference to livepatch_test_klp_cold_func.cold and fails to build.

Note that $(is-kernel-object) is outside $(patsubst n%,, ...) above, so
setting PROPELLER_PROFILE :=3D n in test_modules/Makefile alone will not
suppress CFLAGS_PROPELLER_CLANG.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002344.3758=
609-1-song@kernel.org?part=3D5
