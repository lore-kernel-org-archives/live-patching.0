Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571057;
	b=rrYSIspD9Vx7KOE4+xg8biidZfcM9E8JWnyvgZofOQy3DytyZutUMjVSmAWob4DNjyo+
	 3ZYbfOxt/+2Y/x9QEZ15nyan7BLxiw8cyRo/JK7BOAgeC7BjVIIkyIHWnXyCdnsQ4NoNF
	 IKcUtyip2nPiJq5ClLGL/CTaleiktlqcSluVpIa3CeocybWYXo43ZK8XqA2eMO4x9pak5
	 S9sC1wjH8tzf8e8XChwX/7Cpb7IRsSYwy+1e9onbCWgxCh7E5+IOPpU3XhKWNNncNJDP4
	 urlGPbpHDHUR3rTAYOYFt+A6ddXBntYslNKr1YeK09BJbeP7WBEhqTr6lT8RNi6OoAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571057;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rtQqmq4CbaHZpnx8cLBQHgEx6bBt2XE/pB53Gipwb74=;
	b=w9j5ARUtMGj2ZsBVKO4WcT3umGroqRwAMg2+WR37Wk07zGwzrLSx7wjbaZ+ifkHUfdCI
	 aGg2aB4xiSoXVUKVY++PiZkMgex0bI1LcQO8qUstDUuwhwvu/R/8C4fL1VVjQHOx7xPrj
	 YrKpO5N+UcNZddJHDYgClEroOUmZkoGNT8y0Wf0Np+AG3xbzz0V0O+uDSh+fVKe2eaT1g
	 Pjm3w15J5QU1JAV/ZwlnrEGVYm260HKJGghW5ffNngc6o314ydaaPD1KX51oDEx+/JZhy
	 D13EkSgruUBejGG94akxo0Sj8QT8RKYuTeTDVtdL4kvzFxwajOUvshnIH17TufnvvnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GytvZ7a/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A9A606A31D
	for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 05:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GytvZ7a/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B48B1F000D9;
	Fri, 18 Dec 2026 05:17:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571057;
	bh=rtQqmq4CbaHZpnx8cLBQHgEx6bBt2XE/pB53Gipwb74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GytvZ7a/ClG1bzWO3Q1E6ImCiV3JTjA/qs8wB3AzIcTplKuV0zR9hW9JVndteKznV
	 k2WqY+YhBGUH8xlEzNLzfw8RvnEqe+o6ujMLzYdoBr14V1k3i0bf7zXtVIXwjpNjBe
	 11l/DPXDLBT2mUEamLjDwTwbHW8VlgVkVXF3o2gSL23OoqP6leu0Jhv4JWOWK0b9Z3
	 9YR8TPN903rRVwg/0j9uYBkW6lpmL7bbX+3Oqz7VbwE8uRbTzbKM11Yi2a1HYkMLwD
	 5zSbe2YhsV0se+ss7m9lqcDLm2J1DeF4mOAU5j/kT7CblG8klzHOKpDNKKUM/eiTVU
	 YkxuN71IZedfQ==
Message-ID: <sashiko-outbox-276756@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/5] objtool: Don't take undefined symbols as cold
 subfunctions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261218050926.1846111-4-song@kernel.org>
References: <20261218050926.1846111-1-song@kernel.org>
 <20261218050926.1846111-4-song@kernel.org>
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
Date: Fri, 18 Dec 2026 05:17:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool: missing Fixes trailer for commit 024020e2b6ad
--

commit cf03a52442ae19e423694359071d9739b3adb184
Author: Song Liu <song@kernel.org>

> objtool: Don't take undefined symbols as cold subfunctions
>
> objtool takes any symbol with ".cold" in its name as the cold
> subfunction of a function, and fails if it can't find that function:
>
>   test_klp_cold_patch.o: error: objtool: livepatch_test_klp_cold_func.col=
d(): can't find parent function
>
> But an undefined symbol isn't part of the object, so it can't be a
> subfunction of anything in it.  This one comes from a weak reference to
> the .cold part of a function, which the livepatch selftests for .cold
> parts use, and which stays undefined when the compiler doesn't split
> the function.
>
> Only take defined symbols as cold subfunctions.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Song Liu <song@kernel.org>

[Severity: Low]
Commit 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")
replaced is_func_sym(sym) with !is_sec_sym(sym) in elf_add_symbol() and
started forcing sym->type =3D STT_FUNC without excluding undefined symbols.
Should this include:

  Fixes: 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218050926.1846=
111-1-song@kernel.org?part=3D3
