Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797961228;
	b=TBJrjqp2kPna1Ka3gAtkRAKcvTaAeBxuq733DZGk5ANVAt/8ceooeYaTGY4J/nKyfVtF
	 rHkDuX/d9qBf/BpYTfrEVxn71xZk5/BFYxcVF7ECjAVqepkkbf8AIQpQ6hQLCDyGNSQB9
	 x5YL5mm1qmGFl/jNRv41BMIPXL8/n6ysIcpbGqrQNZ/MRmS9pIE6k1DFskcugVJT0VCAQ
	 2Y7FgON0QFqOdjqX3nckp4dqEN6dHXXryAcbW5r5Jv0MosKlT6T7dTpU/ZM3aki3E4adT
	 ypggrik2RJZvuKjSovF37nn9jRovMHHCUrfEyTPdeRWWZe3nrXw38hgf2FUywvD/rJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797961228;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7aFuT9kOpHbuFDOyAR3OwGYWeOqlD8DabGdAOY+cJIQ=;
	b=HQHYxHQRqr2IiZvY6pQP2K/3M4OYWqBaTspfK3E83dgEkNntV4GR8+HsnFr6gYLlKub7
	 qXMPlcfkpWzQd5m/VqfhnAWwPuG6w+HHIUOAYcqYHLzuihv/U0S8FSgJ/bFQvMPjfwE3N
	 ukq1wcUtTq7iK2+8jgP2+KgEW5y7vop5zP94V1rAvFq4d6OJzsMdgbx91dIY5qRGOtnzh
	 qQvVgfvb+F4fB6FTWtMYdWj1XrFgAJFU3l+tuxqPpU3CMseKOgsl1r/kwbvIFvyBxHKrU
	 oVRbnnsxIBUFONIkUX/INsxQxpN2AI5nzBIz/Y2GREIcnC/jWgQjYXfdKj9M1qyzWjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ciMPe3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EBB606A334;
	Tue, 22 Dec 2026 17:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3ciMPe3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48ACB1F000DA;
	Tue, 22 Dec 2026 17:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797961228;
	bh=7aFuT9kOpHbuFDOyAR3OwGYWeOqlD8DabGdAOY+cJIQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=o3ciMPe3psA1VM2WkWDOz1rj4Eq0kgV/CxmIze9GhWPp+8nKT5beYt7qGNmpvvcKC
	 TG84VV074FLhY6BSCSWR9e/gs6OInbAJh0wceDmRMcSQDmkYWHaJg0iCEYrVVzUnCD
	 XPeGVOqPWi1VJDaSatlSdaNN8M9xI67GaH4ae9pVc7O9C9T9ux6Kog2MgtFjNyis4i
	 76KLWE8Ctyq42EbCvyF1Y+pmFry3STQZxAad4gorWb5x6pCDNdWBWl1ORzvIA8OCz3
	 GLQm/7WYZJP8HyVfJAdGFqmSyXQzqtESOC1mBqXyxa/UYmR0hSfb0kME4nPWKftkLw
	 wLvTWFef+2nGA==
Message-ID: <sashiko-outbox-284744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test fexit together with
 fail_function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yehoshua P Wallach" <yehoshuapw@gmail.com>, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org
Cc: martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
In-Reply-To: <20261222173018.679096-3-yehoshuapw@gmail.com>
References: <20261222173018.679096-1-yehoshuapw@gmail.com>
 <20261222173018.679096-3-yehoshuapw@gmail.com>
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
Date: Tue, 22 Dec 2026 17:40:26 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
  fexit_fail_function
- [Low] selftests/bpf: silent test__skip() calls in
  serial_test_fexit_fail_function()
- [Low] selftests/bpf: write_sysctl() can consume fail-nth before
  nanosleep syscall
- [Low] selftests/bpf: missing fail-nth teardown reset in
  test_fail_function()
--

commit a75fbc2643cf08409cb16eb3a5fb4528022f9a53
Author: Yehoshua P Wallach <yehoshuapw@gmail.com>

selftests/bpf: Test fexit together with fail_function

This commit adds a serial BPF selftest exercising an fexit trampoline
attached to nanosleep together with fail_function in both the resume and
error-injection redirect paths.

> diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c=
 b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> new file mode 100644
> index 0000000000000..84601cf4b51ad
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> @@ -0,0 +1,59 @@

[ ... ]

> +	if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
> +		goto disarm;
> +
> +	/* EFAULT, unless the call is redirected */
> +	errno =3D 0;
> +	syscall(__NR_nanosleep, NULL, NULL);
> +	if (inject)
> +		ASSERT_NEQ(errno, EFAULT, "redirected");

[Severity: Low]
Can write_sysctl() consume current->fail_nth before syscall(__NR_nanosleep)
runs?

After write() sets current->fail_nth to 1, write_sysctl() still executes
close(fd) and ASSERT_EQ().  In verbose mode (test_progs -v), stdout is not
redirected to open_memstream() for serial tests, so ASSERT_EQ() flushes via
a write(1, ...) syscall.

With CONFIG_FAULT_INJECTION_USERCOPY=3Dy, copy_from_user() during that write
calls should_fail_usercopy() -> should_fail_ex(), which decrements
current->fail_nth to 0 before checking attr->probability =3D=3D 0.  The
subsequent nanosleep then returns EFAULT and fails the redirect assertion.

Writing directly to an already-open fail-nth descriptor without intermediate
stdio or syscalls, or using fail_function's own probability/times/task-filt=
er
attributes with /proc/thread-self/make-it-fail, would avoid consuming
fail-nth early.

[ ... ]

> +disarm:
> +	write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
> +out:
> +	fexit_sleep_lskel__destroy(skel);
> +}

[Severity: Low]
Should teardown reset /proc/thread-self/fail-nth back to 0 when inject is
true?

If nanosleep does not consume current->fail_nth (for example when
kprobes_all_disarmed is set and fei_kprobe_handler() never runs), fail_nth
stays armed at 1.  That can fail the disarm write_sysctl() and leave the
kprobe registered globally, or leak into later serial tests on this thread.

> +
> +void serial_test_fexit_fail_function(void)
> +{
> +#ifndef __x86_64__
> +	test__skip();
> +	return;
> +#endif

[Severity: Low]
Why gate this on #ifndef __x86_64__ instead of using
tools/testing/selftests/bpf/DENYLIST.<arch>?

Per tools/testing/selftests/bpf/README.rst, per-architecture exclusions use
DENYLIST.<arch>.  The test is architecture-neutral (arm64 and s390x also
support BPF_TRAMP_F_ORIG_STACK, and kernels without CONFIG_FAIL_FUNCTION
already skip via access()), so hardcoding __x86_64__ blocks other arches.

> +	if (access(FAIL_FUNC_INJECT, W_OK)) {
> +		test__skip();
> +		return;
> +	}

[Severity: Low]
Should both test__skip() paths in serial_test_fexit_fail_function() log why
the test was skipped?

test__skip() only updates the skip counter without printing any message, so
kselftest logs cannot tell whether the test skipped due to the architecture
guard, missing CONFIG_FAIL_FUNCTION, unmounted debugfs, or permissions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222173018.6790=
96-1-yehoshuapw@gmail.com?part=3D2
