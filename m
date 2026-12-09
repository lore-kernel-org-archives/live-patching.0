Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848750;
	b=TZFJN6bXKKNHgtw4x1z4r9tEq8XyQ0LHWhu30jSZbFg22YkP0TdU9j+iuAkmBozcgU4D
	 v84Wdr99WjBKPwr8JZ6hexhRr2GCPFgpAnWvwuoCBDeWETZ8Yj10EvBlLYUu705OxPVbd
	 L4zNKYNptuFZjkknZqy4GFgEZq6Plcn67n9yr4tNbyChgtJEPawhoztee7E7iqpNls1nC
	 JWmXDTk7sNi32nLZT19UKCSjyw0WAOEfxIVIl3TwOSwx7rNRfslAGapa1PD94Ik4wT3tU
	 RLnBwgmnOYfBGRgQU721Cwl9ts12j5U9rr7MPetoiuwOfzUM2u9vnoKLsEMKDlIqmrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848750;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7o526hFG1jOcS//LpB5X5ElV5eWDsRaQHDyrRPsq+LA=;
	b=SnHAtgvAEqY6Mmg6DL07+c6cEKL89+9OCbmLGGNq2NiiUWH0HQPpLO7/g0IgjsLMQRzI
	 f5NiyRG7imZckftWUY+1eDYC+6Is3IFwl41NFZ0O4mLOQSHWsh8wCnJO8BXEjEGezMSuE
	 3oNf509XpfG5LqfniATfVuqAxW9DrBRyN+C5tc3oc5qpG2IbBeihIE54hlkRWHokxoq5O
	 LM14IcZJOS6hJmKMNOV3WmDWjQJAgh0q14+hiVuy5hrRy7EEzQFLbldIfxGce/vDZ2gN7
	 PJUIWoLKGqJ+gCdJWVb8qofYk54B6ZVpMAO1dDB+vgVth2x4ZhggBHvhmT7FmR4hXdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkR92oNV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A6EE606A33E;
	Wed,  9 Dec 2026 20:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkR92oNV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2301F0092B;
	Wed,  9 Dec 2026 20:39:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848749;
	bh=7o526hFG1jOcS//LpB5X5ElV5eWDsRaQHDyrRPsq+LA=;
	h=From:To:Cc:Subject:Date;
	b=fkR92oNVGtX3hUrrg0NpmiQ5sHygB9UczaGN1J0jvbyNscAOR3AueximRP46quol4
	 ZR2PZxE21Q6Hq/2ALgU9oY71rjzF6wPyPK5QkagpgPNDWjnvV63KBsk7Dj4Ca3X4MW
	 vgoDpdB1J1DY0QSwP3YVFirac+kaxQ4gXbMPuICkXBdhlA8G4tzrfTwT3+p3d4fZln
	 9lFMO/VJYs3pQ+wsevUeBqyqduY/Oo78fZ8vHJIf0fsJhjvoW+i5XThF7GOLxetWQX
	 0krtO3s7xa73fFJYg+ya6LZX2YD81UpiojutXUb3H527/o/UovkVdNst1THGYzBk/9
	 webMo3Ank6GXw==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	Dylan Hatch <dylanbhatch@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Song Liu <song@kernel.org>
Subject: [PATCH v2 0/3] livepatch: Handle split-off parts of functions
Date: Wed,  9 Dec 2026 12:39:03 -0800
Message-ID: <20261209203906.800579-1-song@kernel.org>
X-Mailer: git-send-email 2.53.1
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

Compilers can move part of a function into a separate symbol, which the
function enters with a jump: "<func>.cold" with CONFIG_AUTOFDO_CLANG and
with GCC on x86, and "<func>.__part.<N>" and "<func>.cold" with
CONFIG_PROPELLER_CLANG.  The livepatch stack check only covers the
function's own symbol, so it misses a task sleeping in a call made from
one of these parts.  When unpatching, the livepatch module can then be
removed while such a task still has a return address into it.

The unwinder reports the right return addresses.  What's missing is
that the stack check doesn't know those addresses belong to the
function.

Patch 1 adds kallsyms_on_each_prefix_symbol(), which lists the vmlinux
symbols whose names start with a given prefix, using the list of
symbols sorted by name that kallsyms already has.  Patch 2 makes the
stack check cover the parts of both the old and the new function, and
uses patch 1 to find the parts in vmlinux without expanding every
symbol name.  Patch 3 adds selftests for the .cold parts of the old and
the new function.  They use GCC's __cold to create .cold parts without
a profile, so they need x86_64 and GCC 14 or newer.

Besides the selftests, I tested:

 - A task sleeping in "<func>.__part.1", with the test modules built by
   Clang with -fbasic-block-sections=list and a hand-written cluster
   list.  This isn't in the selftests yet, because objtool only knows
   about one split-off part per function and warns about such modules.

 - The vmlinux lookup against a walk of all symbols, in a test-only
   build.  For all 11,534 functions with parts in an x86_64 GCC 15
   debug kernel, both found the same 11,661 parts.

 - The cost of enabling a livepatch.  Finding the parts with patch 1
   doesn't measurably slow it down.  Walking all vmlinux symbols
   instead adds about 58 ms on an x86_64 Clang kernel with 300,000
   symbols.

Changes in v2:

 - Also handle GCC 8's "<func>.cold.<N>" (Sashiko) and Propeller's
   "<func>.__part.<N>".  Propeller skips the numbers of clusters that
   end up empty, so the parts are found by name prefix rather than
   looked up one by one.  Patch 1 is new for this.

 - Keep the ranges of each function in a single struct klp_parts,
   published with rcu_assign_pointer() and freed with kfree_rcu().  The
   stack check in __klp_sched_try_switch() runs without klp_mutex, and
   could see a freed or half-published array (Sashiko).

 - selftests: Fail instead of skipping when a test module is missing,
   and don't leave the target module's init waiting forever when
   block_transition is cleared early (Sashiko).  Use noinline __noclone
   instead of __noipa, which older kernels don't have.  Say that the
   test needs x86_64.

v1: https://lore.kernel.org/r/20261208012153.999193-1-song@kernel.org

Song Liu (3):
  kallsyms: Add kallsyms_on_each_prefix_symbol()
  livepatch: Check split-off parts of functions in the stack check
  selftests/livepatch: Test functions with .cold parts

 include/linux/kallsyms.h                      |   8 +
 include/linux/livepatch.h                     |  26 ++
 kernel/kallsyms.c                             |  42 +++
 kernel/kallsyms_selftest.c                    |  86 ++++++
 kernel/livepatch/core.c                       | 262 +++++++++++++++++-
 kernel/livepatch/transition.c                 |  23 ++
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 146 ++++++++++
 .../selftests/livepatch/test_modules/Makefile |   2 +
 .../test_modules/test_klp_cold_mod.c          |  87 ++++++
 .../test_modules/test_klp_cold_patch.c        |  74 +++++
 12 files changed, 759 insertions(+), 3 deletions(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.53.1-Meta

