Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277036;
	b=dAkfZd7VnTg7lhsDFtqYkHJEGVNyP/oOhhIGccZvEvlkbTIZoSwCGg+1R2CIZUdiGIyJ
	 69FHYIH224KlBlnSKR0R35g0IEdX0CbQAr0xOjHbBoWHy5/dzDAxUAEuqsGVczyGzAwOo
	 nR0WC+Bz3yFVXpdu9jZZ4kqJrDEuVQ3QsLUlE10f9sTbkYBHBCljrPyCcnfmzqmZUK3E2
	 ksscJxhZ/O6DNOYYmf01WBCMfgNxfXeYm4PCGZxgXnB3fuMPfzPXKcgRDIGt3gjFhLUgv
	 3YMsehF3VN9plS9oPwZMMyAhh6m8wRnfe6oWW9Ks32xdl3mgGvHTEL6cav5aKYyf3Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277036;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h/3sDsrKqepCo+kr9TJZ+E8dTQd6lh8d3vswBSLTr1w=;
	b=cyckUTs5/+d/3N9zhhSg2ZFM6jUg4SOoU91VfnXv50KOdjH75lQMHry2Y+ANZKse8grc
	 S2bq+p7LCkY3Tb4IAnQKCIYEn5/fQzRW8PYQWOrMqVIKXFuAGbn3dja6FriRNNsnX1lqC
	 wU1B7fww6dpyw9ZXGIetz9hjimVXDrK4Z2oXxrj0Yg12MejjbFirWUIz/au2bUiajIILd
	 AxTo2uHhnj5iStdoP27T7xMINhZJZ94UvM05WCuZxS33ML5m68yLEGkTaEzhSdXna0TcN
	 MBfXkTl2zimHIkUmySqHOJbY7Y0db2uZP7d4cavSmyn1U8JfFEANyzf9ZjseeCIoFcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0+It9Zu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F8B5606A31D;
	Mon, 14 Dec 2026 19:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0+It9Zu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63FDA1F0156A;
	Mon, 14 Dec 2026 19:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277036;
	bh=h/3sDsrKqepCo+kr9TJZ+E8dTQd6lh8d3vswBSLTr1w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I0+It9ZuVV93hA0go0JxM9dV7oUyikPcoMhE4rA2yU0xuxekPPECYvQ4k2iixFaJH
	 A1/KDmRms9w9J5w8Z0XH3nddbCRKglPv3C6DOtqVMnP3tRlnvkBcoc+fIcaO5a5cHV
	 ckubkhRdzReZ9FZeuao3/P8t28IW+a0G1RJI1R8kpwH9FCuJ6D+PVDZGunDzWvJeyT
	 KW0Cc8b/y5+3XiaAUZV2ptD2TrIMh+OXIno2ZRX3RL/HUW3e1tfzKFG7hgG4BW/hAi
	 4naYvkmon4s9Y2lH4b/Ov74NZjD+UCBEvc/UEvJSjHUCmmRFufiNNhFPK/64ApRtf1
	 51JV2XNCL0zYQ==
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfauth.ams.internal (Postfix) with ESMTP id D4FB4198003A;
	Mon, 14 Dec 2026 14:37:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 14 Dec 2026 14:37:13 -0500
X-ME-Sender: <xms:aEUga2Af5ZyObxJ9dbHZAlSFUXcM_yZ1yGbYYqQFc-ofV1to0k-mSw>
    <xme:aEUga9Pn6OG-eONwdZiXHtVw_mVW1tBH_im-0v3wC3LMJQ9yCrDVuX_3oeY3ooVhg
    Mj9RS9DaIWpEllqLNaEB_5fPwHbQCgsl6HQD3Z4czPKTEEp2bQIEjU>
