Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466249;
	b=Xk3tTIDZk0I0gCDNxhbTYHtyi9hiyN5bioS6+cKIgIlmdbhu+B+N5RDG1tWGPeq8Lv6t
	 dHDpM+7PmRctFAeO+csdKuEBajAc2WGubDHn+4Xhnb2fiFipFmMKsVAqzhXsQTpgpEvDV
	 KKMZCJU5SZUNRGWd+710xJNgsM5cEbxGuv5xs9/qk91UozPBNfPe9CLVMaFJjDNwQJal0
	 yKwZT1oAuKgzRr7azssQjTfzRHGexqg5SetGg9VQ97lA/Xnp1AMjs+iTs3C6J7OLYg3Uu
	 UJG+8geoGKzJdTIqU7olhHqJ/Sg9WiMYny/32/VtI2+KoLrxEKU7oP0mETeITUCT6ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466249;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=B/nmD7/+JgNEdy2OLt51S/w04M8rlXAlPW8plwCPOoA=;
	b=B/NUvJxElAkVPqFpbNbQzmO5oxEc5K8yYjwLLqr7HZrzNB39PhU79mJhp//Cqqw1Ap78
	 76HnlUNz2xAqBXyrvoqr4j2UfQ89wAAszF4N4+BDd/yEHAmeownuHMR/d2BnsUVKwYn4m
	 X4agNbW33+vXrV/t3iOgOeLM6UjpAb8IER2tR3lFOV2LyGvSOky7TqpRmlejNs3++gJJr
	 nLlH1HlVvwdysIx5OocP6PCHFir75R0FPpIlnci35O4zjexO+YwAXhCj9iwGJPgX+EmD0
	 w6ivZhnyY8FK4EzwAF9DxgC8AwHfNFTzhfcgQcDtgFTo6zcXDib8M7oS1YHeURRKEag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8Z+6gJs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634CF606A322;
	Thu, 17 Dec 2026 00:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T8Z+6gJs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4935D1F01564;
	Thu, 17 Dec 2026 00:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466249;
	bh=B/nmD7/+JgNEdy2OLt51S/w04M8rlXAlPW8plwCPOoA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T8Z+6gJsID1xUOJJZCGKmwmdHlS9cHo4Z0b38kXCAU459RFLqAH8VtD6oaDZvdIPU
	 Ul9pIIoVCPDEtCRVkAqiqpDyKAj5D1wpwUwqrcIvMnrb1HRVrrgNM5ors1DollMa1N
	 nX3tqRBEPdtbB+MNS7ZEn0NdKsQNeJs/laeWGH0W6mC/no/KnrVbF4B5wLoCahuiMg
	 xucGaQicmbdTxteUudO5fup8Jd+wRhCcyerthi7KD7E3UFS1AOqyEDrIuq/IUytvw+
	 wNX79JbTPuX4/tbw5NcSEHb75t2qCYLVx/XHy2jzNSnpFqAHphCWWyPUGwgxmQFITA
	 xlAPNs3hSpSvg==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id D7E08198004A;
	Wed, 16 Dec 2026 19:10:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 19:10:46 -0500
X-ME-Sender: <xms:hCgja1N1qtFGqfmtUfZA6RZ8mNY0EeoXISujDMfIKyPW5VNgQJeP4g>
    <xme:hCgja4ZN7ajLlkvSb-thvayDV5LEDtN5-957ULPEOONP6QVnOY3cUYU5ka4WX1PmI
    iFtRI2voqU75kL7AwIiKWk8IeWQfdwmjaHLMGCtMsNPvHVf2jVhoyagCQ>
