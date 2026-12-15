Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363202;
	b=fnFJNhmi0DI9JYUZmlhVR2L4EkLQoXpNR4B28VPkVgPE6j+p69tbzT+1LMkdy2SIo5Z/
	 50N+iUNok6+mv134VQJ2+JnU/GbHBTu/ko1p10IiPuvMslKsrWLSKNZTa6axV9jba501r
	 rjDJolIDrYBSlckQu9XUhmpSXVR42KpPdY8A5XxSeI4u+nnp9sY6WE71uNzvXVyLjVlik
	 WL/yWb5oduExW9RHBvtYMBDKL2/IjHtSJVDYRHKOmAPi6ey81obY8Coraf7zRAWBzRlxx
	 FAnH/2wy46C8+xL+rlaBXWS4TZzNOSIc1QNgTljWsLjUJVJsfj26AkM9WXqhadiKH3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363202;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=YXiP6XNqpJPt9ga+8XOYDxG9fqFgkx2PXmO39+HoGas=;
	b=Uv0O/NopmdI4rRhJpODdFC77TIRK1JxXnb2rUtwj94uXymDEarid6dVlVhRXzXL8Skbo
	 xf4qrLGdpJx8R3taRWceevOcdq8PISordIS6BAxWYF0hla/bQSCMv7HvAVdWMFWr4NEjU
	 5b0N1KdSTy/RFxRFduYipxtoAioqcloGNq1Zk2jxHEa79LV+vrd0yKnzvnTLwNMtZuKGA
	 Ca1jRs7P7P1l1pzZj1KPaen+p5AInys3WcQpDBNRjzcmpJTZtOmLVYN4HWbFGQnyZHch2
	 2KcY+DGZhvsv5ul6DagWuleR2L0wPYFxeo6ixkagkgLWrkmSd1ODt+PNHDGSXXIvbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjO81qzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0430606A338
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjO81qzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A471F00936;
	Tue, 15 Dec 2026 19:33:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363202;
	bh=YXiP6XNqpJPt9ga+8XOYDxG9fqFgkx2PXmO39+HoGas=;
	h=From:To:Cc:Subject:Date;
	b=gjO81qzIqMGmBMJ2/wSAAXr+FiRrfFHgsz5/P6Kjk6qm0b8zU2Enonw0T4q450+um
	 KA0WsygKw1IjjEXz8dHx2yG3YSyMUrlUXwvzdnVH+Btg0YcxmGUnSPoifVlXzzZRvE
	 M6I9niTVslk11NBMkP97WAtC0Fv6G607Eyo77N+Xd9LxXOHPvHi0HtQXTqDUYsSAnc
	 W+ejGhss6Qle4/GEld0W8JkfWqZjNS4QGs50eA50vX/nrlEfaFP9IWknfF2Qpq1mXk
	 XkwOY5nx51kAg6SET7CAEtQ7XDpWFjmOLmSfaJpL+7YJ5+PpQYzyz7cyv3PnRwLEvP
	 6Ppli7JydH9Rw==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id 3564B198003A;
	Tue, 15 Dec 2026 14:33:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 14:33:20 -0500
X-ME-Sender: <xms:_pUha8PC2XAkhKFqepYP7ZJTyZjw4accTN0SKedXfH9yDFaJFtPRrg>
    <xme:_pUha_pqIWUMTkM3DTqJATISnBztUn1D7ZznBx1O7_m0ul6rDJ7HLh0af51F70dih
    wwzEiG6J3fc14cHL6JjipAZHuaHuvvalt3qP24ObuYqcDdXYeKepQvx>
