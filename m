Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334807;
	b=UcA+0U5PomS0f8O3ySta1vMDIDaqXZrvSPjNXWv4MmOf7w5kBURAweWnZ7l/PD/5Ivv1
	 9J0KFB3QvFnwXhEXQVPz4LnfFByJKJM+EAPsifQEhK74dbGFVbRd3b3njh6eoCpWKs6Sz
	 vibAjLzvBKaKsrzjtSZw7Gl/iYKaP39i6JWZP/sdRKY10vkodGWgXzLiaubhRAVANfkex
	 TW1DM8wLjJbcC1e7U9FUabDlN+xWovoxxEg2b37ZMdtyTKxFkdBj1Iknd0PR9RImu/k+j
	 H1SkRE1bTCjbLTy/o4jBIiDPlibmw5IGDJ+MoohPJz8DDRy29Pz3IZvxO3BYfnX0n6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334807;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CeDswKx0A4hDI5A4WCPxxLyZipJt6ODRKsSvZV0Hawo=;
	b=iFgdaAoj83FR2SKZB7qoN5VnpbaLVAwKXOf/5Doc5s1XfYoy3kFm3WfJEq4HIn9FFb2/
	 h+SKpfL3cKOqmYzFZt7EK/LGAKdNQGQu4kB3ZcNcwHoZ8dbOFzEfeDsSTfkDa06Br4SWU
	 0jWHUEgPaAJB8OZzEspDRP1O5R5yP+B0zfVYgoWL+UYByO4qISr9joEDIyM92leWpQG9p
	 Wycy/rzPE/LTzz+K8jnGGvcFmm0BfVfoChBWPImBuK3peUZeWViJcz3v1M2ejWFxthqz1
	 y7cB7ie4SQLypS85or9WBOvhwIxJY2LD5lkTM+JfhAK9NKvFDIBDG/+/9/7x9BGHlvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=m0Hme4lP;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F99D606A686;
	Tue, 15 Dec 2026 11:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F99D606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=m0Hme4lP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=CeDswKx0A4hDI5A4WCPxxLyZipJt6ODRKsSvZV0Hawo=; b=m0Hme4lPD1Yo
	ghZQ2rWulI5dZNOgsmfVE8CTP28WSC5m4i/UeQ7sRq88EhU8AgL3KCNwKjLZmv3uZJp1R0TsC5DZ/
	1C/dvQcqIJO3ztlC9dX8VtfYn8ldpSLrC1KVjhX7hLd4vDj52GrCAq29CfRUUXkuoLbuXoNC65cyQ
	gZFfSVy0rUZnhvMSJj9dypQ03+SLoZ7WmbpWUA2Pg9I3Iwp0LW628neXAzUYInLa0YrgLHUeRoLvM
	tJF5gyJg7VxW8LkvyROBJU3MYN0FIUv6DXSlXFb35qSywE9YUaiysjadfhPkv0nupjF0bFaKdZ6/E
	LG4OiFNnGZH6FfjGhKB4cA==;
Received: from [130.117.225.5] (helo=dev003.aci.vzint.dev)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <efim.shevrin@virtuozzo.com>)
	id 1xdQs6-00HAGc-21;
	Tue, 15 Dec 2026 12:39:38 +0100
From: Fima Shevrin <efim.shevrin@virtuozzo.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Konstantin Khorenko <khorenko@virtuozzo.com>,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6/6] objtool/klp: Add test for the address of a patched function
Date: Tue, 15 Dec 2026 14:39:37 +0300
Message-ID: <20261215113937.976071-7-efim.shevrin@virtuozzo.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
References: <20261215113937.976071-1-efim.shevrin@virtuozzo.com>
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

Test that when patched code takes the address of a patched function,
klp diff creates a klp reloc to the original, that post-link converts
it, and that a direct call still goes to the copy.  Also test that a
call, a jne and a jmp with a PC32 reloc go to the copy and a lea goes
to the original.  With IBT, also test that the address of a function
with a sealed ENDBR still refers to the copy.

Without the previous patch the test fails: there is no klp symbol for
the function.  It also fails if arch_reloc_takes_addr() does not check
the opcode, or if a sealed ENDBR is an error for a changed function.

Assisted-by: LLM
Signed-off-by: Fima Shevrin <efim.shevrin@virtuozzo.com>
---
 tools/objtool/tests/x86/fixtures/func_addr.c | 25 ++++++
 tools/objtool/tests/x86/test-func-addr.sh    | 82 ++++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100755 tools/objtool/tests/x86/test-func-addr.sh