X-ME-Received: <xmr:hCgja5up9qCc7kv7UoflqKHuzCheeKbUP8EBG5i7y-TLkoq_ERXBrlzY_w>
X-ME-Proxy-Cause: dmFkZTFkUYP2TlBBdHJ06wRQQ1vuRUUlgyfFKzzm+gGmcuqIwl/Vj+uimukC4dkqONBxO3
    Gs8Vsn1P983xQDOthd+j3m7AG6AabjMUmEHsuGEFp+zZt3GQgO7tfNHQWhutHShuzVQkwR
    5NVQxmM9eGcS5Xc8uCPPt9BVnrCjmsZljXHoKCBti7KtPl0kGHdiI7YnvC7bHKVApOqxak
    6KzKJ2CfJMjIHpkm0jheGv618H1wl9MHn1Dc7xTzoP1obiM2Y9pN0q6TONAI+YxD5Q3TsC
    0epLuGBlrdes0v10fcud4HO6ByTyVJjQ9vdBoIpu8VXbFuTcGzFqmByUWrpcZGiDqqrSaN
    bq//TB9q9eZRdUH8uYMt3IPBIQGsSpCI8k8aUeqt/z7UlT2h5Erck9VQJT8isja789ANjY
    7mlyVc4Hxc8L3igs+Q568nIz9+grx2eRxtPkgMCQnHGFb8itPgk+KM458pHffH95CAHE+4
    ZnwjhIrtBgZ3F26MrS2HRNMYJcB6CxVOaKdZpQnLYSOYuLC/yW2eZfSOha6auGqA962hBx
    WwpFHfo8PJbrTlQC0TEEbuwflh0CV39Yu52puxcRX0l66fa6B1OKMpgwJWFeEi7RE2I3OF
    Elh9zRdUOduAPoyv+dqoBOol8AFxnfeyj0LUt7wtoPIyP5+h8Mi1FwdN+suQ
X-ME-Proxy: <xmx:hCgja_rPgwDt3Pz1UKS3VD2I0zY9sXSuURQwjVtPK6hQ1tSdznJJPw>
    <xmx:hCgjaxSiKSNxgQ30qtyyRqaoMWZfOrYeEIEnr1dfGthW7Cy1oaTrFQ>
    <xmx:hCgja8YBkTird3LU0njioCYGCP_O_D9wrDgkC6jS1zGsf6IXs-Jfdg>
    <xmx:hCgja66KnxoXL4heBy_8fAVeo4FnsA3YK7ye0Uma0eAsY6rYj_snnQ>
    <xmx:hCgja_cGAC_ky1CQWHRi6Nxrf5egE8EpQuGHcW5E0QQW_ZYV6q_-F999>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 19:10:43 -0500 (EST)
Date: Wed, 16 Dec 2026 16:10:42 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Peter Zijlstra <peterz@infradead.org>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Nathan Chancellor <nathan@kernel.org>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	live-patching@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 1/3] objtool/klp: Keep what follows the .llvm suffix
 in demangle_name()
Message-ID: <ayMli-HCMsTT8dci@shutemov.name>
References: <20261215193314.676198-1-kas@kernel.org>
 <20261215193314.676198-2-kas@kernel.org>
 <sashiko-outbox-271368@kernel.org>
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
In-Reply-To: <sashiko-outbox-271368@kernel.org>

On Tue, Dec 15, 2026 at 07:44:01PM +0000, sashiko-bot@kernel.org wrote:
> For a demangled name with a tail of 512 bytes or more, the hashes
> disagree and lookups such as for_each_sym_by_name() miss the symbol.

klp_init_func() rejects names that long, so such a function cannot be
patched anyway.

> A ThinLTO-promoted symbol such as foo.llvm.<hash>.1 or
> foo.llvm.<hash>.cold.0 now demangles to foo.1 or foo.cold.0 and fails to
> correlate with non-promoted or renumbered builds.

True, but stripping the number is worse.  I tried it with
foo.specialized.1 and .2, changed and promoted only in the patched
build.  The clones still do not correlate: find_twin_positional() does
not pair promoted with unpromoted symbols.  But their callers now look
unchanged, so they are not patched and keep calling the old clones.

> On glibc (2.42 and earlier), asprintf() is only declared under
> _GNU_SOURCE, causing an implicit-function-declaration build error.

Right, the build breaks with glibc 2.37 and older.  Newer ones declare
asprintf() by default, so my build did not catch it.  elf.c needs the
define.

> When normal symbols populate suffix_map with .llvm.12345 -> .llvm.67890,
> an ambiguous promoted .cold subfunction (zero checksum because
> calculate_checksums() skips cold functions) looks up .llvm.12345.cold
> and misses.  The reverse happens if .cold subfunctions correlate first.

The cold part is not ambiguous.  It stays local when its function is
promoted, so find_twin() only looks at candidates from the same file.

The reverse is possible: two promoted functions with the same name, both
changed, and one no longer promoted in the patched build.  But that
fails the same way without this patch, and without any cold part, so it
is a separate problem.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
