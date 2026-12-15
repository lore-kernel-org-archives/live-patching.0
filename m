Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344542;
	b=x1Pwjr1sctWjwN1Shfg9wt7AKAF2+F6oIQKYTwMj5vAfs+GELE+f407+PtRHWsqRni6u
	 cRMJ+EmwMYaaJngZVPqITaOi6k9sliotfs3hrsG27mRHXEQjUA4rAgTtTOkLz1gFdEB1u
	 k5hDPGTEqgAhrb8vAv9yACTBvSYgV63DU/sk+lKx5sY8mIKf7gR0Ovbaq7jhZZXs32mPW
	 mrVQv75BCyYwclr64ciLV+7/EnluOzmEUtvNKB+0ts8imJ/u7U3E/chpYtVG2FULeeSeu
	 ZRxCDWN+8t/aROT3V7jyzBJx9OdvjUVnF6QUg0z4YWqgWen58ASlTfmnhqRW9FMuyRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344542;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XS8OrCDC9S50YtAEGea/iCPtRR9+ksj3LUwxmJDpN+0=;
	b=hmn0c6QA81Ju3DIeqquEf3TBKBpilnIOkrCHugmHFftEz1Uj031olfuObzKRYiiCGL6M
	 IDGq1OA+r8it5o1f2PK/WiogmhATBb1K5cM630+y+hlLM5Oe/jZU6TnDyh97NY1gwP1jd
	 RcCTNlr0qHkZgOgxGgQH2IqhKM9u3bLqG85vvVwB6AMP46tKoFB7DFIKXqdkWlakDAO/S
	 q4sdILBEKvWPhlwy1q7Vj7IBeg5vBlIoG39RyHXdQhGwxzqmXMGiREDSwQR7EoX/L28Tb
	 jemoALVytyoZm368/4E42ozQjazIkg1skqV0JvGhY1l6tHA9cjGD03B1E+UoIAcipIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UYdNohKW;
	arc=none smtp.remote-ip=91.218.175.95
Received: from mta0.migadu.com (out-95.mta0.migadu.com [91.218.175.95])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8041F606A326
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8041F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UYdNohKW
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=BfHeJd1rNLz08OJ3PYt8kE5bGS6Xcln71Y9mb6sRkVk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344539; v=1; x=1797949339;
 b=UYdNohKWACbm2aVjfgeMMQBMyYG75PUFZq0R9mI5oKpdPBRbijZYVdcMfvoWcr65zxtF+qGl
 YOdf8BsYfDuxtahxnGjEHmN3KVgJm92gYIbI1rPoQiAiM2pxlwJM4ElaRWINU8Y/8+yaf8ySRv6
 U9h0HyhR56SGXlBaaWNPO6Pw=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4f59c8936c45c759;
	Tue, 15 Dec 2026 14:22:19 +0000
X-Mizu-Trace-ID: 4f59c8936c45c759
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	jpoimboe@kernel.org,
	peterz@infradead.org,
	jikos@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: kernel@xen0n.name,
	puranjay@kernel.org,
	rostedt@goodmis.org,
	ardb@kernel.org,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	yangtiezhu@loongson.cn,
	jiaxun.yang@flygoat.com,
	wangrui@loongson.cn,
	liukexin@kylinos.cn,
	guodongtai@kylinos.cn,
	xry111@xry111.site,
	wangyuli@aosc.io,
	loongarch@lists.linux.dev,
	live-patching@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 18/19] objtool/klp: Match LoongArch test fixtures to the kernel build
Date: Tue, 15 Dec 2026 06:19:15 -0800
Message-ID: <20261215141916.16384-19-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215141916.16384-1-dongtai.guo@linux.dev>
References: <20261215141916.16384-1-dongtai.guo@linux.dev>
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

On LoongArch, the generic fixture flags produce objects that differ
from those klp-build feeds to objtool.  Relaxation markers and pairs
of relocations for label differences can put multiple relocations at
the same offset.  The KLP checksum and clone paths handle these
differently, which can cause spurious checksum failures.

Use -mno-relax and -mthin-add-sub as in arch/loongarch/Makefile.
Probe the compiler and assembler forms of each option with -Werror
in klp_preflight() and keep the ones the toolchain accepts.

Data references also have to reach vmlinux from a livepatch module.
Use -fPIC and disable direct access to external data as klp-build
does to keep references to global data GOT-indirect.  For file-local
static data, a direct load or store can leave klp diff with an
instruction it cannot rewrite to access the GOT.

