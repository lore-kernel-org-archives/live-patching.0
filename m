Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363212;
	b=s+d/D4G1jhk6LZjYX8MH8O+2n4BkJoutcEEx4QKAoRpIM8n7Foz1WXSb9AHeRHWKx8mK
	 ZD41MRn2Ic0acgmX62jqjAJpHEnjC5BmgEQvRR7KrxAxiSwYUdamncb6H7wTiWU9fLEaj
	 g9LwMTyhjRgVqHveB6GcSjD5RAFPvwyVw8vQGJueuQzlby4d6qBJUfc7+5C8lXyGccRRm
	 JUwCZYVatm/vdWKm9lu2LHOysei+bmEMBbGPYnQ6Q+f5mIYy0dV8mNoYEh4Y4Rva1wMZj
	 /+bjbpl9eDCjo4foSXPrbe6gNffwYIIWeOsWMbElm3H1O/XOMtwwkV1y4BIYlk6+Xvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363212;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vw2EiEH4Rv3c7rszyzeshisNcITYYVEjQoskHDzMvHI=;
	b=E3clFzmFKsuLQbvFFpbTu5UNE6S0rfp8pQaA3YPsyeYR2d3zdrqXPfJFRfKkYYayp2ca
	 HaXZqJvTMYngEiU9COE2kHlecb4Lv7EROEtpIz4O3QUlYqkDRxNIK0ujIo4QWgcnEuurc
	 CIgSGx0pJdVXDxYxr5SKRJ0B+3D3Ti6I2xSsOUstoXzltxyDjY3l6e17q4B2rmkf1fz2N
	 5a/Go1EXdReQQQ1vNr5Mq++HlIIkGcFceKNggVg1IJs7Ho3ob642AllfG+04JFieQvvMj
	 sKX+u4afAaAd/zn44VDA+Y8A9aDGe2PVvWhRKaA3Jl3LpjY4lVEOEmi4gezQqLTOuZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIYGn+kj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BECA8606A337
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LIYGn+kj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60E21F0156B;
	Tue, 15 Dec 2026 19:33:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363212;
	bh=Vw2EiEH4Rv3c7rszyzeshisNcITYYVEjQoskHDzMvHI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LIYGn+kjNle3tfRiBj6sSitczKLKizLPTmzj3DN91Rtq5g9v/9GWCqUDfV+YN+fJL
	 zOg3KZKYKYr46HpjmejvB5f1eUpdGQb9M9rEApwRoYs0Yaasat64xuAXJNOpiAxuvD
	 LWL6ZQnlBNBTv/UAuOsef+Qr1U0tmEQGEtUJu44UaODcONh7bHOk0C1ABHNlsRxU4u
	 ObbgcOOFJFS5ccvXpsTeQUa+48jP6CO20+6OYa0pywHEIVQjASBoXUVMU9OWuKn5pt
	 UoYSqR3ZldcmqxJxLDdunfrG1R80N/dGz47pzAY/6jegB2q+vxUU6/H+VVS5pdVXlr
	 QuqR2DZ08kYxg==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id 4293B1980047;
	Tue, 15 Dec 2026 14:33:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Tue, 15 Dec 2026 14:33:30 -0500
X-ME-Sender: <xms:CJYha9XbzEW65xgWqcVUyUZzgWUmAfv1fUTxM1_vi0VFhfgt9XMpcQ>
    <xme:CJYha6RDwTGuLY1gBBnJ66MyESXEqvJPRM_qrR-QOOF05qJBG0WVqWjn0LyCzi0Wp
    9BbqVswcHT27G74AcGEL63O_mn2VWvlN-DXTxNkzZoktAnvraEY2Vh9>
