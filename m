Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485823;
	b=uusr1HY++RttGxkrZYuD3j9aNOSbuaRdQZyfbFtwpn/pFYgVahCA9i79wLQumdo4rsDw
	 EMLRMgRN8cCEJYlST0bjU3dDhK5oSMI0AUw6t8giBOhe1tAvdvshZpkmSwfy/T5GLSOl9
	 um/T7Cn1F1uVW+Auz6wnHoYxgO5D2JwEjmwFlrgQrdYK3DN3WOUqypv2QCd91C9Up2DQh
	 2YNqu2aRKq78PUTZ8PeQkg9uXHMV18AOiqlqdaCPumv64+hW6PjLZJkF0NHPyADjlLjVn
	 OIsCTFhr4IGaQPnd/AlnH5YSkKdFZSG6ath6O+n0w2kqWHHfY/IJHU7K9uqZBTuhctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485823;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=ELHf4ia4bo1g0hc+d2fpzdc27AuaKfG/u8XOUG2Z7R8=;
	b=SQNLc82HNUer9oSRp2z7f2ktRm2qOgz+YbN8mGtrRC/s+7kXcQOk9iKufykW7FZ5Nd/H
	 swuZ5TfwQC1A87caT2YCCZ/t8oq5+Fp/0yHyP0IQZvFMvO6CzkunLm7f/XM+LNn0ThaE8
	 C9uYSsBpTZ/Ksk6uwYVh0DpEXctsL0LGrDuRWFBhLMtrtlLrCtVEng2cSelrmbIzHfG6/
	 imwXs6MPDUtnedT3VSq6sGSQ3rIRtX5gqYGiU5vyI/rm0D6Tfy9A/9sUbgYq/QkE8n0l0
	 3Xuoka8GfXruhoEtv2A/7yqViG0HDxdsDzFKVlDin+j2GLLgXy5px4WCs9CXL0fuDEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCeH7jLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5D6606A321
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 05:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GCeH7jLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C881F01564;
	Thu, 17 Dec 2026 05:37:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797485822;
	bh=ELHf4ia4bo1g0hc+d2fpzdc27AuaKfG/u8XOUG2Z7R8=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=GCeH7jLrvzowpfgixRgGcw6h5KbmQ5azCeLaiZFsGQ23I+JmAtsKbOfZ1z4F5RmEW
	 9IBccy3tf8r3QMS8hU9E8W7iM9cw85guI4i6QSzj/zjvrqAdCRP13zFi9wHJFec2Sa
	 2aBmHFqAl9BfWaBFEEhqKcuHTVR1+x9cWWsRJNNwUP51ojRx5lR3pHefXrbL6WrF1n
	 ft1xzm+UxDUnLtUjLyyUsmUo74f22aCpMD6cIwWkL7b19ateqBMv2GjOiX3+GAVJoA
	 nqt6QuFfApCBbURVjL4tHGjx75RVjMbWKYlDhsEP0svM/sZAqpdZLudLeDpFHibc7R
	 cTOt7GamIO8Yw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id DEDE1198003A;
	Thu, 17 Dec 2026 00:36:59 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Thu, 17 Dec 2026 00:36:59 -0500
X-ME-Sender: <xms:-HQja2JsG2UZ63vekCuMbC4uuLNf-yhTP5SUE25ETIDLTzKGK2bpeg>
    <xme:-HQja48F9HEeXUuh2fMaIhtmdwDACa-Z07k_29utd2_Mqciyn_pjwE0G0RhCPloG6
    FSt6GVikFRA0ISw-oXMkqf4tPquE1izXqaBIQbqyZezkmfU5W8GgPsZ>
X-ME-Proxy-Cause: dmFkZTFi3ORmHUmHK2NreAdapgpAs4FVHGUQOG6JFIp3vk6qmEc5G6Nrn40of97QyL6bnJ
    iziHlDrbvOtLgMJdfECHitTkOgitBF7F+WX/6Vd1TUlaO3R2WztbSBxMYce0KmssBJMVJB
    CWyACjGkAXNFkgUOWBM7+WZUZGVsSBH6lBq3h5ZToEGkFQNdJt/MfSLzZieMAeuc2OCldB
    7fdXJdjITHOwYC+DouPgG0HgmPykIQIHEd7gp0p1Q1G2qXEg/eAKnlyOb+ME5ix0jMq2fS
    7R3u4tczyXgHF7KCmThl1JmVQ4fn4OqL6T+K8yUWMzV9wACrcqqnEYRljnqbk0lq7leMPW
    u002fA8JDRCaNSUspNVPdsWnsdaIpMaVCflJHxYhnELLvkyMrT3zXaeNeEG6al/YXt6V0Y
    mDasJ7y3VMHTyyOHMxngZU7MvVedJ1lEo50cPar8qHJrP0PefdGRJLF3J/F781YVuSvBt7
    3ycCcBVf2r6BLJ1oAyhL9cgoua3+nxP77KqyUqqK/h4eKpfgqUAWUTsG6wF3JFNPgTGDmx
    b8T4cbQlf/NNuRWR56g9VhFmqYP+SrXYpYqIkROK/wsqEPY+eSlaTxT601Y6O++RmRtEWS
    qv05Mt63WnRb6uOMGMnJt7tdjBlaVfeHWEEnFSlzqEjQmwyjGTrHjTN6GRNQ
