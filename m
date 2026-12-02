Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796252575;
	b=ingvuJ4mmzzSP4519Jr0L9QXJQkHqR4S3F4iFAGVm08P7+FlFzJ3/7bSwWF05WCbK+Sm
	 jaQBuDeyQzuMTN5Jqmo8XkTWvSnUhGaThJ3zc8JfwSqDcB4vE3g7eQkeS1lJQ1SygS6rD
	 4qZK99jVxLJKh6D8RCHpjzDQZMKF/jIqdtA2MlvAItrboL7QAXSdFq7kQ+O7Ruyx27tID
	 f1bQHGbf2Wi9oe0qRVd19VMhZMGV++1DOkhLyr2yWKolQAItyAXnaWA8g81Q2YEOrC7QB
	 taHkC9kgLB/52Nsg3pwaKm1OrwVi5Sa+Fu3BOwHCbfjeoWNTdzMvAU/IjBhr+FcJ34A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252575;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mnPBI77B+ggGBB9qhai6VgjWH24PdBiszkmYLRZ8GXA=;
	b=AGUEYT/26VppNhiRIAkcxgbwG46ymzGblJaE9jHyrvclk5oXMe6jC/0Q3hNGd6asUjSp
	 G2H+wS1xXkdeb6OCEGzw/f4Ao8SspHZWt1jaH4JXQ/rnxaBpaVk1r5wfMmoohSBEeUgXv
	 yBB2CZbulCBh+L6NpUQQcFsDa3aNGvirvPRXQ10kSwpjPHUoUJG1Eh/MsSs7KzQGtsaEk
	 M7RjgP12qbqK509YI/NSN4wkUvBkldrL6cAL4uch0IWavF3GTlWkliFOiVkF4tYN4DHwI
	 +c9MVIVM5jimHqH3SvP9XT66IYQcAd7CyJ1RabJtpgzm6jTLK/VzJo90atLqAQrgVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7oqnITO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40CE606A322
	for <live-patching@vger.kernel.org>; Wed,  2 Dec 2026 23:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7oqnITO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6521F000C1;
	Wed,  2 Dec 2026 23:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796252575;
	bh=mnPBI77B+ggGBB9qhai6VgjWH24PdBiszkmYLRZ8GXA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n7oqnITOaoDW404QVmJQnc2TTSyGY7hhQsf8A7kMCw6PaRWcNrwc3Xj+peG7Q+hiL
	 8AqkxYNf+Y/V8MqisRX4bfhuztjZ+DVAV4UOxRmLC1/2dMg4TGFtzTTTy6d3QzkQZI
	 RVR8gARhJNjKvj06+gtihBuDuDiToSTMmcE/m7SWvPti1IDdyY80uWz10a+F7rUYS1
	 zzjRszaDEPpRVTuuS7EE5nN8C6wYYRCn5yfgI5b1gBiKQs+f7e/MQF1W+ory5EwZaA
	 E+ADSd9ZgMFR1Mf+PrYYjzXq2yrLETo21QxO4FRzaJlo9djeVd9N8MRBTMkTiLzt7i
	 l4aa4wZnQaymg==
Date: Wed, 2 Dec 2026 15:02:53 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Puranjay Mohan <puranjay@kernel.org>
Cc: live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Song Liu <song@kernel.org>, Miroslav Benes <mbenes@suse.cz>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Longjun Luo <luolongjuna@gmail.com>
Subject: Re: [PATCH v2 1/3] objtool/klp: Build test fixtures with ftrace
Message-ID: <axCjaFZA-HVsX2jK@jpoimboe>
References: <20261022171637.3298443-1-puranjay@kernel.org>
 <20261022171637.3298443-2-puranjay@kernel.org>
 <20261126111625.2523320-1-luolongjuna@gmail.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261126111625.2523320-1-luolongjuna@gmail.com>

On Thu, Nov 26, 2026 at 07:16:10PM +0800, Longjun Luo wrote:
> When I rebased my patches onto tip/objtool/core (b99a5337da3c), I ran
> the test suite on x86-64 with Debian GCC 12.2.0.
> 
> This GCC defaults to PIE. I got the same 35 failures with and without
> my patches. For example, test-abs-and-addressable reported
> "target: no ftrace call site, can't patch". With -fno-pie, 49 tests
> passed and 4 were skipped.

Purunjay, are you able to take a look?

-- 
Josh
