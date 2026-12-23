Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021766;
	b=tCLJQVMAb1g4QXydXYXMCy3P7qW91qH8uMg8/IckW9rpcazc4318exWdfYLyTcnkGmba
	 Do+PKa87pD/qy7jafMOLaaEYwPf0gPZ97z6ejJCN4qFcAPWPeZdn6XmvVJM7XWtvcrcrt
	 i3IOIoHj2TWG0SY+qbGvjF+CX/W0R8H2ki4zrj3VqEXTUj9eCjG9gFuUqtqHbVJ4obZhu
	 LHJPVNLkgje6sGxsriQbtKcriUsT7h9GyphLAgmoZnUIyt1ePO2NUIb8PQZLOFG9blF63
	 QJoa30k6TuNIhKy/IiisfRCJCP6C4IE/Op6AE3pPwMelRMuIAjTYitMQfNNhR7zKYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021766;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=z1ThKLiS5mguCzIb0ZU6UpcDNzkdd4gm2GKiK6xBARM=;
	b=5feldfOAaAzDFo0xpWI0vSIm1vK68m6/+IalH3ItSEYWGvJRlGNFHzu0Q4zFfVvTVVPe
	 GrMVaFWlamr0dWQ+pqY6bTxrfKgAXMsdMl+pmzA/idLYdQzWVqJNnFAKj0FNCiCQb61Pu
	 1rVkJmXrQkCfuX5iUi1lVC+32la0jf2j+zrp1bL6dIsFhcAWaL7VqQ1/E2nhMF016gwBe
	 JLyKS7gtcupnqhuczbO394mfGRnsoY4br0nqMEOvP8IfjkZAfbMg3aE7vDVDRjmXNHbcX
	 OgYnoRIyndKYVpLryAi6hpUNsLxqiaWPZRQwkwtFrnBgwTKyqfruBiiybKn024lH8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHBRGFN1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925FF606A339;
	Wed, 23 Dec 2026 10:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WHBRGFN1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82FE71F000D9;
	Wed, 23 Dec 2026 10:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021766;
	bh=z1ThKLiS5mguCzIb0ZU6UpcDNzkdd4gm2GKiK6xBARM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WHBRGFN10yIu+eEDOI7EEnGNjq7WPruJO/PSUZg+346YWK4GQsyL8HrqUcSBxirli
	 EULwLalWQEvHHib1twrZJK1JIkWjgITAINe6mOAqiV+XUJocP5xoW1QZnd/a6bMRHE
	 T8lEKXnVaRw61U0py1MqGALWb4CYD4D50N7kXzJrQVsPFDxWSeZgfR67dlAN9RcHJF
	 c+FTWY5aQMjUb5hbXN3jgsJgkpfuO3NpF4TPmFJ617mMgvZfDvi2a/SgsG2QjK7Nv2
	 LTNuJ0ZcNCj+jJl9JBSEuV71IdyiEkVJu9mDvfu6sdwNfG7YUzXwUqiNQgN8kVZKaN
	 sy/CeXHFCYsAg==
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
Subject: Re: [PATCH v5 10/22] objtool: Allow setting --mnop without
 --mcount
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
In-Reply-To: <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <f207d747dab11661afbfbb4821b73ded09e50e7f.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:29:22 +0100
Message-Id: <179802176270.22970.7187331566536641919.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=296; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=nWXXcAlCvKvFpPB8yetu8kyAWiOoXUYwc0gXZWELep8=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmztRc1ef2R954YfNTB/qub09FM66xZxgdcHU6NnlvKvS
 56SubCtk9GfhYGRg8FSTJHl9V5nOcMpuQaa1e/uwgxiZQKZIi3SwAAELAx8uYl5pUY6Rnqm2oZ6
 hkCGjhEDF6cATPWzt+x/BaZZXlTf+uDgR7717WpPG/Inr9eqlTf7MD1OZOuaXtYc9g8JDGGukYf
 tDb0dvF7WPVv4+v+sBvkUobOt7ZunvZp1uzLPY0Zv2zMhqSbhqha95E6vFlk1TwZr0X+rAhriVe
 dynDu5cUbxw1/RAixsZoYb/GdfbOzNKbnr/PbYRdlmpW8Wr3wKnbk13j6PmztzyjfezKppC6+d/
 1eydcfv1c4bdioV32K9ILkljzFM/tm+eObX2Rlif/Lmndi7Xsxtrk2bx5SMDxIrCzYl3r9rY7ym
 W3Sf82/H/1MjytecKfhXPuFRj6HCs9UqnWGVQafEHc9J5OksLD6qUPEu//ipWSsP2F/ZffrLma4
 3cjsOAgA=
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA

On Sun, 13 Dec 2026 23:28:02 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> Instead of returning an error for --mnop without --mcount, just silently
> ignore it.  This will help simplify kbuild's handling of objtool args.

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav

