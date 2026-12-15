Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797304073;
	b=uUPhAnVannnRoFcc3EneMvJw0CeOJdyWuMdIMf7YXk4iDAkeDkb7rEC4xpaJmvt6NVUa
	 ShXf2NNNA55Xl8wjn7cef4S4Ue+uc3ruqIydCtVH8ZBqw+h+bwD1zApQ1EzkIFFVLB6z0
	 K2y8uV4RTk26YD7AkqdIM57d3gY80te/rw6VTittP29yEeihyfdLWcG0+x2vNXgzKdd68
	 emeO29ytWppObhLNV9pA8ycxa83pyDqxLHfBFw7K1t2WFE9lTv1WCHUJzHyDNlblxdUrD
	 8sjp7tGaU36DIYsAG/to2sU+6tYUuqW68I3s+vYu30dL+G7dn57sUfmt0uvxfqZktLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797304073;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4am8yaYVuWKa7CjlRPP3LLveNdpJ7hwEjn6feh24oTI=;
	b=GHm0rL818K3I7ch0rKY3bh01wYR/Wtwg37fm8d3P1v5UxQxnID5edvVIGsHvf06np8C/
	 pqQEDOelycCdSGiUq4PMe4loHXRgUvWvKvhEnYTSXJIHTNSXkdw/mIEIjfsBpFNNv+nyl
	 DYP9hyiLZ6Wy/Wzb4iB/pREjPymp4sKA66izNrU04ZNJCfMf7qH736hhQegcKTDIvy0ru
	 eJDFP9efbY0FjI3fBj8RcFmlJWVn4inonZABozkV4r9+5HgbCim63QY74wAPlbSGlEnW4
	 45lO3+r/yaTKfqfljQW3P3e/Hb8AaDUaHPrwJYUsFqx5WmDI9ovzD9N7IWhH4DPnzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maBANu9o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016B0606A327
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 03:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=maBANu9o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C831F01565;
	Tue, 15 Dec 2026 03:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797304072;
	bh=4am8yaYVuWKa7CjlRPP3LLveNdpJ7hwEjn6feh24oTI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=maBANu9oc2ZxPb8VHU0SGJlwifpBSW1K64QUYjdqa/YSx0kcgIm5yg283xK5XVDr6
	 zXLBKxc7Rt/lwDOdheKEfCW2rRA4DDZZrYgSs2x7KgKZsGPA78PMPruZtp/MzyG2Fl
	 Vgf4lKPLpQfk30boO0Tnk+lsgkk6VWZiTBbbdc73GEaSX+8cJtepSdy0TyFbLFiKsM
	 +R9LqyLRTgbhTu2a6Tcrar1VdtKKoSZUWNmE3U6Wb+XDA06PBg8uzVzmFqhIvi/+uf
	 OI8a7R8moFXllA/M/WcwbAVsQskIGUhI+s/vwO3hCN3regCr0fhBEkYqZd4e8HYWH6
	 SasplYbfolexw==
Message-ID: <sashiko-outbox-269899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 4/4] selftests/livepatch: Test functions with .cold
 parts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261215025125.3778187-5-song@kernel.org>
References: <20261215025125.3778187-1-song@kernel.org>
 <20261215025125.3778187-5-song@kernel.org>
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
Date: Tue, 15 Dec 2026 03:07:51 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] livepatch: klp_for_each_func_static() omits stack_only and
  truncates funcs
- [Medium] selftests/livepatch: weakref .cold symbol breaks objtool
  builds
- [Low] selftests/livepatch: test-cold.sh leaks modules and worker on
  failure
- [Low] selftests/livepatch: livepatch_cold_part load can be folded,
  breaking IBT
- [Low] selftests/livepatch: unchecked NULL livepatch_cold_part drops
  stack_only check
--

commit 9f8b46ec872e6909ebaf8603e24b1ac5f11ca7b6
Author: Song Liu <song@kernel.org>

selftests/livepatch: Test functions with .cold parts

This commit adds a livepatch selftest and two test modules to verify that
patching, unpatching, and atomic replace transitions wait for tasks
sleeping in calls made from .cold function splits listed as stack_only
functions.

> diff --git a/tools/testing/selftests/livepatch/test-cold.sh b/tools/testi=
ng/selftests/livepatch/test-cold.sh
> new file mode 100755
> index 0000000000000..b7d2241b9c537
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

[ ... ]

> +log "% echo 0 > $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled"
> +echo 0 > "$SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled"
> +check_transition_blocked $MOD_LIVEPATCH

[Severity: Low]
Can abnormal exit from test-cold.sh leave the test modules loaded and
test_klp_cold_mod's kworker stuck looping in msleep(20)?

The EXIT/INT/TERM/HUP trap installed by setup_config() only calls
pop_config(), so when check_transition_blocked() calls die() the active
livepatch and target modules remain loaded.  If load_lp_nowait fails or a
signal arrives before release_worker runs, block_transition is never
cleared either, leaving the kworker spinning and any livepatch transition
stuck in progress, which poisons later tests in the suite such as
test-func-stack-only.sh and test-sysfs.sh.

