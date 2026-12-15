Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319819;
	b=p1YlGqnIUX9aYJFio+ETWB/uq8aLuc/VJ7bDCmBjtmvAFYyVFqTD+TEVoBEn4DVpPB86
	 /ELujUXVUJBW8qXkeIHq7MZzcX5pOY4Ps940xawijASCcaYnQvt20DQRc0DC+nXMnSYzR
	 07OyqWOncdJaSbht1muXIjmpDteEl7ErgI+BP6QL1BDMelzjiBB5SoQmGrQypTHMWRiY8
	 wyE885jy/tilA7DZ6osFmY6dUXQoCzv/yb1lQ+AkMQilOpJKUYm2964yAbbj3YxXcHaA/
	 RtpLx0ahMNLHJQx7mUo84JqNGCBo5st9AYDNPQg1SrJbf4uHYNqXzfgJisgBIgeISAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319819;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=2vEnH2b430ddfTf2uMxk0jQZ/vzxnrfovRIyHCowLh0=;
	b=qNdVAL6WX7uy+RONpjufXq4HajwWrxM6Iwxz2G6MOqF7f7z6NvWgycjWlTEPdkr+UgMe
	 /TXpNFxIRzSQX/xktJiiqD4iY/fqqoSFLk7dDRAqb7WUQx3rmDFNd3rARxo47KAwPSuco
	 WFnqlmlEyZ6NBlRJyRlR4qAT6wh3ib1afvSOk+Bnj/8MmbsZmulGtQhUBAmAS+XUSkfIV
	 /MNeWfS7FXmIy2KTDbVWZV7YlK5vuyjdvuEw2dHlBi4l+91U3cUikHgHpN0JJxlPTVOjc
	 sq+Y1ltZ7z3on0E8rjYYstLGV8juMpy4bzqCJqpE35fdvWJMakKNeoNIL3Yc8FBq7YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmSqEfyz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94FF9606A32F
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 07:30:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fmSqEfyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BC0A1F01565;
	Tue, 15 Dec 2026 07:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797319819;
	bh=2vEnH2b430ddfTf2uMxk0jQZ/vzxnrfovRIyHCowLh0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fmSqEfyzFq4cVkUNa17xe5WAEIfpiigzWUoDzYz3DbvA9WfOQCeONCM320x65tc1p
	 3Z8JMBSlHW70oHUV3sUYptynlyva6sHx2KeHAeuGYyYbCR/BmvGgWGeiXQ3qQveGVf
	 1LqxKb/s0GS9jz4yHk0kQkXtitYQOTpm1CEJoCW3ScKpyG0NcIOxycMG7JOWlBE+2w
	 mSkMhZBBm5o3JBa5udzjwEwpQ1sW3rZf2kdLyQPFrBfkhIQ2ejN7pW5U3yTuf7HXvJ
	 iZeydDm7eJSYM7Czalx661mD69TpM7Jti+C6nyDcJ3lKqe0C5oqRXCRkynyjt7pHHe
	 NboU6Fq9VQcuQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 35AF71980058;
	Tue, 15 Dec 2026 02:30:16 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Tue, 15 Dec 2026 02:30:16 -0500
X-ME-Sender: <xms:hewga_or5j1qtTa2QPqoZXx9NgHZFku7yVt4OfXKPjNpjXwztmxiew>
    <xme:hewga0cpilghZN3KAbAHvkc3EKAeG455O5kOlwe7w43S1zVSwcc1BY0wbIw6hP5wK
    i7bdA4lvHyfXtYQ3iJV5E_XVMj2_dkKIPaGa8WuCrOgcmyftAuBZ1it>
X-ME-Proxy-Cause: dmFkZTGs6ouOAABTukYtajmUZDfh4Z5vE4mZ+8i6J23VIUzdms8Q0aFzLLoMYunPiVFTbP
    L85s36Fe12nRR5tqO7yOynFZ1zyrj6ZQR1FNNCFDtuPLwq0sK86y76BeYp8ktaRl62XY8Q
    y02IcwsafJ5xDSzEOryld+mHVCU71mFkAdo/EhCVN2bXeGbR2xxS6WMvua8S3ix+UWzuJs
    SuxRFq03zLHL7tSTfKji7kOBLl8J648XHj3qNccK5QedHEe5bg4SR5bGh5qlCk0inDdku0
    gTe7gCyOzw7A4MRV072BNifeHOV/PYFzXxTdVY1fUDXGlsl4phfeKQM+n50QUlVN9rkhWc
    +j7Of5Rflt2M6qPQzMa81aA/R9Ed/d6re+pVK3sBj17m0QknVbeNHs3Am7eVE/HxrxKwz8
    +jCtiqDOAb7DZFQmMGSSztkQddR1vPB6oUNJtngg0HiIlMAFdMgilJCqyJyeC+0KenmsyD
    skCYLgqiZQT00/MtKa58PnlxaoUgb9HX6eB8JW0fAWu67T1MXDXeqqfjjIU1b/uQgBN2Wt
    0PF9YshNzMDAvM9xjP+Yzh+bEBEMp9mBNsZDrtbyMqra0njBq5XaELY077GBEHWiJ3FnUL
    0fvXso4PopHQwDQq7eP6t0EzAR/gxDwlYmk2snkj0BwWBHAhYQBkNWEOOGiA
X-ME-Proxy: <xmx:iOwgazxe5-wPu709WxQNm2NDVxt8wfiDrMlmnDYGGGO1vXi-uN-lQw>
    <xmx:iOwga8OFteAM5MYm0S2nezIMuJ73QZpaj35jeb1nIMJtl8QHJ3v6fw>
    <xmx:iOwga9or6AvApyVKrE0fu3wuX9vL5XspX_9qcJpFi45VHolmO7299A>
    <xmx:iOwga79Rus8NIuyGROgJZwMzIhzTWlnFsiixBVJq7J0uKuIaHCezcw>
    <xmx:iOwga70K0I_pu_aAhMdu7PqmIY64xed7wb6TTkNn-1BngGXTxbIvEgen>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id EEF10F8009A; Tue, 15 Dec 2026 02:30:12 -0500 (EST)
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
Date: Tue, 15 Dec 2026 08:29:52 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, "Will Deacon" <will@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>
In-Reply-To: <ayBktu4oEAfNciYw@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck> <ayBktu4oEAfNciYw@jpoimboe>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Mon, 14 Dec 2026, at 22:53, Josh Poimboeuf wrote:
> On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
>> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
>> > This is basically just a rebase of v4.  I hope to merge this set soon if
>> > there are no objections.
>> 
>> No, that's not how this works. Lack of objections just means nobody has
>> had a chance to look at this, or they don't care enough to review it
>> ahead of everything else.
>> 
>> The most likely reviewer for this would be Ard, but you didn't even cc
>> him.
>> 
>> The arm64 stuff needs to be reviewed before it gets merged, at which
>> point it will go via the arm64 tree.
>
> Ok, I'll split the series up and post the arm64 stuff separately as a
> prereq, copying Ard.
>

Since we seem to have reliable mapping symbols and a fixed instruction
length, could we omit decode_file() on arm64, and just go over the $x
regions 4 bytes at a time, and look for branch opcodes specifically?
I don't think klp needs more from objtool than that, right?

Having to add annotations to the code and restrict what we can do in
assembler just to keep decode_file() happy is something I'd prefer
to avoid introducing on arm64 if we can.





