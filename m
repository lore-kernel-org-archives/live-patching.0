Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548546;
	b=QPZki/noxAe50JPzaKT3mLfbQmq2alRbNJnV/Yx7VYXRO2O6v22iiLI+92uuLlmPG+u4
	 z6pMPcH+VkNLYTLaLj+r8ALeeSE1Y5sfxx+YsWumPeROctrd8uIuH+Em5R+3ZcvRXSQev
	 WqupgSupCbubLSmSk/L39XUYZeF8F5dDAyjqqkMOHqHvyrsaok3TqpryKN1AriiU2z2S5
	 q6DpmSp5PnTyDYujMUqiyq9sndXhd/I0Yw+Ca1CjouAy3z1WUICzaJxVnntnEyqRBCRru
	 kw+NLq8h5Wf2VwCiEGeIw9VK9oHnfERsBHBreqpC8Qkzi98W/wWwDM8fGz71cAm+4cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
	b=CfTKOxeeSOtWGoqggJ58UeC3jnbXl17Nrxk+NRbmwmGAtkeE88bvVN7p/wiKYGXKIhLf
	 H1oVdqDF8lNLksWnnWt3AKAT2kNg/PvwQzIjcPQZwVLAsWvhGS73fS9S0r6XU19n66WwD
	 gTGwHlLW7z9MIYXUHRWrim/4KoX3w9G61jSmWUkmRbZSQrldrOkoDtwtjB/ozE23rsFA0
	 wjgRjxm8eC2OBOXJW82U20WsbVgChZZcBcQysFcUb4eR4OO7e+tI5ScnTdebTnvzWYi4S
	 Hko1B+hXg2DsRBL5CG6tEzhLWBU8ZtFPu60dk+qy0thSPMRSOKkrBToIfomUelkzIxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X1+ippja;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51202606A33F
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51202606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=X1+ippja
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso783273a12.0
        for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548546; x=1798153346; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
        b=X1+ippjamT3Ep0kvU6RZiLhAhSEsPGWPI8T9ENPhJm1iD6mxLpY1mepqDf3e1A04kA
         ArrAYDP2g2O9HPNAfg46astoLwqVw67iRmZzkW5yTE4DmJJpU2bYGo58Fuit0B4hq7vw
         yovxdqW/lFpkA46O+CJGyh1pURVGlW5enRYE+qAdb2LNjvLoA7L68Uq2dRK3ovq9G/kZ
         QLE9lO01VgWWSXnYfwBcj7VP1Nex9Cpl5bSVyH2tIGgQKo8xCv1gExuWI7PQH3Mjb0UD
         IW+Gln+sNEdooPbuwxVWF7NzNPBSidhIJ4rCokhAhsbDdAnBVdpkT/VAa99biq4biNxa
         DxqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548546; x=1798153346;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NvtT74zSjWNXJV1F6MScz5s7J+Lqj2rAxYtwvRIRDQ=;
        b=DqvHKy2O+FM5RCi+BxPZyY4Lg4xKdnSKhi1S+1Y3AA/kvpGmcSg4DlE5Y8urjONT3j
         xiff90xb4uR137NHC9o/VRZYFhZQgone4PnTFOf9tPeiZhw9K59tLaqcS1ii1zkC8IoZ
         fWgfxMpbHUeOm/4VsQMemMjsL0Z5eYCuC3UmrTyky5Yv+QIVX8ZQuk7YLZOsTFBohgoK
         I2NwMvdpvzVuKBOajxaawbEXt6RXOtIDUp+KNwmdyLMXpF7jGdQI+TLwCQ4FFbXY2GfE
         YclXO/DkHYXwPCbcaWo7nWqjQ3LQdT2CSxA8h6mS1UeekBJmbG9JSJUOKKIHF3kof56Q
         5hUA==
