Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283831;
	b=RSYnUb8N2Wc/096g8nZn+QODpt9fOSZ4QsNxPDZ62sli1BRHqKkSy3TGBvP+9/IQheu1
	 ZW1Ickr0AREJ9Qaz1vWExQc5DBzai4YtNdaHL7O1vKLNwMk25pxtnCujCnSG3l98rQ8hN
	 3pawAdxbrmZxfkhUjKYqyq6D1p8nnqZx184NhI6O80ogH2ELGs5pWtKSvEYNUGlYn8LrD
	 UvZgpjE5jIIkaKSIMnwU2LjaudSvihIGt3CJi+rwyQt+h9m083ER2WTeuBPfdOXAdBlFd
	 5I3i/Javc+WJBZcqMrjaLqfx35hgz9k/N0BbceRzuw54O5t71z8HszytcHOjYr1Sfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283831;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LC9AhLMn+YSadjefXMqzNOSwQQZcRE8paLF2NW1Hnl4=;
	b=cTZSVNQ4is61qxVSJkW4CQVPTS+bZYiYQRsAHELR+OsB/s9ukU9556kGR022oTHRz+t5
	 UEFl2SYM249YiifkPuZzUsW4glMZZ+5fAsGUaJRd3mcMO6QPM1PWcNPoKGieZtX0L4BIb
	 G75LBCKRQX3my3/F52pomeLSIK9lsBV724YLtAqWCn/oE7vF1hHpEfTPu/dxjVQ30cVFI
	 7PFj6LFpY1CeKHatR4fF9lhOoPGmvXDpWUgItfieWzepbCWyvBiV4Z4NyZgFVFCEC7qUB
	 mopU/2MSxVMKlab37h995BvoqIVEw2OXtT7HvkbCf1LnGSymL31p0qL0R4c4DoPQXCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=afRAIxay;
	arc=none smtp.remote-ip=95.215.58.28
Received: from out-28.mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32019606A31A
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32019606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=afRAIxay
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=M30tvCGTp1R7EpCKYfiUzJ1fBfQSyyWi3bktWVfmgH0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798283829; v=1; x=1798888629;
 b=afRAIxayeyRW7A3iP2CsEGLoKMc8QzkOBboxT+834+8k2gsdK1EDv8Y2cjuqabsKYxhTFp4Z
 Xe5e8ewwOtBXbU//oj2mSchl/Z8nV+miG0rsFoPNrjMCk25odmmCg64/zKbu0xTCkrAB79pZzr8
 ElvZL7lFzvT2YlV6KxgOmAiA=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 26e6f5e9266545a6;
	Sat, 26 Dec 2026 11:17:09 +0000
X-Mizu-Trace-ID: 26e6f5e9266545a6
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org
Subject: Re: [PATCH v2 4/5] objtool/klp: Add test for mixed arm64 BTI offsets
Date: Sat, 26 Dec 2026 03:17:00 -0800
Message-ID: <20261226111700.188002-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-280506@kernel.org>
References: <sashiko-outbox-280506@kernel.org>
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

On Sun, Dec 20, 2026 at 04:04:41PM +0000, sashiko-bot@kernel.org wrote:
> Should this awk check also match field $6 (the addend sign), as the input
> relocation check earlier in the script does?

Yes.  v3 matches "caller + 4" and "helper + 0" against all three
fields.

Thanks,
George
