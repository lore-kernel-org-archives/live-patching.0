Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796945017;
	b=yRx9Yf5k5dVY41n1KvpK0B5g7C0/9+j+q71xhKKoSJ79fk/uVFmLCZYnJlW8lNX810JN
	 5A0iTLqqv1iIhex2zJn185MdEO2dAAVXLafS0RqKHGv6vQOJjWq4xafAhfCdtnRe0QVUg
	 2jtGTWublZBcQmVOVf62VUTwJq/5SZIMqxWhdcQhrcF4FXjAboCx8aZQ0amK1VYVyEAId
	 uAFH89Z8AOHgW+VT6wMZKr6thDndStKn5iAmOIIkc5Zyo5i+jIuqFwWDWCcd57SNTmDfR
	 Ll90oqawI/pRNtfxrm5vp9/ZOadysTGC9wGK7s9quGtqxcqLfHBL/7mIRf/jGWgK6bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
	b=qARqmqYWGVjmA9SXEj2mSkBjS6RepSnIDWzIfj6ycuxZnOGnLOjQQOcXS2whhZgSfsqj
	 v31RRNv1B5mhLrHBeyDKpboU6sQscm1pnXPOb8qj8IOogc3pozE+G8OSkVMsXuLNmh8K3
	 GjpvoTZN8f0hHgfV3lcTDl9eOCpibIwbqeCvFIRsaly1v8egJ2n0cNu8hZ3eSKJuHp/9x
	 k93Pqq/4OnRsvcyf/FP0ta3F+nXIXBFP30bccIlKrL8LQeItaG0s3LdKdlYHUNSCz6+JC
	 XfX0md9zY7VHR6fBZ+lsWEvHMzT89685N/HqbiYfTPorX482aUVuPy35frFOxspvKUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W+AloT72;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.46
Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD7B606A31D
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 23:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W+AloT72
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7cc3eb09dd2so162546137.2
        for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 15:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796945015; cv=none;
        d=google.com; s=arc-20260327;
        b=m0/YiEwj2jEZJFcZOVCNK+VxOBD2Irx4dgn3gvK+ZTlTI3l4127GSYQMdY1IbdWCUr
         iyElij1P7lkDeK/mf7cKppgT9G6p7YEWjdqS53VTwkObnRkU+ys7liukq5JzSIaExjt/
         3X+tHzWf6eE7Qo2hVAtxpL4wk+JEsJZ5WAtvJOYocBfY0pKjoWTGSKumo3aCV41nj0Pj
         Kd3tS+/ySLPDfXLEJkECvJIwii3w4hW0MYcYMoaE90csIwH+ejzEL4lMdezPLJOXKLZf
         foyx3vP14IXjvXW4BrFm1ZG9B6OF1AkTvFqCxUmPylVEO0FXcfT9KMFAuADwElvvfEOK
         Y1Tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        fh=OUwy4w1hOwDreBb5Ul58Yvjh/dxyE8tbVl2QFWC6JaQ=;
        b=l1wH+DQXNLjiQ5VT9AA6pxAW01tUHoGaMupae5zEqMvnhrJnO3S7XLLu5QimRp0Gda
         d+6kXcNnpJuxJVTQcXePmsbqVuhSI3qsfsdBU0v8FgAb0bP5+a2KUueAsaNvVZs0TRI0
         iErlC59FXy88I77gcunMRbrrWyPMFCmvYjY/8qmfCERamWt3HsnW8/DjlfFprHU4DF3C
         43k+BAClaEDbllGBf1s/dma8w8ThuCQRj8hAYS1sgciznO7eqL0ItLmzBmR4ytzpUui3
         RjjeYcYJxF+ifkSkcXDYE+caqxA8W634/qsudH53ZEpQH407C6P7yI4+S4jtWuvHceIv
         kMyA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796945015; x=1797549815; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        b=W+AloT72woxQFjHt5T8VZilkbJzEGPBtBEmiSaZsvUjYXP3bpAHYiIFm/3dPyYyYUg
         ZQD4kePAAqAvWoOnO6qsPN0XpwE89LGFspM++ebMqaaIqJ/pitZQY1gLjeYN5lvbJzBd
         3dYgd25nmQPdbhNbhjS6DDMJiJOU+xGTS8w4VsnZZ7UdOLfVqFFIUiw+vdGZ8qUkLM6w
         nimTX0WpNLc75HDTTE6/2YcxXfIM0Z4bDqcyhYXGnzzI/6rna6c9Q1RI0lenjUdzfVoO
         jAJZBqqzWbEc52kT703j5syJcwEJDOm6xnLhIZXgTQ0AbQCGP0vcqzZ0045lWhIzn0F0
         M4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796945015; x=1797549815;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZY+4Lxwk3vqZE1co/+UEMy1gvm8DfCBSs/uH5gwtdHc=;
        b=JAwCd78xH5DDvBwLaBnuU/qNK/MhMaWPtP56IC7fsGlEgWBkNLqqh8kbhxTyro60Al
         E5Vi5LYKdxLRVpDupgMwGROjI+Rfs1ZydbIvL7Bx0g91c6Rgg66eQlpF3hX4BmWx5bZh
         r9u/cTe+zK2/SZqsZ6iw0Uuia1GGMW+vRJS88hARn4aZNNNdm4RnlZXYnDUTQkfS/o4O
         XLrNbg6lT1nySxtNdc2Z9A0Asod9Af8KE5jbztKbUNYoDcC1HcYt5ONGVVJP02AR0gjC
         DaFu8Q4F+okXwoQlQH6k93cQzI8TDo+6uUlt894HeHqnHZ5NCc25UDzwZNEAh88vu9z8
         J4kQ==
