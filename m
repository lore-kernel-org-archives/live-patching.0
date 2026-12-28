Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462258;
	b=ylsh6o4GzjsS/Fm3nkEGbV+UlAtOuWn8A3YwErlSzr2NATBXf+LmPKtR1GU1N3kggEtU
	 KeyND228V5+3DnuRRzns5vQS9y1fvCmC+cKpFXCCzaq7EEjYfCp0p6dWhk6LnSYNhBqtY
	 HJNeTmvHnXGaHmwKQ1qvODtfT7Y0VKDoNJ7s1zYF4P5ypl39T3wAet0KRnW9v+agTdAWJ
	 RxeHvIQOSuVErOTZIEKOAzNT/oPfeTvtefUR8aqoudEYZ7oqVF/cDkinkOW7vR3pkQoYn
	 9g9P8uJHclPh+2j1huU4tOn0pofsJ/+GqKbugaLGrW1rBUNTL+dR0/kLrV4nSBUbiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462258;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pqbKLmPPl20Jb/nhNGblCztMopmc4cCq8HSDZcuQpdk=;
	b=SzSsmA/QsuHeYVcdFuomIcsjumlHvDl7EWt7n0XYoDzz/xqT0mzMsHJ/KZvMsdZSFD2o
	 jT3fCV7F7ECtKbPmg01/SaOyCByeWe4veoZ2ATYNdw3FYl9p1y3Ze9wnUVyA6odk0NBqX
	 5gi/oyxXy/1JIFZ+7Fr4Y2uytj/3LJ1B9AXHN5Un54doEbchko/wJOL9E7TWBbv0jzy6M
	 xwLuTdc7RuTfhY47AHaB3DC47DiQnv3EEbZYqzXBCwG7SGkuLpnK3WNiRJrC8I7PEqPxO
	 12dCdgUK4dwY0a71+aUy9MjhnpUdbFGvc0wVQV7WYXnTuKzvvUb1c68ZfsMq1A4Te5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U79jlP6L;
	arc=none smtp.remote-ip=91.218.175.87
