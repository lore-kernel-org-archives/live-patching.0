Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360691;
	b=sQQidrntc/1ZCOCg4vi4ZzYbWLcLrQh2bxcG/2rf1tHjREdMk/MUmdkOf9vrbMvk06dH
	 fPLAtmlFqQOVmNPQKqHfaJZYoN53CYj9YTyM65kZv78dc11geki01rkfMYtP1w2MneXJj
	 INKwdya+Tq3GNCh6eGChhvyKGNM0PgiLaVdGWWzTMXML0jWJEkoQfGljCMQa1EbUZNCqw
	 6W2pjdvvKvmORJxrED0ft0dnKHBul84Xp6aHG/LxjjAgJ5AQ/GouMmSMjSg97dxUqaRKr
	 CeBr3prS6fUNeZW4WyH/Dgjc224QVBhJgYrJ4ZeZVYEaiF3Oui4SGOPerRirh64qOYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360691;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=fgYbFfcWTRwWuRwGblD00FztHEPW3ZqQIEg4pKXu6Ig=;
	b=wWtuJQFgVQkQVnKepcVUbZZUFdam4jZTLLbM7YYl1FUDyPSeWafWbQ4yAHA4ILe4uorT
	 3E150igXDVD8zz1FkWeRre+A5qDtRf9E2KhEAbJVgWYZoQlFtyW9JexgKhMPBWStZ8a/Q
	 LuqX48rkMGcBUk6+zpNJOPKyqduOft5etZTOEerpsQiTjy6f1CXy9REyQMpTHh8Q+VrZF
	 E/VopDHFFnlSzMWaz4G+/mU46wpP6mtk4mWezQYxTTLsSvtfpzz/2ue5IvEbcxZIyh1EB
	 t3wKBAGRrUjPAcTMWY8i/b/XHzjCCbu0GsQW+iqsl3a7MDV2Tjv65mf4WlasAZqiygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBsd9SK6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171EC606A31F;
	Tue, 15 Dec 2026 18:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HBsd9SK6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5C7A1F01564;
	Tue, 15 Dec 2026 18:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360690;
	bh=fgYbFfcWTRwWuRwGblD00FztHEPW3ZqQIEg4pKXu6Ig=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HBsd9SK6LU0eHshLqJRW6nfOb5AL+LLcVtJcsRjK6ukpq5dR4u8UBMPYan4uaRKjV
	 dXMHkxxpzuI0vppAjHgtwhmTXotCXaeWjZIqC62qXGqd9PZnkjRH2XAlrT+py4/lfb
	 rUx3FT5+S0bGYdImqWsXNFnoNxkddptP4m0r1aZHZKkGXyhE9Rpnk/iduFfrkfjigH
	 8UJsQYUvDlNrimRt74TCwuvWw9A/rQlaF/pS4XBKvr+ECVoGnIMTQ3KczAC0wJKvrI
	 1+s90pgkZ9tx06AZFU2X/Y/QNXfQQtd13E7KFDJMAQmsY9PvdIBsDW0DA1y4DZIHmc
	 iDJzGCAyCAuog==
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfauth.ams.internal (Postfix) with ESMTP id 63C90198003A;
	Tue, 15 Dec 2026 13:51:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 13:51:28 -0500
X-ME-Sender: <xms:LYwha99jIoNHtut395jhmyeq6RfGKAu65lZX7EMH199UMMR82lu1bg>
    <xme:LYwhayKnX0o_h5WBQN4XMFKAjI5tRJduWEyg6S861jNZkEWz4vkb7mv4QDU453mW2
    QAu5q3OELBjU1e5LaqM0gY90Tqz2r0gERJ8fgAYBi5kxRs19zNWiZtK>