X-ME-Proxy: <xmx:-3QjayRuu04mnMSLbHHT_qX6AMfeeGEuagxbPZmFZHjCEpn2AT5tUg>
    <xmx:-3Qja4u7Kugw6vTI6saQ3Cg1QrUnQDJE5XEcPcKpdx99evgiutFH6g>
    <xmx:-3QjawLCgYvvUKZbhN1UUhrkJu1v3P0A0sfxlt11bMimbbTDyUS3gg>
    <xmx:-3Qja8cw5z1YFz3NNfoLiYpvofwT0-YCdLUHLo6i8Y9zHsnkUspX5g>
    <xmx:-3QjayUxrFSfF_SZFqCarYivZVNmucKdEt_vjDLjsmZHi2Xsqohghv9H>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id C80B4F80093; Thu, 17 Dec 2026 00:36:56 -0500 (EST)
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
X-ThreadId: AzD6FdsKMmsg
Date: Thu, 17 Dec 2026 06:36:36 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>
Cc: "Will Deacon" <will@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Joe Lawrence" <joe.lawrence@redhat.com>, "Song Liu" <song@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, "Mark Rutland" <mark.rutland@arm.com>,
 "Nathan Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>,
 "Herbert Xu" <herbert@gondor.apana.org.au>,
 "Miroslav Benes" <mbenes@suse.cz>, "Petr Mladek" <pmladek@suse.com>
Message-Id: <51d6fe89-32e1-4f2c-b1c1-322c56cc33a1@app.fastmail.com>
In-Reply-To: <ayHmnm3AneidaUuo@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck> <ayBktu4oEAfNciYw@jpoimboe>
 <b332dfb0-3280-4b8c-8fb3-0524a483a769@app.fastmail.com>
 <ayHmnm3AneidaUuo@jpoimboe>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, 17 Dec 2026, at 01:26, Josh Poimboeuf wrote:
> On Tue, Dec 15, 2026 at 08:29:52AM +0100, Ard Biesheuvel wrote:
>> 
>> On Mon, 14 Dec 2026, at 22:53, Josh Poimboeuf wrote:
>> > On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
>> >> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
>> >> > This is basically just a rebase of v4.  I hope to merge this set soon if
>> >> > there are no objections.
>> >> 
>> >> No, that's not how this works. Lack of objections just means nobody has
>> >> had a chance to look at this, or they don't care enough to review it
>> >> ahead of everything else.
>> >> 
>> >> The most likely reviewer for this would be Ard, but you didn't even cc
>> >> him.
>> >> 
>> >> The arm64 stuff needs to be reviewed before it gets merged, at which
>> >> point it will go via the arm64 tree.
>> >
>> > Ok, I'll split the series up and post the arm64 stuff separately as a
>> > prereq, copying Ard.
>> >
>> 
>> Since we seem to have reliable mapping symbols and a fixed instruction
>> length, could we omit decode_file() on arm64, and just go over the $x
>> regions 4 bytes at a time, and look for branch opcodes specifically?
>> I don't think klp needs more from objtool than that, right?
>
> klp also needs to be able to read special sections like alternatives and
> such.
>

So what makes those special for klp? Is it the fact that subsections are
not covered by ELF symbols? Because that is something we might fix just
for general tidiness.

>> Having to add annotations to the code and restrict what we can do in
>> assembler just to keep decode_file() happy is something I'd prefer
>> to avoid introducing on arm64 if we can.
>
> Hm, yeah, so I think we can replace patch 3
> (ANNOTATE_INTRA_FUNCTION_CALL) with a generic tweak in objtool, as klp
> shouldn't need to care about control flow.
>
> The ANNOTATE_DATA_SPECIAL annotations (patch 7) might also not
> technically be needed, if we were to instead hard code the special
> section offsets/sizes in objtool.  That's less robust, but also less
> intrusive to arm64 kernel assembly.  I'll look into that.
>

Could you elaborate? I think adding entsizes to sections with fixed records
is fine. Could the annotations on the variable size pieces be avoided if
they have a symbol with a size?

> Beyond those, at the bare minimum I believe we at least need patches 4
> and 8, any objections to those two?
>
>   
> https://lore.kernel.org/edcc0886152239b174458a34789321e0413940d6.1797232818.git.jpoimboe@kernel.org
>   
> https://lore.kernel.org/6d230fab226e2f47e8227006eaa6d145a822b041.1797232818.git.jpoimboe@kernel.org
>

No objections.
