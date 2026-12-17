Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548543;
	b=hytHi/QT9x4rQcxgBygWvqg/Vg/QZAsc8sSh0KS/MNgPhw59fulaBc38d22PPoe9NhwV
	 DCTuszQBml0J9GIncoVJ09VCzti2jSMgpm5Mdb3GqTNsXq9eNXxB37g9XPse7h8+xGoqN
	 DDE5e0UeHyrbBBMkW7wAY+R/LIvgcgEqZP+U972uFVGmTS3GNXzlsnYZeQaPgva97cWwS
	 jEVLALwwc3exkYUMTBQObjDXAae0eT57dL8y08O5IujcIQ7UdDv1jmzi1B6gsmbleN8r0
	 5d31S57ZLfnKr/kMy6mFWdD9dGa7RwhVrIAdMssc4rL4qWDckoEYHEcdSfzPR01hCRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=hHxWB1bW8wiJHbn4sOPfEZDMo1W7NzAy1w54ZE32ZLM=;
	b=0Z9mrpGUUYGm2UBjM5kBh7O2zID838dvB4Qw64yaTw4I4fP46m4xkFzFcxh4AXB5iRHq
	 0VlrqAS+76pp7IKqjal6UYobzz7EyysDKzbrja5y/kPDZdyoJHQlxew68NB9rHMSjjWBP
	 G3MBUsBIYWF9nQQSxSNa4k7jcAwiEXJqhvDEV5VyYmJE4NUDQC33nrSKs+hZQ7ScfRaj8
	 0qF5EFd/Mk7Vgofiq0vgTHTUfHTrKMOPoQtCMv64v8wJ6DeL71v2DuirVw0feVmKKlYRH
	 Dj2zLSqnlc/pV6zRMNs57ncw6v34n/jY3cVgpwNc/0doq2qntE0dBgrXLFF4+yXNY3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IoHBfAER;
	arc=none smtp.remote-ip=209.85.210.198
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A188606A31D
	for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 23:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A188606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IoHBfAER
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e2f375c5ecso915820b3a.3
        for <live-patching@vger.kernel.org>; Thu, 17 Dec 2026 15:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548543; x=1798153343; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hHxWB1bW8wiJHbn4sOPfEZDMo1W7NzAy1w54ZE32ZLM=;
        b=IoHBfAERYZVcQCxgQ4ceBBtesbCLoPQcg2iVAjneM6JIXduxq5HgOcDQRW1OI/aUnl
         MqkKFraYYaBkWY4u3tF1xN4OaBGoXvUii0R02dtLJkDStwsm+CyG4kMdoxbyP3Ovzh7s
         8Jf1nr4bmMYk4hSszujICNNflJxjirJHztQPoSxAfR6r5IlhnfAUZg0Nwyrgra9JHWoU
         SHs1eJCa8Redc/L5fex8fQ+7cYIsQ/obB6Jjy8juUj1AC1ivgIqJHzAjX/KEu6NIZHfq
         PKEKyEWp4HBSRmhSN14LxM8xnRzJj8HWa6OMlaoGWJjwhkODhAhU5gc2ZAq2if96JwtC
         CNNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548543; x=1798153343;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHxWB1bW8wiJHbn4sOPfEZDMo1W7NzAy1w54ZE32ZLM=;
        b=Rmb+Aurf3RghxUG1szb6/pzVm1tF2kOfNfsj4k7WYX0uHetXaij7XZov/EojfOHwxO
         gAbGxDo+duYYJ+tcMmZIPgGI5u86Djl/IoMbwugwTZBQl+JwylW9MeHAlYNFxtQAXAyv
         LI0/+taRFKemP84GZZI2o145J/phzsng57Fw2EnHKOT558o9vHan3cBZeO27Jt2VWd9Z
         qBr+8YS5SH7dDwTGjO8YZ8zmnSUn0JZebCDFDz/pNft3eUgpZ41j5c/CmjYMcOBK/IpO
         DxGLRWTW/jbHtSrTqLwIb9K3vj0szIBVxhy3VqIFSEcHfbuTKE1tXK9rFoev+Q1jNEwc
         AK8Q==
X-Gm-Message-State: AB4q+uFsseXpEH2+YLLvnCqXELjJcX/PdSf3uoSoU8Vn9/v+8xkz8mxx
	6sB06KGLHvv8AiqVh14T4GRvpnp5I9yGB+7NjdCZRgDqbziusUpZAOBdkHyyvbMkpDOkE/wXZX7
	4I3ue9Hs9XemROYDPXzFHBeqM2A==
X-Received: from pfsu9.prod.google.com ([2002:a05:6a00:189:b0:8e0:5884:671d])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a00:28cd:b0:8df:f053:7236 with SMTP id d2e1a72fcca58-8f210f22938mr2361460b3a.47.1797548542545;
 Thu, 17 Dec 2026 15:02:22 -0800 (PST)
Date: Thu, 17 Dec 2026 23:02:08 +0000
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217230214.3170732-1-dylanbhatch@google.com>
Subject: [PATCH v2 0/6] objtool/klp, klp-build: Bug fixes for checksum,
 STT_FILE, and patch prep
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

