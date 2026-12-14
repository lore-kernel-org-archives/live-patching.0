Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237917;
	b=2oo8nEI0zgChaTA3b0q4Xg4WoIJKskA39lZBYrZ2d5AcUA4sHErqdoSYKSBmOUq4MvwY
	 y0Bn+R+IuuVt2sFbpmMNwE94RzGPHd8xZXYq2reFrZ/ENCDHIIgoXtobueRwyNcIB511p
	 9C/hUeBxcS3Y0/FuVsTJ4igAnRKDEvmGWKuiidGwxmA+jZgmYGkcXkQV4zmS2G1LETeRN
	 w/xKMwkBGXCCY1kYaymsoBzUSFT+LenFkoDxvcp1YVe6e3kD80a5ktmQ07PHJnrCiVJyD
	 t7Ne76zEOG0KeWYMOH9Cqtk0OOj8/JtY6A7lkq0rQcXJwbvW9H2xI8BrcTWVUyAZS1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237917;
	h=Received:DKIM-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type;
	bh=zLCcz+ZM8xfGS5W0TEv1j1p1Xh19n95XVoz1rToosL8=;
	b=v/aRb3SdFrSsV2bNCtz0Htwd+xsc48zZMI1qHx+k6Za959VVStLxjFmAsJXle6H1U3Lp
	 j3sIjO/yzhfzuARIm2uywRoWItLgyU4cVmEnHhCtELxRgGq5+otsKgP42HwsHQ2Mj+t0+
	 oHLIaT2spF2ccjpbiPty8964UpsdISDJpzoRocvRLrfLMYavyO57OXXT45lyzAT5qixNz
	 Svi92Sgi2n8Eagg+cMl2wnHVT1G82v0zNelP4nFs2kvLxlFBcF5nAe+1W+01QhmobNTd8
	 r+mwCRVrjEXG66MhknxlZeAcUu57SZrfxzhlDhch/xC5AvbgqPpojblyUm/Pfp/8u+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbOygIDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D455606A33C;
	Mon, 14 Dec 2026 08:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HbOygIDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EE331F01568;
	Mon, 14 Dec 2026 08:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237917;
	bh=zLCcz+ZM8xfGS5W0TEv1j1p1Xh19n95XVoz1rToosL8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=HbOygIDnaLBYKqjZAppvkFpvCMzFzPbYjYep5727KvHcDso4Ezm/gfmBcGVMrqG/6
	 qPodjz5YmBQjvPohdRvEWvkYRGO32t4rB/QrWyKI4UgRAoSvosutDJw8HWTAQZuNYd
	 lD9/sDNhF/OLofPbz/zIauPm+DR43coTQjU6Z8Cylf+DVMrVlBcM3aQMIDMoMwCbpU
	 WXvRinPYZ4SmT88Bir0Br/xEB7GfsVY9ahaddktczFjvNI9VYCY83YQEnehs78ZmrF
	 IMN64bgvcjSlPB7G+kwhBbGTN6YRIbW0XvhHGvctffSSCq8kt7RGvrEoH7ldp9aNiA
	 k183DQcwckhpw==
Date: Mon, 14 Dec 2026 09:45:15 +0100 (CET)
From: Miroslav Benes <mbenes@kernel.org>
X-X-Sender: mbenes@pobox.suse.cz
To: Song Liu <song@kernel.org>
cc: live-patching@vger.kernel.org, jpoimboe@kernel.org, pmladek@suse.com, 
    joe.lawrence@redhat.com, Dylan Hatch <dylanbhatch@google.com>, 
    Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] livepatch: Handle split-off parts of functions
In-Reply-To: <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
Message-ID: <alpine.LSU.2.21.2612140944200.17696@pobox.suse.cz>
References: <20261209203906.800579-1-song@kernel.org> <alpine.LSU.2.21.2612111337230.16314@pobox.suse.cz> <CAPhsuW7S1J2=_E-ix=kbAuBaoSc-ObYT3rvFPBJgeDFLjAh=DQ@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="-2146828000-942693459-1797237915=:17696"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

---2146828000-942693459-1797237915=:17696
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: QUOTED-PRINTABLE

On Fri, 11 Dec 2026, Song Liu wrote:

> Hi Miroslav,
>=20
> On Fri, Dec 11, 2026 at 4:45=E2=80=AFAM Miroslav Benes <mbenes@kernel.org=
> wrote:
> [...]
> >
> > this is a lot and before we (I) dive into it I have a question about th=
e
> > approach. It reminds me of a patch I submitted 5 years ago (uhm, almost
> > precisely)
> > https://lore.kernel.org/live-patching/20211210124449.21537-1-mbenes@sus=
e.cz/
>=20
> This does look like a potential fix for the problem. I am not sure whethe=
r
> the final solution will be simpler than this set though. This is because =
this
> set contains the logic that matches <func> to <func>.cold (and more);
> while the earlier set didn't have this logic. OTOH, I think it is better =
to
> do the <func> to <func>.xxx matching at build time.

Ok, so if you want to try it and work on it, feel free to take the patch=20
over for sure. I am curious about the result.

Miroslav
---2146828000-942693459-1797237915=:17696--
