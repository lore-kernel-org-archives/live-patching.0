Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872684;
	b=4a0rHI5VYxOu8jv/CFfK4ohWdbmT5XCayiWTRPOUqL0366pRcC1csrTiJRC8a+o3C+JC
	 9eHh6mhmjxGfxh2tsKmeHJDdEDEgqRH5algExbo6E+Vlg0Piq9WJ5jnrAJ+VCV/+XsJLT
	 fXj0dJOG7YyUy/JtI90moEsjWsRL3CV7wtSGRa0Y4Rp6DDKpZHASLcpehKvTwouXRmLwu
	 bsBfEZRWxyJeP+X20mHWJn8pcCg1bEthZCPh07WJwSrHqJryOpqWXXYkaB5TlJq43el1A
	 1i3WwdGL6hNxSct14YYnKgIImRq0PJ0RyEESD+LEIGJCsjtpe9sEukmMAqWGhBKI3TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
	b=cHSZQxmNe6BOIs6C/KIHfUsGKkMwKOwcz5nLnLkEQIzq5wWTPgzHrZHgI4Rc2gTcy3pB
	 SlHi62QOstuF/nZhLy/fE5CoqQlEsOJt+L2nbqYr9r5RyNvyFB1L82QVzeNLBkBto7BpM
	 kIwd6gOOvzbsXf/BwDFRWl5jl9h3vcoYVLq5wWNlYC6w2rVFmtE3WMN4upOdS7h+0ludB
	 ja/C1KiauKSwHwgPLLb5cwtwgnXMhx9NabBbDzlhis5HKa2eO+KL2QVyAxNnSM8dqhkPb
	 vGaXHFLZzdiJHL2SkxeCNtV36L+j2NCWtwNODAmBq6z749KhOBeLagup+tNzZNCNUZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwF9jeVY;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403B3606A325
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403B3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IwF9jeVY
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1856688a91.0
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872683; x=1797477483; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
        b=IwF9jeVYCipBehEW1WFUYqwoNTcqJmTHTafAyE1T+xyJAZSKwGOO97wCy3VzGHalnl
         53oGgu9cRAvjTtKP6sNfsNPoRNZ0LJoXiE2K6WVKYL8uuKSs+3myYnRUc9Qfe3+V0tM9
         wJ8kB/fZmSp0ZQ7ifr8opG6UYYSzvE/ar3J2LFT1h+xJZ3BxrgtC6r8Y3cEaFCk5eM7Y
         VR7+Rj6NeNrW/eN2RvXJsDOVR0nyNreRrnLfEiXUfQlzsYrnhJcDejVW4ORM5HtsZIUG
         7MoxN635SMP3+pRFKvYdBZeAHv1j6aveLX9tlOR8QzNlyT4gb0ga8CFIPwIWLeVs6dqi
         2JVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872683; x=1797477483;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ikbvl4WJcQYxLEogFz7mQ/Odrau93UielUkga65wzJI=;
        b=owItbuNXvkfn2Ivhj4nREL2KXgaEk2akbqnISq4S+JaFqSwdPOSvkw5TUNu0/40ylR
         85h09/c65DCaO3qafPvHABTf7+efP97CtAc9N57KHYX2Y4QfBynsEG6WPNeApx/bhfor
         Q6NYywp2XDd5WoxXxvU7wg2K9IK0gnKfnIe+OVjc5tUMIIV10AQzHGgntFmRitfiAHbR
         ch/XoVnuiXQjdbIyMU3UbZEvXeebBNWJI/xVPsZwLybeC3vwQwWAOI/USk+s3uoAlNU7
         Ub7xWELfj7wGypxyXLMZ0bBdevdt6Y6HRxhjfyWPlwvrPf2sgA+1nsANU5OLlbFcLiDR
         LSCQ==
X-Forwarded-Encrypted: i=1; AL+hErHiJ7he1a7YtvUR6qy+0gsPLJ6sCkMwf045HuR+tPHXqSJg4nUrYtWY5JkiEsI3/76fMD4BMHbLu32Gl2jM@vger.kernel.org
X-Gm-Message-State: AB4q+uGs3UoeuAnP/0JGRK8n/NKVu+r0ioMQEoMykyxHlZ263it9ztDA
	fGQv2wn7Y0vjUFnQ3QVu95X8usELf+uYkGiZWaYCmVJVMwzfmrnhyb5HsJ8UNPBMyrxelRW/884
	0rEA/fOV+I7YVwbCcLnjEvQgMRw==
X-Received: from pjbci23.prod.google.com ([2002:a17:90a:fc97:b0:3b6:1f9e:bb71])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2c88:b0:3a0:9c9d:eb18 with SMTP id 98e67ed59e1d1-3b86f4f169fmr5305062a91.54.1796872683347;
 Wed, 09 Dec 2026 19:18:03 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:54 +0000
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
Message-ID: <20261210031759.1376541-3-dylanbhatch@google.com>
Subject: [PATCH 2/7] klp-build: Fix fix-patch-lines on new and EOF hunks
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

