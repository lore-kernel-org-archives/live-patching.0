Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021537;
	b=WBhsBU/Ia/kfOkqS4pbanlwLLnGPkxZvR6eMOxrnMDjIbr5PijQ2jRldblZKIC+G50dY
	 6aouKaVrqCg7km0vjsIwgivk7IXa0E2lZS81OY//IyqS/7HTrZjizZ14Tm+ZX9+fwmQhH
	 RqqpBToiP6iv0Y1CMq0BU4yVJxxcFol4W9VHps+g75mLewNpyjzoJYZZk1njN1OPgtswm
	 GqkfO9/MLUgLe1Bv0cOc+ECaAR37omAW7aDQV8zMsyXWJJLLYaR5uf1zu6YsuaomWazhJ
	 clRdVOttOGj3mBtITRcN1RrMg/1cIUEpKfEDzMQKDSbItOYrTVOyxK+3wm6A6I7rCJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021537;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qNeErinMdgBlnl6iVZC4TRPM8hwd9Un8nvTpSKTS68g=;
	b=uM9ihrxNNOLuc6G5G4zruDz3DobVdGBuE/HJQc1uVMceRfmUv9/SvR7J5Rk4pfjK+Q8o
	 sYOsnbmniEZOgHEANqU9Wc1iLWlUeez/Ekc6TdzRcfSbZdvFmdaE93UveasO8rqKppi+w
	 dFZCQKkm81t3y8GOPVua+Rk75gEAemcXUENX2Pkppq1qryYBBTrNkgbmA5I9oEPeYShta
	 GTGmTewBaIPXHIJmeUReHXz27JEvnWSnz2dSmeEseh4Yvd252CIeJf6She3+wA5xKkrwm
	 RDy5hDCWPqRNXhNnVE+dN4M3+RYE9xB6lrwSvrOw2Jr3HUqu7C6zqfAEzsM7lcgzX7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjeWdL1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75745606A31A;
	Wed, 23 Dec 2026 10:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjeWdL1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922B11F000D9;
	Wed, 23 Dec 2026 10:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021537;
	bh=qNeErinMdgBlnl6iVZC4TRPM8hwd9Un8nvTpSKTS68g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cjeWdL1R3p3n5H3QEjVOysD8FdZuk88Dw/WLKfkb6aVYqE8A3z48HdJ+VxuMqBtvG
	 uaz7fQolrfv8PSUAr8chU4+rz9ZM3wSy9MF5P61aHyeOlQZDfnesC5xTI3ex19iSUt
	 mqsY3NZbo+0LrmBtt4F85h0f9MhY/GJv6nsOHckiVmMCeMEL+Rh2+8RSmOS0X/vUAT
	 GQUvcnhJvJK6CqSPMJFxnm0MfCdCytvrCJL9G0ZziVtG5HiEcMqwYqQA9SBpi5L/0y
	 u8ta3wVKq9phYEudMoLThFr+cub6YYALC/EWHnA9QSjWYwRvVLevXkLlz+I1IxU8wv
	 ZuEgAXbsKdjuQ==
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 02/22] objtool/klp: Fix abs_and_addressable test for
 arm64
From: Miroslav Benes <mbenes@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
 Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:25:33 +0100
Message-Id: <179802153301.22970.12172754124411473422.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=468; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=vcwVlo9Kej7ey28mkImOffDMrZC115bgw3dsIl4BYEc=;
 b=owEBiQF2/pANAwAIAYF9a9xEqxssAcsmYgBrK6Gdh/Ge024rvcfzoP1ZJautVBv9OLYtSePjk
 0mJiG9iN4mJAU8EAAEIADkWIQTrvUMeMZRtMCl77t2BfWvcRKsbLAUCayuhnRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgX1r3ESrGywAdAf/Uyt8J0cYRu/6IV6aqQpgjWirVTkvPz7
 gDaPcuUrEtPc63oSu7WGGlS1uyPdSfNHtpvX9MllOfwqZqU6i55l6kg///B0TbTKHfqwmwTLXS9
 0mwJ6UIRmd7WN+/APBqxH84FTKccsXeZUfpfYdS87Z0FoHKw0/ZVfVkYkQc4effo35A3ZZWbiN+
 CKWjDk/Q9teUqBI/xyXtbVb/r2973VbB7A6rhSg2dTW/Vq2SioeMFDAtoEU5flm7Lfx3D5vnZoi
 NrSEV5JisoK176KDJDQ/XzWnfTFKnaErifPL1GlNI++UE5qCZg1v4brGS79ff5WtlCCgXSjvzMk
 k1tP8x7BCxA==
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA

On Sun, 13 Dec 2026 23:27:54 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> On arm64, the abs_and_addressable test fails to build with Clang:
> 
>   error: fixup value out of range
> 
> The code reference to the absolute symbol becomes adrp/add.  GNU as
> emits a relocation for it, but Clang's integrated assembler tries to
> resolve it at assembly time and can't encode it.
> 
> [...]

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav

