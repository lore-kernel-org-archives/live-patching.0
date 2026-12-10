Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872686;
	b=3R9k4WVQPekEESPLMDEMUvqy9tUvm/vd6SxGhJSHtOczDcZPujN1vBn9wEbXnMQIaVPK
	 2zocPuZV93hnXE+cSQomxetPEjAjEsgaDwkqZQ8n6Epv+HU9SmupbD4tktPSmUuQgJppz
	 ypsop1Thn5JP6I21+Tj0xoaOPR9s17AKsOwGHEC6RjAgYbu4cZVTFkBx90x1hnxnwBFGm
	 LcITjYI3AhYtkMhu7oAODArU/yshWALnMEwqjdesw753NikBDWxgU0YSEV4bEC1ZpcVb6
	 qfaJm8zdmeDkbnEDIQxtUFsA8QVlSRAKPfYyi99Ln+CxleY9ObgkFvBTEKwC9cCdy5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
	b=SsmVnkK4R3Ri41eHdWfE/DW6FH8/3TvpzTPn6b/4zFV1+9vRAipg1ua3tweCYOtYSmiC
	 AoPBgmCQ1x2LLLa24Ycpw3YT6YbYqEHq6vDnrTvcfGD+cXMu8V2JO0p+0XIMHNICGca5C
	 3HD6sb+GciuzN3GVeekFg9LmbmYdwZoV6CWUSjS7iZNMqRnLYzf4ZExLYLWutp4e8Bpty
	 0HD5BCkLOOrykLCw8V1nbDjqFnKwSt293L4f7WervhZDrvJmW5DDClukwiJ/OK+rs69NK
	 90tvD57Ql6OlYQMV1mZOPkVc7sdBNO0hkBDf6zBA03fMF/vkeo7pjyIoJ9kuANo7Xlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JEO2JoGU;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE731606A32F
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE731606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JEO2JoGU
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so257601a91.0
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872685; x=1797477485; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
        b=JEO2JoGU7TbfDHkE63QAf86Dt/OKHsO4z+/JG1L3gmJiLDZ8BRMWtR/NZ3ujlhu9mQ
         gPSLqBLtAX55SVDYOnw2vbhAvZ5ewie4/n+Mq1RANillI/wsHqUQsYiuEHYzheX5JEWZ
         HKlWklIWVCZELU1pK+4wbfl75mXOq9lkTl8dV5WoIfo6KHlUQ7X+BgHOmtXkuKjrTl7i
         ZmNbR3YZ9gK9UGCnejSWWJk1RYUJLOFI6FAZCUvYfD2ZI9IXRRwNz2dXehMoZUeZIBHL
         pmjdmpS7zgO0QWRG2tOELy8atrg7KFCJ++0tP2I5HHet13OSpMNHKm/qqQWD8/2tk6Vi
         0myA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872685; x=1797477485;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D7e6Z0NZPrWOsY5j3ahoNwYZuU8BKxJTeo2D+aWwHd8=;
        b=c8CWYKUJcXOErnQMVaGasb9yQfbwVLudXfV8DPXc5U1ui9N5q08uiJ/UOk4QFrS4RQ
         aXfkOoSpfrrsZASxH2ph/N6hgUJhXHTYsXyDUnH5SmFLYK0D/eRF5nQlgaxMVgqqzF0L
         syUfuV084UYUmWCe34ZOaygyWvkObECvmJuz3mbYjgZ5lCOrK4zkCHuxb9fDr/7Y0hu5
         AO5ozc/Z5FrUCCKqSTiHWn/TXBpv6/Pw2wOVMKYosmxNjdEH/Pv2YOVLgW2dMkqVPYid
         qwIfnjLhZBWz/3S8Oay+9kOf1HhM+h7rJUv0dVGwF+r2yasIYO8G4DahptopD3OV7eNZ
         fcZA==
X-Forwarded-Encrypted: i=1; AL+hErGjffLbvzwT1MtwrnNAHq/dEazdvWe+jvZanDVnbSHBlrWrlZQj4+4lkKFiviVcjUnOydBR1EFTO/EX/kXQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHXH5RcDtJUi2sm87MRhbsR68T5p/vwzJQ8obrevFCEbmW5uM34
	VVnL8Y88+I5D7pBTR6qRTBl62Ko31iaqvtwF2m6kuXkJ2AcqzUIhES55GglmtQ/zecmvPLrKIxx
	c9D/NNWukJsuJlFOvZHNA+txkaA==
X-Received: from pjhu34.prod.google.com ([2002:a17:90a:51a5:b0:3b3:ecb7:e53b])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4acc:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b86f4f95dfmr5341782a91.55.1796872685131;
 Wed, 09 Dec 2026 19:18:05 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:55 +0000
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
Message-ID: <20261210031759.1376541-4-dylanbhatch@google.com>
Subject: [PATCH 3/7] klp-build: Guard empty file lists in refresh_patch()
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

In refresh_patch(), a patch that only adds new file(s) produces an empty
input_files array (and one that only removes file(s) produces an empty
output_files array).  Piping an empty array to "xargs cp --parents ..."
invokes cp with no source operand and aborts klp-build.

Guard both copy commands on non-empty array length and pass filenames via
NUL-delimited xargs -0 -r.

Fixes: 757bd10ff0f0 ("livepatch/klp-build: support patches that add/remove files")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/klp-build | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index 1fd405d43ef43..7f0c7f2b7a7c9 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -496,11 +496,15 @@ refresh_patch() {
 	get_patch_output_files "$patch" | mapfile -t output_files
 
 	# Copy orig source files to 'a'
-	echo "${input_files[@]}" | xargs cp --parents --target-directory="$tmpdir/a"
+	if (( ${#input_files[@]} > 0 )); then
+		printf '%s\0' "${input_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/a"
+	fi
 
 	# Copy patched source files to 'b'
 	apply_patch "$patch" "--silent"
-	echo "${output_files[@]}" | xargs cp --parents --target-directory="$tmpdir/b"
+	if (( ${#output_files[@]} > 0 )); then
+		printf '%s\0' "${output_files[@]}" | xargs -0 -r cp --parents --target-directory="$tmpdir/b"
+	fi
 	revert_patch "$patch"
 
 	# Diff 'a' and 'b' to make a clean patch
-- 
2.56.1.987.g2ec0ab4260-goog

