Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782269;
	b=A/lhsNggDNDqgrjGqxBsMohVBLlXc8V/mPBBVYPHoUYcgWdpVRvYJvVdigE9i3rUVoIG
	 7WLOFdJOBNsGfsWD6723j48PfvHwMnkUaG2HkK9uQLs4YWslt2/5V9aXTraXKDTzygOpM
	 lL7HCFsQsIrjjxs1BxbqU2C26/OPVxy+g2oHLHGeMdRKnh5jSjiKvOBGGaCuYuSm+QNuu
	 IuvJMm/sN0ycFNy9J8IZNTCEoDKzTs+Hwx0UCMRYUc18svW6Eh5SILALuyQpfApuJxkOx
	 5KryXNoYR+zd2ZPESZn++P4Fbd0XrfOCl97tM0+GDyjuN+NabzazSOrZ44TZqOuxqjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782269;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=51sgW7giK2XBc6aLeoMj4dHHQHLXqoCzBT7hBjLozqg=;
	b=FsNqhWwkqxG7pB5uKNJllIUMirVa24jVXdkVjAHH27jzEHAd27U8qhzo6sRWV1MBXJPv
	 GtVOdgvh6XZzkvb99YUwv+8sB5Iq357XokqEghoeM8TA6KJ5AcvACIrJmbCjXC3M5aMVW
	 BWxGqHgz6Q2UXuvh9oQrZsY3Wie2yLqxK9WiohNlyrlrjTrLKpJPecvqMbJ2OWUQI38BT
	 jUWfDul9bwkEMsGLsayxAz+D6ukMOJf15KQCQnN5+8XzXc0It/HGj5E+3mkZ9zE2sqY8H
	 /DITAtw2XsilL+AiC8rtWtdd7hoR1UUfqBfklSZg2BdqEh4P4WjhtEnTC6pe4xzm4Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GFMcmxaO;
	arc=none smtp.remote-ip=91.218.175.98
Received: from mta0.migadu.com (out-98.mta0.migadu.com [91.218.175.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3A5606A31A
	for <live-patching@vger.kernel.org>; Sun, 20 Dec 2026 15:57:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C3A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GFMcmxaO
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aVF/2vB5cHFmjrZfv6JXG6rySCviw8IziIK4xC6cOmk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782265; v=1; x=1798387065;
 b=GFMcmxaOgS8feAutE1zXdTrZySOEQ1PSkqTQenGmzlJRrCFjb7la3qcXtGaaHwwh4ibSCk1Q
 uW1P2MOkEalf8cAqtmQzaKNR2kxrC1dPYuRdFPBwdXrpNGdUZ+uhJZ5L9tVW8n6p6nR5yk3FNcj
 7FSk6CerUoJNSQwp/Kz991Zw=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 521609373ed5f142;
	Sun, 20 Dec 2026 15:57:45 +0000
X-Mizu-Trace-ID: 521609373ed5f142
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
Subject: [PATCH v2 0/5] objtool/klp: Find ftrace call sites on arm64
Date: Sun, 20 Dec 2026 07:57:34 -0800
Message-ID: <20261220155739.400833-1-dongtai.guo@linux.dev>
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
and patches 4 and 5 add tests for the two problems Sashiko found in v1.

The series applies on top of Josh's arm64 klp-build v5 [1].

Josh, patch 1 fixes "objtool/klp: Add arm64 support for prefix/PFE
detection" from that series, so its Fixes: hash will change when you
repost.  Feel free to fold patch 1 into yours.  Patch 2 fixes a commit
which is already in tip objtool/core.

Tested with the objtool klp self-tests:

                                        before              after
  arm64, GCC 15.2                       10 pass, 33 fail    45 pass, 0 fail
  arm64, GCC 15.2, CALL_OPS layout      -                   45 pass, 0 fail
  arm64, Clang 22                       10 pass, 34 fail    46 pass, 0 fail
  arm64, Clang 22, CALL_OPS layout      -                   45 pass, 0 fail
  x86, GCC 15.2                         48 pass, 0 fail     48 pass, 0 fail
  x86, Clang 22                         51 pass, 0 fail     51 pass, 0 fail

Two notes for running them with a distro GCC, neither related to this
series:

  - Ubuntu's arm64 GCC needs -fno-pie in CC, like the kernel build.
    Otherwise the jump label and static call fixtures don't build.

  - test-local-to-global-flip fails when every fixture is built with BTI
    or, on x86, with CET, which Ubuntu's GCC enables by default.  Making
    the function global adds a BTI C or ENDBR64, so it really changes.
    The x86 results above use -fcf-protection=none.

Changes since v1:
  - New patch 1: handle PFE offsets of 0 and +4 in the same object, for
    both the call site lookup and the cloned PFE entries (Sashiko).
  - Read the PFE offset from the original object instead of using the
    patched object's (Sashiko).
  - Read the PFE offsets only after finding a changed function, so that
    klp diff doesn't fail on an unchanged object.  Sashiko reported this
    on Josh's series.
  - New patch 3: set the arm64 ftrace flags in lib.sh, as offered in v1.
  - New patches 4 and 5: add tests for the first two items.

[1] https://lore.kernel.org/all/cover.1797232818.git.jpoimboe@kernel.org/

v1: https://lore.kernel.org/all/20261215025438.40243-1-dongtai.guo@linux.dev/

George Guo (5):
  objtool/klp: Handle mixed arm64 BTI offsets in PFE relocations
  objtool/klp: Find ftrace call sites in __patchable_function_entries
  objtool/klp: Build arm64 test fixtures with ftrace
  objtool/klp: Add test for mixed arm64 BTI offsets
  objtool/klp: Add test for a function made notrace on arm64

 tools/objtool/klp-diff.c                      | 76 ++++++++++++++-----
 .../tests/arm64/fixtures/pfe_mixed_bti.c      | 26 +++++++
 .../tests/arm64/fixtures/pfe_notrace.c        | 17 +++++
 .../objtool/tests/arm64/test-pfe-mixed-bti.sh | 37 +++++++++
 tools/objtool/tests/arm64/test-pfe-notrace.sh | 29 +++++++
 tools/objtool/tests/lib.sh                    |  7 ++
 6 files changed, 175 insertions(+), 17 deletions(-)
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_mixed_bti.c
 create mode 100644 tools/objtool/tests/arm64/fixtures/pfe_notrace.c
 create mode 100755 tools/objtool/tests/arm64/test-pfe-mixed-bti.sh
 create mode 100755 tools/objtool/tests/arm64/test-pfe-notrace.sh

base-commit: be0790732a9e9c69f465b0543b91cc69c5ad02f5
-- 
2.53.0

