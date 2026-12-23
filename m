Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798060014;
	b=So1yYSYVYLw9ajyhWEYp5PWh4REYsDk08mFPZuFqnOqZZFoTW5orI7aKMiF4IWinEDgf
	 Vk2IlrwetPy04MdTJFFH681Mql4mKZqBTHbtqM4R1synohKwlBQHfpjAS76nkJ6nYeKUl
	 Mofwhp/xQ6No6nQuFmH2VMdmbSzvKt2+Cv2bblUF1Y66eFzMzR9M3y2sSW9OzpN46phoD
	 tcm/NOVU4VonjFW6AhMdnHAzOwODrdH++TxnLyoGXpwxRsMRmCqKA/BmdStICUYgmd3RH
	 k39mtVoTEQM03ZGvNhBKIRGeTHvn38uiSOrqFi9W9h4lXe/ROE4+lnhsI6gM7376ekQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
	b=ttDUmtIRdgLjFmmExK6L2rPqhZ/FaeHDLoj4V3z/tljv95tQKHu2TpgJ4DnQn1zTBRN5
	 3Ce15WTKH2s2O/QMtASPNx3v454Mngnhk9wk+s2pyqVrw+1DCS4a922Mwkww0LgIwD2Mx
	 7GhSNv3dG4Ad4iLv3Bivp6EriezYXoXZytC+nKjYpqZ0g/MqtXuV7OIH2GEBaT8H7q+pw
	 Ak/4bL8asZ33tLKSi9WShU/iOyWWemoLTtQBmcviiVWHN4IGmmKoD80wX3OnelpO4llkF
	 3VMEinmF5i0BtWW6OfMUTCLyEAPS/0ho7FaSFDTxR8GMGsq080Y9Uxm3Ar/ikW63jSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097C6606A334
	for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 21:06:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 097C6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EEADukVG
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1521969c88.0
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 13:06:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798060013; cv=none;
        d=google.com; s=arc-20260327;
        b=mqwpMrakWb6VgoGb2/xVxW19/HrkflX+pmCkGXFi7eXevBaBHaugUe1gkDc0AFfybd
         W2j7FiFJNgnzL1NhhpRhtKfsyaLB2a9l0Ll7sqvY7vfD2nNsSPzyVMLlv/pw/EIzL4YJ
         p4bIm48z5T21TvPaoMEFQGJCBhuLwoGU7QlpMprL+7FOsJ3iYKgH44WmDK8iycoavlD8
         lP8j5qteXy59LXfZWkrJtdSiSfzKoGRcvdeEKTihPtV0NuUA6nz2DrsEDy2568waOCfA
         ApbQFuJoBgJC9tFkKq3YbC7axSN9tLriOYWUPlBKPvzcAct/CkvXVkAzEhWAVP9BueFm
         GQ5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        fh=jwZ+sIyWVeobXLgIIePKlTqJkkNDPx5MCh1jzM5i+Bc=;
        b=QY0iF5tmbYFoR5awgWrOnhodvjh5OvK15UvIY4NvzYf1tC8pKxD7yGz0IUWMmo/jRK
         DD4Fg0H5FXnV0ny3IENsbepDFs4oEkFj5AQ1GqofaIzI3mxxhphj44DFHGJu/2D6qpCc
         gAsMai0Y0Jsn/degCFJfPw01Fv7ozCVMYPAdndppsuStH16Okx6A1me2HMPNJCDLbC3l
         JYkep6E9O9/reZsHU23YKgKI0OltvLusKyZRQeVCHc4qE89d1VTVGi++VLW5WBLJ27uZ
         dG+qWVqy00tNvwvvorhtlxJp8ELb7a8OX3hjHIIup3qBwI9YHtIfFXTCIUDiAjPTJCHE
         A4WA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798060013; x=1798664813; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=EEADukVGIs/BiLIqe6JhxFQO0yqL8yvkzGRkSxUwmMI5Lf/E2r2jDx7KwZTlrnXZ83
         IeoiRSmxvh58LcEM44BipS/kOt8o79zn06gj/+U4XDUNSBmwJq8u9rXtWPliEYXPU08T
         6uKuD7FTe6EBCnclTsOZWellxoISWKECE+Nys58181tiSOV0MP3X4T5WYr4vzEZU2g58
         gMDBcsB65qKffJ1IcVkRZs6lS5Ups+WrMjoGAjBuB+4QbZohnASeUI+Ho64xK4q9y/fu
         3/0kJCEQ4vGvn7wTsER8gT4RUNNY5dVFJl54U/DD51fQII31ADLmNgbCaeRcjMIWMldD
         2F6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798060013; x=1798664813;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvfQ7yYyROiwDu0soptMgaeb0o3HkAvxq0O1peZ4TfM=;
        b=TTwrPvJ8M0GdAk+OFh9CqthMMnmxcGTJ0tvN4TXn+0G2syjbeE4L2eNOgu0IRTZZ70
         iKdCiw2pr56VtWJOXiXxTJfQlTommsaByHeS+JFoNfqrPuDCoLZkE/+f8Zwi4cjWw/xR
         uFLF/YavWNN175ypOsJvxAOlb4Xj0gfoPYw+tw7NYnyHcS0w2+FUggGazxjaMki7EZwN
         qKD1myQNEL291SGqrhotkxYtbg7plKrBuasICynMKd2gWuFQx2vrhwDJQdJP0eMx5gSX
         2cpzMsYOFLqHy5172Atnz4ajsi9XPx2ajMIFw9qB18/ATkqFFFmX82VXOcK5Ef9Ny4NX
         n5tg==