Build and load klp-build's GCC or LLVM plugin to give file-local
static data the extreme code model, allowing 64-bit PC-relative
addressing.  Fail preflight if the plugin cannot be built or loaded.
Keep these flags separate from FIXTURE_CFLAGS so tests that override
it still use the same addressing and relocation options.  The plugin
is built in a directory of its own, which run-tests.sh removes on exit
and a single test removes in cleanup().

Pass -fpatchable-function-entry=2 in FTRACE_CFLAGS so the compiler
records ftrace call sites in __patchable_function_entries.

Recognize LoongArch in the ELF header and map loongarch64 to the
kernel's SRCARCH so native runs need no explicit ARCH.

Co-developed-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: Kexin Liu <liukexin@kylinos.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/tests/lib.sh       | 134 ++++++++++++++++++++++++++++++-
 tools/objtool/tests/run-tests.sh |   3 +
 2 files changed, 134 insertions(+), 3 deletions(-)

diff --git a/tools/objtool/tests/lib.sh b/tools/objtool/tests/lib.sh
index d07eb07d1561..1fe4edaff79f 100644
--- a/tools/objtool/tests/lib.sh
+++ b/tools/objtool/tests/lib.sh
@@ -35,13 +35,98 @@ OBJCOPY="${OBJCOPY:-${CROSS_COMPILE}objcopy}"
 
 OBJTOOL="${OBJTOOL:-$TESTS_DIR/../objtool}"
 
+# build_data_model_plugin <dir>
+#
+# klp-build gives every file-local static variable on LoongArch the extreme
+# code model with a compiler plugin (see build_data_model_plugin() in
+# scripts/livepatch/klp-build): a livepatch module is loaded too far from
+# vmlinux for the normal code model to reach vmlinux static data, and a direct
+# load or store of it cannot be rewritten into a GOT access.  Build the same
+# plugin for $CC in <dir>, so that fixtures reach klp diff in the form a real
+# klp-build produces, and set KLP_TEST_PLUGIN_CFLAGS to the flag loading it.
+build_data_model_plugin()
+{
+	local dir="$1" src="$TESTS_DIR/../../../scripts/livepatch"
+	local cc name prefix= suffix= clangxx llvmconfig llvm_ver major plugin_dir
+
+	plugin_bail() { rm -rf "$dir"; bail "$@"; }
+
+	if $CC --version 2>/dev/null | head -1 | grep -q clang; then
+		# Find clang++ and llvm-config next to $CC, the way LLVM=
+		# names them: /path/to/bin/clang or clang-22.
+		cc="${CC%% *}"
+		name="${cc##*/}"
+		case "$cc" in */*) prefix="${cc%/*}/" ;; esac
+		case "$name" in clang-*) suffix="-${name#clang-}" ;; esac
+		clangxx="${prefix}clang++$suffix"
+		llvmconfig="${prefix}llvm-config$suffix"
+
+		for tool in "$clangxx" "$llvmconfig"; do
+			command -v "$tool" >/dev/null ||
+				plugin_bail "LoongArch tests need $tool to build" \
+					    "klp-build's LLVM pass plugin"
+		done
+
+		# The plugin resolves LLVM symbols from the clang which loads
+		# it, so it must be built for the same LLVM major.
+		major="$($CC -dM -E -x c /dev/null |
+			 sed -n 's/^#define __clang_major__ //p')"
+		llvm_ver="$("$llvmconfig" --version)"
+		[ "${llvm_ver%%.*}" = "$major" ] ||
+			plugin_bail "$llvmconfig is LLVM $llvm_ver but $CC is" \
+				    "Clang $major; put matching tools first in PATH"
+
+		# shellcheck disable=SC2046
+		"$clangxx" $("$llvmconfig" --cxxflags) -fPIC -shared \
+			-o "$dir/plugin.so" "$src/loongarch_model_extreme_pass.cpp" \
+			2>"$dir/build.log" ||
+			plugin_bail "cannot build the LLVM pass plugin:" \
+				    "$(tail -1 "$dir/build.log")"
+		KLP_TEST_PLUGIN_CFLAGS="-fpass-plugin=$dir/plugin.so"
+	else
+		plugin_dir="$($CC -print-file-name=plugin)"
+		[ -e "$plugin_dir/include/plugin-version.h" ] ||
+			plugin_bail "LoongArch tests need the GCC plugin headers" \
+				    "for $CC (gcc-<version>-plugin-dev or" \
+				    "gcc-plugin-devel)"
+
+		# The flags klp-build uses, from scripts/gcc-plugins/Makefile.
+		${HOSTCXX:-g++} -fPIC -shared -fno-rtti -fno-exceptions \
+			-fasynchronous-unwind-tables -Wno-narrowing \
+			-Wno-unused-variable -Wno-format-diag \
+			'-DPLUGIN_VERSION="klp-tests"' \
+			-I "$plugin_dir/include" -I "$src/../gcc-plugins" \
+			-o "$dir/plugin.so" "$src/loongarch_model_extreme_plugin.c" \
+			2>"$dir/build.log" ||
+			plugin_bail "cannot build the GCC plugin:" \
+				    "$(tail -1 "$dir/build.log")"
+		KLP_TEST_PLUGIN_CFLAGS="-fplugin=$dir/plugin.so"
+	fi
+
+	echo 'int probe(void) { return 0; }' > "$dir/probe.c"
+	$CC $KLP_TEST_PLUGIN_CFLAGS -c "$dir/probe.c" -o "$dir/probe.o" \
+		2>"$dir/build.log" ||
+		plugin_bail "$CC cannot load the plugin it was built for:" \
+			    "$(tail -1 "$dir/build.log")"
+}
+
+# remove_plugin_dir
+#
+# The plugin outlives preflight, so whoever ran preflight removes it on the way
+# out: run-tests.sh at the end of the run, or a test run on its own.
+remove_plugin_dir()
+{
+	[ "${KLP_TEST_PLUGIN_OWNER:-}" = "$$" ] || return 0
+	rm -rf "${KLP_TEST_PLUGIN_DIR:?}"
+}
+
 # klp_preflight
 #
 # Check the environment once, before any test runs, and report what was found.
 #
 klp_preflight()
 {
-	local tmp tool cc_version arch host cc_arch mcount=
+	local tmp tool cc_version arch host cc_arch flag mcount= plugin=
 
 	bail() { echo "Bail out! $*" >&2; exit 1; }
 
@@ -97,6 +182,7 @@ klp_preflight()
 	case "$($READELF -hW "$tmp/probe.o" | sed -n 's/.*Machine: *//p')" in
 	*X86-64*|*Intel*80386*)	cc_arch=x86 ;;
 	*AArch64*)		cc_arch=arm64 ;;