Received: from out-87.mta0.migadu.com (out-87.mta0.migadu.com [91.218.175.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50988606A683
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50988606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U79jlP6L
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aABhm4NveDT4XiMlWBY7Hc+bM7nvH9xuUCjQTV1wk9I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462255; v=1; x=1799067055;
 b=U79jlP6L4oFKSBnI0r9717Ers6TZO//mK230iJ9NiNmXrlYUvDmAzo169mL+MrS9Q36FJBQJ
 JPOEoarJAN1CRahACpeVnFYOBYWTwq3Q+C0rLe3vXI7sjbDXJvzC1vzpTD1s0yZWU0hrKwOR86o
 p3zTtmvurdgCGqlbfH0BG3to=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id db5789f7f4bb3b16;
	Mon, 28 Dec 2026 12:50:55 +0000
X-Mizu-Trace-ID: db5789f7f4bb3b16
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/9] objtool/klp: Find ftrace call sites on arm64
Date: Mon, 28 Dec 2026 04:50:34 -0800
Message-ID: <20261228125043.92863-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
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

From: George Guo <guodongtai@kylinos.cn>

klp diff rejects a changed function which has no ftrace call site.  It
looks for call sites only in __mcount_loc, but arm64 records them in
__patchable_function_entries (PFE), so every changed function is
rejected there:

  error: objtool: target: no ftrace call site, can't patch

Patch 1 fixes the PFE lookup for objects where some functions start with
BTI C and others don't.  Patches 2 and 3 handle relocations which a
linker can leave for a discarded section.  Patch 4 makes klp diff find
the call sites in the PFE sections.  Patch 5 builds the arm64 test
fixtures with ftrace, and patches 6-9 add tests.

The series applies on top of Josh's arm64 klp-build v5 [1].

Josh, patches 1 and 2 fix "objtool/klp: Add arm64 support for prefix/PFE
detection" from that series, so their Fixes: hash will change when you
repost.  Feel free to fold them into yours.  Patches 3 and 4 fix commits
which aren't part of that series.

Tested with the objtool klp self-tests:

                                        before              after
  arm64, GCC 15.2                       10 pass, 33 fail    47 pass, 0 fail
  arm64, GCC 15.2, CALL_OPS layout      -                   47 pass, 0 fail
  arm64, Clang 22                       10 pass, 34 fail    48 pass, 0 fail
  arm64, Clang 22, CALL_OPS layout      -                   47 pass, 0 fail
  x86, GCC 15.2                         48 pass, 0 fail     48 pass, 0 fail
  x86, Clang 22                         51 pass, 0 fail     51 pass, 0 fail

The CALL_OPS rows use KLP_TEST_PFE=4,2, which patch 5 adds.  The Clang
rows use LD=ld.lld-22.  The remaining tests are skipped, as they need
another compiler or a construct which the compiler didn't generate.

Two notes for running them with a distro GCC, neither related to this
series:

  - Ubuntu's arm64 GCC needs -fno-pie in CC, like the kernel build.
    Otherwise the jump label and static call fixtures don't build.

  - test-local-to-global-flip fails when every fixture is built with BTI
    or, on x86, with CET, which Ubuntu's GCC enables by default.  Making
    the function global adds a BTI C or ENDBR64, so it really changes.
    The x86 results above use -fcf-protection=none.

Changes since v3:
  - New patch 2: skip PFE relocations which are R_NONE or refer to an
    undefined symbol, also when cloning PFE entries.  v3 skipped only
    R_NONE, and only in the lookups (Sashiko).
  - New patch 3: don't infer the entry size of a special section from an
    R_NONE relocation (Sashiko).
  - Patch 4 (was 2): use the check from patch 2.
  - New patch 9: add a test for these relocations.

Changes since v2 (patch numbers as in v3):
  - Patch 2: allow either object to contain only orphan PFE entries,
    i.e. entries without a function symbol, such as those left by
    overridden weak definitions (Sashiko).  Drop the "can't find
    __patchable_function_entries offset" error, as klp diff can't
    reliably distinguish orphan entries from an unknown PFE layout.  The
    arm64 kernel currently uses only the layouts handled by this series.
  - Patch 2: skip __patchable_function_entries on x86, where it comes
    from CALL_PADDING (Sashiko).
  - Patch 2: skip R_NONE relocations when reading the PFE offset and
    looking for call sites.  Sashiko reported this on Josh's series.
  - Patch 3: select the PFE layout with KLP_TEST_PFE instead of looking
    at $CC, so that the ThinLTO tests get the same flags when THIN_CC is
    set (Sashiko).
  - Patch 4: check the addend sign in the output (Sashiko).
  - New patch 6: add a test for objects containing only orphan PFE
    entries.
  - Patches 2-5: reword the commit messages, and say how the tests were
    verified.

Changes since v1:
  - New patch 1: handle PFE offsets of 0 and +4 in the same object, for
    both the call site lookup and the cloned PFE entries (Sashiko).
  - Read the PFE offset separately from the original and patched objects,
    as the patch may make the last traceable function notrace (Sashiko).
  - Read the PFE offsets only after finding a changed or added function,
    so that klp diff doesn't fail on an unchanged object.  Sashiko
    reported this on Josh's series.
  - New patch 3: set the arm64 ftrace flags in lib.sh, as offered in v1.
  - New patches 4 and 5: add tests for the first two items.

[1] https://lore.kernel.org/all/cover.1797232818.git.jpoimboe@kernel.org/

v3: https://lore.kernel.org/all/20261226115523.224712-1-dongtai.guo@linux.dev/
v2: https://lore.kernel.org/all/20261220155739.400833-1-dongtai.guo@linux.dev/
v1: https://lore.kernel.org/all/20261215025438.40243-1-dongtai.guo@linux.dev/

George Guo (9):
  objtool/klp: Handle mixed arm64 BTI offsets in PFE relocations
  objtool/klp: Skip PFE relocations without a target
  objtool/klp: Ignore R_NONE when inferring special section entry size
  objtool/klp: Find ftrace call sites in __patchable_function_entries
  objtool/klp: Build arm64 test fixtures with ftrace
  objtool/klp: Add test for mixed arm64 BTI offsets
  objtool/klp: Add test for a function made notrace on arm64
  objtool/klp: Add test for arm64 objects with only orphan PFE entries
  objtool/klp: Add test for PFE relocations without a target

 .../objtool/Documentation/klp-test-design.txt |   1 +
 tools/objtool/klp-diff.c                      | 125 +++++++++++++-----
 .../tests/arm64/fixtures/pfe_mixed_bti.c      |  26 ++++
 .../tests/arm64/fixtures/pfe_no_target.c      |  61 +++++++++
 .../tests/arm64/fixtures/pfe_notrace.c        |  17 +++
 .../objtool/tests/arm64/fixtures/pfe_orphan.c |  56 ++++++++
 tools/objtool/tests/arm64/pfe.sh              |  14 ++
 .../objtool/tests/arm64/test-pfe-mixed-bti.sh |  37 ++++++
 .../objtool/tests/arm64/test-pfe-no-target.sh |  61 +++++++++
 tools/objtool/tests/arm64/test-pfe-notrace.sh |  29 ++++
 tools/objtool/tests/arm64/test-pfe-orphan.sh  |  82 ++++++++++++
 tools/objtool/tests/lib.sh                    |   5 +
 12 files changed, 482 insertions(+), 32 deletions(-)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_no_target.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_notrace.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_orphan.c
 create mode 100644 tools/objtool/tests/arm64/pfe.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-no-target.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-notrace.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-orphan.sh


base-commit: be0790732a9e9c69f465b0543b91cc69c5ad02f5
-- 
2.53.0

