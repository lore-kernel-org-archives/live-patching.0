Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521436;
	b=1Z6B6Hz5KZKyPBFapJFiTNZ7PWb0t5dHp/euBm7cvL0O8RRX1UmQoSeJPpZdAvQFnRwf
	 jNWbP7vaWpnqFQtAmrUy7RPUWA6dJ8sINt6sn+ZjnZieIMIxelPbgAGopD/G9wO0MVfL+
	 NtNLD8bR2PnU30Kw0u05LkX9Jo3F2QDkEgJdbdZzCDimEloxKY3tYZtz8itevfq4S1Ttx
	 h++KL+8UEfmU3+YsdFUsLjysrZC+8EAYoITd/13hqX5rPUoRDIRwwqmhHMwqsABBnsrFW
	 ZOGzEgYvB5mDX2Hf6ntg8NCaAR42qk7JucOGnI8K5P10PhFpM9lAT6MqUxjhiA8mnZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521436;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zwrtYPCXC7dnCROHkXFCZWdJ0oIKo5y+p1Y1Axglm9k=;
	b=BQ9C6aviYinynMc1cSerGZCNOgiIjzrTpMJZkcS02TufAVsOcJNRaAsPputu/70BWKRs
	 NTkjPdp3IfQ4gTvpMcKKcJsZaSSihodV+/OraGz+KNaU+0+Jfvny2fEmT8LJ5ZfoVLZRg
	 lvVpkmUkP5jdAIufjPaQadNyACJ9L70fIEl0Y1uICYbT1lVvcU3iwYqrBodUfIN6RBaCc
	 e3VV6RpAMB4345Md0gEV+wv6aERTKO2LUEPINFP+36y4XqeIAIoPUfeZvC/9xn5//soQB
	 XXAfCstzKNeQjNPRV+5T7CDy81e3Kwq0XYONUJJvDtDAfi98ijcF2yLq4u9IDpHQhsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gZmk8pJr;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5C0F606A31D
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:30:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5C0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gZmk8pJr
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+O0YwVbLkVyRp+93yovh7RhN9AHTHf7cfAnGA9I2brA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797521433; v=1; x=1798126233;
 b=gZmk8pJrFnT/XTLHJZK1obeVjGYbgXER0gydnobEZvn0iTgA2sBL+jMplvEv9cNYA3/5l3KN
 Wxn1MhPRSzbZICW53+OUCIu0+cB0foR1ws9XV92EvcgMhVJfz4dwEJWR3InYtRETWr20gixX9KL
 3qlAZ3FbGXmjuMMdfy5zWDwE=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 20b78f1d42be8988;
	Thu, 17 Dec 2026 15:30:32 +0000
X-Mizu-Trace-ID: 20b78f1d42be8988
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: mbenes@kernel.org
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in __patchable_function_entries
Date: Thu, 17 Dec 2026 07:30:25 -0800
Message-ID: <20261217153025.64401-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179734894629.110076.168356020395959905.b4-review@b4>
References: <179734894629.110076.168356020395959905.b4-review@b4>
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

Hi Miroslav,

On Tue, Dec 15, 2026 at 04:35:46PM +0100, Miroslav Benes wrote:
> > +	for_each_sec(elf, sec) {
> > +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> > +			continue;
>
> Is there a reason not to use the same approach in code structure as is
> already there for "__mcount_loc" section? That is something like
>
> sec = find_section_by_name(elf, "__patchable_function_entries");
> if (sec && sec->rsec) {
> 	  ...
> }

Yes.  With -ffunction-sections, an object has one
__patchable_function_entries section per function, while __mcount_loc
is a single section.  Each PFE section is SHF_LINK_ORDER and linked to
its function's text section, so the linker can discard the entry along
with the function.

For example, the basic self-test object built for arm64 has:

  [ 3] .text.untouched
  [ 4] __patchable_function_entries   flags WAL, link 3
  [ 6] .text.changed
  [ 7] __patchable_function_entries   flags WAL, link 6

find_section_by_name() would return only one of them, so klp diff
would still reject the other function.  read_pfe_offset() and
create_prefix_symbols() in check.c walk the PFE sections the same way.

> Sashiko has interesting comments...

Yes, I've reproduced both issues and am working on fixes for v2.

Thanks,
George
