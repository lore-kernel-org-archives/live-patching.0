Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138266;
	b=iQNkHVtpP8mQ0qzVlvd+MBmIGdpcK9Xk1j0zG7Fw0CUfLNeM0wiGNN4JZQUUrzKhAMkk
	 Lluaa2zfGVd786iQ3HJc0IHP4/EEtI2r9CA/OmnlJerar3SBmZv28LOkHTd1pngtADKtS
	 IWuhpSSEB3pvvYmvfM8eL7YxvGmxupm7RHenI+U6AiLRhSru6MaRWeS9OlvOubPJlpce0
	 6jKgrZFASBP8Q3aoJqYEU9Z1VxMsB91TUOPCwSfKm4n1IWvvb567HHpn9wk9aSTUyfdwY
	 Zq9Dicw/+kavUEf89KjTNeFw2f4x/F0EF8N/YRCPDvk9MePGDRjSeonECqqgmN1Fmkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kuWV08KeMV+8NrLfff3rvnVy8FM6qYrGYbROojMbfkU=;
	b=ucCMfjn+CyNB5wAD49L68JNOdRGsPcgbtx+WYJJ3aLh2Lub6ZN0G6R9fNaFbyF7BphGM
	 iHqGEH3rU/RpO1BS60yTAsJcFQWkS/oK3hTHd3XeC/V7+bIvMNqtBieHeoQSZeJsr80ct
	 NpAAZMDcMtFUdezYg/fvVSSsJ4q9ELiZEg131G3+arP93b/G+q4jl02gf5z+dPttrCYjo
	 s/hxPt9MdCsy6Mr+vjBLKl8V2yeztc66Wq0UyhDvI9P0VxJgGBYZwruG0P/UXtaoqKcKY
	 L39ER38uLnqtC9fc9MV7H3ogOpjfovN6e1boLDA4r9uVUuBCmV10SmkghjviKAbR0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zU98em8v;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E82606A330
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 15:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71E82606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zU98em8v
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so12094725e9.1
        for <live-patching@vger.kernel.org>; Tue, 01 Dec 2026 07:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796138265; x=1796743065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kuWV08KeMV+8NrLfff3rvnVy8FM6qYrGYbROojMbfkU=;
        b=zU98em8v2hK801L7L2qdjmzsaTX1ufbm0XPRXj+lHvPSZUBx3/FGj0eM6tNw/7bf/P
         uspNBfp/+aHTO9pRhHDzbP9pmN94L4u6lrU/NNKtGbx7ukSYckNzrdA6/I7b9V7fxseg
         e+/XKnJ462+7hnYzI/o6gvLYcxnd9uag2xyLOijZEIe7cf91G6H7+bYV5HjOR63gDvys
         Qwx4/gEY3tSkGTZJ+QxEyofwoLqxqSCUMjv9NcFwvt8IGTfGAYm2ixVbZJRV1geVL69Q
         tYcdI4Z2TLzNsMOwxWJG/wQAaEwVdD5xCC3mXd+8nsWl8BMV1NOXz5s022IlP/hb29bg
         EJHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138265; x=1796743065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kuWV08KeMV+8NrLfff3rvnVy8FM6qYrGYbROojMbfkU=;
        b=V6AElMOf36AdIVKEbLsvoMAOkVoc5ysFQaaM8SDMV5+dQ3yItbU1JD3XcuPjucQaAX
         IBn0Xn+h73NM4jgo895B3qF7C+5q2FF/DdfLVjJGWnySM6/dKdUD6709SorJCLSam4aV
         dgkWbeyGR7QSkzpSKHwfatPHdMaEwj7v6dg1VAfvH+kVuzD/ayttHRHvaya5H2kYO9Uf
         6jin79JGsAdruHCJXw6SaSFKKRFJSccOaeHDn1JpCltXVT308FyEWUd11OBc2idJU928
         hDBXuPJR1ltF/oLph2i1kUuFGQCXUVNfJjz7TKRhWbbgHjHaPhiUPwfuVyXalcjpkfNg
         +WzA==
X-Gm-Message-State: APuU4Z9g8PrGtqI43JTDNizYx/NDjPo1wLuusa3Th9iXwHE0nePZvIDS
	DU3ITWeBwS5j8WK03haPRk53MUASz9XOEfSq4S7fQCoMJgbFvYwdFV91
