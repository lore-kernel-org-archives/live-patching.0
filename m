Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463387;
	b=b+mT5xiR+C41N4VPk390VaBdZbAAYNdoNxH4zfxdyOFfw+Ae30Wf5q1ZQcSKN5zfkzra
	 3PTGJBEsL2pSAdX5OT/8/e4tz7UPoTacQFR6/7INNr6ANKWxtxea2bV1iFf7MgJYB8Vj6
	 qrAMhuuOg6z5ob32GhkthhRgaRWk3SAmEZraZ5PW2cUAZwtlDKztFJWmCPLuC9vYZm+Ev
	 LuJRyeO5H1pGDKOcUa3KTK2AYDaAva7FbqTUUQDedct1yPK3/BHu5ArzZU11SRa++wSRH
	 FPH8o7r9OEceGoZ/uP0ZOnD4/PwBFbSfg3G+vufjHP8CbBLf8NLdX3MMKEl+3QaF7DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463387;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KQDWvcc/Ny72/X51C7SmQZo3PXrX8xT3NfqS25noADw=;
	b=BIgj89B83nT099IgfAgGQLOjA3drroPdE9g20qiwUYEEw2AttEPohUoRdx4vgUX6Gjkl
	 2HrBkpcV4gxm5OBhGRUGJ069pUl9HMpAmJrjRmmpb10HRnkedDE8cM6H0o6gIfvvzDG/r
	 BL0Pb+z+hSLatBir6KPbY3J9eWad3S0emHGRW8OxqZH/L1fyEzpLqD6cFWX2CLFwfepw1
	 slI+NriR4cRa0FXCyc0IIz9HQFsustjZ42/Qp8sqPb2QgwxpwcbTaNWP3j4Chx1z/iDLy
	 DPq/+h11zwtXhoucoQcPedaq9acphO6sWKrYdpv0PuFm0zW8nql37dsvhigKq1W3MwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NqJp1IHL;
	arc=none smtp.remote-ip=95.215.58.134
Received: from out-134.mta1.migadu.com (out-134.mta1.migadu.com [95.215.58.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2A0606A682
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 13:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2A0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NqJp1IHL
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fOdlrvSN4+H0GNct24esLziD54yusnleKpUsU4Ew9jk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798463384; v=1; x=1799068184;
 b=NqJp1IHL3nN81RxxpUx5fWz132cMfNIjQe2wR0nepWcgquOijHFu+ZM2KhI/6ONgRkUyKRaM
 DCoATRD+J65l95Pysoq1m81gC6nGDezBrn8Uvvuj7vISTmnXPflSlIpKcZ1Z32QMHQ05uwt5OJW
 Yth3/ygLXe4m5l3vso/OWFR4=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d0ba5adba78908be;
	Mon, 28 Dec 2026 13:09:44 +0000
X-Mizu-Trace-ID: d0ba5adba78908be
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org
Cc: x86@kernel.org,
	linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	mark.rutland@arm.com,
	nathan@kernel.org,
	nsc@kernel.org,
	herbert@gondor.apana.org.au,
	mbenes@suse.cz,
	pmladek@suse.com
Subject: Re: [PATCH v5 16/22] objtool/klp: Add arm64 support for prefix/PFE detection
Date: Mon, 28 Dec 2026 05:09:33 -0800
Message-ID: <20261228130933.93874-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
References: <ce2b335e152b37fe79f5d48cb65e00e363736141.1797232818.git.jpoimboe@kernel.org>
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

Hi Josh,

On Sun, Dec 13, 2026 at 11:28:31PM -0800, Josh Poimboeuf wrote:
> Add arm64 support for detecting prefixed areas before functions (for
> kCFI or ftrace with call ops), and __patchable_function_entries (for
> ftrace with call ops or args).

While preparing the LoongArch klp-build v5 series [1], I found that klp
diff rejects every changed function on LoongArch, and that arm64 has the
same problem.  It only looks for ftrace call sites in __mcount_loc, but
both architectures record them in __patchable_function_entries.

I've sent the fix separately, now at v4 [2].  It applies on top of this
v5, and also fixes three other issues which Sashiko reported on this
patch:

  - A single PFE offset per object drops PFE entries when some functions
    start with BTI C and others don't (patch 1).

  - R_NONE relocations and null symbols can match an undefined function
    (patch 2).

  - read_pfe_offset() can fail on an object without changed functions
    (patch 4).

Could you take a look when you split and repost the arm64 series?
Patches 1 and 2 fix this patch directly, so feel free to fold them in.
Patch 4 fixes the call site lookup, and is needed because the check is
already in tip objtool/core.  The series also adds arm64 tests for these
cases.

If it's easier for you, I can rebase it on your next version.

[1] https://lore.kernel.org/all/20261215141916.16384-1-dongtai.guo@linux.dev/
[2] https://lore.kernel.org/all/20261228125043.92863-1-dongtai.guo@linux.dev/

Thanks,
George
