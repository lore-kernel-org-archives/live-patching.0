Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872682;
	b=XLgr1uXdszccIuwnFBFXtVjeogujMbptsCT8dqZJelGG6r//3og3/T4NchncJVllsjgq
	 FPdo++xvfDbmCEpBVEc59eJwCMCzR/gqokD9ACFvCRfwHBNFN8OW08+fZakt60sxgT5kG
	 HTMwRe5qU43nl2EFPftX9f/E5ALMLABchtm0OIpwBP3WJM+MPockp/atRVJhB4pWZ5Nw0
	 4i+Pvbb1TmeNvNIJgqwtYJuxPT8qNAPx2UAufT3fewq7Ohsfi9CJcognhXUzbYH0Y4R+1
	 t1wxNni9z2C3nWfoC4WtiH0IOPcdHjw7JBX2+Jq6pJmU7arv2Led6AfIcDMaQYVSMQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=/UtJ2oFAtmEU0AtQiARp71URLdPqNv3CBkQ/fgkqXcc=;
	b=alLn37Lk5gHOA04pp/2CIfzBx2mAybQiurOrzV/11hWrRBXjfODVaxTJgIM6q58v4t9/
	 6gGK82fboiv09+oYTggCsH54iiDwcIfakkBuW7wpBrF/GNf7SYfDmEveB0SCDMm9j2r/Y
	 hCwSso3qjKwesvXhJRqUGxfs22ILCwp+lx+hUzYI8aZOaW8l4LSn9XOdxzWhc86yU1Rl4
	 WWyzSi1DvpzcfAXo6c9yQUkO8PSbltLtLDDbS3nD3HH+XFOXLTOBA/+Dz4xURSnPbMoAs
	 +UW4f5kwIR5YOI4g7A3RpPCQpRvV1etdasHZvZMfDekOXSSn0J3gJgeuSKtrVu/9Kow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2QFE1PP;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E489606A31D
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E489606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b2QFE1PP
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso1308870b3a.0
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872680; x=1797477480; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/UtJ2oFAtmEU0AtQiARp71URLdPqNv3CBkQ/fgkqXcc=;
        b=b2QFE1PPsn+N1lImgB7qRo73MGuhyRNvNOvPFzXzhnhktxmFDmCXfxK/zEznAOnKbY
         nXRoKbBp75vXoe9+FnzZemEiCqSp+4F750asXJmGWp+RJGjbbseTOm2aRcZ4H8bSJAOH
         5TeNPSHiRdcHmozYhpjRtlp1Jof2WLQj/yjPom3wZX7KQmlJlXxQJKn6/nrOWVk0Y+SU
         mMPETVxkY7G85kn33w0mEBzBjEkLMzY748ehtCRCppDuqB2bIuFizxua5N0ofNtqKwFL
         L+8CQHshLGiNSPHlAi3vXriTFZn0zbrVbgz2PhQT4aCgAJHxBjAyQIZ6Fv8/BOEPo0vI
         yeNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872680; x=1797477480;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/UtJ2oFAtmEU0AtQiARp71URLdPqNv3CBkQ/fgkqXcc=;
        b=nFBnYvxjkbRNN18iC/9XdrLb0Gw3C4tasiM15A5F1bmuCvcT/eYiBgeGx/tnw1j1+g
         xX+eP5OZ+qNrUJluwqpVsFDBdxKmnPzLp5t7YmULmfBSvRRu+62dbjlHnAerj8JMmwwv
         mcJVSTobAgyIdOwGOkDxLk4GUhJVyIG85P6QOXqAjRzPutkSLdasGe7RlGq3/pmA6REe
         lO2u131Yv/LbNq21SBW6+BLce5MelD7CSo3PTagA/OMO7o/5AY3aFB7oVIvoaep/6h47
         B7ny5tkbygUIQcL6FM9HOrKVVifCRMBRDa6sNVHHJ9FGSRPWB1ofwPtcRY25td3F51Ub
         pQ/w==
X-Forwarded-Encrypted: i=1; AL+hErEVie4ROL9qsXsGrrr2KnVnkULIQec2A97C973KwDz8MOFbZzquXh5K/h7paLApt1KUuJiSgwNa/A6t4M6+@vger.kernel.org
X-Gm-Message-State: AB4q+uEeJ0hvL3Llct9+NU6frEbikDeiPyAYefOncBW0NuJtau2NgARR
	r/OWmAWMgTevSl7VFTzO7/drLAmEvzCu45wFhnrk5cJt7qf46M+U0mYWa7kBXytSHxRMDpgrIUl
	p+HlMObgtRxW8royJ9rXwMqrqPg==