+	*LoongArch*)		cc_arch=loongarch ;;
 	*)			cc_arch= ;;
 	esac
 
@@ -109,21 +195,53 @@ klp_preflight()
 			mcount=objtool
 		fi
 	fi
-	rm -rf "$tmp"
 
 	# Normalize to the kernel's SRCARCH.
 	case "${ARCH:-$(uname -m)}" in
 	x86_64|i?86)	arch=x86 ;;
 	aarch64*)	arch=arm64 ;;
+	loongarch*)	arch=loongarch ;;
 	*)		arch="${ARCH:-$(uname -m)}" ;;
 	esac
 
 	case "$(uname -m)" in
 	x86_64|i?86)	host=x86 ;;
 	aarch64*)	host=arm64 ;;
+	loongarch*)	host=loongarch ;;
 	*)		host="$(uname -m)" ;;
 	esac
 
+	KLP_TEST_ARCH_CFLAGS=
+	KLP_TEST_PLUGIN_DIR=
+	KLP_TEST_PLUGIN_CFLAGS=
+	case "$arch" in
+	loongarch)
+		# From arch/loongarch/Makefile, each behind cc-option, and from
+		# klp-build, which keeps symbol references GOT-indirect: gcc
+		# and clang each take one of the last two.
+		for flag in -mno-relax -Wa,-mno-relax \
+			    -mthin-add-sub -Wa,-mthin-add-sub \
+			    -mno-direct-extern-access \
+			    -fno-direct-access-external-data; do
+			$CC -Werror $flag -c "$tmp/probe.c" \
+				-o "$tmp/flag-probe.o" 2>/dev/null || continue
+			KLP_TEST_ARCH_CFLAGS="$KLP_TEST_ARCH_CFLAGS $flag"
+		done
+		KLP_TEST_ARCH_CFLAGS="$KLP_TEST_ARCH_CFLAGS -fPIC"
+		;;
+	esac
+
+	rm -rf "$tmp"
+
+	if [ "$arch" = loongarch ]; then
+		KLP_TEST_PLUGIN_DIR="$(mktemp -d "${TMPDIR:-/tmp}/klp-plugin.XXXXXXXX")" ||
+			bail "mktemp failed"
+		KLP_TEST_PLUGIN_OWNER=$$
+		build_data_model_plugin "$KLP_TEST_PLUGIN_DIR"
+		KLP_TEST_ARCH_CFLAGS="$KLP_TEST_ARCH_CFLAGS $KLP_TEST_PLUGIN_CFLAGS"
+		plugin="${KLP_TEST_PLUGIN_CFLAGS%%=*}"
+	fi
+
 	[ -z "$cc_arch" ] || [ "$cc_arch" = "$arch" ] ||
 		bail "ARCH says $arch but '$CC' builds $cc_arch objects;" \
 		     "the $arch tests would run against the wrong architecture"
