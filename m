Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277030;
	b=S4c+WcRIVhuyuHyeih2K9cCqq9gbU4Cn3XmGrIpbYK4HLiqWtLo8fIHicYQmVTVU2c+r
	 8qcfze1yt7jn5UwCQMsgnasLiB07lgglqQLbV6Apv/rbV0ZV0AISHe396z+09ZSPf8WPN
	 hp5ATuDlLiZrRKh/xldT2qnCRSIQhKKbNAmPmE1/sGg2ItG8GrAErbkDgGXh363Q94bXp
	 Yi66ptXC7k7ju/tPUjjGXHO3sO/FGgxQZjbYCRSD0jvL0SPCvUP57svA2sKlz4gY5MdGm
	 xR1qhtc/YeNkodMI6hVfHmOJEFjEOct0fVKp6QTsIzf/xqqu1wo1o2LfgtA3hOaC4/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277030;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7HliIbzv6VfnKer1e+8q4m3RV5J3Zwd4/TKKQZYWFhU=;
	b=j8mMwdgJfdiETDG6WR2tx41j4KdcBsKUaucTgbufvYtzeWBHXg690B97RYHgtdFjtROG
	 5/cARW6OQMPvHjxo6PwI9q1ogspJ5Bu8UyOxcobmj2hc1F1gsYVP1wOTOF9aeRps03umv
	 o7x++wgBU8K+jku7u5rohob4LKJju9kkifxyYNVDVD6IrMZRdFiALqWlfz2fmpJ5t1y+A
	 h3wLJM0vu2udIY9VtQ1b5ATdq0NuwDxibDr6s8p8LUM8t3QgBcVGqHXraZM0ruFibXnUw
	 lcwbqy/F9UGgYCh0kJ2eNXIvj8PQ6wKSdDIenFt1hJc2oD74MFcL08RLclqVQIQalCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsVI7DDd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC5606A33E;
	Mon, 14 Dec 2026 19:37:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsVI7DDd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 591311F01565;
	Mon, 14 Dec 2026 19:37:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277030;
	bh=7HliIbzv6VfnKer1e+8q4m3RV5J3Zwd4/TKKQZYWFhU=;
	h=From:To:Cc:Subject:Date;
	b=GsVI7DDdzzz7Zrcm+4prB9mHd+IjaR+RM+YUb3rG1ks3EvmYZSB3DgCz54Dz1QhSX
	 Kbenx+2mtDWVF7uBtrF4lBm6SBo8sGDh7MriBnUrdUX5CTPIY3t5Seq3cTJSiFwM4a
	 UpmWyYg+PT4FueEmR4clmQz1u0bDWV2xL7Ym552r9ghcx3l8P+SO0K/THWLEKAgqh3
	 kqq+GltpBTK7idE4urh+16fK7Zi3viAKu1EIr3RdV0584QmmAffDC6qhPvpqfSNbg7
	 um6Pn4xfUJV30Q+luhgIqZUuN/CBmpnDQGB4z2ypsErBQIk8U776jOw698m32lNA5b
	 er2R2xQBHpzEA==
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfauth.ams.internal (Postfix) with ESMTP id 6AAB5198003A;
	Mon, 14 Dec 2026 14:37:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 14 Dec 2026 14:37:07 -0500
X-ME-Sender: <xms:YUUga8euqHbhZuRTuvQIs3E3vGAQ8-nfMmA-AbgByeuSo2JpE5WJpA>
    <xme:YUUga66A99HirUOEIqLwae5NkEY4388g8LK8t9DMIb3i4Iy48G94DeWyBWkDyoTJD
    FM7zQqBYGqW1FblfAUVLtXPb_RNl4mjMtQ1Ks3FgzcLg494Kcifgw3w>
