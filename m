Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798286144;
	b=nUG8Pj2Pvn8CXpgbidTjURaM5nIJUtbyokdBEbUW0sAmqubc6F3l4a1ofWaYExBOefpg
	 pixtEyqbyQvK4xKBUbd3a4gwpvRcMSlO/A1nEPu85Ket034PkOQCs9noAOc9LsV9DRR90
	 b0xxTGJd0nuAVFpJcrX2o0LzF8Z9WEfAfLNOO+F731G8OR3ZPvlRrDfGIFrXsTjHZVdnE
	 3mPt9ppRbJ4SamrRpc+GWJsr0JycnLdSom9POa4EyFefrAXIcf5ZxznhxLDZDJPg7LMh7
	 KcYWFMgWO3+ktmw22zdlTxNovVR9KC3GyGw4pDn23tfqmXqS6WeuNdWJi6x9Xj0GZ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798286144;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6h+v51foe9u6DSgp1xfXInAk+KJEtr7huWSCBHhjbRk=;
	b=1kwUDs4v+JD/F5SSKH8/OZnGrkYZgiIWnkfwzPltzHVW5uS7JvudHTKeX47m/XX8ADii
	 2xX+AY2Cb1u3jDe3F/KwDWgx1IjlHBKtdfy2EPv6eL75FzbN3aQEjjKvGtEy/tIgmd/0U
	 42e33pGGqjE2J4SjddIXNeIYWXKPgupnmAzsiaiZzygaxI8BHrxyYEIrpr6oUzzx4gGaG
	 bK/RZdNct+0PYRTWYGNovFNWZnKMdeFMCLL4QCnPOtaGkuGF7OE5c4BsesHjQvhzK5wpB
	 JeKggt+B6HwxJ12S3KM9HKMrtlYJYEVDZIX/bdQZrApDQdOcfEC0yWdt73DUQseSyKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HLKdbSD8;
	arc=none smtp.remote-ip=91.218.175.104
Received: from out-104.mta0.migadu.com (out-104.mta0.migadu.com [91.218.175.104])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01EE5606A31F
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01EE5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HLKdbSD8
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=oEdgL55T0JU4r5dDjz4MKkfxEapsMBDKdbfIrlOkYqA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798286140; v=1; x=1798890940;
 b=HLKdbSD8dwDAbiEUvXTW5zDapfbVOrZTcGv2LXvGdIjCa+6AcH67dtCc40cLiE4knBz6A81C
 r/pgaTmWAbJju/j04lghlVeZOMTyLw04FgCTrkdQGohq/ypp/McIdAnT0XZEq9w5dma0mFXj+rD
 gMse2oj0eIB4pEbJPQ/joBhU=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3a5aa46c54d0000d;
	Sat, 26 Dec 2026 11:55:40 +0000
X-Mizu-Trace-ID: 3a5aa46c54d0000d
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
Subject: [PATCH v3 0/6] objtool/klp: Find ftrace call sites on arm64
Date: Sat, 26 Dec 2026 03:55:17 -0800
Message-ID: <20261226115523.224712-1-dongtai.guo@linux.dev>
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
BTI C and others don't.  Patch 2 makes klp diff find the call sites in
the PFE sections.  Patch 3 builds the arm64 test fixtures with ftrace,
and patches 4-6 add tests.

The series applies on top of Josh's arm64 klp-build v5 [1].

Josh, patch 1 fixes "objtool/klp: Add arm64 support for prefix/PFE
detection" from that series, so its Fixes: hash will change when you
repost.  Feel free to fold patch 1 into yours.  Patch 2 fixes a commit
which is already in tip objtool/core.

Tested with the objtool klp self-tests:

                                        before              after
  arm64, GCC 15.2                       10 pass, 33 fail    46 pass, 0 fail
  arm64, GCC 15.2, CALL_OPS layout      -                   46 pass, 0 fail
  arm64, Clang 22                       10 pass, 34 fail    47 pass, 0 fail
  arm64, Clang 22, CALL_OPS layout      -                   46 pass, 0 fail
  x86, GCC 15.2                         48 pass, 0 fail     48 pass, 0 fail
  x86, Clang 22                         51 pass, 0 fail     51 pass, 0 fail

The CALL_OPS rows use KLP_TEST_PFE=4,2, which patch 3 adds.  The Clang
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

Changes since v2:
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

v2: https://lore.kernel.org/all/20261220155739.400833-1-dongtai.guo@linux.dev/
v1: https://lore.kernel.org/all/20261215025438.40243-1-dongtai.guo@linux.dev/

George Guo (6):
  objtool/klp: Handle mixed arm64 BTI offsets in PFE relocations
  objtool/klp: Find ftrace call sites in __patchable_function_entries
  objtool/klp: Build arm64 test fixtures with ftrace
  objtool/klp: Add test for mixed arm64 BTI offsets
  objtool/klp: Add test for a function made notrace on arm64
  objtool/klp: Add test for arm64 objects with only orphan PFE entries

 .../objtool/Documentation/klp-test-design.txt |   1 +
 tools/objtool/klp-diff.c                      | 100 ++++++++++++------
 .../tests/arm64/fixtures/pfe_mixed_bti.c      |  26 +++++
 .../tests/arm64/fixtures/pfe_notrace.c        |  17 +++
 .../objtool/tests/arm64/fixtures/pfe_orphan.c |  56 ++++++++++
 tools/objtool/tests/arm64/pfe.sh              |  14 +++
 .../objtool/tests/arm64/test-pfe-mixed-bti.sh |  37 +++++++
 tools/objtool/tests/arm64/test-pfe-notrace.sh |  29 +++++
 tools/objtool/tests/arm64/test-pfe-orphan.sh  |  82 ++++++++++++++
 tools/objtool/tests/lib.sh                    |   5 +
 10 files changed, 336 insertions(+), 31 deletions(-)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_notrace.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_orphan.c
 create mode 100644 tools/objtool/tests/arm64/pfe.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-notrace.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-orphan.sh


base-commit: be0790732a9e9c69f465b0543b91cc69c5ad02f5
-- 
2.53.0