X-ME-Received: <xmr:CJYha9QHLd-S2TNEJLDGC6nNC3VI24mWGeyBqQQ85qX2_ljEVg3og-vmrg>
X-ME-Proxy-Cause: dmFkZTGacPaL8m4wx82fIFhYwgeW5SKx4RO9Jv3JND0CxJTlZLGH3dtV50W3EVXOil6hMR
    UdpV6KxwngJe7i/YXdiKsraQVHwie0sBS4q11pc04uEXq+GH8keGb4IKffCLwK++7e2OyL
    kDAdpoXX4kQ8RldKAc1QVuV5JkJvtivbGGL8+UFKXhN1A03avUxOSGY04IXAd1xx4hwyyK
    2J5oFezRDSDxevla+YpvoOHplv1WlefF3dRmCH7FBa2L8X+UPHRNfzMBVaRqPSVTf1dRNF
    ev4ubOGtulJubia2LAwn5K1UtIYlTi4U1HjlD7NzdCHr7OvaeUJ/BtlV2AOBZPSMVV0CWw
    TKlP7rRx1cn8Z7awRoF3W2AMsJBqP8we25MU9OOFXlL0FxZ6VW03TtKBCMPrfEJyRoRZ+h
    m4sIFdHu+/iV7l8T5Bpc8TvIF2NIHtRETJmCKBVguXKgZ+puGOtDcbGwNeZlBf5hH0W4ga
    Okd3Z01WbIs9FrfQlNnPZy1LtALr0BQ1axoGRuETXZFT3RSJcJpWrFx4100kyCedTqTVBo
    G43uVft9U/l9bnX8QmplWqh5nUJ1AMWoQE1hLzSOMKWtU+UfnsOHfysZogj1+/2pGcfkdN
    7tVuGKqG3iY8tvIeU6IeCHXGOVRLJreqVNIymZKx6B7GjOnDPMb7Dpn6DJGA
X-ME-Proxy: <xmx:CJYha6fAaig6Ui7ujAACxT8VZgmpHfIGGfjfBtJzLmZjLZ4V6qzeqQ>
    <xmx:CJYha7de9VGT92senqL1kJ0OVyUmoUowZF1_N9MYl6FkncW954tAHQ>
    <xmx:CJYha2YFxouoq8mnBKcLrjL8-O8UfZLllaksa0aSjhYHsufSjjVPCg>
    <xmx:CJYha354nPkWJAQThQdfgWZByMbDeNtHsS53Z7a0zg9D9A51-4raaw>
    <xmx:CJYha8fAJtIO-5iYxwqnsqxV2I1Ul5F2IhLArz-BeIp001xbeq2v2ibx>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 14:33:28 -0500 (EST)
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
Subject: [PATCH v2 3/3] objtool/klp: Add test for ThinLTO-promoted .cold subfunctions
Date: Tue, 15 Dec 2026 11:33:12 -0800
Message-ID: <20261215193314.676198-4-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215193314.676198-1-kas@kernel.org>
References: <20261215193314.676198-1-kas@kernel.org>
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

Test a ThinLTO-promoted function that clang split into a hot part and a
cold subfunction, in three cases:

- Only the translation unit's hash moved.  Neither part is cloned, and
  the cold subfunction correlates.
- The function changed and is no longer split in the patched build.  It
  is listed for patching.
- The function changed and is promoted only in the patched build.  It is
  listed for patching, and the cold subfunction correlates.

Clang splits the fixture only with a profile, so the test passes a
sample profile and machine function splitting to the compiler and to
the link, as an AutoFDO build does.

Verified that the first and third cases fail without "objtool/klp:
Demangle Clang .cold subfunction names".  The second and third fail
without "objtool/klp: Keep what follows the .llvm suffix in
demangle_name()".  The whole suite passes with gcc and clang.

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 .../tests/generic/fixtures/thinlto_cold.c     |  73 +++++++++
 .../tests/generic/test-thinlto-cold.sh        | 151 ++++++++++++++++++
 2 files changed, 224 insertions(+)
 create mode 100644 tools/objtool/tests/generic/fixtures/thinlto_cold.c
 create mode 100755 tools/objtool/tests/generic/test-thinlto-cold.sh

