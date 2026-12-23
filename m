Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027755;
	b=5X6ZlMTjjmqdqjITcdkTa0nmIBqW9OJ6DIcLDCXP5a5EZ5hJAXbfUUsHjaFT06TnUVik
	 X6OZbxvgjSoM2UL1TGiQVt/P7d79MMz/my4JZ4JWdr3hg1l4n0YT12TDm6foxXy9Exttd
	 WhauADmh+fH1lW0WOWI3LrJIzvISPQk58WhUovrBpd7U1ZUP8YcgMc/eYM4BMohp9GU7a
	 7xLI9U40Gt+F3707OQdyoJfNEIMcW1qOOpbkAsE0l9eQkCJA5B8FeLlxvDaRGN9hMaJB5
	 u9MXQi1XTSwqHaKVl7psYkmMJQR0k2F7ChjjBE9rykBFwvjUnrQ7nq7Q8pciaM9XzXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027755;
	h=Received:DKIM-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type;
	bh=omA0B5pNt7KCh8iQlvIXpBp4i642g4gI3SktY13iXGs=;
	b=MEDzHBg/gyO1kiY4oTEUdU0WFLrRI5Oack8JN5C8kcAyZJ/oex4HNnVMs3V23F8WcFNx
	 pvMhbYYGZMDpbGaSwPmiGWIuoWt9NsihOBoyh+jlv6yOOIYVHhFpt4NUcojWI/ZKdvy0h
	 Sj/Oy86cx3L4lshelVF0JlZthVtjnqaKQy3qb1VgKNF5yRHuf1MwyVWxKdafj9mouqezD
	 dJfHdUTx6QijQ64hPOveLUreyxJfMCEDV1Qas3kZ5rhM60e0lDtarfKA/vWSU5v9Fm4yd
	 WtF426vOnA2zcXov/yCu5WdyaJFviX+ppwMI/VWgVEwhGQ8Oim+WX48rAky5/ZbEbIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs7Gqfsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E18606A31A;
	Wed, 23 Dec 2026 12:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hs7Gqfsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15E1D1F000D9;
	Wed, 23 Dec 2026 12:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798027754;
	bh=omA0B5pNt7KCh8iQlvIXpBp4i642g4gI3SktY13iXGs=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=hs7GqfsxVC8TZF4HK8JJs59wwTwuB60xpZCKuEIVUdyO2YRIdD7MiBFSjUHOccMRs
	 CNGKYkG8LJ6cWimV5JRkuOYMuJPw/VDOUTfy4jhw3mFQCrrL8FDI2PAk0Jd6ILfo4Y
	 ztNEi1O/bY+EeBWPIUGlFz1S9TuVVpF4fusnQpXNkpAhRKW5yclvNJYblXLz/8rcaQ
	 ddfBggJGc0uhb2M3SECgHkuPOVdgufKFuWFZW5wdRLz7JOjol7oDNRA5VMb66FgQtg
	 aQMj2G4Z4u9aa2ma0S/DHT5Aag3PiiEnVC6sjums5iXcSQ5MNeKRG03FwbN+WiMTVD
	 OZdq8uwSyoJVg==
Date: Wed, 23 Dec 2026 13:09:12 +0100 (CET)
From: Miroslav Benes <mbenes@kernel.org>
X-X-Sender: mbenes@pobox.suse.cz
To: Josh Poimboeuf <jpoimboe@kernel.org>
cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
    live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
    Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
    Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
    linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
    Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
    Herbert Xu <herbert@gondor.apana.org.au>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v5 22/22] klp-build: Add arm64 syscall patching macro
In-Reply-To: <be0790732a9e9c69f465b0543b91cc69c5ad02f5.1797232818.git.jpoimboe@kernel.org>
Message-ID: <alpine.LSU.2.21.2612231308520.496@pobox.suse.cz>
References: <cover.1797232818.git.jpoimboe@kernel.org> <be0790732a9e9c69f465b0543b91cc69c5ad02f5.1797232818.git.jpoimboe@kernel.org>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sun, 13 Dec 2026, Josh Poimboeuf wrote:

> Add arm64 support for KLP_SYSCALL_DEFINEx(), mirroring the arm64
> __SYSCALL_DEFINEx() pattern from arch/arm64/include/asm/syscall_wrapper.h.

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav

