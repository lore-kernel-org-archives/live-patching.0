Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360734;
	b=zT4DIwtQuY3TBpIlLseVguVBdwfxt6ZPw+XZJ3SfSnCJDohVtSgp+yk6XAn1uofxO/kT
	 pbO97Pbd02RjmXrNpx/6JghXukf6bLgOS0ZyuUwNrFNn5iwEyXAV7u/x3ghEPZ5x8fmJM
	 8YPVLtV8da1am8RtBustgVgYuxXSmNaUWWTa9zrnFrboE3pB7b85kSD8+5N+RhKWV6gCW
	 6tOagKcHN0iPyQcTcovAQNTaOYfEIv2FhHwLDtWo4i8X2FEfD6wC85Yit6rjn2bZQpSHl
	 FqPw/XaRQXWAQqNzhPUWABzj9au0qH/xc3bFcipi096kq2BbehRYqI/I12x4Dvg2QAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360734;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=LIHLG8dvgJzUjX1vlbo2ujq0oXMHbaQrLDHBoAowk9E=;
	b=bsUb9e86jaJrhwxeVmpLu4iPszLTmFdwY/e7ugAr2vMxIsOCjzvi5NmxUdFtPwccu1S7
	 F2+pAiR4+MH6+KiEKoQXkZmw6z4gAezxf1DemA4W6MWSP1V5RW+fDOOuny9gQoTri33hB
	 h0KRonr5wQ6d3WmlI7JCrALITahnoVuIxrLU2VfDEsPRpdSo9NQXahweUlf1EPKb8CVCW
	 FxZecv1GV6+Ughba4avZdQXd/MlwpndaWuf1zAn2JWO97M7RxcrzqBKWBJ0Ntli8TNe+s
	 XLW97fF7ev2En4p978N7sDCcqgplNCJaN2XjF81P7L8JZC3kZyuWqVXvWrQzslWTF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgRb5Qyb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B496D606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 18:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgRb5Qyb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850BC1F01565;
	Tue, 15 Dec 2026 18:52:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360734;
	bh=LIHLG8dvgJzUjX1vlbo2ujq0oXMHbaQrLDHBoAowk9E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DgRb5QybNyh/CvMkufHP+TN/xFA6VbVwbmM2+5aRMLXHeqxxjG4LV1GOPKgzXiUfs
	 GcAto7bhpPrc6VIKbP/lqYOVqMOjXjS0cIP5AjY0bo1j6HrNFKaVcaZv+wfU2vl/nN
	 iKX+RijbtuDhn02fHP71Du0tb80dKucXb3jCAO1nBxJf50RMHWE2E7V6ueALCGxUzu
	 CIaOIgOG3TuelYEDly2la2ERuCb8AAPVGiHRYNiCqYZMWpPLSw/4VjdFHrs/4I5MV/
	 kge3Nd05WkuVBQbhsM6PD30my+26EO5QCAepdDFEzi3qk905iwT5xAnWQcRrJg2xE2
	 asaxBaMdgLPNQ==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id 25EB1198003A;
	Tue, 15 Dec 2026 13:52:10 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 13:52:11 -0500
X-ME-Sender: <xms:WYwha7-MfP2pkC5dyhaWSWQ3ysChAaGu7vg30HJSrlLhmTtfI_E3cg>
    <xme:WYwha-DKTQutDEf58vcjNl9jAJWmdAnNAy2vJuVL6hefyxGDoQN8Rrq24Y9m7Xkfw
    563hx2jw77e-4cSg_9M-1i-tYSSibDM3TYAMHCwBKA2gBFFE-ZD_AEl>
X-ME-Received: <xmr:WYwha1v4HBHFNyNEr3swRdmtgLpgU7qsxmoo14HtV2apToYK5Md7vIsqIg>
X-ME-Proxy-Cause: dmFkZTEfLOkzw6bIVY3NJBhbnJsrnQts/AemBB/M0TSHTbfs+vO7YdgA0jB8rRx4SA5GIp
    dUec90O7spBqOaWK7STd1Y4ecRUpTislm2G6VT6BxsRkp1urpdmtHC2QunrRBmDyav1BiO
    FjIorADqzz6Pr4+Mz0UhYPnQL7WoWMU6+MQ8jcoc9hvyuWJFBPlqb2ggKu5b76+eYUteOI
    yiNtJp54Nfsd2Z/tC77Gpcnqwdrw8nPgZ0oY0CABQtYbiIV2FTOaYEospf7u4KBtMPT+We
    nIxOpGnp3rHPQZDrhwunZcDI7lSkJFFnMcTlOGCojX0+dLqj1KseSUqKyRwvEzurAN5aVu
    HU4V1Sj4TygWwVBxv1J8wSy5i52ASNTAt+U9T//u2HJvvo3UjlpO4e5cf/Di7sS0rfiqP9
    xjlLYaa9fZtnyuuewf6Y0bnbKna/KZSwp6FtGWKVnn9yfPLAwOv8i+f1smUScPY4Rb7cB6
    82cE93Oj1msoQORRVRanrBsPGt5LjkrI9NOYjXzVATAx3vrPpXy48/bk7IUKA/zGf2Jqby
    FeZ0ovBlLNeJC2OJtif13wrolBEDLOLsnyNAplNzqgD7PhlOFpIR003S0244uEgVS9x+f2
    AGeIDQHa+QYE12zX7Bj1L2F2edDjVhZ406nXJJUDGQMsgthgSKp4WKHj8AtA
X-ME-Proxy: <xmx:WYwha2H5EiY0w8tA1x5nvFGjDS9fSN011JuzY-0m2-IjQlQNj9cMsQ>
    <xmx:WYwha49bVlvuZCsDSUnPB2uCIavO0Lms9Q0WpTbWGtYh5DDT25lkvw>
    <xmx:WYwha0NbnUq8bo_-V-JvNuDr1wvBlSe_eAltWZICxg7tPu3-i0nPvQ>
    <xmx:WYwha2i00yYeNwUS3TFyfHTXF3CkVausq_I6ojSeXg8YRbHH_9yymQ>
    <xmx:WYwha7TcEwoZnkyEh90WmcjdvLtqq49xZuVV2YgEjQSNtxXR4TWW4ffl>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 13:52:08 -0500 (EST)
Date: Tue, 15 Dec 2026 10:52:07 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	live-patching@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 2/2] objtool/klp: Add test for ThinLTO-promoted .cold
 subfunctions
Message-ID: <ayGMPw_Unw1nUMa_@shutemov.name>
References: <20261214193703.143922-1-kas@kernel.org>
 <20261214193703.143922-3-kas@kernel.org>
 <sashiko-outbox-269373@kernel.org>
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
In-Reply-To: <sashiko-outbox-269373@kernel.org>

On Mon, Dec 14, 2026 at 07:44:09PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Will hardcoding -plugin-opt=-split-machine-functions cause this test to
> silently skip on newer LLVM/lld toolchains?
> 
> Upstream LLVM renamed that plugin option to -function-splitting=all, so
> newer ld.lld versions reject -plugin-opt=-split-machine-functions and
> build_thinlto() fails into probe_skip.
> 
> Commit 2b358510d5cc ("kbuild: AutoFDO: Update split machine function
> argument for upstream rename") updated scripts/Makefile.autofdo to probe
> -plugin-opt=-function-splitting=all with a fallback to the old flag.
> Doing the same here would keep the test running on newer toolchains.

Right.  v2 tries -function-splitting=all first and falls back to
-split-machine-functions, as scripts/Makefile.autofdo does.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
