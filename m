Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548554;
	b=1kU3Q15pvHLXt9tiyi/shSYE7T4wpVpq++eLXW498cNJPpuJZXowe0DLUHdFTOpvuTB5
	 By6I1kmE6ppzpdcEzDbmRNHlxtNaOfDHW1+9HYQhj6YDHcfPGlW9hZlQHtH59k3petElI
	 7WyY7igSDWcL/aL6mMiGQt5Q0acgRxKP59JPL83mWErHAqP7+78ytp83p0mq36YaOlsm/
	 q982ejSV8gf3qLY9TtW5QfqrFTnbnh6bSPHbeZQXtV9By0P9KIzNNIN7bV8wWZUFK9qFW
	 3eCs3Bw5sS/LKrHeFeGrXfpSBVuFhzr6iruxwpA4hpaJnkH3kFWJ0dIUxkwhGWwVMAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=VJErsFTR2vVx01axp9cscU4Y0Rohtr/DQzRt6970hPo=;
	b=s181ITJbJAgByom4YT3oXHphUqNvFGtyXhMXQ9KCFkYp3sKYrUwr1iGOPmTVoOjYWaSd
	 VTGHIR2xgR8lH059rzLuUraGpKqdJQ7jDiEZt0mMACMDEJhauIEvBE4eI82Bwrw+l/aO1
	 E1HNPDgANgL8MMf/VT8lLR8u/m3TYNOCvMBkyKbjscFwwzxCIxslNkLEh002zCgMrvs8V
	 hQl4WoY8bxsdj8uhqDAvC0XFickGLhJH3tfvBtRIYIq/7jCVIGi7m8+U/Q2e9wyiDnABz
	 ir42CAiA2MHqXcaYTQ1Zvour2M4JtXsPXqVZjx6upo0FZSApMHR2kZJcUVic4vPcphQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCz1MnX8;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41109606A33A
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41109606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eCz1MnX8
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1696705a91.1
        for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548553; x=1798153353; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VJErsFTR2vVx01axp9cscU4Y0Rohtr/DQzRt6970hPo=;
        b=eCz1MnX8frJw6Skrf7x6uxu24Q6nylNAnEacnqyNNoZtP6SsGQazPkoW+d52ovmGzg
         DEca2lq8duQPTA+qLOBVkjrIyy6GKtgfq8wHHmwLtwxindHeHXV+n1Wz9TtVc91R20pG
         RHmQFnLl+xpxzP2aT/nVBo8MeOR9BD4Gg6FI8FX5C2C01wHWTm9mqk0ZsFBRiExHXKba
         0Z6cjSN5n7u8g5MxFIaDAR4wS9z0NmEC4GpRZMsjVQGQBfV57hM82Vv8etxEF9ycZpQH
         RirR+hEDor1McaZnQGj4xB3PfEtqUCq1uzc4YD1tse4HoGufxXZjkuBsZUdJ40wJBOmF
         v+Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548553; x=1798153353;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJErsFTR2vVx01axp9cscU4Y0Rohtr/DQzRt6970hPo=;
        b=DADfyG4l0sDYytUF9qlfUDjLgvflxrIcX2czxLjAYDnMDhGr8k4i5+QQXuXfaFHqlE
         p25KdJeXL0LJH4XO9aOYGM9Jc+F4VpkHUCrpPnUZsu+/G9S3Pp9yggqm7Idz0mXSWr5J
         +3MqCCyWesj8eT71stVHqU9sw8jofQxfpz8FgPzq1acddVX8gwUoqjzXIi80NQu81gyE
         E7T4UxA5q5Lh6hvxD60XbYHER/ECGoIUxdFssXWO0gE25Bq8EAH93UbTeV/818JsEc65
         AllyKBpT9aH5s2e3OOtnHpKQ6QIAnNVpWsNzDSPOBLXFXs/iizmM5BP67uFs5jvjdtik
         BMkQ==
X-Gm-Message-State: AB4q+uH9ECDo6+zsfWKjg27PpVVnKUVTbIzRUYLRdd0h13Er4hYhQRMA
	NFC6jTOg87ua4wKaSdQz/rXxHFEgyP8m4kli20af0XxJRJLGNVRMXtY8sVPnGKUAQS74l0ekEBE
	JxSyEe/b5AfLAvlsO9uYm+LmMmA==
X-Received: from pjbfr2.prod.google.com ([2002:a17:90a:e2c2:b0:3b9:5b4c:51ea])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2710:b0:3ac:9e76:aa97 with SMTP id 98e67ed59e1d1-3b96f55b2d0mr2689244a91.6.1797548552287;
 Thu, 17 Dec 2026 15:02:32 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:14 +0000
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
Message-ID: <20261217230214.3170732-7-dylanbhatch@google.com>
Subject: [PATCH v2 6/6] objtool/klp: Add test for __bug_table entry checksums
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

Add a unit test verifying that __bug_table metadata-only changes move the
owning function's checksum and cause "objtool klp diff" to clone the
function and its __bug_table entry, while leaving untouched functions and
entries out.

Covers seven scenarios in a freestanding generic fixture:
- Flags-only change (WARN_ON_ONCE -> WARN_ON) with ANNOTATE_DATA_SPECIAL
  and byte-identical .text instructions.
- Format-string-only change in .rodata.str1.1 (HAVE_ARCH_BUG_FORMAT /
  CONFIG_DEBUG_BUGVERBOSE_DETAILED).
- Non-verbose 8-byte layout (!CONFIG_DEBUG_BUGVERBOSE).
- sh_entsize-framed __bug_table without ANNOTATE_DATA_SPECIAL.
- 64-bit absolute pointer layout (!CONFIG_GENERIC_BUG_RELATIVE_POINTERS).
- Out-of-order ANNOTATE_DATA_SPECIAL records with a leading sparse
  un-relocated .discard.annotate_data entry (r_offset != reloc_idx * 8).
- Position independence when spacer() shifts .text, __bug_table, and
  .rodata.str offsets ahead of other() (-fno-function-sections).

Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 .../generic/fixtures/checksum_bug_table.c     | 193 ++++++++++++++
 .../tests/generic/test-checksum-bug-table.sh  | 242 ++++++++++++++++++
 2 files changed, 435 insertions(+)
 create mode 100644 tools/objtool/tests/generic/fixtures/checksum_bug_table.c
 create mode 100755 tools/objtool/tests/generic/test-checksum-bug-table.sh

