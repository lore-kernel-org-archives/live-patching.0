Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872683;
	b=y/fDigeQErJVUz6NPs/IidWyTMS/Ou71o1xpCrgGKfC9HaPG5LVl+eO6PkFcNYsAtF4U
	 zU25IeioI12bXwc9jhoemzytSyM98/PxTILfINgktnONuxT0tFlB4hMYc7CkxPht4bVfz
	 bxHtgzrxM5bRcRWlAIdnFQtXoELf2ih7uS5BWxoENsjECRyboPQlo9OHU9RL6e3Fv1Eot
	 DadQgNbYpkji74GIXgQ/BIrVaYN7/Q+p0FoVyxD7feVLZUxmtHIDWXB3GfDK9mXNB1GO+
	 gnZeb4hwNOFAYufOcB1RzRiyp0r1++oZuSQW4/uHFNhV4rg3KEBQmkeTqITO/t3QzwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
	b=cGiLVwReNykB/2EOyMsg1pSYKATSTWeNctQteq14ShBlTTj+1ETsM/2LT2TyBs6uECD4
	 GeTPejD51JST+jR3TsosaPDg3KCosLShlzxKY5DWD6aTqPmw1PL5AaT0mUDLCFqFs60+Y
	 wz4jJhr0xFN9PI3mc5ppCWL4V3q8Y02LpSsNznnqsz5huIxNi53nH5Cpd3q4HrgBTA9xe
	 XZD4GhjgYS/TATd1KKeswcUNroIPcEjY7nujZf9qdYtXrQOtUkZpMEBJ0caQ1bnInOB2D
	 h/kVcS/daM6hInQaa0l5m2LiUs8rkc29Ke4eLRYTVrzSJW0QYHYQaFIBMvplVKcdTHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DWSonJdq;
	arc=none smtp.remote-ip=209.85.215.199
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD31606A325
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD31606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=DWSonJdq
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13c91257dso124801a12.1
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872682; x=1797477482; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
        b=DWSonJdqQKyv6qmlovBKvozHCpOk/37eGigM+Nr0sA9dAfQB5WZ/PjtVHIJsk2EfTJ
         4lwCz6XOww1lrRo8e787PCp5H+uR4NnCu87dC4mSFe7fVz4Y4/7XF663hGFFsvoEQpU7
         PIiZkRsPEIuP22GB+W85BU4LUemaHgb9cdB4vPQc9sSfos2kOEMPnBdsYyw884ASZUYO
         n7OiMIFXYsvebieqnbXTkHgEh2rExAzmyAPgr6yDzFxv0jaqx6MoCarUAwzSzF4AcQ89
         6Bv1Y3VNS+N05xxwQuKMl/9DfvTd0am4ahSbpEDjaMNhA8ek8SWMCOW7Gd7pJeRiNEGi
         UEeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872682; x=1797477482;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P4FKYNzW4bWgf8QSxcSQrtaCEzawOSLPAuv3FjyV0SA=;
        b=bOnztcvLJZRZnxNsxJf3WS5394EFgEsrAEAFuO7ra9Py/XA3Qcf3DQhWvQHAnmcVcK
         PEYOkbeZWiRYEp0jzD/RYMRJyz+WC2+REdUKKadgKDuxfvIO2Xgeg9xUifCNHJBR9pyh
         95C4ylCxS1gPDJ/X5cJpgkSg2eoFG17LrPVNhINGeSO+VLWa9I7WQoKTaLC4gp0UaSX+
         FuG6LZ4SESdfvOtVHXWfO98NxqwlY3zYTUnK3puxyuM9353QKGeBuBn4/e6d2cBcriIa
         nmWrK9M8ORxGw8Oj6aRH7BPOMLhDPJYtcTPs0Cf5fEmUPL4Yt560TBBRVNB4m729cC0p
         oVRw==
X-Forwarded-Encrypted: i=1; AL+hErFtEBAxvJFeJrJSN4Qqwzw+p76y8VIAiJTvCmlc0uDwA9kUHPtizJ4V5Om+/5SAZZqUksFeDMhYSGYZojV3@vger.kernel.org
X-Gm-Message-State: APuU4Z9x9DjBSZjcoKCJcBYQo+5oclzdpho+P1LRYqJ22iBa2smOT2v0
	EAmGtnUOvCvTxAL19nAtJHVQ12HJ++iXyn/0nppE2AlywGkWK0t0kO/g/30mYx3V3NaUonLg2Mb
	DzbdWbT58IEv3lZ6+JamvGj2jqg==
X-Received: from pgcko10-n1.prod.google.com ([2002:a05:6a02:8b4a:10b0:ce1:83e9:e540])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:9c93:b0:3fa:53f1:abf1 with SMTP id adf61e73a8af0-41c5c9a0bd0mr5464949637.66.1796872681779;
 Wed, 09 Dec 2026 19:18:01 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:53 +0000
In-Reply-To: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-2-dylanbhatch@google.com>
Subject: [PATCH 1/7] objtool: Do not classify STT_FILE symbols as cold subfunctions
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

elf_add_symbol() reclassifies any non-klp, non-section symbol whose name
contains ".cold" as a cold STT_FUNC subfunction (working around Clang
missing STT_FUNC on .cold subfunctions).  If a translation unit's filename
contains ".cold" (e.g., foo.cold.c), its STT_FILE symbol is already counted
in elf->num_files and then erroneously overwritten to STT_FUNC, causing
elf->num_files to disagree with is_file_sym().

Exclude STT_FILE symbols from cold subfunction reclassification.

Fixes: 024020e2b6ad ("objtool: Support Clang AUTOFDO .cold functions")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 tools/objtool/elf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec19..21254cbfa6c26 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -556,7 +556,8 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	if (strstarts(sym->name, ".klp.sym"))
 		sym->klp = 1;
 
-	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
+	if (!sym->klp && !is_sec_sym(sym) && !is_file_sym(sym) &&
+	    strstr(sym->name, ".cold")) {
 		sym->cold = 1;
 
 		/*
-- 
2.56.1.987.g2ec0ab4260-goog