X-Forwarded-Encrypted: i=1; AL+hErGh/KXZ2bflq0dbpRaaL/PAVG8gs6Pv61GPZQxYwcS8Tl7CSHIwC+vl60mF/ODVnsffTAjnWM+l1Tzc3yha@vger.kernel.org
X-Gm-Message-State: AB4q+uFVhONIUxU8CJCTUv6XiG7bsqm6LBxjweMgQggH80OMtXgmZznv
	c8UJBzLp70EsguGOJgyoquELnOOcWKflWwBsj83KbQEPV8MhHCeuZTL3B8ybJp+zrE4wrV+N6JB
	4qHVn2eBi8uUTndQtV61AiNs3cSXjfrs=
X-Gm-Gg: AZFdTZflNWuM+psPbQIMRJsOx2LAxSEr75L02ynWaext4HH06nhYqtDERmau3ktNDaK
	qlDC5CvHe6nPBYvu9oAyP2Abq7svq3TeXIJ+7hcqk/k/rpz8VZyanIb9WHao4IlUc0BydCnDI8H
	7C0XXmjn9msC3qKlZZHv+SYmN1UTTXkmW7M07f9DRlNp0DNcrnPT77vp421iabZ3E2PMElDim4U
	ldjFJE0JeRut+59ICGf694VPvY3ziRlBeypZMYAD46Ks1qmSUGttEZh5ChhcIZMAqETyI7NTSss
	GiSSHtKEBC1YI+YMhV+99D51i8CcCNHDhMtqouqYvqevNJhuMr55IDw1FKiW2vb2N3ettVQdcf+
	vS8XJAOXyn0b7gvVb2bIe8YM2rQ1zb1Wa6wbv6tdML2YqX32BB/i9XkjxS3JlmA25eTyl94T1gp
	0D5oiHwJV9lCTVzPl7wDqNmAfyl991pdi0DLzIM4+7EZlpgxw=
X-Received: by 2002:a05:7022:281:20b0:1b5:5915:bb34 with SMTP id
 a92af1059eb24-1c9b40ec12fmr5876314c88.4.1798060012858; Wed, 23 Dec 2026
 13:06:52 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222173018.679096-1-yehoshuapw@gmail.com> <20261222173018.679096-3-yehoshuapw@gmail.com>
 <sashiko-outbox-284744@kernel.org>
In-Reply-To: <sashiko-outbox-284744@kernel.org>
From: =?UTF-8?B?15nXlNeV16nXoiDXldec15o=?= <yehoshuapw@gmail.com>
Date: Wed, 23 Dec 2026 23:06:39 +0200
X-Gm-Features: Aa3M54o37uBI_aEnKStDu4StjxPyMq6TQHHAdJJ6gCPSlXRHIdsaYRgR2Y36_S4
Message-ID: <CAMcanRVjbxQrQ_sfpemUu6ropSvOGHBE9MRT=7Mj+ox7epocUQ@mail.gmail.com>
Subject: Re: [PATCH bpf 2/2] selftests/bpf: Test fexit together with fail_function
To: sashiko-reviews@lists.linux.dev
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, 
	tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, 
	hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, 
	naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, 
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function

DENYLIST does not work here: it only applies with -d, so manual runs
could still fail. From reading the code, the redirect subtest would not
pass on arm64, loongarch, riscv or s390. Leaving the guard.

> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()

v2: added a reason when the fail_function inject file is not writable.

> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall

v2: fail-nth is opened in advance, with no other system call between the
write and nanosleep.

> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()

v2: added a reset right after the call.