diff --git a/tools/objtool/tests/x86/fixtures/func_addr.c b/tools/objtool/tests/x86/fixtures/func_addr.c
index 3241ee939e5..0a0b6c991ca 100644
--- a/tools/objtool/tests/x86/fixtures/func_addr.c
+++ b/tools/objtool/tests/x86/fixtures/func_addr.c
@@ -48,6 +48,9 @@ void arm(void)
 {
 	sink += K;
 	ptr = callback;
+#if defined(PATCHED) && defined(PATCH_SEALED)
+	ptr2 = sealed;
+#endif
 #if defined(PATCHED) && defined(PATCH_QUIET)
 	ptr2 = quiet;
 #endif
@@ -60,3 +63,25 @@ int caller(int x)
 {
 	return callback(x) + sealed(x) + quiet(x) + open_fn(x) + K;
 }
+
+/*
+ * A new function with a call, a jne, a jmp and a lea to callback(), each with
+ * a PC32 reloc.  Compilers use PLT32 for the branches, but an old assembler or
+ * hand-written asm does not.
+ */
+#if defined(PATCHED) && defined(PATCH_ASM)
+asm(".pushsection .text.branches, \"ax\", @progbits\n"
+	".globl branches\n"
+	".type branches, @function\n"
+	"branches:\n"
+	"	.byte 0xe8\n"
+	"	.long callback - . - 4\n"
+	"	.byte 0x0f, 0x85\n"
+	"	.long callback - . - 4\n"
+	"	.byte 0x48, 0x8d, 0x05\n"
+	"	.long callback - . - 4\n"
+	"	.byte 0xe9\n"
+	"	.long callback - . - 4\n"
+	".size branches, . - branches\n"
+	".popsection\n");
+#endif
diff --git a/tools/objtool/tests/x86/test-func-addr.sh b/tools/objtool/tests/x86/test-func-addr.sh
new file mode 100755
index 00000000000..9c173996623
--- /dev/null
+++ b/tools/objtool/tests/x86/test-func-addr.sh
@@ -0,0 +1,82 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Patched code which takes the address of a patched function must get the
+# address of the original.  A pointer to the copy in the patch module can be
+# used after the module is unloaded.
+
+. "$(dirname "$0")/../lib.sh"
+
+# check <cflags...>
+check()
+{
+	setup
+	build_pair func_addr.c "$@"
+	[ -z "$ibt" ] || run_objtool_check --ibt --link
+	run_diff
+	assert_patched callback
+	assert_patched sealed
+	assert_patched arm
+	assert_patched caller
+	assert_not_patched open_fn
+}
+
+# The address is the original, the direct call goes to the copy.
+check_relocs()
+{
+	assert_klp_sym callback vmlinux
+	assert_reloc_sym .text.arm .klp.sym.vmlinux.callback,0
+	assert_no_reloc_sym .text.arm callback
+	assert_reloc_sym .text.caller callback
+	assert_no_reloc_sym .text.caller .klp.sym.vmlinux.callback,0
+
+	run_post_link
+	assert_klp_rela vmlinux .text.arm
+	assert_livepatch_sym callback
+	# The regular reloc to the placeholder is disabled.
+	section_relocs .text.arm | grep "R_X86_64_NONE" |
+		grep -q "\.klp\.sym\.vmlinux\.callback,0" ||
+		fail "no R_X86_64_NONE reloc for 'callback' in '.text.arm'"
+}
+
+# count_relocs <section> <symbol>
+count_relocs()
+{
+	section_relocs "$1" | awk -v n="$2" '$5 == n' | grep -c .
+}
+
+# The kernel's code model: "ptr = func" is a mov with an absolute reloc.
+# -fcf-protection=none is CONFIG_X86_KERNEL_IBT=n.
+ibt=
+check -fno-pie -mcmodel=kernel -fcf-protection=none
+check_relocs
+cc_supports -fcf-protection=branch && have_ibt=1
+cleanup
+
+# PC-relative relocs: klp diff has to tell a lea from a call or a jump.
+check -fno-pie -mcmodel=kernel -fcf-protection=none -DPATCH_ASM
+assert_patched branches
+n="$(count_relocs .text.branches callback)"
+[ "$n" = 3 ] ||
+	fail "expected 3 relocs to the copy in '.text.branches', found $n"
+n="$(count_relocs .text.branches .klp.sym.vmlinux.callback,0)"
+[ "$n" = 1 ] ||
+	fail "expected 1 reloc to the original in '.text.branches', found $n"
+cleanup
+
+[ -n "${have_ibt:-}" ] ||
+	pass "address of a patched function refers to the original (no IBT)"
+
+# CONFIG_X86_KERNEL_IBT
+ibt=1
+check -fcf-protection=branch -fno-pie -mcmodel=kernel -DPATCH_SEALED
+has_input_section orig.o .ibt_endbr_seal ||
+	fail "no .ibt_endbr_seal in orig.o; the fixture tests nothing"
+check_relocs
+# The original sealed() can't be called indirectly: only the copy is left.
+assert_reloc_sym .text.arm sealed
+out_relocs | grep -q "\.klp\.sym\.[^.]*\.sealed," &&
+	fail "unexpected klp reloc for 'sealed'"
+cleanup
+
+pass "address of a patched function refers to the original"
-- 
2.47.1

