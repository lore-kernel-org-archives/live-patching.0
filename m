Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548549;
	b=fCBpYyWysaev3x3PstWp8wotbtomYHu+JzACYDdLtmBwk9+/MJP255p0CZLpFejNL+kp
	 EKxcoMsGtst5MWGDkl2+l4QHJELSgAyaBaKw8B2zcBMo3/6HfSapFojiccK3y8Xm2aBUS
	 ed3rt8fOyTTiIgV6fYGVWYUDe8kYUUjvrK70La73gZLqcmL3PjQu5KXzcgxVjAH5+eq6G
	 Dn+qALKNaVX6daDsINjBY03qfp615GYT8tawFxqiGdHITQ2UP4WJDwYo0cmiyjuNP4LV7
	 TbI4ODEwT2LfhqIygFRBW9ekukbmH5jrinsdMXYUV+lcAVCE13CYI+EUW1srqWk5dRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
	b=dRdD8kLHt94qrIlRNxmV6CfOrbz0TV3u2/zRE+EXQPTgRN8kPSx1dH+u7Ky2JoeB0GTg
	 tX8iYdAWnidWcohSwHfZvK++XWr/2n6C8tsAVooyM875Vr3I//ycB8uV0YhEKxwxMX4uj
	 T4EEN4Jg1p2tb+K1VOR55oytXPiJvX7/9zdfBNLJFmB3BTO18ej+qCUethxPpmi2+OgPG
	 V7XaMiWWopMmYO1ZojE46ZnRw3/lNMpj6DtW6ZItDwrtGQd0AH9JUy92BRTOajERzS518
	 V0TO7ma918CbHvmhH1JjnBrwo3KTTYSnHnEL0nn6ifqTsCZf+kCmalB+Mfr9nMT4neg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7Q50UJ0;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 878CD606A687
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 878CD606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7Q50UJ0
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so929917a12.1
        for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:02:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548549; x=1798153349; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=b7Q50UJ0zijkQZN5PuagRFVEyRF1vSY5RleM7nuas02aRmAYu5ByPSdbZaQaj2y2nr
         ihEdb1XuPMb+47kfFxKsUw9i74E53suaXTujUoyTrbSF5Ra2sNFH6LvanKezCWN2Tg36
         4XJoHBzoVs2MZIlCfEbKyC+9PAVlJh4BN9d+3oeNZHQlhXQE2wQjBsIRippXJFdPyO3H
         tU7hcZOBu3J0/ZthFr1fxNum2imvAxGymG0q5IXJRGr+x/snkYWrexKdQc0irXuvWTYd
         FcyhRgoCVXmriGUcRQcVZR18Q0kGNGf+hNBIaLIrHUE6EDwWHC0OusML3b5aclTiCddz
         gOog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548549; x=1798153349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4hprvHmk8X3pUYcdJqOd+SWMI9Z1bFBfA8S5UHnIO4=;
        b=jsHji2z9HGJRfGyAZVEYoWg3AgFvYyNb44/lTqsCxUvrcmFUVZ04Pp5Xhv84ZwHb2b
         Lk0fITIQXa+BKKfgze0s+e3P5RvlXYHmlib08O/yA9QnH6zqzDagEVVO7f2MVvjL64ml
         mSTfNM8z9MXS6uWe1rBPms1uKOLotZd5QRGEplPEL11SawfK1T1SKa/Ms/kroRWdlIea
         j1qIlISIJ/8ldmdRCI+uJ9shBMgZtCjcsj7iVUyeCEyUENv3PO5u4Auc580HTDvM3J3j
         4mGz/VBwMEMY3nOmqjOOEYNB2L2xMjEo6dx5U74YX6nNJhjDElZ1cIYfgk9Lz4d/nJpC
         1ONA==
X-Gm-Message-State: AB4q+uEZcpg06pLSTvt9+nBIIxg+KlbUW54tHVRSFYU7OXlGBKwIJ1G6
	NNykNA+5tTz5S4DFOLFKFuWFOdjDH4ROJ2jswDQdw6dfopE0hrfe0aNbNNOCs+kpXOL23k3ciY2
	ovaGjHvgKvccprvzWOxbBFSeEtQ==
X-Received: from pguy7.prod.google.com ([2002:a65:6c07:0:b0:ce1:7176:7623])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:c91a:b0:3e0:d038:eb22 with SMTP id adf61e73a8af0-429e8e922f8mr3521829637.17.1797548548570;
 Thu, 17 Dec 2026 15:02:28 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:12 +0000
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
Message-ID: <20261217230214.3170732-5-dylanbhatch@google.com>
Subject: [PATCH v2 4/6] klp-build: Guard empty file lists in refresh_patch()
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
2.98.0.rc1.299.g237ac43ce3-goog

