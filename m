Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259569;
	b=Tq66axbjWAfxNIEgzaBwIkTJTE2oN+rs8GEo1uWflQZb4WAWgSEYPhDOtqaVTNmofjbD
	 gk3vqqnAyKwp1XCVVts3/47jnSwuj2RC5cSI9A++Pxo6jm6tnmq8Y3Gb+o4rDnxC/5G7V
	 PJMnu0RhIfB6fK60rAzJ8fLU2OR7Jk4z6CjtraWlm3zVWnELLvIffEBhnK4ph5/WbRnsl
	 P335kroH5gW5H0PSotiww1Yk9EXg8YPUYdHeA9H7aIYNhgb+nnKs7KC136PbfIzbnrFms
	 IXb9wWWugAvl9VBRxRN4VY5Tk0+cxd5jFpK9RviaPFcgIVwXTR8rPaURgwnsjIBpNqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259569;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=o+Gaz/9JiU1blyUSJIuWKZ15DPHBYM8cAD+ZBFZUX+w=;
	b=QD5dd+eFFedNfFPJllKC4EjBkVsFs5To6MXRwLtvKH+8W9IP/sUwPCXNeTB3C2jK0O18
	 nub9aOfDqidE6yLbN2o+5fs9lY80014rvicIXVxJv+U2UpJp037820a+FCLi1uwDMav22
	 xBD09BnsvhN3UqhqmGarfErM0m/8EttOf0frIiTQHWZELh+/gU80qGnamq3GpUmx5vUt1
	 Ij487MhfnOG18PPg8UXfmXo2SsnWt6pqTAMxPUIVt4xi8+14Kdibm/TSf1OnbSyCFm01T
	 9NwAgjOyQcxILQpvzXur4m+OviTuxHiWgMfQ4wXwTCihvPWL3vf1unJh6xJe+rh2iFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9SKgr91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4243D606A68C;
	Mon, 14 Dec 2026 14:46:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9SKgr91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E6F1F01563;
	Mon, 14 Dec 2026 14:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259568;
	bh=o+Gaz/9JiU1blyUSJIuWKZ15DPHBYM8cAD+ZBFZUX+w=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=g9SKgr91v9/y9X6XJmMwL5QUD6OOKU7EFaPXcCMwKoBj4tJineXL/7aEzZCO0HwkI
	 LZDMwty+90ic9sVctYSsgg3ri4mxTiT7043HioPcD38Xl6AJ/sKzQ+1QhJroU8V4Pd
	 ZxccHmso/gxyTQ2aoEAgzmspTh6ZdQB5JMeFuOQqOSxBx3WSCR5hcwyjeU32yqAHyX
	 vT/OU5Cbpvdet3KdMbpL5ViDnVhgp+TS6TdCbCjN2PgM6KLTzNjy9dREtrFKgpCcF5
	 eMyRVagyJeXSeB48I58+9jMEr2NjRKwnGc+W+88U7mIi1Fs8CZPuLU2mFGvODA99rS
	 KJTncpmk/eu0w==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7B7C0198003A;
	Mon, 14 Dec 2026 09:46:05 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 14 Dec 2026 09:46:05 -0500
X-ME-Sender: <xms:KgEga_ieqP0pYbOzRRmoszKT8Ul4YQ45ENcxzxsfWW6FtR3yq5oasg>
    <xme:KgEga21TzfcnkphwQONRSszWR1KO6rIORfdfputCD3yQj187V6g2unWP13AzQUdNv
    C6rK_g-JAT3GSw6dJ_qpHoD9JDgvLNoblBWXBPPxtVeaEY0ujGqCWJl>
X-ME-Proxy-Cause: dmFkZTEdips3GUyrvv9ORNSnB8eagLTvSBO/aoGMt7z7o+9UEcENhpS0YdqtxidYzur02K
    h0ZbbMrcprXNi7iTQypfyxniWmkKcYSIXbt6rDOfsTs9qr/96EbzRJcgccGpTF9+k+uclS
    Qc1C9/r6pMtNk6djQWA6U+WJx9KYv9qD+2AlYYEFSZKVm2tqjeOYEBP0g4Oe5LREcid2f6
    6DYb43J02eoCINfniYvy2NTKtYELyy6eDovmy6Mmq6RWHnQDvqZZPu3YiUnJI7OWDn7R2V
    ZbqsRoEMqrZABeXnzoINfP3H1J57mcMyB2laDSgBe729EqeLtupREHcwUcZaRC2a688ITp
    NVCGTp3Oa2rV//wrDy42O9NVlqIdhDSsmzuNEHlVLCFzpq8zuntOosZM3Q9+G+czmf/QXz
    oCocSr0aqKMBG/PT5JkIPBOiswzTcb1qudTYnX6NDJnrmG47wFM0VEPGWNZr3H4eKg+Xzl
    9rQpuVq6RomSu/cUtN72KLjRY16PHg1Iq3PNJJDaAL9kdBQzMXYMd/JdCVkNe7Y553mEbg
    wdmTBY8syu1MddwdUbvH92WwIxfl+SB80UlH68wV0KSRWj5NaLYFPIaCNQGURoCrncl8n2
    pDpCXyhH4f4BFughzY/VECWCxIaYdK4KAJ8pLssil7h+m6UlVPDhstbcH8gw
X-ME-Proxy: <xmx:LQEga8JEmi5a646rdhOjUPzY7-ln01JImKzZb2wmI9qrcfEyo7BiFA>
    <xmx:LQEga0FJRBRifTkNAdFQagllPZFUu2vACJfLuAzN7QkojYRaZk1d-g>
    <xmx:LQEgaz6gdfb-WPCCN78eYur7vtT6nR0Pz9dn1u2vtl9VXzI1oadbfQ>
    <xmx:LQEga_1LGDBHcFUKilM4FIHSBfKUfCS_8KHhkJGR2lBLtZwjl44mOw>
    <xmx:LQEga_j6yHNgdi8o2uLVzZEm3F6QBPw6mwXFlSyHlV5NPODuUbG8m1E3>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5A881F80096; Mon, 14 Dec 2026 09:46:02 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 15:45:42 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, x86@kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, "Eric Biggers" <ebiggers@kernel.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <a2b79957-bcbf-4889-9899-25cc82bcb995@app.fastmail.com>
In-Reply-To: <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
 <5e4da3da-62f8-40db-9995-a54c28217795@app.fastmail.com>
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, 14 Dec 2026, at 13:14, Ard Biesheuvel wrote:
...
> However, I do agree that explicitly putting data in a code section
> like this driver does is something that should be avoided, for the
> mere reason that it does not *need* to be there (and who knows
> which instructions those SHA constants disassemble to).
>

The flipside of course is that .S files that do require data objects in
.text sections must emit those mapping symbols too, and the SHA-2 code
fails to do so today. But there may be valid reasons for the compiler
to mix code and data like this, and that should remain allowed.