X-Gm-Message-State: AB4q+uH3sMkXb0yttK40IJd/m+uTW3aLqlkMq9goNqMBrDudhJiM171u
	4y2PjNNUojt9cWFX72VyLA2T2tyfsrbxnIV30xAQ8ffvSUBl7vb0ENENO6tYbJdMR87stJlSLlM
	OgT0P1oDAy/8qbwT+5lCiiVFjPRywJoQLGE5c4EwGnkA/9anPknBMvrge8ok=
X-Gm-Gg: AZFdTZeEF3m+x5nUY/74ySVErVHQUi+5ck7v9Xg1Mvqc58OGN+UpugWb7PRnYySMhNs
	0WLSUtcAKe7V+0tU6GiR13/Gn8eA0dkmqwVVnFYZei9u0hRoXcjpkl98yXW7dklTE/YDY/MUwZD
	kr2omP4p486Ly/SytTC/DOyfWFAfX1aVSH8FqWjUXRIwcYIMods5MAcpj8/6tJnUsLHDyiYZoUZ
	dyyIgVrbFnTlKLyXwPWnu3qxgqK8RAwCCcnBz0bnTLYaL8A1Q9IymfjM30Js5DhWzoCtN3w9KlQ
	rID/clsTvj4+HYRhX6LiZ9ctvtF2/YpJpf4aBoeI/nXVlbUrhuLo4zLMgQFF1iHCJHV4G3KPNBb
	kczn0qs6jCwhdh+w6s6sztE5rZa4MCuyWeUM0VFP1y6wL6yPeV6c4fh3oAWFwoaReNND5Si3U41
	K5ga6OQcALVHtX
X-Received: by 2002:a05:6102:951:b0:7d2:7dcd:7c99 with SMTP id
 ada2fe7eead31-7db73067cd9mr693945137.7.1796945014986; Thu, 10 Dec 2026
 15:23:34 -0800 (PST)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209203906.800579-1-song@kernel.org> <20261209203906.800579-4-song@kernel.org>
In-Reply-To: <20261209203906.800579-4-song@kernel.org>
From: Dylan Hatch <dylanbhatch@google.com>
Date: Thu, 10 Dec 2026 15:23:23 -0800
X-Gm-Features: Aa3M54pyCulNYQ0VF2W2FN8qvXUuL51bjuNwxwklypCZFUXjSzdIT19kssQlTwU
Message-ID: <CADBMgpzoLCG_A-DrT4A9Y2C24Z+VcCDOW_tGoN327fUDtBe02g@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] selftests/livepatch: Test functions with .cold parts
To: Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, mbenes@suse.cz, 
	pmladek@suse.com, joe.lawrence@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Song,

On Wed, Dec 9, 2026 at 12:39=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> Add tests for the stack check with functions split into a hot and a
> .cold part, as Clang does with CONFIG_AUTOFDO_CLANG=3Dy:
>
>  - A task sleeps in a call made from the .cold part of the function
>    being patched.  The patching transition must wait for it.
>
>  - A task sleeps in a call made from the .cold part of the new function,
>    in the livepatch module.  The unpatching transition must wait for it.
>
> Clang only splits functions when it has a profile, so the test modules
> rely on GCC, which on x86 moves the paths that call a __cold function
> into a .cold part.  The kernel's __cold is empty with GCC older than 14
> when CONFIG_FUNCTION_ALIGNMENT is set, which is always the case on
> x86_64.  So the tests need the modules to be built for x86_64 with GCC
> 14 or newer, and are skipped when the functions have no .cold part.

Is there a way we can still test .cold Clang with
-fbasic-block-sections=3Dlist=3D? With only the block (c 0) in the hot
cluster, we push the rest into a <func>.cold symbol that objtool
already tracks via func->cfunc. Since __noclone is empty on Clang,
test_klp_cold_func() would also need to be non-static.

Something like:

--- /dev/null
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold.bb
@@ -0,0 +1,5 @@
+v1
+f test_klp_cold_func
+c 0
+f livepatch_test_klp_cold_func
+c 0
--- a/tools/testing/selftests/livepatch/test_modules/Makefile
+++ b/tools/testing/selftests/livepatch/test_modules/Makefile
@@ -16,6 +16,12 @@ obj-m +=3D test_klp_atomic_replace.o \
  test_klp_state3.o \
  test_klp_syscall.o

+ifdef CONFIG_CC_IS_CLANG
+CFLAGS_COLD :=3D $(call
cc-option,-fbasic-block-sections=3Dlist=3D$(TESTMODS_DIR)/test_klp_cold.bb)
+CFLAGS_test_klp_cold_mod.o +=3D $(CFLAGS_COLD)
+CFLAGS_test_klp_cold_patch.o +=3D $(CFLAGS_COLD)
+endif
+
 # Ensure that KDIR exists, otherwise skip the compilation
 modules:
 ifneq ("$(wildcard $(KDIR))", "")
--- a/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
+++ b/tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
@@ -42,8 +42,9 @@ static noinline __cold void test_klp_cold_wait(bool *bloc=
k,
  * test_klp_cold_func.constprop.0.  "return 1" keeps the call above from
  * becoming a tail call.
  */
-static noinline __noclone int test_klp_cold_func(bool *block,
- struct completion *started)
+int test_klp_cold_func(bool *block, struct completion *started);
+noinline __noclone int test_klp_cold_func(bool *block,
+  struct completion *started)
 {
  if (READ_ONCE(*block)) {
  test_klp_cold_wait(block, started);

Thanks,
Dylan