@@ -132,6 +250,7 @@ klp_preflight()
 	KLP_TEST_MCOUNT="$mcount"
 	KLP_TEST_PREFLIGHT=done
 	export OBJTOOL CC KLP_TEST_ARCH KLP_TEST_MCOUNT KLP_TEST_PREFLIGHT
+	export KLP_TEST_ARCH_CFLAGS KLP_TEST_PLUGIN_DIR KLP_TEST_PLUGIN_OWNER
 
 	cc_version="$($CC --version 2>/dev/null | head -1)"
 	cat <<EOF
@@ -140,6 +259,7 @@ klp_preflight()
 #   compiler  $cc_version
 #   arch      $KLP_TEST_ARCH$([ "$arch" = "$host" ] || echo "  (host $host, cross)")
 #   mcount    ${KLP_TEST_MCOUNT:-n/a}
+#   plugin    ${plugin:-n/a}$([ -z "$plugin" ] || echo "  (klp-build's data model plugin)")
 #   tmpdir    ${TMPDIR:-/tmp}  (each test builds in a fresh directory here)
 EOF
 }
@@ -165,6 +285,8 @@ EOF
 FIXTURE_CFLAGS="-O2 -ffunction-sections -fdata-sections -fno-common \
 		-fno-asynchronous-unwind-tables"
 
+KLP_TEST_ARCH_CFLAGS="${KLP_TEST_ARCH_CFLAGS:-}"
+
 # Build with ftrace, which livepatch depends on.  Objects not built with
 # build_one() need FTRACE_CFLAGS and record_mcount() too.
 FTRACE_CFLAGS=
@@ -172,6 +294,9 @@ if [ "$KLP_TEST_ARCH" = x86 ]; then
 	FTRACE_CFLAGS="-pg -mfentry"
 	[ "$KLP_TEST_MCOUNT" = cc ] &&
 		FTRACE_CFLAGS="$FTRACE_CFLAGS -mrecord-mcount -mnop-mcount"
+elif [ "$KLP_TEST_ARCH" = loongarch ]; then
+	# CC_FLAGS_FTRACE in arch/loongarch/Makefile
+	FTRACE_CFLAGS="-fpatchable-function-entry=2"
 fi
 FIXTURE_CFLAGS="$FIXTURE_CFLAGS $FTRACE_CFLAGS"
 
@@ -240,6 +365,8 @@ xpass()
 # of the segments still to come, so it goes.
 cleanup()
 {
+	[ "${1:-}" = exit ] && remove_plugin_dir
+
 	[ -n "$workdir" ] || return 0
 
 	# run-tests.sh exports KLP_TEST_KEEP, having validated it; a test run on
@@ -363,7 +490,8 @@ build_one()
 	# checksums in it, so anything built now needs that to happen again.
 	rm -f "$workdir/.checksummed"
 
-	$CC -c $FIXTURE_CFLAGS "$@" -o "$out" "$fixture" 2>"$workdir/cc.log" ||
+	$CC -c $FIXTURE_CFLAGS $KLP_TEST_ARCH_CFLAGS "$@" -o "$out" "$fixture" \
+		2>"$workdir/cc.log" ||
 		fail "$(basename "$fixture") does not build: $(tail -1 "$workdir/cc.log")"
 
 	record_mcount "$out"
diff --git a/tools/objtool/tests/run-tests.sh b/tools/objtool/tests/run-tests.sh
index c0762f532d2a..cf9b863e4bc0 100755
--- a/tools/objtool/tests/run-tests.sh
+++ b/tools/objtool/tests/run-tests.sh
@@ -77,6 +77,9 @@ echo "TAP version 13"
 # tests inherit the answers rather than working them out again.
 . ./lib.sh
 
+# preflight may have built a compiler plugin for the run; see lib.sh
+trap remove_plugin_dir EXIT
+
 dirs=( generic )
 [ -d "$KLP_TEST_ARCH" ] && dirs+=( "$KLP_TEST_ARCH" )
 
-- 
2.53.0