In addition, the write to $SYSFS_KLP_DIR/$MOD_LIVEPATCH/enabled ignores
its exit status, so a failed disable write makes
check_transition_blocked() misreport that the transition finished early.

> diff --git a/tools/testing/selftests/livepatch/test_modules/test_klp_cold=
_patch.c b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_pat=
ch.c
> new file mode 100644
> index 0000000000000..e598b106be84e
> --- /dev/null
> +++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c

[ ... ]

> +static noinline __noclone int livepatch_test_klp_cold_func(bool *block,
> +							   struct completion *started)

[ ... ]

> +static void livepatch_test_klp_cold_func_cold(void)
> +	__attribute__((weakref("livepatch_test_klp_cold_func.cold")));

[Severity: Medium]
Does this weakref break x86_64 module builds under objtool whenever the
compiler does not emit livepatch_test_klp_cold_func.cold?

When the function is not split (for example with Clang without AutoFDO or
CONFIG_CC_OPTIMIZE_FOR_SIZE=3Dy), the assembler emits an undefined STB_WEAK
symbol named livepatch_test_klp_cold_func.cold with sym->file =3D=3D NULL.
elf_add_symbol() marks it sym->cold =3D 1 without ignoring SHN_UNDEF, and
read_symbols() then fails to find its static (STB_LOCAL) parent:

tools/objtool/elf.c:read_symbols() {
	...
	pfunc =3D find_local_symbol_by_file_and_name(elf, sym->file, pname);
	if (!pfunc)
		pfunc =3D find_global_symbol_by_name(elf, pname);
	free(pname);

	if (!pfunc) {
		ERROR("%s(): can't find parent function", sym->name);
		return -1;
	}
}

Because sym->file is NULL for the weakref while
livepatch_test_klp_cold_func has a non-NULL sym->file and local binding,
both lookups fail and objtool aborts compilation of test_klp_cold_patch.ko.

[ ... ]

> +static void *livepatch_cold_part __section(".init.klp_funcs") =3D
> +	livepatch_test_klp_cold_func_cold;

[Severity: Low]
Can the compiler constant-fold livepatch_cold_part into
test_klp_cold_patch_init() and defeat the .init.klp_funcs IBT workaround?

Because livepatch_cold_part is a plain, unmodified static pointer whose
address is never taken, IPA read-only promotion under -O2 can fold its
initializer directly into .init.text.  validate_ibt() only exempts
.init.klp_funcs in the non-text data-relocation check while
validate_ibt_insn() still checks all instructions in .init.text, so
referencing the non-ENDBR .cold symbol there triggers a "relocation to
!ENDBR" objtool warning under CONFIG_X86_KERNEL_IBT=3Dy (and a build failure
with CONFIG_WERROR=3Dy or CONFIG_OBJTOOL_WERROR=3Dy).

Reading it via READ_ONCE(livepatch_cold_part) or marking
livepatch_cold_part volatile would keep the relocation in .init.klp_funcs.

[ ... ]

> +	{
> +		/* .new_func is set by test_klp_cold_patch_init(). */
> +		.stack_only =3D true,
> +	},
> +	{},
> +};

[Severity: Medium]
Does klp_for_each_func_static() silently terminate iteration at funcs[2]
when livepatch_cold_part is NULL?

include/linux/livepatch.h:
#define klp_for_each_func_static(obj, func) \
	for (func =3D obj->funcs; \
	     func->old_name || func->new_func || func->old_sympos; \
	     func++)

Commit "livepatch: Allow user to specify functions to search for on a
stack" added an -EINVAL check in klp_init_func() for a stack_only entry
with both old_name and new_func NULL, but klp_for_each_func_static() omits
func->stack_only.  When livepatch_cold_part resolves to NULL on a build
without .cold splitting, klp_check_patch() and klp_init_patch_early()
treat funcs[2] as the array sentinel, bypassing the -EINVAL check and
silently dropping any subsequent entries in obj->funcs[].  Adding
"|| func->stack_only" to klp_for_each_func_static() ensures empty
stack_only entries are visited and rejected.

[ ... ]

> +static int __init test_klp_cold_patch_init(void)
> +{
> +	funcs[2].new_func =3D livepatch_cold_part;
> +
> +	return klp_enable_patch(&patch);
> +}

[Severity: Low]
Should test_klp_cold_patch_init() reject a NULL livepatch_cold_part before
calling klp_enable_patch()?

If test_klp_cold_patch.ko is loaded directly on a build where the compiler
did not emit livepatch_test_klp_cold_func.cold (such as GCC 8, which emits
.cold.0), livepatch_cold_part is NULL.  Because klp_for_each_func_static()
stops at funcs[2], the livepatch loads without protecting the replacement
function's .cold code during unpatching or atomic replace.  Returning
-ENOENT or -EINVAL when livepatch_cold_part is NULL avoids silently
dropping that guard.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215025125.3778=
187-1-song@kernel.org?part=3D4
