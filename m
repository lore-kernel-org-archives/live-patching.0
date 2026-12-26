Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283804;
	b=bcNhvWxZBwvC44xREQK6sX2X7N3r1ZoKLvBMyd6e+1VWSYD2zQfi8DUdXxFx32adZuKn
	 248Bou1Khh+Qqr5DNtsXyGMswTYe9xMnRS02Dm88Rq5b5erWbPmy6pn6KOH1gwIP9OkiG
	 vaF2zaxZRJzTvSeZJHbM+ZU7QO6PbWNwtR6TQZOxi16nnmUHFBXj8r0M4oZ3o+g7hnrKP
	 4iP1NBZnLFOUO50kOX5m5tZInfoKww4WqTr46p8pQnPzqNzhvk7bPkDr+zNCPFeBWiKAh
	 ufSW48f8jZo4TQIxl8rsUyHsY0JUw3fg1UdgnO2A/t0zooSyzbvg4DiL1Kgr6xDtoAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283804;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xy3/4KKwCtpWcS6e21q3xEj3oSO+cNCy3yKodFdfpW8=;
	b=djDIJ0mW7CG4l7PgRH8/snBkZxhQornolVLBOl5uzmy4S7YpiZ8FsPuqrpJhsEAJTjSz
	 vdodIN0lTAQ8gj1t0lHljLFJpG9hYr/DfHY04ckpauhmXQhfRWM2QFyJSRy70DarSGP3P
	 0GD6PxyqQVmSSexK0iy3ww9BBc9Ph7e4M9UKZTHSa5IHzVWgMA247lTkPpKphmyXIFHr+
	 X1wNGqoYhH+62Fe3gCt2nXZ9AHb4OuRKpXbuaWQk1NTl2CcC6Gz7qBQFDOJHLW5Wg9SOF
	 KvXNn7kxG98+Ynf4xedPtmmSrk1T0U0aqEJ4KETo9X9hjQKtTm7jaOccwSQBiN6btTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="CS2/q4VT";
	arc=none smtp.remote-ip=95.215.58.12
Received: from out-12.mta1.migadu.com (out-12.mta1.migadu.com [95.215.58.12])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABA5606A31F
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DABA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=CS2/q4VT
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZciY8N7tAmIXuT7Rqs58sUXcC++JDJKbtPZD5wKNFiE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798283801; v=1; x=1798888601;
 b=CS2/q4VTla3KVGTUzirsQGwVNtpYYQyyDEj/ER8VIZm85vpIw7MSRXrUcYOBfa83uWYBeSoF
 yzhghXSIvyGj1mkgYmy0M840CuDFlrDVW0D4JOIUIYsHvlrzf7zy6Ag3ihVk/mhXXN14aZdjzWg
 +SRCjbZT3OJR65j10t8A/HJc=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 1bf54b1c5ba62191;
	Sat, 26 Dec 2026 11:16:41 +0000
X-Mizu-Trace-ID: 1bf54b1c5ba62191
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
Subject: Re: [PATCH v2 2/5] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Sat, 26 Dec 2026 03:16:26 -0800
Message-ID: <20261226111626.187966-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-280516@kernel.org>
References: <sashiko-outbox-280516@kernel.org>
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

On Sun, Dec 20, 2026 at 04:14:13PM +0000, sashiko-bot@kernel.org wrote:
> Should this loop be skipped when ARCH_HAS_PREFIX_SYMBOLS is defined?

Yes.  On x86, __patchable_function_entries is used for CALL_PADDING,
while ftrace call sites are recorded in __mcount_loc.

The PFE entries point to the padding before the function symbols,
so the loop can only mark __pfx_ or __cfi_ symbols as traceable.
These symbols are excluded from correlation by is_prefix_func(),
so this doesn't cause a notrace function to be treated as traceable.

Still, there's no reason to scan these sections on x86.  v3 skips
the loop when ARCH_HAS_PREFIX_SYMBOLS is defined, consistent with
read_pfe_offset().

> Can calling read_pfe_offset() unconditionally on both e.orig and e.patched
> fail on objects whose __patchable_function_entries sections contain only
> orphan entries without function symbols (such as removed weak functions)?

Yes.  I reproduced it on arm64 with an object whose only PFE entry
points into a section without a function symbol.  A patch that only
adds a function fails with:

  orig.o: error: objtool: can't find __patchable_function_entries offset

v1 didn't hit this, since it read only the patched object.  Your second
case fails in v1 too, on the patched object.

In v3, orphan entries no longer cause a failure.  The first two cases
pass.  The third one, changing a notrace function, now fails with
"no ftrace call site, can't patch", as it can't be redirected.

To do this, v3 drops the "can't find __patchable_function_entries
offset" error.  An entry without a function symbol can't be told apart
from one with an unknown PFE layout, and arm64 only uses the layouts
which klp diff handles.  With an unknown layout, changed functions would
still be rejected, but the entry of a new function would be dropped.

v3 adds tests for your three cases.

Thanks,
George
