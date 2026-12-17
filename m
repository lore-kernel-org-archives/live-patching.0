Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466302;
	b=HuZLm1DgwQt6CRp/iruytsWEgtp3zctdrkfOBzSd0KDfi4CBr6S91IGOJc+YYELFB7rq
	 kLpaZJ48wnlkyU2vIASfzDyj7DyNCoRgTB6/C/w0Gg497h1UsKhDmjaqCSTrK3D0divkY
	 +TDWptuL/H9Umh3840mto4BOZifyFcB7C2TQE9QFfM90xsdyuABcbNhBfNYb6oLUHqgaK
	 4LLBsS/jChE4CPt700CYgHtufT8SuFWoVC/BRtLX8mF9AAUr3Xr2JzS8xolCskEWB7Wgi
	 hzs2g1d9iRIJOt1vQTOncJ74/xFNBFaIK+o6qZNXMuOZ/I/TEVcx6J/+Lmm/lID6PJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466302;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=TZP+WWkwYsjnNjNtEXNfv7iDfNyge3qQMl7ZPxYTpFE=;
	b=IM71YZaQgp2kDtLj21c63ZtvxwYe4jBojY0mhl6yShYtE+0X2Lopue7HuHp6H9Cvfswl
	 nn8ZwOQeFgOqhb98Ip/idubWdztEs4gZVuLUmsuZfy/6LsAjWnbZ7wXAHBns3s9Xpd48T
	 iLHh2ISHz9D15XBTREcomz7B3/a9Am+T7iw2W5bTMYkdcYHhWyK07A29yhiWKA/5LYao3
	 idPk/Q3p1LWSNIqv7eFdgIkUwDxvbVCOEm1ca7qGlKInJjQlsJW+3gcoygD36OCuEh5Kn
	 t4aiZ8Hym6ni7JlmRnQRbBjt4GDJXrKj+jGw2lLU8sA6pyKpvgCg9PjxSOANEmguD7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3li52xd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EFD606A320
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 00:11:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3li52xd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3991F01564;
	Thu, 17 Dec 2026 00:11:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466302;
	bh=TZP+WWkwYsjnNjNtEXNfv7iDfNyge3qQMl7ZPxYTpFE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S3li52xd5kuTa3N6HwTBbaoHZsDiWSoFVz47V63eJF0zDsR+pAfPP8MsFbi89SDQ5
	 smgk6gLVC0NsV0l1XVVyJHVIsl1LqjRwxx4nWgupthoJFr+yILUyT4OudnsrqxU8yS
	 xkmwViborMduM5iFxzgZfiZ8h/lqjAnw7L1TjKsV624MLxeS2rIAIGU9b2cC50wA9U
	 HF/GkXcKGM37XOIQpppKey0x5ZXE3SCdxucDY8WWf6H8p8gd1OjvlMt/54x7k6s2Uu
	 XuLro6ZO6nVTeRg647CKUFT5iIl53KAGRcYoQHfvS2eW6yh1PCwU31vA8QIYwS57u/
	 lXew3Gg3fIyEg==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id 0150A198004A;
	Wed, 16 Dec 2026 19:11:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 19:11:39 -0500
X-ME-Sender: <xms:uSgja0lzUMxf70WP6N0z8XSS7ez52fVxdZvQMZ4YCoVdLqIQGQVMkw>
    <xme:uSgja0RzjfaCXuPRW1Ae_AUjNsTwchsBt1LEgBoeaUwxF_Nl0cYhYokZ9tr-5m-LR
    G35wF9DnU549GPXwzLugg4hRflym-NwRdPxkYk-AsgxBMCv3dmrscpm7g>
X-ME-Received: <xmr:uSgja4FvNx8zUhwO59QN2gm6ilm6n5gcvrNqKSVgSIH6niZ_oe6kC5YLUw>
X-ME-Proxy-Cause: dmFkZTGKYM0tyjU8bZmCUKioxJY/JlDSsZCGQLdS8qE8PGZ0WZxC/pppE6dXruM633ftm2
    qww5PXrh++D0XLlgLEfRj/6+hzjXwoqLxRmE8ykQhx+8LPTK9utA4f3FE4M9sWBt7mB4Iy
    FNoGvsSVybOv4RxJ3QLWc6tCiUTj4g4SUsA1QYKtBcu+8/rrhXMVIc1RX0sjqQ7Qw+gysB
    eKSYpF72iy63DiAnJ9kY5VOZeYcoM6mv7QvYdkLiWVVsE3scyijACImcR90u52A/6aSXFa
    oCVze++1sSp/wlwr7cXm1ruL5EJLog2HuD1rbogmmLlgY2V4XmurSeAPYfpVnALRntWyp6
    ALpnixJIYCBCCMcuSDY0WfMUKyWk40jwIuoXShvNUEMU9u2rdgtWJXJqaol0mnbo/r82E+
    AcAmVocUxdD8Dqa1y/wnjD2Caqa0bt5TZ22fcODJDs0tWGPBV4ORGkVJThd+IyNN5ovty9
    O4gAXTVQ9meie9Tbt6LVBCCcO3UItIbOIkZMAxyWgeBl5LkP6SeYGelSnRxCa6RgQvKy8v
    CVocj/IzDjJ2RSpc6U4tidoLJD+cI96fXr3fGfH/XeSfYC0DnZF1yUTh4768K0tG+mxkht
    6Tey9S4dyH2hn0nJpuQwCzBYf6d1aSVqbnDELKKhH68rzyXXCaVupw9E5tGw
X-ME-Proxy: <xmx:uSgja-i27Ne5HNP2nJsrw0tvD6XLmcMl-ysmNFGeODUApYQzGjvU6g>
    <xmx:uSgja2rJtWHpB3ZbCLAPSuAZS1u3rNfFLqmrZVkThaSVmQjI9g_xcA>
    <xmx:uSgja2QF3Zy7llgBQcXgJ6P3v33MibSWV0aiAPP_y-Aojo1K1oA57A>
    <xmx:uSgja_QI5XNlWT0jZqPgAb623grM5dwZ4pJAgcA7XVHCP04CMPPAOQ>
    <xmx:uSgja8Wukb1nq2CSG1B3sSk5VeSu9Gm30dzPyT4i47FvFgheM15mIHhm>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 19:11:37 -0500 (EST)
Date: Wed, 16 Dec 2026 16:11:36 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	live-patching@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 2/3] objtool/klp: Demangle Clang .cold subfunction
 names
Message-ID: <ayMomfFbCYBdM9F_@shutemov.name>
References: <20261215193314.676198-1-kas@kernel.org>
 <20261215193314.676198-3-kas@kernel.org>
 <sashiko-outbox-271374@kernel.org>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-271374@kernel.org>

On Tue, Dec 15, 2026 at 07:49:42PM +0000, sashiko-bot@kernel.org wrote:
> Commit 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()")
> only changed demangled_name_len() and did not touch elf_add_symbol().  The
> ordering bug was introduced when demangle_name() was moved ahead of the
> .cold check that sets sym->type = STT_FUNC.

The order made no difference at that point: a name ending in .cold
demangled to itself either way.  It matters since 020b71dcafee, which
strips .llvm.<hash>.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