X-ME-Received: <xmr:_pUha3ILvfnfFTDzoWsVe_rrmVQsa8GKMxmgB162uTMH9zsHAg9swi0lSw>
X-ME-Proxy-Cause: dmFkZTGZMlejlKf6mpmKKD7A9U1+oMNlylDhtn74+TFNe9ObtLvgGUrcW2dJOZyCMTHT9i
    gaQgq200jNncIhFQKEf3h5OKYiGiRuI0Jj9PYBQ8mhXR92XRix0KrgVqh9cLEiyR63rHGX
    mAVzHacUToP16adOUDVfKUGGR0LjPcRoPeDN3Q+S9fbanUCBZIjTEjdAzptD1vgYiHeINN
    DGbB94iU+iWeilvp+uqorgMcT/B3RfrTReccDyNBR4PFpWjx4IFd2CbYpKcQMmgotfTW/J
    s7wte0+TMU959Hzn9PUbzpashoFox9a5qgJWk/PnlTw4xVCgFLP9EoADpPRVhOYvKKp8JZ
    8ujILaQX1ubjvurxdZnJjF/s5+Jc+L4V39ovnStEs8+FU83d8vg3AoQzPBBWI3Adb1OXOd
    54UmKCwZWo9zHjgPUsi0OCJfcrITv/Q8f7dlNHNCZAkNaV0IbcNxaaQDNQi8c02TLdDyNK
    IzSOOUjlYi6qeAa61aDOuy/jdoj6NaZ1begobeK06yS2qzvgu7Yu+ACaEYG/HW0rs3RtSv
    5q74br8gq95RNMhULaGmDrJcUXUU3yxUvLHW0noMPsGa+LjJCdcvuhOdtUhMMQIGgzU1Cq
    F4Sfi7WTRdobI4sbek3pONakhal/G/HQzsUGZb44AZYU6ApSaldDlqbqI0GQ
X-ME-Proxy: <xmx:_pUha-0-pDTNRWvdxI4O7ZVBmYbtYM2QSw8rEpxunwuucAXD0-n_PA>
    <xmx:_pUha4UGa0rMdMGFt03p3-IYX2pwuhZsVCEhO_xOkzBtHdqii_f6IQ>
    <xmx:_pUhaxyMiWCP5qX7HQeoIcx-hHskBDZ8zkJSYP0YRy72ZBI0-Sp6-Q>
    <xmx:_pUha_xXrD8AJUFG4_FLrWj9tSqA4tm5JhaS0tca8dpwmjZ1kXiU_w>
    <xmx:_pUha20d3DXWRiMeDHMnbNvutsAN1beoPBaSFGSavwDWn5X7ZrH3lW-v>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 14:33:18 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Song Liu <song@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH v2 0/3] objtool/klp: Fix .cold subfunctions of ThinLTO-promoted functions
Date: Tue, 15 Dec 2026 11:33:09 -0800
Message-ID: <20261215193314.676198-1-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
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

Clang does not mark cold subfunctions STT_FUNC, and objtool marks them
only after demangling their names.  The cold subfunction of a
ThinLTO-promoted function then keeps the ThinLTO hash in its demangled
name, so any change to a translation unit makes klp diff report every
such function in it as changed.  If one of them is notrace, klp diff
rejects the patch.

Patch 2 is that fix.  It needs patch 1, without which the cold
subfunction would demangle to its parent's name.  Patch 1 alone is also
what a clang that types cold subfunctions itself needs.  Patch 3 adds a
test.

Based on tip/objtool/core (b99a5337da3c).

v2:
 - New patch 1: demangle foo.llvm.<hash>.cold to foo.cold, not to foo.
   v1 gave the cold subfunction its parent's name, so a changed
   function that is split or promoted in only one of the builds went
   unpatched (Sashiko).
 - Test those two cases, and no longer require the cold subfunction to
   be untyped.
 - Test: try -function-splitting=all before -split-machine-functions
   (Sashiko).

v1: https://lore.kernel.org/r/20261214193703.143922-1-kas@kernel.org

Kiryl Shutsemau (Meta) (3):
  objtool/klp: Keep what follows the .llvm suffix in demangle_name()
  objtool/klp: Demangle Clang .cold subfunction names
  objtool/klp: Add test for ThinLTO-promoted .cold subfunctions

 tools/objtool/elf.c                           |  66 +++++---
 tools/objtool/klp-diff.c                      |   4 +-
 .../tests/generic/fixtures/thinlto_cold.c     |  73 +++++++++
 .../tests/generic/test-thinlto-cold.sh        | 151 ++++++++++++++++++
 4 files changed, 269 insertions(+), 25 deletions(-)
 create mode 100644 tools/objtool/tests/generic/fixtures/thinlto_cold.c
 create mode 100755 tools/objtool/tests/generic/test-thinlto-cold.sh

