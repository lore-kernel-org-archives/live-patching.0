Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061095;
	b=AAezMprwYoysVFYjjHAEMz3VtzGLZTL1m5rz5ZVvHh3s3QR+DZnSOGJDImufPeJWSu81
	 pv4Cp+Dkf3ChANsw+F405PcF6ibkcTyj5z0LjxAcwIU966rL6m4XZrLikj3vNQ4JrfBA2
	 nibffgEE9aI4ZBfNDOYxynmztJhFcVhzKOU4m7FJvxv0iuMxYoCxvT4TNSGT88riE6tqJ
	 6/jbEH1XEFoY3TXIkspQhsFsi6zHgTWaNh5IIBlPUEQkgu4DiOFLmLqqT5CnDFcGDNN4I
	 MvfHSqOpopnIRkFARRdLTRzXCHrFxE7UDLKnNwku0bRqL2271ogjEu2FypWRRuj7Wcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061095;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nl1FsmBoOoPCLivR7copzRPldm2Uqfoyf8X4Rn6a7XI=;
	b=XlG+Kr000vL3vTQh+Vb4BiuE1Xmr+mG2BmJcVauWvtoREukCTcdgOEAZZg1dlfRcZkxa
	 iQZRIalCASjufzCHTgjYFVl1AhHCA1J64AIWZhYCdx6UYFogTU4nj3XNtCilqeHV4hkaJ
	 LwLJen3IY5lFSQa2xB8Buf5xUSCwqxI/gIQzSxIZS5y3ow4LhwZ/gXM86qhf2SJb/jueJ
	 GiLG419UxACsV+KnG7HkERNrrdfgnqGCdMSO/TCrfxeIQDS2sQ5Yj1eWxgg93aJj6xHik
	 aR6QnbLDTCIOvPjLm53Vhg+pwPrKrlzrK7ZDZVAxJm21BpiY7Z3ra7vl6iPpZJAet+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vps3L60z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C268606A31A;
	Wed, 23 Dec 2026 21:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vps3L60z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E0B91F000D9;
	Wed, 23 Dec 2026 21:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798061094;
	bh=nl1FsmBoOoPCLivR7copzRPldm2Uqfoyf8X4Rn6a7XI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Vps3L60zVcW+62NAnnfiQhNdO4EBY54GdD0bVF18Dc8ArrXIQE+KGPRgrbU4WkZ4x
	 d1hr1F/pZ4p8SzkViaOO/9xdq77b4DJ71Zjf1UGiKyNVcSSJRApm/OArAgRG1HUfc1
	 h88RlJLoK3NU+pSfHRJeNK/tkjEoUVNdovUyNjKWSlCxUBYhxZ8gRFyctqNviLg/CR
	 pNMWjFZF4RFjx0XAeTXKZ08Ricqxr180ITudwPkS0+wsVAVl8Y07xkMHnujTIR97yb
	 fWb0aCOMPy3m8oMsUMhxjiJ0c8SWuMt7T4AXnIlBp9/RHZtzPwOcd4bnP7BMewYBCq
	 9znIG/r39U8kw==
Message-ID: <sashiko-outbox-286597@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v2 2/2] selftests/bpf: Test fexit together with
 fail_function
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yehoshua P Wallach" <yehoshuapw@gmail.com>, bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org
Cc: martin.lau@linux.dev, eddyz87@gmail.com, memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, peterz@infradead.org, tglx@kernel.org, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, hpa@zytor.com, x86@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, jpoimboe@kernel.org, xukuohai@huaweicloud.com, shuah@kernel.org, naveen@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
In-Reply-To: <20261223210652.17483-3-yehoshuapw@gmail.com>
References: <20261223210652.17483-1-yehoshuapw@gmail.com>
 <20261223210652.17483-3-yehoshuapw@gmail.com>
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
Date: Wed, 23 Dec 2026 21:24:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests/bpf: silent test__skip() in
  serial_test_fexit_fail_function()
--

commit 9613707adceb64666e8994717a74785deb47ae55
Author: Yehoshua P Wallach <yehoshuapw@gmail.com>

selftests/bpf: Test fexit together with fail_function

This commit adds a BPF selftest that exercises attaching an fexit program
alongside fail_function error injection on x86_64, covering both the resume
and redirect paths.

> diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c=
 b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> new file mode 100644
> index 0000000000000..7db8c298a9c04
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/prog_tests/fexit_fail_function.c
> @@ -0,0 +1,86 @@
[ ... ]
> +void serial_test_fexit_fail_function(void)
> +{
> +#ifndef __x86_64__
> +	test__skip();
> +	return;
> +#endif

[Severity: Low]
Should this #ifndef __x86_64__ skip print a reason before calling
test__skip()?  test__skip() only updates the skip state without printing
anything, so unlike the access() check right below it, non-x86_64 runs
leave no explanation in the logs for why the test was skipped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223210652.1748=
3-1-yehoshuapw@gmail.com?part=3D2