X-ME-Received: <xmr:aEUga9cp5Jqn0t_HJMwXsrJzHpi7gtS7UIvQ-_gFKaYpODlx9WuswWalxQ>
X-ME-Proxy-Cause: dmFkZTFE9MY/l1j5vFjDHEFXyF5Dgu7Y3Wqlv5abeFe8sr4UKaoqNU+wPBjOipI4idEI6G
    hDGVReMxa3f0Ka0k8L7XrfVm5ZzplmXuTUw9EwD5HxdMkABhbtxqaxgn1+Rm6Vh/cGYGVH
    LgeKlf5G5DWV1QEMRmQmSX/FDTKPF5QG0qZYg4ip+UmuParc16N3S5YuvT1VG9NrRAks1w
    GrbjNsVzp0iOuHOhhgnDlpuvvExJRkQ6UEzoWjDqOOD2O8viZvTytvQPdRCB8XVSbb6F4R
    rMN2sZColPe77UUnY6MP/zdPMUBI97Gcwas9VbyrLF3UdXrqcgIAblLtqJcfUksWx7+MLv
    Um4TWYhrJQ3U4fl/GyXFL6O1GGszsnvdZslp07ZR7dnFIe7IorfU0xYnYn6MkpXC911LeJ
    w1KnfCdeKDGBp3reyurt4tiS1VDBNpt1kUn2CbzTystA1xa+TZiHbqJwpSHfywJovO+EV0
    ZPnH514464eJmOUZnsLWt1jbinmtd7eQj0vT/5oEX2y986b6KqZxkM8rM837pXkCEY6Cpe
    fDFzthog5hsB9lrhdaC/wGkymyVES/TDAmsVyt2HUp0bZHrML0c+z83KczkCPzMwnWeJIA
    BItgn9WjIJicYXFXKes3LqXRqhn8ovzhShGXHkQvD8D+nmCDV+jhfVAEfrVw
X-ME-Proxy: <xmx:aEUga-7ttpLVB6ukd6j52XB15qlN6v3Vl2RY54a2-_KPJPfdMWdWhQ>
    <xmx:aEUga_JvhlTuiib9Bn-CakeRM11MODk504pF7zP0_Zo4VwACvpvONw>
    <xmx:aEUga4VdaQVV79eAstD7YD6itO4jnWUCmrNZbITXxpFf6VzIf1psbQ>
    <xmx:aEUga7HX6KMPxgBi2_bHR2uwliZBw-uro_eL5zwpDyHquWOCmtuXlg>
    <xmx:aEUga34bN-_4-SXYdyyc67uQeLJDioga90quZkY4FoDI4LfL23VHrrPL>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 14:37:11 -0500 (EST)
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Song Liu <song@kernel.org>
Cc: "Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	kernel-team@meta.com
Subject: [PATCH 2/2] objtool/klp: Add test for ThinLTO-promoted .cold subfunctions
Date: Mon, 14 Dec 2026 11:37:00 -0800
Message-ID: <20261214193703.143922-3-kas@kernel.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261214193703.143922-1-kas@kernel.org>
References: <20261214193703.143922-1-kas@kernel.org>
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

Test that the cold subfunction of a ThinLTO-promoted function correlates
when only the translation unit's hash moved, and that neither it nor its
parent is cloned.

Clang splits the fixture only with a profile, so the test passes a
sample profile and -fsplit-machine-functions to the compiler and to the
link, as an AutoFDO build does.

Verified that the test fails without the fix in "objtool/klp: Demangle
Clang .cold subfunction names" and passes with it.  The whole suite
passes with gcc and clang.

Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 .../tests/generic/fixtures/thinlto_cold.c     | 54 ++++++++++++
 .../tests/generic/test-thinlto-cold.sh        | 83 +++++++++++++++++++
 2 files changed, 137 insertions(+)
 create mode 100644 tools/objtool/tests/generic/fixtures/thinlto_cold.c
 create mode 100755 tools/objtool/tests/generic/test-thinlto-cold.sh