diff --git a/tools/objtool/tests/generic/fixtures/thinlto_cold.c b/tools/objtool/tests/generic/fixtures/thinlto_cold.c
new file mode 100644
index 000000000000..21efd2de3348
--- /dev/null
+++ b/tools/objtool/tests/generic/fixtures/thinlto_cold.c
@@ -0,0 +1,73 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Two translation units (TU_B selects the second) linked with ThinLTO.
+ * Importing bump() promotes the file-local helper(), renaming it
+ * helper.llvm.<hash>.  The test splits helper() so its slow path lands in
+ * helper.llvm.<hash>.cold.  The hash is content derived, so changing target()
+ * alone changes it for both.
+ *
+ * Variants, each changing helper() in the patched build:
+ *
+ *   UNSPLIT        the slow path goes away, so helper() is no longer split
+ *   LATE_PROMOTE   only the patched TU_B imports bump(), so only the patched
+ *                  helper() is promoted
+ *   CHANGE_HELPER  the fast path changes, so helper() stays split
+ */
+
+#ifdef TU_B
+
+extern int bump(int x);
+
+int other_entry(int x)
+{
+#if !defined(PATCHED) && defined(LATE_PROMOTE)
+	return x;
+#else
+	return bump(x) + bump(x + 1);
+#endif
+}
+
+#else
+
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) = "\0name=vmlinux";
+
+static int counter;
+
+static void __attribute__((cold, noinline)) slow_path(int x)
+{
+	__asm__ volatile("" :: "r"(x));
+}
+
+static int __attribute__((noinline)) helper(int x)
+{
+#if defined(PATCHED) && defined(UNSPLIT)
+	return counter + x + 1;
+#else
+	if (__builtin_expect(x < 0, 0)) {
+		slow_path(x);
+		counter += 3;
+	}
+#if defined(PATCHED) && defined(CHANGE_HELPER)
+	return counter + x + 5;
+#else
+	return counter + x;
+#endif
+#endif
+}
+
+int bump(int x)
+{
+	return helper(x);
+}
+
+int target(int x)
+{
+#ifdef PATCHED
+	return helper(x) + 2;
+#else
+	return helper(x) + 1;
+#endif
+}
+
+#endif
diff --git a/tools/objtool/tests/generic/test-thinlto-cold.sh b/tools/objtool/tests/generic/test-thinlto-cold.sh
new file mode 100755
index 000000000000..34ed1b08d242
--- /dev/null
+++ b/tools/objtool/tests/generic/test-thinlto-cold.sh
@@ -0,0 +1,151 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# The cold part of a ThinLTO-promoted function must keep a name of its own,
+# with no hash in it, so that both parts correlate.
+#
+# Clang splits helper() into helper.llvm.<hash> and helper.llvm.<hash>.cold
+# and, unlike gcc, does not type the cold part as a function.  Three cases:
+#
+#   - Only the TU's hash moved.  If the cold part's demangled name keeps the
+#     hash, the parent's checksum changes and the cold part looks new.  The
+#     livepatch then carries functions the patch never touched, and if one of
+#     them is notrace, klp diff rejects it.
+#
+#   - helper() changed and is no longer split, or changed and is promoted only
+#     in the patched build.  If the cold part demangles to its parent's name,
+#     the parent pairs with the cold part or with nothing, and is reported as
+#     new.  It gets no klp_funcs entry and is silently not patched.
+#
+# -fsplit-machine-functions and the sample profile stand in for
+# CONFIG_AUTOFDO_CLANG with CONFIG_LTO_CLANG_THIN; scripts/Makefile.autofdo
+# passes them to the compiler and to the link.  -fprofile-sample-accurate is
+# the fixture's own: with it, code the profile has no samples for is cold, so
+# a profile of entry counts alone splits helper().  A profile with line
+# offsets would tie the test to the fixture's layout.
+
+. "$(dirname "$0")/../lib.sh"
+
+setup
+clang_only "ThinLTO requires clang"
+
+find_thinlto_toolchain ||
+	probe_skip "no matching clang/lld pair for a ThinLTO link; set THIN_LD to one"
+
+# lld renamed -split-machine-functions to -function-splitting=all; try the new
+# name first, as scripts/Makefile.autofdo does.
+for opt in -function-splitting=all -split-machine-functions; do
+	"$THIN_LD" -r "-plugin-opt=$opt" "$workdir/probe.o" \
+		-o "$workdir/probe.elf" 2>/dev/null && THIN_SPLIT="$opt" && break
+done
+[ -n "${THIN_SPLIT:-}" ] ||
+	probe_skip "$THIN_LD takes neither name of the machine function splitting option"
+
+build_thinlto()		# $1 output object, $2... extra flags
+{
+	local out="$1" t
+	shift
+
+	# As in build_one(): a fresh object needs its checksums taken again.
+	rm -f "$workdir/.checksummed"
+
+	for t in "" -DTU_B; do
+		$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS \
+			-gline-tables-only -fsplit-machine-functions \
+			-fprofile-sample-use="$workdir/sample.prof" -fprofile-sample-accurate \
+			"$@" $t -c "$FIXTURES_DIR/thinlto_cold.c" \
+			-o "$workdir/tu$t.o" 2>/dev/null || return 1
+	done
+	"$THIN_LD" -r --lto-sample-profile="$workdir/sample.prof" \
+		"-plugin-opt=$THIN_SPLIT" \
+		"$workdir/tu.o" "$workdir/tu-DTU_B.o" -o "$out" 2>/dev/null || return 1
+	record_mcount "$out"
+}
+
+# helper_sym <object> <suffix regex>: the helper symbol with that suffix
+helper_sym() { in_symbols "$1" | awk -v re="^helper$2\$" '$NF ~ re { print $NF }'; }
+
+# check <variant flags>: build the pair and name helper()'s parts in it
+check()
+{
+	cleanup
+	setup
+
+	cat > "$workdir/sample.prof" <<-EOF
+	helper:1000:1000
+	bump:1000:1000
+	target:1000:1000
+	other_entry:1000:1000
+	EOF
+
+	build_thinlto "$workdir/orig.o" "$@" ||
+		probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
+	build_thinlto "$workdir/patched.o" "$@" -DPATCHED ||
+		probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
+
+	orig_cold="$(helper_sym orig.o '([.]llvm[.][0-9]+)?[.]cold')"
+	patched_cold="$(helper_sym patched.o '[.]llvm[.][0-9]+[.]cold')"
+	patched_helper="$(helper_sym patched.o '[.]llvm[.][0-9]+')"
+
+	[ -n "$orig_cold" ] ||
+		probe_skip "$THIN_CC did not split helper() in orig.o"
+	[ -n "$patched_helper" ] ||
+		fail "helper() was not promoted in patched.o; the fixture tests nothing"
+}
+
+orig_promoted() { [ "${orig_cold#helper.llvm.}" != "$orig_cold" ]; }
+
+no_correlation_warning()
+{
+	diff_log | grep -q 'no correlation' &&
+		fail "$(diff_log | grep 'no correlation' | head -1)"
+	return 0
+}
+
+# The changed helper() is listed for patching and not taken for a new function.
+helper_patched()
+{
+	assert_reloc_sym .init.klp_funcs "$patched_helper"
+	diff_log | grep -q 'new function: helper' &&
+		fail "$(diff_log | grep 'new function: helper' | head -1)"
+	return 0
+}
+
+# Only the hash moved: neither part of helper() is cloned, and the cold part
+# finds its twin.
+check
+orig_promoted ||
+	fail "helper() was not promoted in orig.o; the fixture tests nothing"
+[ -n "$patched_cold" ] ||
+	probe_skip "$THIN_CC did not split helper() in patched.o"
+[ "${orig_cold%.cold}" != "${patched_cold%.cold}" ] ||
+	probe_skip "$THIN_CC gave the same ThinLTO hash for both builds"
+run_diff
+# With the profile, target() may sit in .text.hot.target.
+out_sections | grep -qE '[[:space:]]\.text\.(hot\.)?target[[:space:]]' ||
+	fail "target was not cloned"
+out_sections | grep -q 'helper\.llvm\.' &&
+	fail "helper was cloned: $(diff_log | grep helper | head -2)"
+no_correlation_warning
+
+# helper() changed and lost its cold part.
+check -DUNSPLIT
+orig_promoted ||
+	fail "helper() was not promoted in orig.o; the fixture tests nothing"
+[ -z "$patched_cold" ] ||
+	fail "helper() is still split in patched.o; the fixture tests nothing"
+run_diff
+helper_patched
+
+# helper() changed and was promoted only in the patched build.  Both parts
+# find their twins.
+check -DLATE_PROMOTE -DCHANGE_HELPER
+orig_promoted &&
+	fail "helper() was promoted in orig.o; the fixture tests nothing"
+[ -n "$patched_cold" ] ||
+	probe_skip "$THIN_CC did not split helper() in patched.o"
+run_diff
+helper_patched
+no_correlation_warning
+
+pass "ThinLTO-promoted function and its .cold part correlated"
-- 
2.54.0