X-Received: from plgu18.prod.google.com ([2002:a17:902:e812:b0:2f0:2039:7919])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d98b:b0:2f0:6576:2830 with SMTP id d9443c01a7336-2f42c34b59bmr45356775ad.8.1796872680474;
 Wed, 09 Dec 2026 19:18:00 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:52 +0000
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-1-dylanbhatch@google.com>
Subject: [PATCH 0/7] objtool/klp, klp-build: Bug fixes for checksum, sympos,
 and patch prep
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

This series collects five bug fixes (plus two companion unit tests) for
objtool/klp and scripts/livepatch/klp-build discovered while exercising
klp-build against a broad set of livepatch regression tests:

1. Exclude STT_FILE symbols from Clang .cold subfunction reclassification
   in elf_add_symbol() so translation unit filenames containing ".cold"
   do not desynchronize elf->num_files from is_file_sym() or fail parent
   function lookup.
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
5. Compute sympos for STB_GLOBAL and STB_WEAK symbols that collide in name
   with STB_LOCAL symbols across translation units (in klp-symid.c,
   klp-sympos.c, and clone_reloc_klp() for same-object exports),
   accompanied by a generic unit test covering default visibility,
   -fvisibility=hidden / -shared -Bsymbolic links, and loadable modules.

Based on tip/objtool/core (b99a5337da3c).

Testing:
- Per-commit objtool W=1 builds across all 7 commits (zero warnings),
  plus cross-arch W=1 builds for ARCH={x86,powerpc,loongarch} with both
  GCC 15.2 and Clang 21.1 (zero warnings).
- tools/objtool/tests/run-tests.sh with both GCC- and Clang-built objtool
  under GCC 15.2 (50 pass, 0 fail) and Clang 21.1 + ld.lld (53 pass,
  0 fail), with fail-then-pass confirmed against b99a5337da3c.
- Direct fail-then-pass checks against b99a5337da3c for patches 1-3
  (foo.cold.c STT_FILE, fix-patch-lines new-file/EOF/-U0/blank-context
  cases, and refresh_patch() add-only/delete-only patches).
- make -C scripts/livepatch check (ShellCheck 0.11.0, zero warnings).
- End-to-end scripts/livepatch/klp-build on x86_64 defconfig +
  CONFIG_LIVEPATCH=y + CONFIG_KLP_BUILD=y and runtime load/verify/unload
  in QEMU/KVM for a WARN_ON_ONCE -> WARN_ON patch (fs/proc/base.c), a
  global/local sympos collision patch (event_function in
  kernel/power/main.c), and an add-only new header + EOF hunk patch.

Tool assistance disclosure (per Documentation/process/generated-content.rst):
Google's Gemini coding assistant was used to help investigate these
failures, draft initial fixes and unit tests, and run iterative review
checks. All commits and tests have been verified with the builds, test
suites, and scripts/checkpatch.pl checks listed above.

This series is also available on github:
https://github.com/dylanbhatch/linux/tree/klp-fixes

Dylan Hatch (7):
  objtool: Do not classify STT_FILE symbols as cold subfunctions
  klp-build: Fix fix-patch-lines on new and EOF hunks
  klp-build: Guard empty file lists in refresh_patch()
  objtool/klp: Checksum __bug_table entries
  objtool/klp: Add test for __bug_table entry checksums
  objtool/klp: Compute sympos for colliding non-local symbols
  objtool/klp: Add test for non-local/local sympos collisions

 scripts/livepatch/fix-patch-lines             |  59 +-
 scripts/livepatch/klp-build                   |   8 +-
 tools/objtool/elf.c                           |   3 +-
 tools/objtool/klp-checksum.c                  | 507 +++++++++++++++++-
 tools/objtool/klp-diff.c                      |  14 +
 tools/objtool/klp-symid.c                     |   6 +-
 tools/objtool/klp-sympos.c                    |  58 +-
 .../generic/fixtures/checksum_bug_table.c     | 193 +++++++
 .../generic/fixtures/sympos_global_local.c    | 114 ++++
 .../tests/generic/test-checksum-bug-table.sh  | 242 +++++++++
 .../tests/generic/test-sympos-global-local.sh | 341 ++++++++++++
 11 files changed, 1494 insertions(+), 51 deletions(-)
 create mode 100644 tools/objtool/tests/generic/fixtures/checksum_bug_table.c
 create mode 100644 tools/objtool/tests/generic/fixtures/sympos_global_local.c
 create mode 100755 tools/objtool/tests/generic/test-checksum-bug-table.sh
 create mode 100755 tools/objtool/tests/generic/test-sympos-global-local.sh


base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.56.1.987.g2ec0ab4260-goog