diff --git a/tools/objtool/tests/generic/fixtures/thinlto_cold.c b/tools/objtool/tests/generic/fixtures/thinlto_cold.c
new file mode 100644
index 000000000000..82418360b6ba
--- /dev/null
+++ b/tools/objtool/tests/generic/fixtures/thinlto_cold.c
@@ -0,0 +1,54 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Two translation units (TU_B selects the second) linked with ThinLTO.
+ * Importing bump() promotes the file-local helper(), renaming it
+ * helper.llvm.<hash>.  The test splits helper() so its slow path lands in
+ * helper.llvm.<hash>.cold.  The hash is content derived, so changing target()
+ * alone changes it for both.
+ */
+
+#ifdef TU_B
+
+extern int bump(int x);
+
+int other_entry(int x)
+{
+	return bump(x) + bump(x + 1);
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
+	if (__builtin_expect(x < 0, 0)) {
+		slow_path(x);
+		counter += 3;
+	}
+	return counter + x;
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
index 000000000000..0560c37de237
--- /dev/null
+++ b/tools/objtool/tests/generic/test-thinlto-cold.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# A ThinLTO-promoted function which clang split into a hot part and a .cold
+# part must not show up as changed when only its translation unit's hash moved.
+#
+# Clang names the cold part helper.llvm.<hash>.cold and, unlike gcc, does not
+# type it as a function.  If its demangled name keeps the hash, any change to
+# the TU changes the checksum of its parent, and the cold part fails to
+# correlate and looks new.  The livepatch then carries functions the patch
+# never touched, and if one of them is notrace, klp diff rejects it.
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
+cat > "$workdir/sample.prof" <<EOF
+helper:1000:1000
+bump:1000:1000
+target:1000:1000
+other_entry:1000:1000
+EOF
+
+build_thinlto()		# $1 output object, $2 extra flags
+{
+	local t
+	for t in "" -DTU_B; do
+		$THIN_CC -flto=thin -O2 -ffunction-sections -fdata-sections $FTRACE_CFLAGS \
+			-gline-tables-only -fsplit-machine-functions \
+			-fprofile-sample-use="$workdir/sample.prof" -fprofile-sample-accurate \
+			$2 $t -c "$FIXTURES_DIR/thinlto_cold.c" \
+			-o "$workdir/tu$t.o" 2>/dev/null || return 1
+	done
+	"$THIN_LD" -r --lto-sample-profile="$workdir/sample.prof" \
+		-plugin-opt=-split-machine-functions \
+		"$workdir/tu.o" "$workdir/tu-DTU_B.o" -o "$1" 2>/dev/null || return 1
+	record_mcount "$1"
+}
+
+build_thinlto "$workdir/orig.o" "" ||
+	probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
+build_thinlto "$workdir/patched.o" -DPATCHED ||
+	probe_skip "ThinLTO build with a sample profile failed ($THIN_CC, $THIN_LD)"
+
+# The premise: helper() was promoted and split in both objects, its hash
+# differs between them, and the cold part is untyped.  A cold part typed as a
+# function is demangled anyway and tests nothing here.
+cold_sym() { in_symbols "$1" | awk '$NF ~ /^helper\.llvm\.[0-9]+\.cold$/ { print $4, $NF }'; }
+orig_cold="$(cold_sym orig.o)"
+new_cold="$(cold_sym patched.o)"
+
+[ -n "$orig_cold" ] && [ -n "$new_cold" ] ||
+	probe_skip "$THIN_CC did not split the promoted helper into a .cold part"
+[ "${orig_cold%% *}" = NOTYPE ] ||
+	probe_skip "$THIN_CC types the cold part as ${orig_cold%% *}"
+[ "$orig_cold" != "$new_cold" ] ||
+	probe_skip "$THIN_CC gave the same ThinLTO hash for both builds"
+
+run_diff
+
+# With the profile, target() may sit in .text.hot.target.
+out_sections | grep -qE '[[:space:]]\.text\.(hot\.)?target[[:space:]]' ||
+	fail "target was not cloned"
+
+# Neither part of helper() changed, so neither is cloned, and the cold part
+# found its twin.
+out_sections | grep -q 'helper\.llvm\.' &&
+	fail "helper was cloned: $(diff_log | grep helper | head -2)"
+diff_log | grep -q 'no correlation' &&
+	fail "$(diff_log | grep 'no correlation' | head -1)"
+
+pass "ThinLTO-promoted .cold part correlated across differing hashes"
-- 
2.54.0