X-Gm-Gg: AZFdTZdgY/0mQ4Atz8mlPe4tYNUVZBn9fp4bnpX1suodJ5wVqngGY4wchBCzB93NT7c
	g205V+NSBS+EWfWgLZNoG9I9BPHSvwPGuKRgUy3Ci1B0hN+V3OdWTTGXzDJT3yqak0UUhOo1cPT
	KZr1jahj/sX3P6wbU2aF8j9rTGGrUE4d7g/azRefBAa1YUaDiRU+hYvLkmwRlbFLDQSs352ToaH
	YaPhBhXnWJOOT9l64WiUr8KAhi2x8rCTiby//OIE0lz2bzkYQNkhE3By0G4A7GBF+6NadnWevUS
	r+hBxDu/m/Zu/jH4eyW0fP2Gq+G899CSs3PvUWJDaRNjLy+M89hW5dhBFelR75Rpv0FGq8afQ1U
	LJvvpFaKuXed+kPzawKqDJ44Bs04ATyzyjXimoKJ1l7kGQPXG7Onfwn5Lws0WJuC/wqQcc5RCqp
	quoy+bYeAafv8b1CcHxHqHltNALM6CIph38ope02DQ57O2FJrgILqf+pvbmoixth05/tDp4pLSv
	i0IDVLoIOJ6SUkm5ffKCIkM1+LwX8q0BXdOtSedel+/3WfPuAzv0nAGX/GwPvVKGvOI4Fo8OFyg
	Dm5G4XfJMDTsYNrsXyrwvPvaOC6cfHTHoRXU2usd8dUnsyw0IKzhBD0kNts0yNN6SGLuG/2g2Mw
	gmMfLoBQyw5jq7HJJPKZ/9h0kA3bOThsMJRXV+EGRrKtLzUgkDIfveQ==
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr240897865e9.7.1796138264586;
        Tue, 01 Dec 2026 07:17:44 -0800 (PST)
Received: from Developer ([216.234.217.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906e4ce6sm667503295e9.4.2026.12.01.07.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:17:44 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: joe.lawrence@redhat.com
Cc: live-patching@vger.kernel.org,
	jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	song@kernel.org,
	peterz@infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] objtool/klp: Build x86 test fixtures with -fcf-protection=none
Date: Tue,  1 Dec 2026 17:17:38 +0200
Message-ID: <20261201151738.1776-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

x86 kernels always choose -fcf-protection themselves: =branch with
CONFIG_X86_KERNEL_IBT, =none without (arch/x86/Makefile).  The test
fixtures pass neither, so they get the compiler's default, and Ubuntu's
gcc defaults to =full.  That puts an ENDBR at the start of a global
function but not of a static one, so a patch which only changes a
function's linkage changes its code.

test-local-to-global-flip makes exactly that change and fails with
Ubuntu's gcc 11 to 14: flipped_up gains an ENDBR, klp diff rightly
reports it as changed and clones it, and the test, which expects it to
be correlated, fails.

Build the fixtures for the kernel without IBT, as the kernel would.  A
test about IBT can still override it.

Verified with Ubuntu gcc 11, 13 and 14, Debian gcc 16 and Clang 18 and
23: test-local-to-global-flip fails on the three Ubuntu compilers before
this change and passes after it, and no other test changes on any of
the six.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 tools/objtool/tests/lib.sh | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
index 4da168d0dd..41048960f8 100644
--- a/tools/objtool/tests/lib.sh
+++ b/tools/objtool/tests/lib.sh
@@ -153,6 +153,15 @@ EOF
 FIXTURE_CFLAGS="-O2 -ffunction-sections -fdata-sections -fno-common \
 		-fno-asynchronous-unwind-tables"
 
+# x86 kernels always choose -fcf-protection themselves (arch/x86/Makefile):
+# =branch with CONFIG_X86_KERNEL_IBT, =none without.  A compiler's default never
+# reaches kernel code, and some distributions' gcc defaults to =full, which puts
+# an ENDBR at the start of a global function but not of a static one -- so a
+# patch which only changes a function's linkage would change its code.  Stand
+# in for the kernel without IBT; a test about IBT overrides it.
+[ "$KLP_TEST_ARCH" != x86 ] ||
+	FIXTURE_CFLAGS="$FIXTURE_CFLAGS -fcf-protection=none"
+
 test_name="$(basename "$0" .sh)"
 workdir=
 
-- 
2.43.0

