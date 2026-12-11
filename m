Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973957;
	b=MzHYkzcAsJwGBtio+jVF1h0n4Gmmv9JBaCOMpevEzRePH1a4lf+QuCqM3mAtmgfk7r/q
	 GMSCpW2ZW5aMmUDJjOfaqnAybDerAEPrP8l9VhOfreMX9+H89O+fSyx0OsH16TFWLRxQy
	 J6OVOhTv9wocLtDwRAeevlGzhFdpS7ByLYdn30Ner+quZ05GZ47617PcJLk0H2diWH5hA
	 qbrvhjBObyojqwYar9YNxMhKsCr/h1vgazue5dVod2tGQBCkiRNgjR8n+iV2CrP6xQUdR
	 B6Lx5+t2LqPckfukPiAwWsDX19UzExQPrcr2s92wj9C1mVPolk3zsaexgJl7MMbUXbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973957;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7NHrQlwftWRlhhuBAuaVTN/aoirDvs/wcQ5/RnKi7dE=;
	b=rXg8URcVtRHGZdsiufpWXu5sfPL5JZk8x8eOQpu9vKld1ANvvc0/2PTCIFlG7RERzS04
	 /9NTfeeIojhU+EP/cL9MIM22Yx+KEYekUCHHY4oFeSszREs2LHEy2bePPKgHTDmfMNQdU
	 LLMSZvaG2Ih7Sq6BUbBX9596QbeQ/reGp0DUzs5lsmX2mKycmJkh3G+fawsOgge/M6HHe
	 l5UDuRORlfwYiWtdbTERsymLynmFeCsHUKkrSjIJCd2mUD7rHwvSfk5ncJP1jGLdQQ/04
	 2KCnBDaVsYUVtyl+Sd0j9pfprZeEaxuxUBT9A3TsiXctXR4K/ZRo6bsG31shYg8QZFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRkbywG4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830C2606A32D;
	Fri, 11 Dec 2026 07:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRkbywG4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 697231F0092B;
	Fri, 11 Dec 2026 07:25:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796973957;
	bh=7NHrQlwftWRlhhuBAuaVTN/aoirDvs/wcQ5/RnKi7dE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cRkbywG4rTue73Qen42Ta1Eq5/aluHq0GYEAGJc4SlGGxnr4n/2apAKtYG/5CSlqG
	 2oPbwN2+bSWS48Y/n0PePQD9WbjaMAAKlj4R1U5yfP0lzCuJcLRJnQEQQ44sobISPI
	 l4UzXSqo5v+0KcZ18Q4wMveew2xrWOfY2Ltfswd4mSyFAKr9qMRYQib8RXLStZXHnQ
	 IBkxoDEspXC/QPW4CEiFk1BMHdAAxQsfQz29u6nv0KZrZKgoMYOI4ZEkktSqTx8zB/
	 G07WlpD+dn7EDTLO/iO3VdtI9/KS5cESdsEIz941eF0cRU91TJk9vo5AO11DkYjroY
	 eWZRBEGtg9RPw==
Message-ID: <sashiko-outbox-262774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stanislaw Gruszka" <stf_xl@wp.pl>, linux-modules@vger.kernel.org, "Sami
 Tolvanen" <samitolvanen@google.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Petr
 Pavlu" <petr.pavlu@suse.com>
Cc: linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org, "Daniel
 Gomez" <da.gomez@kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>, "Jordan
 Rome" <linux@jordanrome.com>, "Viktor Malik" <vmalik@redhat.com>, "Petr
 Mladek" <pmladek@suse.com>
In-Reply-To: <20261211071623.20407-2-stf_xl@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
 <20261211071623.20407-2-stf_xl@wp.pl>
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
Date: Fri, 11 Dec 2026 07:25:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] module/kallsyms: is_ignored_kernel_symbol() mirrors miss
  empty-name check
--

commit 1c13071e120d48eb5e64f820fbce5eba3c560e72
Author: Stanislaw Gruszka <stf_xl@wp.pl>

module/kallsyms: include empty names in is_ignored_kernel_symbol()

This commit moves the empty symbol name check into
is_ignored_kernel_symbol() and removes the duplicate checks in
find_kallsyms_symbol() and modpost's is_valid_name().

> diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> index 698d3db2b37e1..b93ef616a3f14 100644
> --- a/include/linux/module_symbol.h
> +++ b/include/linux/module_symbol.h
> @@ -8,11 +8,13 @@ enum ksym_flags {
>  };
> =20
>  /*
> - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbol=
s are
> - * not useful for the kernel, for example, they should not appear in kal=
lsyms.
> + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> + * These symbols are not useful for the kernel and should not appear in =
kallsyms.
>   */
>  static inline bool is_ignored_kernel_symbol(const char *str)
>  {
> +	if (!str[0])
> +		return true;
>  	if (str[0] =3D=3D '.' && str[1] =3D=3D 'L')
>  		return true;
>  	if (str[0] =3D=3D 'L' && str[1] =3D=3D '0')

[Severity: Low]
Should the two in-tree mirrors of is_ignored_kernel_symbol() in
scripts/faddr2line and tools/perf/util/symbol.h also be updated to reject
empty names?

In scripts/faddr2line, __faddr2line() mirrors is_ignored_kernel_symbol()
with a regex that misses an empty cur_sym_name.  An unnamed symbol after
a target symbol in readelf output then truncates sym_size, or fails with
"bad symbol size" when a zero-sized target symbol shares its address.

In tools/perf/util/symbol.h, is_ignored_kernel_symbol() also lacks the
!str[0] check, so dso__load_sym_internal() (when a nonzero st_name points
to '\0') and machine__process_ksymbol() (when a ksymbol event carries an
empty name) still accept empty kernel symbol names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211071623.2040=
7-1-stf_xl@wp.pl?part=3D1