X-Gm-Message-State: AB4q+uHcv9ITa9oChPRivvcviUQPNLK5vpgJCxDP92qS3rOAuqKwYEpa
	0LzJ2Hbv6pMRx2tB1WwrXzwfaN5WsZau68Ruk0PMz88sI/+mCABgs+AsJYTjBnTBrPEJcctDzoW
	LAeUzT89eB7sxzlsCy5yZSOMUwA==
X-Received: from plgf12.prod.google.com ([2002:a17:902:ce8c:b0:2f4:c550:f40a])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:4b4c:b0:2f5:577e:77f0 with SMTP id d9443c01a7336-2f5577e7c71mr23749095ad.33.1797548545404;
 Thu, 17 Dec 2026 15:02:25 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:10 +0000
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
Message-ID: <20261217230214.3170732-3-dylanbhatch@google.com>
Subject: [PATCH v2 2/6] objtool/klp: Add test for STT_FILE symbols containing .cold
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

Add a regression test verifying that an object compiled from a source
file whose name contains ".cold" (emitting an STT_FILE symbol matching
".cold") is not misclassified as a cold STT_FUNC subfunction by
elf_add_symbol().

The test reuses fixtures/basic.c by copying it to foo.cold.c in the
working directory, asserts that the compiler emits an STT_FILE symbol
named foo.cold.c, runs klp diff, and checks that only the changed
function is cloned.

Verified against unpatched objtool (fails with "foo.cold.c(): can't find
parent function" under both gcc and clang) and with the fix applied
(passes under both gcc and clang).

Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 .../tests/generic/test-cold-file-sym.sh       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100755 tools/objtool/tests/generic/test-cold-file-sym.sh

diff --git a/tools/objtool/tests/generic/test-cold-file-sym.sh b/tools/objtool/tests/generic/test-cold-file-sym.sh
new file mode 100755
index 0000000000000..a93437b5a41e3
--- /dev/null
+++ b/tools/objtool/tests/generic/test-cold-file-sym.sh
@@ -0,0 +1,48 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# An STT_FILE symbol whose name contains ".cold" must not be reclassified as a
+# cold STT_FUNC subfunction.  Guards "objtool: Do not classify STT_FILE symbols
+# as cold subfunctions".
+#
+# elf_add_symbol() rewrites non-klp, non-section symbols containing ".cold" to
+# STT_FUNC so Clang's untyped cold subfunctions work with the rest of objtool.
+# Without excluding STT_FILE, compiling a translation unit whose filename
+# contains ".cold" turns its FILE symbol into a cold function, causing
+# read_symbols() to fail with "can't find parent function" (and preventing
+# objtool from processing the object at all).
+#
+# Copy basic.c to foo.cold.c inside $workdir so the compiler emits an STT_FILE
+# symbol containing ".cold" without adding a ".cold" source file to the tree.
+
+. "$(dirname "$0")/../lib.sh"
+
+setup
+
+cp "$FIXTURES_DIR/basic.c" "$workdir/foo.cold.c" ||
+	fail "cannot copy basic.c to foo.cold.c"
+
+compile_cold_file()	# $1 output object, [cflags...]
+{
+	local out="$1"; shift
+
+	# shellcheck disable=SC2086
+	$CC -c $FIXTURE_CFLAGS "$@" -o "$workdir/$out" "$workdir/foo.cold.c" \
+		2>"$workdir/cc.log" ||
+		fail "foo.cold.c ($out) does not build: $(tail -1 "$workdir/cc.log")"
+
+	in_symbols "$out" | awk '$4 == "FILE" && $NF ~ /(^|\/)foo\.cold\.c$/' | grep -q . ||
+		fail "premise failed: $out has no STT_FILE symbol named foo.cold.c"
+
+	record_mcount "$workdir/$out"
+}
+
+compile_cold_file orig.o
+compile_cold_file patched.o -DPATCHED
+
+run_diff
+
+assert_patched     changed
+assert_not_patched untouched
+
+pass "STT_FILE symbol containing .cold not treated as cold subfunction"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

