Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521006;
	b=wuK9Er9Dbt44XMGdCnJBtyn3Sz69WI7MEeet6HttrosHKwv/1U+rFKA4QpRNUayxLJI4
	 2m8BD4afMGq5jOP8buKcaEEx+IpjbdJu31FrQhrRvsTWl3rSLBg39oJPGGhUIQWwxVURD
	 M3eGq9aHu3h09A1hHiq+SR2Mnn+RZpK7z8NepUnIqRUU6msMXLDCYMW6FpzDjemHcHdAC
	 hG50Yeqob+EInVEavDVhxgCJi5w53McS/QX3Qx1K20pZIxgwTKHmCpVobYDC8aauzmYR4
	 YhVBUtxdB+Q+enBOrsUMIFFKqTsf+eS2Dx+BzJmvP4PadHcblJXAuIfW2YtSQV2IVOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521006;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Le4utj/RVdXALvJYEmGL8qT43o+ne8IN3xYkt1/txAk=;
	b=fD02vCsjFTlC8SI8Pduv2qSBzYtPpXacrJqIWtFCu35fPUVrjfc3LVW8k9LXHut42XOB
	 qeK8tH+Rf5Y7rIYo7cycUJcKfB30U9cs3sR6Xk6SF3fSJkqjPAz9hGSGXEqo5JCfYwkpE
	 kPeepJDJJyLjASNcO4fLsHBXDf75LGtft1ZBYmfOLusbbmQMyuy7Jmq3xCliP8XutQ3US
	 jR+c4hUZevXbP9h3Xo7VBd3HpK/bVsQz89svMIhLhPmQmQrBqBGEx3NQlRTJNZTI2YRZO
	 UqQiCzJzUhSN3I7UaZdtu1IjnYxFRDAMyy100nC4es983xTs4jNaF0aAOhri6GXEbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CtpCs1bZ;
	arc=none smtp.remote-ip=91.218.175.251
Received: from mta0.migadu.com (out-251.mta0.migadu.com [91.218.175.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B8A606A323
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:23:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B8A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CtpCs1bZ
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=H6QmICsknZXHe4XyHw9G1ICe+YtpkMjQZlzE9HBaiT8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797521003; v=1; x=1798125803;
 b=CtpCs1bZLxi256GFZsFMkhbImlVTkN7JaK+2bC/THf0m2hVwMBkKwcLSfGPq763UbSK2eCBI
 QnFC5Xpq4XT7GSYDnedvRznu7u8dT8N6OEKeWQrJF3Sz+XkQ5BrvDnfxyBh64+CvI0xV9xF06g2
 TOEXfsvWI3ovDfQEfRXIBtnw=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 631d52429e123994;
	Thu, 17 Dec 2026 15:23:22 +0000
X-Mizu-Trace-ID: 631d52429e123994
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
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Thu, 17 Dec 2026 07:23:12 -0800
Message-ID: <20261217152312.63918-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-269905@kernel.org>
References: <sashiko-outbox-269905@kernel.org>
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

On Tue, Dec 15, 2026 at 03:12:08AM +0000, sashiko-bot@kernel.org wrote:
> - [Medium] objtool/klp: mark_traceable_functions() breaks mixed arm64
>   BTI PFE offsets
> - [Medium] objtool/klp: validate_traceable_functions() uses patched
>   pfe_offset on orig

I've reproduced both issues on arm64 with Clang 22 and am working on
fixes for v2.

With BTI enabled, the caller's PFE offset was +4 and the static
helper's was 0.  Subtracting 4 from both entries caused klp diff to
reject the helper.

With CALL_OPS, marking the only function notrace left the patched
object without any PFE entries.  klp diff then used an offset of 0
for the original object and missed the entry 8 bytes before the
function.

Thanks,
George
