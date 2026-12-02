Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204765;
	b=Y/1IlCucvyD5eOMDe4VuWVoLgsXM6r1pW5QSTivIgsdc3Cpjtwkdw/gqKe6QyVHkYY9O
	 7pA4zjyLIf1obuhqcxn4fDKORhGdb+sSV7HaCt/tJUC2USTBKbJJqMbc8WA71hXJZ3676
	 j3ct8PewnDvaVNXZHsnRjXbip1O5BqQhK02OSHgOhL5ldDocL4xJeKGl8nXhTD3SaLQHf
	 lclGDBMLr+F0HOzABselGYYwmCCP/Lj9pvhjQLCmjETv602qfSs8gGR2WlBA7+F0budNB
	 A8CRJxoNyeCzwX6JJUsDfdGWkqFgbj+BhEbcwo/wDAb1RANmA7jD2+utsEf69uv10kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204765;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=dzHyB3tAeJuM2vgRsM48KJYHy5vzTUBzUp4aeUhiO8s=;
	b=PKmaxp+21i1Fw8knQxVMDNZh7C4qIngn0zQ9BqtNymAZrAbrz7R4uRjJQwiVNNsH7aOK
	 +nlWE6b1TKs1glJPDFKuHKHF6Gr1mjnBRkQURUSJknD0JSP7OcWOEX/30Vsh2sIGWWRBu
	 4ZtAerD0E9V8TR43ccN+IAdsEOnWhyoxWtmurQU5+RDfCBpXj96NPKZKaBL75Grbw3K6C
	 ulibiwyGWhMlAZYdqmw/6dGvAqXcoObzCWZ6dWzAVosDzvZ8X+UZfhUifW7EhWBOmjQZY
	 70FEq6iK5bnXjz/hYJ5yH8TIeURVyAFH5sFZ5NlenXcPfyYXRZlyEg6Epzpnxa5L/cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NLXcah2p;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8z7gT+G1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NLXcah2p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8z7gT+G1;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CA2606A31A;
	Wed,  2 Dec 2026 09:46:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CA2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NLXcah2p;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8z7gT+G1;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NLXcah2p;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8z7gT+G1
Received: from localhost.cz (unknown [IPv6:2a07:de40:b2bf:2b::1244])
	by smtp-out1.suse.de (Postfix) with ESMTP id 7705422263;
	Wed,  2 Dec 2026 09:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796204762; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dzHyB3tAeJuM2vgRsM48KJYHy5vzTUBzUp4aeUhiO8s=;
	b=NLXcah2pd0war7T+Zn/qEnVb8oPkJWPMqnBX4N/GFeDOtZzCsts6M0NFG0RXTKSLma/yZE
	dyoeFFTkio1MR6cP6NuOtHfA6LirBhiZZGH8yaszcNmNwhGIIB9Yz0dRIH8vCrfrgbM1Ap
	8ZzSllj0kG7dIW2+h19Sz8BWi84bl7U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796204762;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dzHyB3tAeJuM2vgRsM48KJYHy5vzTUBzUp4aeUhiO8s=;
	b=8z7gT+G1/UgP16YzhW2CjqBXGaUNZoEzmy+meTrvKCEgmu6BJwbll0M+efwvocKM7Jnpud
	VwkWDFFVgMGDqUBw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=NLXcah2p;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=8z7gT+G1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796204762; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dzHyB3tAeJuM2vgRsM48KJYHy5vzTUBzUp4aeUhiO8s=;
	b=NLXcah2pd0war7T+Zn/qEnVb8oPkJWPMqnBX4N/GFeDOtZzCsts6M0NFG0RXTKSLma/yZE
	dyoeFFTkio1MR6cP6NuOtHfA6LirBhiZZGH8yaszcNmNwhGIIB9Yz0dRIH8vCrfrgbM1Ap
	8ZzSllj0kG7dIW2+h19Sz8BWi84bl7U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796204762;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=dzHyB3tAeJuM2vgRsM48KJYHy5vzTUBzUp4aeUhiO8s=;
	b=8z7gT+G1/UgP16YzhW2CjqBXGaUNZoEzmy+meTrvKCEgmu6BJwbll0M+efwvocKM7Jnpud
	VwkWDFFVgMGDqUBw==
From: Miroslav Benes <mbenes@suse.cz>
To: pmladek@suse.com
Cc: jpoimboe@kernel.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Miroslav Benes <mbenes@suse.cz>
Subject: [PATCH] livepatch: Use my kernel.org address
Date: Wed,  2 Dec 2026 10:45:58 +0100
Message-ID: <20261202094558.113031-1-mbenes@suse.cz>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 7705422263
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-4.37 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_SPAM_SHORT(2.74)[0.913];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	ONCE_RECEIVED(1.20)[];
	MID_CONTAINS_FROM(1.00)[];
	RDNS_NONE(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	DIRECT_TO_MX(0.00)[git-send-email 2.56.1];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b2bf:2b::1244:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCPT_COUNT_SEVEN(0.00)[7];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_ZERO(0.00)[0];
	DKIM_TRACE(0.00)[suse.cz:+];
	FROM_EQ_ENVFROM(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[mips.com:email,bootlin.com:email,suse.com:email,codeaurora.org:email,suse.cz:dkim,suse.cz:email,localhost.cz:helo,teja.com:email,gnome.org:email]
X-Spam-Score: -4.37

Switch to kernel.org address in MAINTAINERS to be more flexible with the
email setup. Also update .mailmap accordingly.

Signed-off-by: Miroslav Benes <mbenes@suse.cz>
---
 .mailmap    | 1 +
 MAINTAINERS | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.mailmap b/.mailmap
index d73ec73e5ba9..3b1383decfa5 100644
--- a/.mailmap
+++ b/.mailmap
@@ -660,6 +660,7 @@ Mike Rapoport <rppt@kernel.org> <rppt@linux.ibm.com>
 Mike Tipton <quic_mdtipton@quicinc.com> <mdtipton@codeaurora.org>
 Miodrag Dinic <miodrag.dinic@mips.com> <miodrag.dinic@imgtec.com>
 Miquel Raynal <miquel.raynal@bootlin.com> <miquel.raynal@free-electrons.com>
+Miroslav Benes <mbenes@kernel.org> <mbenes@suse.cz>
 Mitesh shah <mshah@teja.com>
 Mohit Kumar <mohit.kumar@st.com> <mohit.kumar.dhaka@gmail.com>
 Morten Welinder <terra@gnome.org>
diff --git a/MAINTAINERS b/MAINTAINERS
index 133b1fe41694..ddc11cfe220a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -15230,7 +15230,7 @@ N:	litex
 
 LIVE PATCHING
 M:	Josh Poimboeuf <jpoimboe@kernel.org>
-M:	Miroslav Benes <mbenes@suse.cz>
+M:	Miroslav Benes <mbenes@kernel.org>
 M:	Petr Mladek <pmladek@suse.com>
 M:	Joe Lawrence <joe.lawrence@redhat.com>
 M:	Song Liu <song@kernel.org>
-- 
2.56.1