Also in v2: fixed a crash in patch 1, which is why BPF CI failed. Since
commit 71531b583c94 the size pass has no image, so two stores in v1 went
to an address near 0.

On Tue, Dec 22, 2026 at 7:40=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Low] selftests/bpf: ad hoc x86_64 skip instead of DENYLIST in
>   fexit_fail_function
> - [Low] selftests/bpf: silent test__skip() calls in
>   serial_test_fexit_fail_function()
> - [Low] selftests/bpf: write_sysctl() can consume fail-nth before
>   nanosleep syscall
> - [Low] selftests/bpf: missing fail-nth teardown reset in
>   test_fail_function()
> --
>
> commit a75fbc2643cf08409cb16eb3a5fb4528022f9a53
> Author: Yehoshua P Wallach <yehoshuapw@gmail.com>
>
> selftests/bpf: Test fexit together with fail_function
>
> This commit adds a serial BPF selftest exercising an fexit trampoline
> attached to nanosleep together with fail_function in both the resume and
> error-injection redirect paths.
>
> > diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function=
.c b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > new file mode 100644
> > index 0000000000000..84601cf4b51ad
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> > @@ -0,0 +1,59 @@
>
> [ ... ]
>
> > +     if (inject && write_sysctl("/proc/thread-self/fail-nth", "1"))
> > +             goto disarm;
> > +
> > +     /* EFAULT, unless the call is redirected */
> > +     errno =3D 0;
> > +     syscall(__NR_nanosleep, NULL, NULL);
> > +     if (inject)
> > +             ASSERT_NEQ(errno, EFAULT, "redirected");
>
> [Severity: Low]
> Can write_sysctl() consume current->fail_nth before syscall(__NR_nanoslee=
p)
> runs?
>
> After write() sets current->fail_nth to 1, write_sysctl() still executes
> close(fd) and ASSERT_EQ().  In verbose mode (test_progs -v), stdout is no=
t
> redirected to open_memstream() for serial tests, so ASSERT_EQ() flushes v=
ia
> a write(1, ...) syscall.
>
> With CONFIG_FAULT_INJECTION_USERCOPY=3Dy, copy_from_user() during that wr=
ite
> calls should_fail_usercopy() -> should_fail_ex(), which decrements
> current->fail_nth to 0 before checking attr->probability =3D=3D 0.  The
> subsequent nanosleep then returns EFAULT and fails the redirect assertion=
.
>
> Writing directly to an already-open fail-nth descriptor without intermedi=
ate
> stdio or syscalls, or using fail_function's own probability/times/task-fi=
lter
> attributes with /proc/thread-self/make-it-fail, would avoid consuming
> fail-nth early.
>
> [ ... ]
>
> > +disarm:
> > +     write_sysctl(FAIL_FUNC_INJECT, "!" SYS_NANOSLEEP_KPROBE_NAME);
> > +out:
> > +     fexit_sleep_lskel__destroy(skel);
> > +}
>
> [Severity: Low]
> Should teardown reset /proc/thread-self/fail-nth back to 0 when inject is
> true?
>
> If nanosleep does not consume current->fail_nth (for example when
> kprobes_all_disarmed is set and fei_kprobe_handler() never runs), fail_nt=
h
> stays armed at 1.  That can fail the disarm write_sysctl() and leave the
> kprobe registered globally, or leak into later serial tests on this threa=
d.
>
> > +
> > +void serial_test_fexit_fail_function(void)
> > +{
> > +#ifndef __x86_64__
> > +     test__skip();
> > +     return;
> > +#endif
>
> [Severity: Low]
> Why gate this on #ifndef __x86_64__ instead of using
> tools/testing/selftests/bpf/DENYLIST.<arch>?
>
> Per tools/testing/selftests/bpf/README.rst, per-architecture exclusions u=
se
> DENYLIST.<arch>.  The test is architecture-neutral (arm64 and s390x also
> support BPF_TRAMP_F_ORIG_STACK, and kernels without CONFIG_FAIL_FUNCTION
> already skip via access()), so hardcoding __x86_64__ blocks other arches.
>
> > +     if (access(FAIL_FUNC_INJECT, W_OK)) {
> > +             test__skip();
> > +             return;
> > +     }
>
> [Severity: Low]
> Should both test__skip() paths in serial_test_fexit_fail_function() log w=
hy
> the test was skipped?
>
> test__skip() only updates the skip counter without printing any message, =
so
> kselftest logs cannot tell whether the test skipped due to the architectu=
re
> guard, missing CONFIG_FAIL_FUNCTION, unmounted debugfs, or permissions.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222173018.67=
9096-1-yehoshuapw@gmail.com?part=3D2