X-ME-Received: <xmr:YUUgaxYBVMLQuGSAL0hJ1K2fRea0n_XXbXlZ7Qv_HtaMKWyekzJp-OTncA>
X-ME-Proxy-Cause: dmFkZTFEp7LDcNhxE10kRFv6Lssvxgdxu83aH/KDlKSvs91K2HjCGakwxgFkzoLyjr2s1Y
    JGJJKN0aBWxCvCQYGt6C11JdCMqrYJG21bXFUZgg5+764MvOxK5PS3TJZ4k14+/RH48PZl
    if3IZgOdmHK5ioM4u4NmsMb2pysXQ/+mIdf2h/OSewJQZGTQp+FROCJQdegxBd2owj4G/b
    SzmtnPxQzatvzS34jdjwWI4x1aoztdHmoPl9qrtmZOd3UhOJ2zKUZVzLT/zeO46agnfkAp
    rkYG1z25/tMHY5bMyLXrDeBotD5hLB+ihyadrVRvCqF+v9P6qEOv8ffM96i0UZf8fRbteG
    iCjS+Ws4ICbrFejaO7yEPlHaSAHgHIxAOqz2rQcugI6aJsYzVBMLi5mPu6EJrEyRp3fA/t
    6mJVjMb7S8fG5Fa1+HU2V/wp7LmRxmutvOusgP0BpTrLRDwIQiBSIWa2qgClN8+Scw3wWE
    t9lq0f2efmCtYmmwiqXCldKl+Ty2lf4KPvn21tUWeOhq+dZpHRbiK50JBELGFF0bRPx2q4
    VLbKNOkKdK93WEFxkkbaxdlzDjXSyi1/RqEcP7KBGgjiG9MdqxtpkjJdW0fKyT/eHTQzr+
    3KgJqcAkUQw3w79TE1Y/491CWgiImZS9bYtlac71WwNOmXwg0V9vLuXu/Yig
X-ME-Proxy: <xmx:YUUga8EtzOgc7n7cuNsMeIa61eRLNBISC2p0vuzYUs8phI2nerMPrg>
    <xmx:YUUga8kubuMwGfg6Pzgja0ZHrxyeh0lZkeIjabg-dUCdf9evPCecoQ>
    <xmx:YUUgaxDJvnPPRowT9WGLEl9EyuIGu3-qLKgrOJC-6ELS_o4VmlAKcA>
    <xmx:YUUga-CDCgsUlb2Ael7JX0He32b4ZaZJn7mLfiPZwrHTnnoHyLCAUg>
    <xmx:YUUga4Glk5Zmsici24eK2C4STgJRUVEYKk9OL39HC9aT55kC--9mxO0L>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 14:37:05 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Song Liu <song@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 0/2] objtool/klp: Fix .cold subfunctions of ThinLTO-promoted functions
Date: Mon, 14 Dec 2026 11:36:58 -0800
Message-ID: <20261214193703.143922-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Clang does not mark cold subfunctions STT_FUNC, and objtool marks them
only after demangling their names.  The cold subfunction of a
ThinLTO-promoted function then keeps the ThinLTO hash in its demangled
name, so any change to a translation unit makes klp diff report every
such function in it as changed.  If one of them is notrace, klp diff
rejects the patch.

Patch 1 is the fix.  Patch 2 adds a test, which fails without it.

Based on tip/objtool/core (b99a5337da3c).

Kiryl Shutsemau (Meta) (2):
  objtool/klp: Demangle Clang .cold subfunction names
  objtool/klp: Add test for ThinLTO-promoted .cold subfunctions

 tools/objtool/elf.c                           | 30 ++++---
 .../tests/generic/fixtures/thinlto_cold.c     | 54 ++++++++++++
 .../tests/generic/test-thinlto-cold.sh        | 83 +++++++++++++++++++
 3 files changed, 154 insertions(+), 13 deletions(-)
 create mode 100644 tools/objtool/tests/generic/fixtures/thinlto_cold.c
 create mode 100755 tools/objtool/tests/generic/test-thinlto-cold.sh


base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.54.0

