Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548545;
	b=w2+66+hvhZRPGHeAfKhkeWlDzCY642/fRjxawQ2Z6fB0krfnLRHcck8D5lJPNicVNpCv
	 MFF6k6+XAmqw2v4ccRTR5ZzTqpzKvd6c63IxJcfXChQrSo0BKlu3FTiis4GLKm6Mzu6U3
	 JIk/wegyC7HguWvd6h0Y1mLDQaKe9C37Dzd7hjgHFOqa6XK7hciQFrnBgNP8N0u4ZqDIX
	 kZ1gsY+LKqqpdxQJJ0No8vCn7x3PbBrEW1+KbcfDK3EET2+oLAs3DD0WXUB5kOagu3wpU
	 CgRrAIE182o087j5vXliqNohwaWq4hvT3xwU7byvWqYUsdQGtyRbOC3GYLm9ahUDmdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
	b=aBWmXERm4XCDoei7k0hjdtyk2bO1SGIoIIL28Gfu8qmYt95Ai51+Fw+Elv/BzTI6Qot4
	 AmRatwIr694XZfGIrtpRryj46pT6B4z4SCgGRygWutALB1yVDDGLnP5ehqADlvBWPIsm0
	 UmfUGQfnHK3ZPjDgLhYK1XbdqxdPvs2SMUeYi8XbUvaU/BCqOSaRbOEv9/SN+fYWX3Rnk
	 FrYA+nsC/3j6yMMcr1u8Z5RYldCaUOQDyFj/8jmObT8NSaszvgRGboPcMwb/xKeQj/j5x
	 +EqVKyI6kYoCps43ZFcgqF8Y4RMMqolWLkY7NCym2jvLyo4IRHxTZH2mK1fNKelRCjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LvxSBjrO;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE8D5606A323
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE8D5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LvxSBjrO
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so900589a91.3
        for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548544; x=1798153344; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=LvxSBjrOvzPVxNnyx91arensTH+CAWdmY1UJAf7rNQCcRwsn8vknV9A9Rey5AIF/Li
         JUY06YG6UpKVW8/F86A2xDsTrpDwSmX0VogN1D588kSVGGra3GeJkwmRkf8uR/jubjZ2
         kJEbvKumG3d//usKfFx3FJYijuL43xgKqQawnkpDq8nApfZAJH12HwKRtY0dhU+BMkgF
         y6B9GLVozmHp++/NbkNamUk7mPTHQRcVIjBsSCX75uE8LRvbc4O30McRsoZXXpc4ybAW
         rLoF4K5aOwZCvnbUnGloqn2tb0fa52NavsfovIIYDyA9H/EcwuxrAUSaHXbE7d8m3epj
         XDTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548544; x=1798153344;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXS6oJyselMbatUrBFebxQTdQbpFlfer5FJYNXIQEMk=;
        b=1fh4RRUKbPWh/QXuG4WGVs8/+mPk7Iq2reAXQFbFLSXTCgovsexK5CEADMjRjFPcAx
         FsLb1uEAg654z+aRb/dw859+FP1WXiUSDmNZ2e7dXMXXiMNGeckaAia1v/cQzHyTkLFB
         1LfteOfRBueWkYUc+PhMoTBkTZKVlkH5Ip/Jrv8n2yk029c1Tk2VvhqvnPIiN9EmTqNK
         lF2MvSgaLMC3P1rxx9//DV3roSxjrFf2q004qiZ5VODBK7NtvMRXWXs4oSwr0+Zf0E+N
         KV5sHD2NpL8FLwjnvVXDkS+tYnIcU6eHzbiTS2u9yAt50eNl8WJ8SqOFKjV/VQNOlzC7
         knYQ==
X-Gm-Message-State: AB4q+uHmI/aUYVR3de2F6fX78Oju7mcKjs6xx/5/fXDYfzEcAdCP/g89
	JnnMxS5yJMdyoFE6f1NWG+Q0YKQ8+0v3TsmfxAYL5sUd2abD9JnCsPABAyGGuOD5yiPFJyb9YWS
	I/e0d2/wLVeaPkO9NoyJjyZUAZQ==
X-Received: from pjyq13.prod.google.com ([2002:a17:90a:e08d:b0:3b9:13bf:2e87])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3988:b0:3b9:6027:7e52 with SMTP id 98e67ed59e1d1-3b98f67974bmr123642a91.13.1797548544098;
 Thu, 17 Dec 2026 15:02:24 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:09 +0000
In-Reply-To: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261217230214.3170732-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-2-dylanbhatch@google.com>
Subject: [PATCH v2 1/6] objtool: Do not classify STT_FILE symbols as cold subfunctions
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Rong Xu <xur@google.com>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Kiryl Shutsemau <kas@kernel.org>, 
	Dylan Hatch <dylanbhatch@google.com>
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
2.98.0.rc1.299.g237ac43ce3-goog

