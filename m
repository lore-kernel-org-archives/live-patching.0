Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797467667;
	b=Z6mzlsefkVLUSu54qjaNzbchdHtLxGKCJX020p1tUY4+8Jq384vleGcIg2Tpx01q8w1k
	 QGK1lCrCnc4+4GWGaRMIImLfAX84MlFlKfD7dpCfXshoK4AwoDGxiprYxg14ppacYvunD
	 1YvWoDyTZClETLeEj6STRaDPlWtKZg9r4alpGpGmcKxA9Y9XFYq7mHMddYLKR+vUiPS75
	 YfweQLluoay583Sim7HHerBe5MLnTcqnMGRUkA4XqNerJ0y29JCsJdnQzFKygWuNlVZ4C
	 hF176tTaZ+jwzRmAIvKsIQ5/aNLEeQjqMN/tiYb/EZV1ZO7C4u5r7kHiuCDT/CZWvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797467667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=11s9bDCFk9F7mP3TflCSaxGQ1E2qqxcfucoTudDAXFk=;
	b=kt70aeaD0IWNmD614kbrB1slTm/pNQ8ga4ryBp93P1be8MnCD7TdlbySc0dESlGrSSHW
	 SllIKHqHXL0UrIlfTP+7o/O2KqWORe3N/ccmYHAcPsNbsfd1uE4Tqf6Uh0fGheSXEr8ng
	 UfkMTm+rKoehxj28JxKxND1lghyzXX594QUwuqtawwYa+R6z2bsfI7ID999JXj86eZE57
	 Kw9kqxI1hLDdQzQcYbuef9Xl/sruhFz0CNWoJ5encjR9ykpobHwSQWadCagYXjLbrUTGR
	 TpjFNTJOxO8pQlINDd0SMTzFuJHT4lLLwDii0RYHwZKj5hFQ1vRuYvE5UzX1+sxM4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbFGQ3vU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72300606A32A
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 00:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbFGQ3vU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B37321F01564;
	Thu, 17 Dec 2026 00:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797467667;
	bh=11s9bDCFk9F7mP3TflCSaxGQ1E2qqxcfucoTudDAXFk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HbFGQ3vUDi1B0979KdK0PMNu8zkAQGrIEk8YDxtpjbol+w+Pib1hns1/GguyUFVQt
	 9QdTxZJRKdvMHga6f3coyEcVRpjT6Etzvs1mC0TbKJkC4aihf5zWxf/a9w8g2g1jmR
	 GdXg5WITWHWt8B9uy0Oyp4i6tdOPJ+TjzmUEKnmSDy5pkCyx47WMsY/ddl2KGQy02M
	 0AZKaQl7qT2xx3zCjfyzAHvlBLG/W66TDo6VvW3YO2/BNj1yMkZB/Yr0yMQB7Aoor/
	 proAhkQnPA5/3dwsVobB3b2UE3+JprI1UTwCyG4riPLPtI8RjtLXYKW52/PoUSph8g
	 H9HOs+RSLXgHg==
Message-ID: <sashiko-outbox-274266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/5] objtool: Don't take undefined symbols as cold
 subfunctions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org, mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, peterz@infradead.org, dylanbhatch@google.com, kernel-team@meta.com
In-Reply-To: <20261217002344.3758609-4-song@kernel.org>
References: <20261217002344.3758609-1-song@kernel.org>
 <20261217002344.3758609-4-song@kernel.org>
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
Date: Thu, 17 Dec 2026 00:34:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] objtool: missing Fixes tag for commit 024020e2b6ad
--

commit 58ae9727fbfb89dd121a311b726fb8b9f381df8c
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
This fixes a bug introduced by commit 024020e2b6ad ("objtool: Support
Clang AUTOFDO .cold functions"), which changed elf_add_symbol() from
checking is_func_sym() to !is_sec_sym(), causing undefined .cold symbols
to be treated as cold subfunctions.  Should this include:

  Fixes: 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002344.3758=
609-1-song@kernel.org?part=3D3