This series collects four bug fixes (plus two companion unit tests) for
objtool/klp and scripts/livepatch/klp-build discovered while exercising
klp-build against a broad set of livepatch regression tests:

1. Exclude STT_FILE symbols from Clang .cold subfunction reclassification
   in elf_add_symbol() so translation unit filenames containing ".cold"
   do not desynchronize elf->num_files from is_file_sym() or fail parent
   function lookup, accompanied by a generic unit test.
2. Fix scripts/livepatch/fix-patch-lines state tracking on newly-added
   files (@@ -0,0 +1,N @@), EOF hunks without trailing context, -U0 pure
   add/delete hunks, blank context lines, and removed lines starting with
   "-- ".
3. Guard empty input/output file arrays in klp-build's refresh_patch()
   for add-only or delete-only patches using NUL-delimited xargs -0 -r.
4. Incorporate __bug_table entry metadata (flags, format strings, file,
   line) into function checksums in objtool klp checksum so metadata-only
   changes such as WARN_ON_ONCE() -> WARN_ON() are detected by klp diff,
   accompanied by a generic unit test.

Changes since v1:
https://lore.kernel.org/live-patching/20261210031759.1376541-1-dylanbhatch@google.com/
- Dropped v1 patches 6 and 7 ("objtool/klp: Compute sympos for colliding
  non-local symbols" and its test), which duplicated Wilson Felipe
  Pereira's already-posted series:
  https://lore.kernel.org/live-patching/20261123230410.3206378-1-wfelipe@google.com/
- Added patch 2 ("objtool/klp: Add test for STT_FILE symbols containing
  .cold") to provide in-tree unit test coverage for patch 1.

Note on concurrent work:
Patch 1 modifies the ".cold" conditional in elf_add_symbol() in
tools/objtool/elf.c, which is also moved by Kiryl Shutsemau's
"[PATCH v2 2/3] objtool/klp: Demangle Clang .cold subfunction names"
(https://lore.kernel.org/live-patching/20261215193314.676198-1-kas@kernel.org/).
The two fixes are semantically orthogonal and have only a trivial
context/line-location merge adjustment in elf_add_symbol().

Based on tip/objtool/core (b99a5337da3c).

Testing:
- Cross-arch objtool W=1 builds for ARCH={x86,powerpc,loongarch} with
  both GCC 15.2 and Clang 21.1 (zero warnings).
- tools/objtool/tests/run-tests.sh with both GCC- and Clang-built objtool
  under GCC 15.2 (50 pass, 0 fail) and Clang 21.1 + ld.lld (53 pass,
  0 fail), plus llvm-readelf/llvm-objcopy on test-cold-file-sym.sh, with
  fail-then-pass confirmed against unpatched b99a5337da3c.
- Direct fail-then-pass checks against b99a5337da3c for patches 3 and 4
  (fix-patch-lines new-file/EOF/-U0/blank-context cases and
  refresh_patch() add-only/delete-only patches).
- End-to-end scripts/livepatch/klp-build on x86_64 defconfig +
  CONFIG_LIVEPATCH=y + CONFIG_KLP_BUILD=y and runtime load/verify/unload
  in QEMU/KVM for a WARN_ON_ONCE -> WARN_ON patch (fs/proc/base.c) and an
  add-only new header + EOF hunk patch.

Tool assistance disclosure (per Documentation/process/generated-content.rst):
Google's Gemini coding assistant was used to help investigate these
failures, draft initial fixes and unit tests, and run iterative review
checks. All commits and tests have been verified with the builds, test
suites, and scripts/checkpatch.pl checks listed above.

This series is also available on github:
https://github.com/dylanbhatch/linux/tree/klp-fixes-v2

Dylan Hatch (6):
  objtool: Do not classify STT_FILE symbols as cold subfunctions
  objtool/klp: Add test for STT_FILE symbols containing .cold
  klp-build: Fix fix-patch-lines on new and EOF hunks
  klp-build: Guard empty file lists in refresh_patch()
  objtool/klp: Checksum __bug_table entries
  objtool/klp: Add test for __bug_table entry checksums

 scripts/livepatch/fix-patch-lines             |  59 +-
 scripts/livepatch/klp-build                   |   8 +-
 tools/objtool/elf.c                           |   3 +-
 tools/objtool/klp-checksum.c                  | 507 +++++++++++++++++-
 .../generic/fixtures/checksum_bug_table.c     | 193 +++++++
 .../tests/generic/test-checksum-bug-table.sh  | 242 +++++++++
 .../tests/generic/test-cold-file-sym.sh       |  48 ++
 7 files changed, 1033 insertions(+), 27 deletions(-)
 create mode 100644 tools/objtool/tests/generic/fixtures/checksum_bug_table.c
 create mode 100755 tools/objtool/tests/generic/test-checksum-bug-table.sh
 create mode 100755 tools/objtool/tests/generic/test-cold-file-sym.sh


base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.98.0.rc1.299.g237ac43ce3-goog