X-ME-Received: <xmr:LYwhawf5-P6__9fg5-54X_CV4pQoHnDJva5T9iATm7JSatU0LXrWTpz0Tw>
X-ME-Proxy-Cause: dmFkZTF7xBAM2jWlXhLYdC5WsPx+9R5qBG2XUezO1luUn5DP1Anqld9ldcE50q/xTPM3Kd
    8b7dQeX3vVZFvSlcnF8E/LUzv/c6OSRzainILjnBSKmVzvhY1XvK+s37CH6tKOXM2yjdw3
    X2a4co1WFy6Fh68UTThTuD4UlK/NOFpTBYufmJG8S6Fox2p6ELEgOhJJ1M56lvonw4Rvcn
    1Q7GoAU4qjy4/rjLwMYUSsLe3IYr6Adtte1gMErvsT8ZLJxJ1kXdE+I4eLDMAkeqgGdin3
    MgrdCpiO3RCeRFW+v0Kk8uGiC+ZaCUSSlaTN/OZVLSYfmfFkdSLeuFttQ9tHd1NwPyETjR
    tQ8zNyt7WnLPsgo+llR3wsVhR+CcREinEkwb55sllwjI+9c+zq467gGvtUa/ME6gI3jl+G
    eGVvcMthenoA7s3Rv/U2B0WwD7+3ldAlh1LZGw0udXbJEloTwnDJVF9ThHf5wS9Zg3ps+i
    WZW6lv67naY+nkYRdkA60NtpRghe/Hy3gs2eOPKvzbgNbTvF4wDiFwGy6VMXdq3oaWX5+2
    4bH3+81dmMaVCaYQsCpZW209ZukFPNU2dYETTscZBf8FHBbFM3GSasn4eaMVPZbGza+05z
    q2ORtruFUul4yLPVh45HFLwDJOObQ/EnoWzAyPgPNCtXMjgRBmSsb8BQ9vWw
X-ME-Proxy: <xmx:LYwha_aoavrUCMc_yrdnlk0zTbg6o5jSWGvnHdGOFwUmHjkRUChLIw>
    <xmx:LYwha2BttoHWzOOpOEyx5NNwv6aujHNpp_jSql5oJw8i5ZsVPlD1uA>
    <xmx:LYwhayLZOUvoP44YIRjyckUKPuhgAVmBstFjpNZlgvmMd0kH-eI8Iw>
    <xmx:LYwha9rkzw4Mia40JVb8z2-6r_iJUz_WUe0RhxIWOG1GIsN1EKLclQ>
    <xmx:LYwha7PzKeG07BJkzSkJq-Al2_2qC43mmyfNjGQBs3gzFErwi65N5hZS>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 13:51:25 -0500 (EST)
Date: Tue, 15 Dec 2026 10:51:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Song Liu <song@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	live-patching@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
Message-ID: <ayGGdDgjFnMvKiGY@shutemov.name>
References: <20261214193703.143922-1-kas@kernel.org>
 <20261214193703.143922-2-kas@kernel.org>
 <sashiko-outbox-269379@kernel.org>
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
In-Reply-To: <sashiko-outbox-269379@kernel.org>

On Mon, Dec 14, 2026 at 07:47:54PM +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Does demangling foo.llvm.<hash>.cold here drop the .cold suffix and make
> it collide with its parent foo.llvm.<hash>?
> 
> demangled_name_len() truncates at ".llvm." and returns everything before
> it, so both foo.llvm.<hash> and foo.llvm.<hash>.cold now get STT_FUNC and
> demangled_name "foo".  By contrast, non-promoted foo.cold keeps "foo.cold".
> 
> If a split static function is unpromoted in orig (foo and foo.cold) and
> ThinLTO-promoted in patched (foo.llvm.<hash> and foo.llvm.<hash>.cold),
> find_twin() via same_file() rejects the global promoted parent and matches
> orig foo to patched foo.llvm.<hash>.cold instead.
> 
> Because calculate_checksums() and create_klp_sections() skip cold
> subfunctions, the modified parent function is silently omitted from
> .init.klp_funcs.
> 
> Even when both sides are promoted, find_twin() and find_twin_positional()
> do not separate cold subfunctions from parents, so modifying or
> resplitting a promoted function can fail correlation or cross-pair hot and
> cold symbols.
> 
> Also, llvm_suffix() returns ".llvm.<hash>.cold" for cold subfunctions,
> which never matches the ".llvm.<hash>" entry in suffix_map during
> find_twin_suffixed().
> 
> Preserving ".cold" in demangle_name() so foo.llvm.<hash>.cold demangles to
> "foo.cold" would keep cold subfunctions distinct from their parents.

Right, both reproduce, and both end the same way: the changed foo is
reported as a new function and is not in .init.klp_funcs, so it does
not get patched.  For the second I used a foo that is no longer split
in the patched build.  In orig the parent and its cold part both
demangle to foo, and the patched parent pairs with neither.

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