Range-diff against v1:
-:  ------------ > 1:  b5e764e7b943 objtool/klp: Keep what follows the .llvm suffix in demangle_name()
1:  eeaa8b000aff = 2:  526d17b329f2 objtool/klp: Demangle Clang .cold subfunction names
2:  2bce60d89114 ! 3:  0f3a0b5f8be5 objtool/klp: Add test for ThinLTO-promoted .cold subfunctions
    @@ Metadata
      ## Commit message ##
         objtool/klp: Add test for ThinLTO-promoted .cold subfunctions
     
    -    Test that the cold subfunction of a ThinLTO-promoted function correlates
    -    when only the translation unit's hash moved, and that neither it nor its
    -    parent is cloned.
    +    Test a ThinLTO-promoted function that clang split into a hot part and a
    +    cold subfunction, in three cases:
    +
    +    - Only the translation unit's hash moved.  Neither part is cloned, and
    +      the cold subfunction correlates.
    +    - The function changed and is no longer split in the patched build.  It
    +      is listed for patching.
    +    - The function changed and is promoted only in the patched build.  It is
    +      listed for patching, and the cold subfunction correlates.
     
         Clang splits the fixture only with a profile, so the test passes a
    -    sample profile and -fsplit-machine-functions to the compiler and to the
    -    link, as an AutoFDO build does.
    +    sample profile and machine function splitting to the compiler and to
    +    the link, as an AutoFDO build does.
     
    -    Verified that the test fails without the fix in "objtool/klp: Demangle
    -    Clang .cold subfunction names" and passes with it.  The whole suite
    -    passes with gcc and clang.
    +    Verified that the first and third cases fail without "objtool/klp:
    +    Demangle Clang .cold subfunction names".  The second and third fail
    +    without "objtool/klp: Keep what follows the .llvm suffix in
    +    demangle_name()".  The whole suite passes with gcc and clang.
     
         Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
     
    @@ tools/objtool/tests/generic/fixtures/thinlto_cold.c (new)
     + * helper.llvm.<hash>.  The test splits helper() so its slow path lands in
     + * helper.llvm.<hash>.cold.  The hash is content derived, so changing target()
     + * alone changes it for both.
    ++ *
    ++ * Variants, each changing helper() in the patched build:
    ++ *
    ++ *   UNSPLIT        the slow path goes away, so helper() is no longer split
    ++ *   LATE_PROMOTE   only the patched TU_B imports bump(), so only the patched
    ++ *                  helper() is promoted
    ++ *   CHANGE_HELPER  the fast path changes, so helper() stays split
     + */
     +
     +#ifdef TU_B
    @@ tools/objtool/tests/generic/fixtures/thinlto_cold.c (new)
     +
     +int other_entry(int x)
     +{
    ++#if !defined(PATCHED) && defined(LATE_PROMOTE)
    ++	return x;
    ++#else
     +	return bump(x) + bump(x + 1);
    ++#endif
     +}
     +
     +#else
    @@ tools/objtool/tests/generic/fixtures/thinlto_cold.c (new)
     +
     +static int __attribute__((noinline)) helper(int x)
     +{
    ++#if defined(PATCHED) && defined(UNSPLIT)
    ++	return counter + x + 1;
    ++#else
     +	if (__builtin_expect(x < 0, 0)) {
     +		slow_path(x);
     +		counter += 3;
     +	}
    ++#if defined(PATCHED) && defined(CHANGE_HELPER)
    ++	return counter + x + 5;
    ++#else
     +	return counter + x;
    ++#endif
    ++#endif
     +}
     +
     +int bump(int x)
    @@ tools/objtool/tests/generic/test-thinlto-cold.sh (new)
     +#!/bin/bash
     +# SPDX-License-Identifier: GPL-2.0
     +#
    -+# A ThinLTO-promoted function which clang split into a hot part and a .cold
    -+# part must not show up as changed when only its translation unit's hash moved.
    ++# The cold part of a ThinLTO-promoted function must keep a name of its own,
    ++# with no hash in it, so that both parts correlate.
     +#
    -+# Clang names the cold part helper.llvm.<hash>.cold and, unlike gcc, does not
    -+# type it as a function.  If its demangled name keeps the hash, any change to
    -+# the TU changes the checksum of its parent, and the cold part fails to
    -+# correlate and looks new.  The livepatch then carries functions the patch
    -+# never touched, and if one of them is notrace, klp diff rejects it.
    ++# Clang splits helper() into helper.llvm.<hash> and helper.llvm.<hash>.cold
    ++# and, unlike gcc, does not type the cold part as a function.  Three cases:
    ++#
    ++#   - Only the TU's hash moved.  If the cold part's demangled name keeps the
    ++#     hash, the parent's checksum changes and the cold part looks new.  The
    ++#     livepatch then carries functions the patch never touched, and if one of
    ++#     them is notrace, klp diff rejects it.
    ++#
    ++#   - helper() changed and is no longer split, or changed and is promoted only
    ++#     in the patched build.  If the cold part demangles to its parent's name,
    ++#     the parent pairs with the cold part or with nothing, and is reported as
    ++#     new.  It gets no klp_funcs entry and is silently not patched.
     +#
     +# -fsplit-machine-functions and the sample profile stand in for
     +# CONFIG_AUTOFDO_CLANG with CONFIG_LTO_CLANG_THIN; scripts/Makefile.autofdo
    @@ tools/objtool/tests/generic/test-thinlto-cold.sh (new)
     +find_thinlto_toolchain ||
     +	probe_skip "no matching clang/lld pair for a ThinLTO link; set THIN_LD to one"
     +
    -+cat > "$workdir/sample.prof" <<EOF
    -+helper:1000:1000
    -+bump:1000:1000
    -+target:1000:1000
    -+other_entry:1000:1000
    -+EOF
    ++# lld renamed -split-machine-functions to -function-splitting=all; try the new
    ++# name first, as scripts/Makefile.autofdo does.
    ++for opt in -function-splitting=all -split-machine-functions; do
    ++	"$THIN_LD" -r "-plugin-opt=$opt" "$workdir/probe.o" \
    ++		-o "$workdir/probe.elf" 2>/dev/null && THIN_SPLIT="$opt" && break
    ++done
    ++[ -n "${THIN_SPLIT:-}" ] ||
    ++	probe_skip "$THIN_LD takes neither name of the machine function splitting option"
     +
    -+build_thinlto()		# $1 output object, $2 extra flags
    ++build_thinlto()		# $1 output object, $2... extra flags
     +{
    -+	local t
    ++	local out="$1" t
    ++	shift
    ++
    ++	# As in build_one(): a fresh object needs its checksums taken again.
    ++	rm -f "$workdir/.checksummed"
    ++
     +	for t in "" -DTU_B; do
     +		$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS \
     +			-gline-tables-only -fsplit-machine-functions \
     +			-fprofile-sample-use="$workdir/sample.prof" -fprofile-sample-accurate \
    -+			$2 $t -c "$FIXTURES_DIR/thinlto_cold.c" \
    ++			"$@" $t -c "$FIXTURES_DIR/thinlto_cold.c" \
     +			-o "$workdir/tu$t.o" 2>/dev/null || return 1
     +	done
     +	"$THIN_LD" -r --lto-sample-profile="$workdir/sample.prof" \
    -+		-plugin-opt=-split-machine-functions \
    -+		"$workdir/tu.o" "$workdir/tu-DTU_B.o" -o "$1" 2>/dev/null || return 1
    -+	record_mcount "$1"
    ++		"-plugin-opt=$THIN_SPLIT" \
    ++		"$workdir/tu.o" "$workdir/tu-DTU_B.o" -o "$out" 2>/dev/null || return 1
    ++	record_mcount "$out"
     +}
     +
    -+build_thinlto "$workdir/orig.o" "" ||
    -+	probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
    -+build_thinlto "$workdir/patched.o" -DPATCHED ||
    -+	probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
    ++# helper_sym <object> <suffix regex>: the helper symbol with that suffix
    ++helper_sym() { in_symbols "$1" | awk -v re="^helper$2\$" '$NF ~ re { print $NF }'; }
     +
    -+# The premise: helper() was promoted and split in both objects, its hash
    -+# differs between them, and the cold part is untyped.  A cold part typed as a
    -+# function is demangled anyway and tests nothing here.
    -+cold_sym() { in_symbols "$1" | awk '$NF ~ /^helper\.llvm\.[0-9]+\.cold$/ { print $4, $NF }'; }
    -+orig_cold="$(cold_sym orig.o)"
    -+new_cold="$(cold_sym patched.o)"
    ++# check <variant flags>: build the pair and name helper()'s parts in it
    ++check()
    ++{
    ++	cleanup
    ++	setup
     +
    -+[ -n "$orig_cold" ] && [ -n "$new_cold" ] ||
    -+	probe_skip "$THIN_CC did not split the promoted helper into a .cold part"
    -+[ "${orig_cold%% *}" = NOTYPE ] ||
    -+	probe_skip "$THIN_CC types the cold part as ${orig_cold%% *}"
    -+[ "$orig_cold" != "$new_cold" ] ||
    ++	cat > "$workdir/sample.prof" <<-EOF
    ++	helper:1000:1000
    ++	bump:1000:1000
    ++	target:1000:1000
    ++	other_entry:1000:1000
    ++	EOF
    ++
    ++	build_thinlto "$workdir/orig.o" "$@" ||
    ++		probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
    ++	build_thinlto "$workdir/patched.o" "$@" -DPATCHED ||
    ++		probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
    ++
    ++	orig_cold="$(helper_sym orig.o '([.]llvm[.][0-9]+)?[.]cold')"
    ++	patched_cold="$(helper_sym patched.o '[.]llvm[.][0-9]+[.]cold')"
    ++	patched_helper="$(helper_sym patched.o '[.]llvm[.][0-9]+')"
    ++
    ++	[ -n "$orig_cold" ] ||
    ++		probe_skip "$THIN_CC did not split helper() in orig.o"
    ++	[ -n "$patched_helper" ] ||
    ++		fail "helper() was not promoted in patched.o; the fixture tests nothing"
    ++}
    ++
    ++orig_promoted() { [ "${orig_cold#helper.llvm.}" != "$orig_cold" ]; }
    ++
    ++no_correlation_warning()
    ++{
    ++	diff_log | grep -q 'no correlation' &&
    ++		fail "$(diff_log | grep 'no correlation' | head -1)"
    ++	return 0
    ++}
    ++
    ++# The changed helper() is listed for patching and not taken for a new function.
    ++helper_patched()
    ++{
    ++	assert_reloc_sym .init.klp_funcs "$patched_helper"
    ++	diff_log | grep -q 'new function: helper' &&
    ++		fail "$(diff_log | grep 'new function: helper' | head -1)"
    ++	return 0
    ++}
    ++
    ++# Only the hash moved: neither part of helper() is cloned, and the cold part
    ++# finds its twin.
    ++check
    ++orig_promoted ||
    ++	fail "helper() was not promoted in orig.o; the fixture tests nothing"
    ++[ -n "$patched_cold" ] ||
    ++	probe_skip "$THIN_CC did not split helper() in patched.o"
    ++[ "${orig_cold%.cold}" != "${patched_cold%.cold}" ] ||
     +	probe_skip "$THIN_CC gave the same ThinLTO hash for both builds"
    -+
     +run_diff
    -+
     +# With the profile, target() may sit in .text.hot.target.
     +out_sections | grep -qE '[[:space:]]\.text\.(hot\.)?target[[:space:]]' ||
     +	fail "target was not cloned"
    -+
    -+# Neither part of helper() changed, so neither is cloned, and the cold part
    -+# found its twin.
     +out_sections | grep -q 'helper\.llvm\.' &&
     +	fail "helper was cloned: $(diff_log | grep helper | head -2)"
    -+diff_log | grep -q 'no correlation' &&
    -+	fail "$(diff_log | grep 'no correlation' | head -1)"
    ++no_correlation_warning
     +
    -+pass "ThinLTO-promoted .cold part correlated across differing hashes"
    ++# helper() changed and lost its cold part.
    ++check -DUNSPLIT
    ++orig_promoted ||
    ++	fail "helper() was not promoted in orig.o; the fixture tests nothing"
    ++[ -z "$patched_cold" ] ||
    ++	fail "helper() is still split in patched.o; the fixture tests nothing"
    ++run_diff
    ++helper_patched
    ++
    ++# helper() changed and was promoted only in the patched build.  Both parts
    ++# find their twins.
    ++check -DLATE_PROMOTE -DCHANGE_HELPER
    ++orig_promoted &&
    ++	fail "helper() was promoted in orig.o; the fixture tests nothing"
    ++[ -n "$patched_cold" ] ||
    ++	probe_skip "$THIN_CC did not split helper() in patched.o"
    ++run_diff
    ++helper_patched
    ++no_correlation_warning
    ++
    ++pass "ThinLTO-promoted function and its .cold part correlated"

base-commit: b99a5337da3c847db216476d645b69acd714c3ba
-- 
2.54.0

