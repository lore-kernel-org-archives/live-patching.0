Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798461650;
	b=BfwD7zLbGOrTzv01JH84Z8xRGTQUHIoK96vHgnKISXyswj+mqDRvmF9I6QYDSaTM36eI
	 /8li60bGAB4xhz+jt8A6vmu0K97SsidYPvHOuP71i7wvFwNdA0ux7YYpRFx9NZWOgmtFI
	 oWKbf8Oha7tjR7hHDU2hz11NPXlUKJSNnb9fS5bBt1xk2sd0MtwePbCP9pnQr9Rk8+nOX
	 vhrX3SPKOjngeiO2s4WJTCcOxpr5Zac8UI8AM1K+Shyszhz2x0tWDWCvAVI6TG2fFXKJN
	 xk5WI6JrO9zFn/4PszLWsoG/aLMRM9RDeBgj7M4bkXrQ4peRC9bJGKPx07KmOjMvmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461650;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xkNg3qVbrUdKCaIR2DcCJ4uEcPmiT4cQjdkGa1sP1Kc=;
	b=Gu9NkM3QoL6BDXf68PhayiCeWqVbg7CeLPLUucBCNKLjEwnCTxk7Btf3cGgX+3iN3UKt
	 Yek5UVIFI1hJoYM8IFeCfs7zXaRZ0JK2ikB2F8CbRBuuUMt71cN9YizOgI/dPMIw4P/2d
	 vMdR/rbBQLQFCjuFCaxt3ph02e1oGVwFk0jtQAhtQa88t7EnGAOPRqC8pwYk1p3PykfGc
	 MKZTVbcD09yqWk9dZL4M+bxdzd901nhNxIwAqhMXDC2awNj3wtf9qaJZXw0cLNq7ngZJ3
	 B7DXeOJXgpFsH1rB7D0ip1yX/icSEnf2uAu+eSyl9NIbCj83W4dvNxiFn+yQcbagRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fNoe11if;
	arc=none smtp.remote-ip=95.215.58.88
Received: from out-88.mta1.migadu.com (out-88.mta1.migadu.com [95.215.58.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0044C606A31F
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0044C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=fNoe11if
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1eBZv2HkwYkg/KMUPA6RLRqmdhQ25e2wzbe+3fhebB4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798461647; v=1; x=1799066447;
 b=fNoe11ifXzRQHDY7O95xDlBYXmwnCJOwaH/6Qox9AnNECQPXYRcqe6SnwdDw7dpEpv9Nuedf
 D4gdCvqN0HPyS2ZUECXprOdsQzVkmepRiExCxjyVJ+UrorNrM/W5e9QQbE+sIkvln6bxcXVz7AS
 RAEPHrnzcqzZ2tzGpTZWzSGE=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8ef58e2f12280c9c;
	Mon, 28 Dec 2026 12:40:46 +0000
X-Mizu-Trace-ID: 8ef58e2f12280c9c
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
Subject: Re: [PATCH v3 2/6] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Mon, 28 Dec 2026 04:40:31 -0800
Message-ID: <20261228124031.92129-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-288928@kernel.org>
References: <sashiko-outbox-288928@kernel.org>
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

On Sat, Dec 26, 2026 at 12:20:21PM +0000, sashiko-bot@kernel.org wrote:
> Can a non-R_NONE relocation to an undefined symbol still match an undefined
> STT_FUNC here and set elf->pfe_offset to 0?

Yes.  I reproduced it with a hand-written PFE entry which refers to a
local label in a discarded COMDAT section.  ld.lld -r keeps
R_AARCH64_ABS64 and sets the symbol to 0.  With the CALL_OPS layout and
an undefined STT_FUNC symbol in the object, read_pfe_offset() then finds
0 instead of -8.

If this happens in the original object, klp diff rejects a changed
function:

  error: objtool: target: no ftrace call site, can't patch

If it happens in the patched object, klp diff can silently drop the
CALL_OPS prefix and the PFE entry of a cloned function.

I couldn't trigger it with compiler-generated entries.  Clang's entries
refer to the section symbol, and are discarded together with the
function.

I'll skip relocations which are R_NONE or refer to an undefined symbol
in all three places, including convert_pfe_reloc().

> Does create_fake_symbols() fail on arm64 when a __patchable_function_entries
> section in e.patched starts with an R_NONE relocation?

Yes, I reproduced this one too, again only with a hand-written entry.

It isn't specific to PFE sections, so I'll fix it in a separate patch.
I'll use the first non-R_NONE relocation to infer the entry size, and
skip the section if all relocations are R_NONE.

I'll include both fixes in v4, along with regression tests.

Thanks,
George