When klp-build refreshes a multi-file patch with "diff -Nupr a b", a
newly-added .c/.h file gets a "--- a/<file>\t1970-01-01 ..." header and a
"@@ -0,0 +1,N @@" hunk containing only '+' lines and no context lines.
fix-patch-lines previously stayed in in_hunk mode until the next file's
"diff -Nupr ..." header, misinterpreting that header as a context line and
emitting a bogus "+#line 0" directive at the end of the newly-added file.
Hunks ending at EOF without trailing context lines, -U0 pure additions or
deletions where ",0" was treated as falsy, and removed lines starting with
"-- " inside a hunk could similarly corrupt hunk state or the skip flag.

Track remaining old/new hunk line counts explicitly from each "@@" header
for all non-empty hunks (including skipped non-.c/.h files and pure
addition/deletion hunks), guard "--- " and "@@" header matching on
!in_hunk, suppress "+#line" emission when skip is set, accept empty blank
context lines inside hunks, and exit in_hunk as soon as both line counts
reach zero.

Fixes: abaf1f42ddd0 ("livepatch/klp-build: Introduce fix-patch-lines script to avoid __LINE__ diff noise")
Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 scripts/livepatch/fix-patch-lines | 59 ++++++++++++++++++++-----------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/scripts/livepatch/fix-patch-lines b/scripts/livepatch/fix-patch-lines
index fa7d4f6592e6b..bbad3d07e6111 100755
--- a/scripts/livepatch/fix-patch-lines
+++ b/scripts/livepatch/fix-patch-lines
@@ -9,36 +9,38 @@ BEGIN {
 	skip    = 0
 }
 
-/^--- / {
+!in_hunk && /^--- / {
 	skip = $2 !~ /\.(c|h)$/
 	print
 	next
 }
 
-/^@@/ {
-	if (skip) {
+!in_hunk && /^@@/ {
+	# @@ -1,3 +1,4 @@:
+	#   1: line number in old file
+	#   3: how many lines the hunk covers in old file
+	#   4: line number in new file
+	#   6: how many lines the hunk covers in new file
+
+	if (!match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)) {
 		print
 		next
 	}
 
-	in_hunk = 1
+	old_rem = (m[2] != "" ? m[3] + 0 : 1)
+	new_rem = (m[5] != "" ? m[6] + 0 : 1)
 
-	# @@ -1,3 +1,4 @@:
-	#   1: line number in old file
-	#   3: how many lines the hunk covers in old file
-	#   1: line number in new file
-	#   4: how many lines the hunk covers in new file
+	if (old_rem == 0 && new_rem == 0) {
+		print
+		next
+	}
 
-	match($0, /^@@ -([0-9]+)(,([0-9]+))? \+([0-9]+)(,([0-9]+))? @@/, m)
+	in_hunk = 1
 
 	# Set 'cur' to the old file's line number at the start of the hunk.  It
 	# gets incremented for every context line and every line removal, so
 	# that it always represents the old file's current line number.
-	cur = m[1]
-
-	# last = last line number of current hunk
-	last = cur + (m[3] ? m[3] : 1) - 1
-
+	cur = m[1] + 0
 	need_line_directive = 0
 
 	print
@@ -46,7 +48,7 @@ BEGIN {
 }
 
 {
-	if (skip || !in_hunk || $0 ~ /^\\ No newline at end of file/) {
+	if (!in_hunk || $0 ~ /^\\ No newline at end of file/) {
 		print
 		next
 	}
@@ -56,24 +58,41 @@ BEGIN {
 		# inject #line after this group of changes
 		need_line_directive = 1
 
-		if ($0 ~ /^-/)
+		if ($0 ~ /^-/) {
 			cur++
+			old_rem--
+		} else {
+			new_rem--
+		}
+
+		if (old_rem <= 0 && new_rem <= 0)
+			in_hunk = 0
 
 		print
 		next
 	}
 
+	# Defensive fallback for malformed hunks: non-context line ends hunk.
+	if ($0 != "" && $0 !~ /^ /) {
+		in_hunk = 0
+		print
+		next
+	}
+
 	# If this is the first context line after a group of changes, inject
 	# the #line directive to force the compiler to correct the line
 	# numbering to match the original file.
-	if (need_line_directive) {
+	if (!skip && need_line_directive) {
 		print "+#line " cur
 		need_line_directive = 0
 	}
 
-	if (cur == last)
+	cur++
+	old_rem--
+	new_rem--
+
+	if (old_rem <= 0 && new_rem <= 0)
 		in_hunk = 0
 
-	cur++
 	print
 }
-- 
2.56.1.987.g2ec0ab4260-goog