diff --git a/tools/objtool/tests/generic/fixtures/checksum_bug_table.c b/tools/objtool/tests/generic/fixtures/checksum_bug_table.c
new file mode 100644
index 0000000000000..95ff01b1e814b
--- /dev/null
+++ b/tools/objtool/tests/generic/fixtures/checksum_bug_table.c
@@ -0,0 +1,193 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * __bug_table entries whose metadata changes without modifying the owning
+ * function's .text instructions.
+ *
+ * When a patch changes WARN_ON_ONCE() to WARN_ON(), or updates a bug_entry
+ * format string or condition string carried in struct bug_entry, the trap
+ * instruction in .text stays byte-identical and only the __bug_table entry
+ * changes.
+ *
+ * Layout selectors (applied to both original and patched builds):
+ *
+ *   (default)       16-byte verbose layout with format + file + line + flags
+ *                   and ANNOTATE_DATA_SPECIAL
+ *   BUG_NONVERBOSE  8-byte !CONFIG_DEBUG_BUGVERBOSE layout (flags + pad only)
+ *   BUG_ENTSIZE     12-byte sh_entsize-framed __bug_table without
+ *                   ANNOTATE_DATA_SPECIAL
+ *   BUG_ABS64       24-byte !CONFIG_GENERIC_BUG_RELATIVE_POINTERS 64-bit
+ *                   absolute pointer layout (.quad bug_addr, file)
+ *   BUG_UNSORTED    out-of-order ANNOTATE_DATA_SPECIAL annotations plus a
+ *                   leading sparse un-relocated .discard.annotate_data entry
+ *
+ * Patched-only variants (gated on PATCHED):
+ *
+ *   BUG_FLAGS       changes only the entry's flags field (WARN_ON_ONCE -> WARN_ON)
+ *   BUG_FORMAT      changes only the format string referenced by the entry
+ *   BUG_SHIFT       adds an entry, string, and alignment in spacer() to shift
+ *                   .text, __bug_table, and .rodata.str offsets ahead of other()
+ */
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+#if defined(PATCHED) && defined(BUG_FLAGS)
+#define TARGET_FLAGS "0x0901"
+#else
+#define TARGET_FLAGS "0x0903"
+#endif
+
+#if defined(PATCHED) && defined(BUG_FORMAT)
+#define TARGET_FMT "updated warning format string"
+#else
+#define TARGET_FMT "old warning format"
+#endif
+
+#if defined(BUG_NONVERBOSE)
+#define ENTRY_ASM(flags)						\
+	"1:	nop\n\t"						\
+	".pushsection __bug_table, \"aw\"\n\t"				\
+	".balign 4\n\t"							\
+	"2:\n\t"							\
+	".pushsection .discard.annotate_data, \"M\", @progbits, 8\n\t"	\
+	".long 2b - ., 1\n\t"						\
+	".popsection\n\t"						\
+	".long 1b - .\n\t"						\
+	".short " flags "\n\t"						\
+	".short 0\n\t"							\
+	".popsection\n\t"
+
+#define SPACER_ASM	ENTRY_ASM("0x0903")
+#define TARGET_ASM	ENTRY_ASM(TARGET_FLAGS)
+#define OTHER_ASM	ENTRY_ASM("0x0903")
+#elif defined(BUG_ENTSIZE)
+#define ENTRY_ASM(file, line, flags)					\
+	"1:	nop\n\t"						\
+	".pushsection .rodata.str1.1, \"aMS\", @progbits, 1\n\t"	\
+	"3:	.asciz \"" file "\"\n\t"				\
+	".popsection\n\t"						\
+	".pushsection __bug_table, \"aM\", @progbits, 12\n\t"		\
+	".balign 4\n\t"							\
+	".long 1b - .\n\t"						\
+	".long 3b - .\n\t"						\
+	".short " line "\n\t"						\
+	".short " flags "\n\t"						\
+	".popsection\n\t"
+
+#define SPACER_ASM	ENTRY_ASM("spacer_file_padding.c", "10", "0x0903")
+#define TARGET_ASM	ENTRY_ASM("test_bug.c", "42", TARGET_FLAGS)
+#define OTHER_ASM	ENTRY_ASM("test_bug.c", "99", "0x0903")
+#elif defined(BUG_ABS64)
+#define ENTRY_ASM(file, line, flags)					\
+	"1:	nop\n\t"						\
+	".pushsection .rodata.str1.1, \"aMS\", @progbits, 1\n\t"	\
+	"3:	.asciz \"" file "\"\n\t"				\
+	".popsection\n\t"						\
+	".pushsection __bug_table, \"aw\"\n\t"				\
+	".balign 8\n\t"							\
+	"2:\n\t"							\
+	".pushsection .discard.annotate_data, \"M\", @progbits, 8\n\t"	\
+	".long 2b - ., 1\n\t"						\
+	".popsection\n\t"						\
+	".quad 1b\n\t"							\
+	".quad 3b\n\t"							\
+	".short " line "\n\t"						\
+	".short " flags "\n\t"						\
+	".long 0\n\t"							\
+	".popsection\n\t"
+
+#define SPACER_ASM	ENTRY_ASM("spacer_file_padding.c", "10", "0x0903")
+#define TARGET_ASM	ENTRY_ASM("test_bug.c", "42", TARGET_FLAGS)
+#define OTHER_ASM	ENTRY_ASM("test_bug.c", "99", "0x0903")
+#else
+#define ENTRY_ASM(fmt, file, line, flags)				\
+	"1:	nop\n\t"						\
+	".pushsection .rodata.str1.1, \"aMS\", @progbits, 1\n\t"	\
+	"3:	.asciz \"" fmt "\"\n\t"					\
+	"4:	.asciz \"" file "\"\n\t"				\
+	".popsection\n\t"						\
+	".pushsection __bug_table, \"aw\"\n\t"				\
+	".balign 4\n\t"							\
+	"2:\n\t"							\
+	".pushsection .discard.annotate_data, \"M\", @progbits, 8\n\t"	\
+	".long 2b - ., 1\n\t"						\
+	".popsection\n\t"						\
+	".long 1b - .\n\t"						\
+	".long 3b - .\n\t"						\
+	".long 4b - .\n\t"						\
+	".short " line "\n\t"						\
+	".short " flags "\n\t"						\
+	".popsection\n\t"
+
+#define SPACER_ASM \
+	ENTRY_ASM("spacer format padding string", "spacer_file_padding.c", "10", "0x0903")
+#define TARGET_ASM \
+	ENTRY_ASM(TARGET_FMT, "test_bug.c", "42", TARGET_FLAGS)
+#define OTHER_ASM \
+	ENTRY_ASM("other warning format", "test_bug.c", "99", "0x0903")
+#endif
+
+#if defined(PATCHED) && defined(BUG_SHIFT)
+#define SHIFT_ALIGN	__attribute__((aligned(64)))
+__attribute__((noinline)) SHIFT_ALIGN int spacer(int x)
+{
+	asm volatile(SPACER_ASM);
+	return x + 17;
+}
+#else
+#define SHIFT_ALIGN
+__attribute__((noinline)) int spacer(int x)
+{
+	return x + 1;
+}
+#endif
+
+#ifdef BUG_UNSORTED
+__attribute__((noinline)) int target(int x)
+{
+	/*
+	 * Emit an un-owned dummy __bug_table entry (20:, no bug_addr reloc)
+	 * followed by target()'s real entry carrying TARGET_FLAGS (21:), with
+	 * .discard.annotate_data emitting a leading un-relocated 8-byte record
+	 * (type 99, so r_offset != reloc_idx * 8) then 21b before 20b.  If
+	 * either r_offset-based type lookup or offset sorting breaks, 21: is
+	 * dropped and absorbed into un-owned 20:, leaving target()'s checksum
+	 * unchanged.
+	 */
+	asm volatile("11:	nop\n\t"
+		     ".pushsection .rodata.str1.1, \"aMS\", @progbits, 1\n\t"
+		     "31:	.asciz \"second entry\"\n\t"
+		     "32:	.asciz \"test_bug.c\"\n\t"
+		     ".popsection\n\t"
+		     ".pushsection __bug_table, \"aw\"\n\t"
+		     ".balign 4\n\t"
+		     "20:\n\t"
+		     ".long 0, 0, 0\n\t"
+		     ".short 0, 0\n\t"
+		     "21:\n\t"
+		     ".long 11b - .\n\t"
+		     ".long 31b - .\n\t"
+		     ".long 32b - .\n\t"
+		     ".short 43\n\t"
+		     ".short " TARGET_FLAGS "\n\t"
+		     ".popsection\n\t"
+		     ".pushsection .discard.annotate_data, \"M\", @progbits, 8\n\t"
+		     ".long 0, 99\n\t"
+		     ".long 21b - ., 1\n\t"
+		     ".long 20b - ., 1\n\t"
+		     ".popsection\n\t");
+	return x + 2;
+}
+#else
+__attribute__((noinline)) SHIFT_ALIGN int target(int x)
+{
+	asm volatile(TARGET_ASM);
+	return x + 2;
+}
+#endif
+
+__attribute__((noinline)) SHIFT_ALIGN int other(int x)
+{
+	asm volatile(OTHER_ASM);
+	return x + 3;
+}
diff --git a/tools/objtool/tests/generic/test-checksum-bug-table.sh b/tools/objtool/tests/generic/test-checksum-bug-table.sh
new file mode 100755
index 0000000000000..4f0a46aa0be25
--- /dev/null
+++ b/tools/objtool/tests/generic/test-checksum-bug-table.sh
@@ -0,0 +1,242 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# __bug_table entry metadata counts towards the owning function's checksum.
+# Guards "objtool/klp: Checksum __bug_table entries".
+#
+# A patch that changes WARN_ON_ONCE() to WARN_ON() or updates a bug_entry
+# format string leaves the function's .text instructions byte-identical and
+# modifies only __bug_table.  Without hashing __bug_table entries into their
+# owning instruction's function checksum, klp diff treats the function as
+# unchanged and silently drops it from the livepatch module.
+#
+# Conversely, shifting a function's .text offset, its __bug_table entry offset,
+# or its .rodata.str string offset due to edits in another function must not
+# change an untouched function's checksum, or unchanged functions are dragged
+# into the patch unnecessarily.
+
+. "$(dirname "$0")/../lib.sh"
+
+assert_sec_bytes_equal()
+{
+	local sec="$1"
+
+	assert_input_section "$sec"
+	$OBJCOPY -O binary --only-section="$sec" \
+		"$workdir/$orig_obj" "$workdir/orig.bin" ||
+		fail "objcopy failed on $orig_obj ($sec)"
+	$OBJCOPY -O binary --only-section="$sec" \
+		"$workdir/$patched_obj" "$workdir/patched.bin" ||
+		fail "objcopy failed on $patched_obj ($sec)"
+	cmp -s "$workdir/orig.bin" "$workdir/patched.bin" ||
+		fail "premise failed: '$sec' bytes changed unexpectedly"
+}
+
+# 1) Flags-only change with ANNOTATE_DATA_SPECIAL (WARN_ON_ONCE -> WARN_ON).
+setup
+build_pair checksum_bug_table.c -DBUG_FLAGS
+assert_input_section __bug_table
+assert_input_section .discard.annotate_data
+assert_sec_bytes_equal .text.target
+run_diff
+
+assert_checksum_differs target
+assert_checksum_matches other
+assert_patched target
+assert_not_patched other
+assert_section __bug_table
+assert_reloc_sym __bug_table target
+assert_no_reloc_sym __bug_table other
+cleanup
+
+# 2) Format-string-only change (HAVE_ARCH_BUG_FORMAT / BUGVERBOSE_DETAILED).
+# Both .text.target and raw __bug_table bytes stay identical; the string also
+# changes length so other()'s .rodata.str1.1 offset shifts without changing
+# other()'s checksum.
+setup
+build_pair checksum_bug_table.c -DBUG_FORMAT
+assert_input_section __bug_table
+assert_input_section .discard.annotate_data
+assert_input_section .rodata.str1.1
+assert_sec_bytes_equal .text.target
+assert_sec_bytes_equal __bug_table
+run_diff
+
+assert_checksum_differs target
+assert_checksum_matches other
+assert_patched target
+assert_not_patched other
+assert_section __bug_table
+assert_reloc_sym __bug_table target
+assert_no_reloc_sym __bug_table other
+cleanup
+
+# 3) Non-verbose layout (!CONFIG_DEBUG_BUGVERBOSE: bug_addr + flags + pad).
+setup
+build_pair checksum_bug_table.c -DBUG_NONVERBOSE -DBUG_FLAGS
+assert_input_section __bug_table
+assert_input_section .discard.annotate_data
+assert_sec_bytes_equal .text.target
+run_diff
+
+assert_checksum_differs target
+assert_checksum_matches other
+assert_patched target
+assert_not_patched other
+assert_section __bug_table
+assert_reloc_sym __bug_table target
+assert_no_reloc_sym __bug_table other
+cleanup
+
+# 4) sh_entsize-framed __bug_table without ANNOTATE_DATA_SPECIAL.
+setup
+build_pair checksum_bug_table.c -DBUG_ENTSIZE -DBUG_FLAGS
+assert_input_section __bug_table
+has_input_section orig.o .discard.annotate_data &&
+	fail "premise failed: .discard.annotate_data present under -DBUG_ENTSIZE"
+has_input_section patched.o .discard.annotate_data &&
+	fail "premise failed: .discard.annotate_data present under -DBUG_ENTSIZE"
+in_sections orig.o | awk '$2 == "__bug_table" || $3 == "__bug_table" {
+	for (i = 1; i <= NF; i++) if ($i == "__bug_table") { print $(i+5); exit }
+}' | grep -qxE '0*c' ||
+	fail "premise failed: __bug_table sh_entsize is not 12 under -DBUG_ENTSIZE"
+assert_sec_bytes_equal .text.target
+run_diff
+
+assert_checksum_differs target
+assert_checksum_matches other
+assert_patched target
+assert_not_patched other
+assert_section __bug_table
+assert_reloc_sym __bug_table target
+assert_no_reloc_sym __bug_table other
+cleanup
+
+# 5) 64-bit absolute pointer layout (!CONFIG_GENERIC_BUG_RELATIVE_POINTERS).
+setup
+build_pair checksum_bug_table.c -DBUG_ABS64 -DBUG_FLAGS
+assert_input_section __bug_table
+assert_input_section .discard.annotate_data
+assert_sec_bytes_equal .text.target
+run_diff
+
+assert_checksum_differs target
+assert_checksum_matches other
+assert_patched target
+assert_not_patched other
+assert_section __bug_table
+assert_reloc_sym __bug_table target
+assert_no_reloc_sym __bug_table other
+cleanup
+
+# 6) Out-of-order ANNOTATE_DATA_SPECIAL entries with a leading sparse
+# un-relocated .discard.annotate_data record (r_offset != reloc_idx * 8).
+setup
+build_pair checksum_bug_table.c -DBUG_UNSORTED -DBUG_FLAGS
+assert_input_section __bug_table
+assert_input_section .discard.annotate_data
+ann_size_hex="$(in_sections orig.o | awk '{
+	for (i = 1; i <= NF; i++) if ($i == ".discard.annotate_data") { print $(i+4); exit }
+}')"
+ann_relocs="$(in_relocs orig.o |
+	awk '/rela\.discard\.annotate_data/,/^$/' |
+	grep -cE '^[0-9a-f]{8,}')"
+[ -n "$ann_size_hex" ] && [ "$((16#$ann_size_hex / 8))" -gt "$ann_relocs" ] ||
+	fail "premise failed: annotate_data not sparse (0x$ann_size_hex vs $ann_relocs)"
+assert_sec_bytes_equal .text.target
+run_checksum
+
+assert_checksum_differs target
+assert_checksum_matches other
+cleanup
+
+# 7) Position independence: shifting .text, __bug_table, and .rodata.str
+# offsets in spacer() must not perturb untouched functions' checksums.
+# -fno-function-sections puts spacer(), target(), and other() in one .text
+# section so growing spacer() shifts target() and other()'s .text offsets.
+setup
+build_pair checksum_bug_table.c -DBUG_SHIFT -fno-function-sections
+assert_input_section __bug_table
+
+sym_range()
+{
+	in_symbols "$1" | awk -v n="$2" '$NF == n { print $2, $3; exit }'
+}
+
+# Return "<bug_entry_r_offset> <fmt_str_offset>" for the __bug_table entry
+# whose bug_addr relocation falls inside symbol $2's [start, start+size) range.
+bug_entry_loc()
+{
+	local obj="$1" sym="$2" start size
+	read -r start size <<EOF
+$(sym_range "$obj" "$sym")
+EOF
+	[ -n "$start" ] && [ -n "$size" ] || return 1
+
+	in_relocs "$obj" | awk -v s="$((16#$start))" -v sz="$((size))" -v sym="$sym" '
+		function hex(x,    i, c, v) {
+			sub(/^0[xX]/, "", x)
+			v = 0
+			for (i = 1; i <= length(x); i++) {
+				c = index("0123456789abcdef", tolower(substr(x, i, 1))) - 1
+				if (c < 0)
+					return v
+				v = v * 16 + c
+			}
+			return v
+		}
+		/rela__bug_table/,/^$/ {
+			if ($1 !~ /^[0-9a-f]{8,}$/)
+				next
+			roff = hex($1)
+			add = ($(NF-1) == "+") ? hex($NF) : 0
+			if (found) {
+				if (roff == entry_off + 4) {
+					printf "%x %x\n", entry_off, hex($4) + add
+					exit
+				}
+				next
+			}
+			if ($5 == ".text" || $5 == sym) {
+				target = hex($4) + add
+				if (target >= s && target < s + sz) {
+					found = 1
+					entry_off = roff
+				}
+			}
+		}'
+}
+
+read -r orig_other_off _ <<EOF
+$(sym_range orig.o other)
+EOF
+read -r patched_other_off _ <<EOF
+$(sym_range patched.o other)
+EOF
+[ -n "$orig_other_off" ] && [ -n "$patched_other_off" ] ||
+	fail "missing symbol 'other' in orig.o or patched.o"
+[ "$orig_other_off" != "$patched_other_off" ] ||
+	fail "premise failed: other() did not move in .text ($orig_other_off)"
+
+read -r orig_bug_off orig_str_off <<EOF
+$(bug_entry_loc orig.o other)
+EOF
+read -r patched_bug_off patched_str_off <<EOF
+$(bug_entry_loc patched.o other)
+EOF
+[ -n "$orig_bug_off" ] && [ -n "$patched_bug_off" ] ||
+	fail "premise failed: could not locate other()'s __bug_table entry"
+[ "$orig_bug_off" != "$patched_bug_off" ] ||
+	fail "premise failed: other()'s __bug_table entry offset did not shift ($orig_bug_off)"
+[ "$orig_str_off" != "$patched_str_off" ] ||
+	fail "premise failed: other()'s .rodata.str1.1 offset did not shift ($orig_str_off)"
+
+run_diff
+assert_checksum_differs spacer
+assert_checksum_matches target
+assert_checksum_matches other
+assert_symbol spacer
+assert_no_symbol target
+assert_no_symbol other
+
+pass "__bug_table metadata changes move function checksums without position false positives"
-- 
2.98.0.rc1.299.g237ac43ce3-goog

