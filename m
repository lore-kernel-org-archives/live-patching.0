Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872693;
	b=K6wShK6gGJQfsIXQnxhOKpxxi0d/Y8hfsNf64fYVi1QQqp0qdE22mfHiRbRiR707FOL7
	 i+7fA0iS3bsAZ5Y7lqYZVNtnmXIxAD1Zk/urqQLDa66FBthkUS7yZU5v/8qqDEo+Ck468
	 pkIBoMPuHPh7HqWPr8fe6RnV2AfdLrsZlDkuzwgmxQi5WNLTNC6wCDOqPM4J6j8nL2JWm
	 EzDRlT/T6fnhlJG7hMVjDU3ty8RcwTXYWo+I8KBvrwu3oXZT8zxSfuI95JSUO/aDxdqgO
	 KPmkeMnDnfD7/Dw0gC1OaHDUBK/MvPN6sAOLbqRfYI2G37LHG36uav4mM9Z8JRGwLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C83P3o2UWO4v8NXDFjDMYzwy/CTx98cxg8tHaWlKrxU=;
	b=HW8GUMVCw7csuQYP3UO3/DrG3y2eKkcyoUVXW80+no0d1sKt5XLaYJXCxhtJqTiUxWh/
	 /Tdd8ruj7V8bmyvZWekEl9INNsXFdy/lKLZEDt68wC8dSCLLgvyGoMkI0/ohAQGw4QzPg
	 vGsIPEoYjEMtK0LEZ29dMgWfSl6ucLkpWrG3jyoQpcyOchxBW/YurUhTXdvUEzpKpKZ/G
	 GYqodCYBn3ATkqQybquu1ZC556GuB60x6RF74uisYSwJgWtvYo007ZvMv7c6Qz8isKStf
	 J5tcxs8FiYzOn4Wn6FlmOLckeuioEltpbA9FYPgUZuv3OEIPfYZNFjB0Hm+4w/gTPZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OVQfgskw;
	arc=none smtp.remote-ip=209.85.215.197
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8610606A689
	for <live-patching@vger.kernel.org>; Thu, 10 Dec 2026 03:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8610606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dylanbhatch.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OVQfgskw
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso939458a12.0
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 19:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796872692; x=1797477492; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C83P3o2UWO4v8NXDFjDMYzwy/CTx98cxg8tHaWlKrxU=;
        b=OVQfgskwcTDbg03vEST0dgP0P1Bu+OPELX2z5yDvWT1HJ4aSD2PnGf89KZoNHNnHBg
         ZEJT9zyDNy4d1q96PM1zjxBMcxh10UirP1G05wYBkNmmpYxdhAOWmp1iUMGW0EVQFc/d
         SSM3OerkcBpiZBCLL3AETNYebNt26Rp4LBZeyKm9mnWJbLVefcKOKAxVGpfqVISM4hj1
         KPMIw7UoOhmyzHXOGTS2aUVn2SuiZ34OHmINCMSH29TggeWekJi9l2IXkN0iAKWSU9SE
         HcUiCm3p8qsqu8tgpxX8OszD+6fprEVF9Y+1vLaKLJr6xqEdqQkxUrun5A3pxR0ImlQA
         rNSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796872692; x=1797477492;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C83P3o2UWO4v8NXDFjDMYzwy/CTx98cxg8tHaWlKrxU=;
        b=z8OdocJe5vg5tAmbHfGxYgCO5h7BVmVDpQ/Rz9spLaiRqIc04e7jwx6l1ry1bAZbwY
         eEevmYB7oM0K+uvXfMERlUfYaM5nUeDd3mnFnyheNJTIUDGYFDnontlSSIe5clRs61Qh
         aaP/FWrwnUrRH6CGWVcUC7WH40PrLADSq97OiHdlOoRQmWiT/DJJ7y860Dyg2qeMVPiC
         uO7md6EcbAY91t0H9zhvLF4mqgqG0qikm/7CVuE9i96q3/DhGUORFiYRCICy1do/2pRU
         4BBCt0jlle6AzY+yBcY+0DVsQYO15zvfJyDy6rNTfXJyiR2J1txqaEFXgwcOqNHUKR7G
         EFKg==
X-Forwarded-Encrypted: i=1; AL+hErHL3NtecCMvM7Td80GVGG1XArPvlBXytvTSES/yKXgmnJ4zwSuC6vsezEUWE5psYyO6PGG17AW8Vk6Y8QoN@vger.kernel.org
X-Gm-Message-State: AB4q+uHk9hu4kuZ6gaXqpwhz+6xXf55X2jNt3lTp+ZucVkW6YPH1iu6C
	OEdMidqwfKVuCUQdnXEFw9PyEQncZZng8Sjn7hXXqqnWaQZoYuyy5ZNOhtMr/8MmQzX5/88OSxM
	FHLqQzV0A7DtfU9foZKUwg9ZX+w==
X-Received: from pjbpc16.prod.google.com ([2002:a17:90b:3b90:b0:3b8:484f:eafd])
 (user=dylanbhatch job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4fd0:b0:3b0:9a1b:b708 with SMTP id 98e67ed59e1d1-3b86f39393dmr4674568a91.62.1796872691775;
 Wed, 09 Dec 2026 19:18:11 -0800 (PST)
Date: Thu, 10 Dec 2026 03:17:59 +0000
In-Reply-To: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210031759.1376541-1-dylanbhatch@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210031759.1376541-8-dylanbhatch@google.com>
Subject: [PATCH 7/7] objtool/klp: Add test for non-local/local sympos collisions
From: Dylan Hatch <dylanbhatch@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>
Cc: xur@google.com, live-patching@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Dylan Hatch <dylanbhatch@google.com>
Content-Type: text/plain; charset="UTF-8"

Add a unit test verifying sympos calculation when STB_GLOBAL or STB_WEAK
symbols collide in name with STB_LOCAL symbols across translation units.

Covers three paths:

  1. Linked vmlinux (default visibility), with section reordering so
     address order disagrees with symbol table order for both data and
     patched function symbols, testing both the non-local and local
     halves of the collision, STB_WEAK, cross-type FUNC/OBJECT collisions
     mirroring event_function, same-object EXPORT_SYMBOL_FOR_MODULES(),
     and unique globals staying at sympos 0.
  2. Linked vmlinux built with -fvisibility=hidden and linked with
     -shared -Bsymbolic -z notext (modeling CONFIG_LTO_CLANG_THIN and
     shared/symbolic vmlinux links where hidden globals and weaks are
     demoted to STB_LOCAL in vmlinux), verifying .klp.symid disambiguates
     localized non-locals and unique localized globals stay at sympos 0.
  3. Loadable module path (symbol table order), testing both non-local
     and local halves, patched global functions in .init.klp_funcs,
     same-object vs cross-module exports, and SHN_UNDEF and .init.*
     symbols not being counted as duplicates.

Signed-off-by: Dylan Hatch <dylanbhatch@google.com>
---
 .../generic/fixtures/sympos_global_local.c    | 114 ++++++
 .../tests/generic/test-sympos-global-local.sh | 341 ++++++++++++++++++
 2 files changed, 455 insertions(+)
 create mode 100644 tools/objtool/tests/generic/fixtures/sympos_global_local.c
 create mode 100755 tools/objtool/tests/generic/test-sympos-global-local.sh

diff --git a/tools/objtool/tests/generic/fixtures/sympos_global_local.c b/tools/objtool/tests/generic/fixtures/sympos_global_local.c
new file mode 100644
index 0000000000000..db8c0b107c8a3
--- /dev/null
+++ b/tools/objtool/tests/generic/fixtures/sympos_global_local.c
@@ -0,0 +1,114 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Two translation units where non-local (STB_GLOBAL / STB_WEAK) symbols share
+ * names with STB_LOCAL symbols in the other TU.
+ *
+ *   - TU_LOCAL defines the STB_LOCAL counterparts: data symbols placed in
+ *     SEC_LOCAL / SEC_LOCAL_LO, a static function event_fn (mirroring
+ *     kernel/events/core.c's static event_function() colliding with
+ *     trace_export.c's global event_function object), and a static function
+ *     dup_target colliding with the patched global function of the same name.
+ *
+ *   - TU_GLOBAL defines the STB_GLOBAL and STB_WEAK symbols (placed in
+ *     SEC_GLOBAL / SEC_GLOBAL_HI) and the patched global function dup_target()
+ *     that references them.  When TEST_MODULE_EXTRA is set, TU_LOCAL also
+ *     defines a local variable whose name appears as SHN_UNDEF in TU_GLOBAL
+ *     (local_vs_undef), a local sharing a name with another module's export
+ *     (ext_export), and an .init.data local sharing a name with a non-init
+ *     global (global_vs_init).
+ *
+ * SEC_GLOBAL and SEC_LOCAL place globals in ".data.aaa" and locals in
+ * ".data.zzz" (reversed for dup_second) so link_vmlinux()'s
+ * SORT_BY_NAME(.data.*) reverses address order relative to symbol table order
+ * in the vmlinux segments.
+ */
+
+#ifdef MODNAME
+static const char __modinfo[]
+	__attribute__((section(".modinfo"), used, aligned(1))) =
+	"\0name=" MODNAME;
+#endif
+
+#ifdef TU_LOCAL
+
+#define SEC_LOCAL	".data.zzz"
+#define SEC_LOCAL_LO	".data.aaa"
+
+/* volatile keeps reads and STT_OBJECT symbols from being constant-folded */
+static volatile int dup_global __attribute__((section(SEC_LOCAL))) = 1;
+static volatile int dup_second __attribute__((section(SEC_LOCAL_LO))) = 2;
+static volatile int dup_weak __attribute__((section(SEC_LOCAL))) = 3;
+static volatile int dup_export __attribute__((section(SEC_LOCAL))) = 4;
+
+#ifdef TEST_MODULE_EXTRA
+static volatile int ext_export = 5;
+static volatile int local_vs_undef = 7;
+static volatile int global_vs_init
+	__attribute__((section(".init.data"), used)) = 9;
+#endif
+
+static __attribute__((noinline)) int event_fn(int x)
+{
+	return x + dup_global + dup_second + dup_weak + dup_export;
+}
+
+static __attribute__((noinline)) int dup_target(int x)
+{
+	return event_fn(x) + 1;
+}
+
+int local_tu_entry(int x)
+{
+#if defined(PATCHED) && defined(PATCH_LOCAL_TU)
+	int r = dup_target(x) + dup_global + dup_second +
+		dup_weak + dup_export;
+#ifdef TEST_MODULE_EXTRA
+	r += ext_export + local_vs_undef;
+#endif
+	return r + 1;
+#elif defined(TEST_MODULE_EXTRA)
+	return dup_target(x) + ext_export + local_vs_undef;
+#else
+	return dup_target(x);
+#endif
+}
+
+#else /* TU_GLOBAL */
+
+#define SEC_GLOBAL	".data.aaa"
+#define SEC_GLOBAL_HI	".data.zzz"
+
+/* volatile keeps reads and STT_OBJECT symbols from being constant-folded */
+volatile int dup_global __attribute__((section(SEC_GLOBAL))) = 10;
+volatile int dup_second __attribute__((section(SEC_GLOBAL_HI))) = 20;
+volatile int dup_weak __attribute__((weak, section(SEC_GLOBAL))) = 30;
+volatile int dup_export __attribute__((section(SEC_GLOBAL))) = 40;
+volatile int event_fn __attribute__((section(SEC_GLOBAL))) = 50;
+volatile int unique_global = 60;
+
+#ifdef TEST_MODULE_EXTRA
+extern volatile int local_vs_undef;
+extern volatile int ext_export;
+volatile int global_vs_init = 70;
+
+int ref_undef_sym(void)
+{
+	return local_vs_undef;
+}
+#endif
+
+int dup_target(int x)
+{
+	int r = dup_global + dup_second + dup_weak +
+		dup_export + event_fn + unique_global;
+#ifdef TEST_MODULE_EXTRA
+	r += ext_export + global_vs_init;
+#endif
+#ifdef PATCHED
+	return r + x + 1;
+#else
+	return r + x;
+#endif
+}
+
+#endif
diff --git a/tools/objtool/tests/generic/test-sympos-global-local.sh b/tools/objtool/tests/generic/test-sympos-global-local.sh
new file mode 100755
index 0000000000000..fa259d7b4482f
--- /dev/null
+++ b/tools/objtool/tests/generic/test-sympos-global-local.sh
@@ -0,0 +1,341 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Livepatch looks up symbols in kallsyms (and module_kallsyms) by name alone,
+# regardless of ELF binding or type.  When an STB_GLOBAL or STB_WEAK symbol
+# shares a name with an STB_LOCAL symbol in another translation unit (for
+# example, trace_export.c's global event_function object colliding with
+# kernel/events/core.c's static event_function() function), emitting sympos 0
+# causes klp_find_object_symbol() to fail at patch load time with
+# "unresolvable ambiguity".
+#
+# Nothing fails at build time when sympos is 0, so cover:
+#   1. Linked vmlinux (default visibility, section reordering makes address
+#      order disagree with symbol table order, both non-local and local halves).
+#   2. Linked vmlinux with -fvisibility=hidden (standing in for
+#      CONFIG_LTO_CLANG_THIN and arm64 -shared -Bsymbolic, where the linker
+#      demotes hidden globals/weaks to STB_LOCAL in vmlinux so .klp.symid is
+#      required for colliding non-locals and unique globals must not fail).
+#   3. Module path (symbol table order, both non-local and local halves,
+#      SHN_UNDEF and .init.* symbols not counted as duplicates, and
+#      cross-module exports).
+
+. "$(dirname "$0")/../lib.sh"
+
+# Read the 64-bit little-endian sympos field of a klp_func_ext entry in
+# .init.klp_funcs, located via the relocation for its new_func pointer (at
+# offset 8, immediately preceding the 8-byte sympos field at offset 16).
+klp_func_sympos()
+{
+	local sym="$1" off
+
+	off="$(section_relocs .init.klp_funcs |
+	       awk -v s="$sym" '$5 == s { print $1; exit }')"
+	[ -n "$off" ] || return 1
+
+	$OBJCOPY -O binary --only-section=.init.klp_funcs \
+		"$workdir/out.o" "$workdir/klp_funcs.bin" 2>/dev/null || return 1
+
+	dd if="$workdir/klp_funcs.bin" bs=1 skip=$((16#$off + 8)) count=8 \
+		status=none | od -An -tu8 | tr -d ' \n'
+}
+
+# Match the name against $NF rather than $8: readelf may print an extra
+# visibility annotation token (e.g. "[VARIANT_PCS]" on arm64) before the name.
+has_in_sym() # $1 object, $2 bind, $3 type, $4 name
+{
+	in_symbols "$1" |
+		awk -v b="$2" -v t="$3" -v n="$4" \
+			'$5 == b && $4 == t && $NF == n' | grep -q .
+}
+
+vmlinux_sym_addr() # $1 bind, $2 name
+{
+	in_symbols vmlinux |
+		awk -v b="$1" -v n="$2" '$5 == b && $NF == n { print $2; exit }'
+}
+
+# Assert that in vmlinux, <lo_bind>'s copy of <sym> was placed at a strictly
+# lower address than <hi_bind>'s copy.
+require_addr_lt() # $1 lo_bind, $2 hi_bind, $3 sym
+{
+	local lo hi
+
+	lo="$(vmlinux_sym_addr "$1" "$3")"
+	hi="$(vmlinux_sym_addr "$2" "$3")"
+	[ -n "$lo" ] && [ -n "$hi" ] || fail "missing $3 in vmlinux"
+	[ "$lo" \< "$hi" ] ||
+		probe_skip "linker did not place $1 $3 below $2 $3"
+}
+
+# Link vmlinux with -shared -Bsymbolic -z notext (matching arm64's
+# LDFLAGS_vmlinux and forcing both ld.bfd and ld.lld to demote STV_HIDDEN
+# globals/weaks to STB_LOCAL).
+link_hidden_vmlinux()
+{
+	local out="$1" lds="$workdir/sort.lds"; shift
+
+	echo 'SECTIONS { .data : { *(SORT_BY_NAME(.data.*)) } }' > "$lds"
+
+	$LD -shared -Bsymbolic -z notext -T "$lds" -o "$out" "$@" 2>/dev/null ||
+		$CC -shared -nostdlib -Wl,-Bsymbolic -Wl,-z,notext \
+			-Wl,-T,"$lds" -o "$out" "$@" 2>/dev/null ||
+		$CC -shared -nostdlib -fuse-ld=lld -Wl,-Bsymbolic \
+			-Wl,-z,notext -Wl,-T,"$lds" -o "$out" "$@" 2>/dev/null
+}
+
+# --- Segment 1: linked vmlinux (default visibility, address order) ---
+
+setup
+# EXPORT_SYMBOL_FOR_MODULES ("module:...") is load-bearing: a plain vmlinux
+# EXPORT_SYMBOL uses a normal relocation and never enters clone_reloc_klp().
+add_exports_ns vmlinux module:kvm dup_export
+
+build_one sympos_global_local.c local.o \
+	-DTU_LOCAL -DMODNAME='"vmlinux"'
+build_one sympos_global_local.c orig_global.o
+build_one sympos_global_local.c patched_global.o -DPATCHED
+
+# Pass orig_global.o before local.o so global .text.dup_target links at a lower
+# address (sympos 1) than local .text.dup_target (sympos 2), disagreeing with
+# ELF symbol table order where STB_LOCAL always precedes STB_GLOBAL.
+make_vmlinux_pair "$workdir/orig_global.o" "$workdir/local.o" \
+	       -- "$workdir/patched_global.o" "$workdir/local.o"
+
+# Premises: both bindings exist in vmlinux.o and link_vmlinux() reordered them
+# so address order disagrees with symbol table order (LOCAL < GLOBAL/WEAK).
+has_in_sym vmlinux.o LOCAL  OBJECT dup_global || fail "no LOCAL dup_global in vmlinux.o"
+has_in_sym vmlinux.o GLOBAL OBJECT dup_global || fail "no GLOBAL dup_global in vmlinux.o"
+has_in_sym vmlinux.o LOCAL  OBJECT dup_second || fail "no LOCAL dup_second in vmlinux.o"
+has_in_sym vmlinux.o GLOBAL OBJECT dup_second || fail "no GLOBAL dup_second in vmlinux.o"
+has_in_sym vmlinux.o LOCAL  OBJECT dup_weak   || fail "no LOCAL dup_weak in vmlinux.o"
+has_in_sym vmlinux.o WEAK   OBJECT dup_weak   || fail "no WEAK dup_weak in vmlinux.o"
+has_in_sym vmlinux.o LOCAL  OBJECT dup_export || fail "no LOCAL dup_export in vmlinux.o"
+has_in_sym vmlinux.o GLOBAL OBJECT dup_export || fail "no GLOBAL dup_export in vmlinux.o"
+has_in_sym vmlinux.o LOCAL  FUNC   event_fn   || fail "no LOCAL FUNC event_fn in vmlinux.o"
+has_in_sym vmlinux.o GLOBAL OBJECT event_fn   || fail "no GLOBAL OBJECT event_fn in vmlinux.o"
+has_in_sym vmlinux.o LOCAL  FUNC   dup_target || fail "no LOCAL FUNC dup_target in vmlinux.o"
+has_in_sym vmlinux.o GLOBAL FUNC   dup_target || fail "no GLOBAL FUNC dup_target in vmlinux.o"
+
+require_addr_lt GLOBAL LOCAL  dup_global
+require_addr_lt LOCAL  GLOBAL dup_second
+require_addr_lt WEAK   LOCAL  dup_weak
+require_addr_lt GLOBAL LOCAL  dup_export
+require_addr_lt GLOBAL LOCAL  dup_target
+
+ev_g="$(vmlinux_sym_addr GLOBAL event_fn)"
+ev_l="$(vmlinux_sym_addr LOCAL  event_fn)"
+[ -n "$ev_g" ] && [ -n "$ev_l" ] || fail "missing event_fn in vmlinux"
+[ "$ev_g" != "$ev_l" ] || fail "event_fn GLOBAL and LOCAL share an address"
+if [ "$ev_g" \< "$ev_l" ]; then
+	expect_event_fn=1
+else
+	expect_event_fn=2
+fi
+
+run_diff
+
+# Address order gives 1 for dup_global/dup_weak/dup_export/dup_target (symtab
+# order would give 2) and 2 for dup_second.  Unique global stays 0.
+assert_klp_sympos dup_global 1
+assert_klp_sympos dup_second 2
+assert_klp_sympos dup_weak 1
+assert_klp_sympos dup_export 1
+assert_klp_sympos event_fn "$expect_event_fn"
+assert_klp_sympos unique_global 0
+
+# Assert the opposite positions were not emitted either.
+for pair in "dup_global,2" "dup_second,1" "dup_weak,2" "dup_export,2"; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$pair([[:space:]]|\$)" &&
+		fail "vmlinux: wrong sympos emitted ($pair)"
+done
+
+for s in dup_global dup_second dup_weak dup_export event_fn; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$s,0([[:space:]]|\$)" &&
+		fail "vmlinux: sympos 0 emitted for duplicated non-local '$s'"
+done
+
+got_sympos="$(klp_func_sympos dup_target)" ||
+	fail "vmlinux: could not read sympos for dup_target in .init.klp_funcs"
+[ "$got_sympos" = 1 ] ||
+	fail "vmlinux: expected dup_target klp_func sympos 1, got $got_sympos"
+
+# Also check the local half of the same vmlinux collision: local_tu_entry()
+# references the STB_LOCAL copies, which must get the complementary positions
+# via .klp.symid (2 for dup_global/dup_weak/dup_export, 1 for dup_second).
+build_one sympos_global_local.c patched_local.o \
+	-DTU_LOCAL -DPATCH_LOCAL_TU -DMODNAME='"vmlinux"' -DPATCHED
+make_vmlinux_pair "$workdir/orig_global.o" "$workdir/local.o" \
+	       -- "$workdir/orig_global.o" "$workdir/patched_local.o"
+run_diff
+
+assert_klp_sympos dup_global 2
+assert_klp_sympos dup_second 1
+assert_klp_sympos dup_weak 2
+assert_klp_sympos dup_export 2
+
+for pair in "dup_global,1" "dup_second,2" "dup_weak,1" "dup_export,1"; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$pair([[:space:]]|\$)" &&
+		fail "vmlinux (local side): wrong sympos emitted ($pair)"
+done
+
+# --- Segment 2: linked vmlinux with -fvisibility=hidden ---
+#
+# Stands in for CONFIG_LTO_CLANG_THIN (Makefile sets -fvisibility=hidden) and
+# arm64's -shared -Bsymbolic vmlinux link, where the linker demotes STV_HIDDEN
+# STB_GLOBAL/STB_WEAK symbols to STB_LOCAL in vmlinux.  .klp.symid must
+# disambiguate colliding non-locals even after localization, and unique
+# localized globals must stay at sympos 0 without a binding-mismatch error.
+
+cleanup
+setup
+add_exports_ns vmlinux module:kvm dup_export
+
+build_one sympos_global_local.c local.o \
+	-DTU_LOCAL -DMODNAME='"vmlinux"' -fvisibility=hidden
+build_one sympos_global_local.c orig_global.o -fvisibility=hidden
+build_one sympos_global_local.c patched_global.o -fvisibility=hidden -DPATCHED
+
+partial_link "$workdir/vmlinux.o" \
+	"$workdir/orig_global.o" "$workdir/local.o" ||
+	probe_skip "partial link unavailable"
+partial_link "$workdir/patched.o" \
+	"$workdir/patched_global.o" "$workdir/local.o" ||
+	probe_skip "partial link unavailable"
+
+"$OBJTOOL" --klp-symids --link "$workdir/vmlinux.o" ||
+	fail "hidden vmlinux: objtool --klp-symids failed"
+
+link_hidden_vmlinux "$workdir/vmlinux" "$workdir/vmlinux.o" ||
+	probe_skip "cannot link -shared -Bsymbolic vmlinux here"
+
+orig_obj=vmlinux.o
+patched_obj=patched.o
+
+# Premise: every STV_HIDDEN non-local was actually demoted to STB_LOCAL in
+# vmlinux, and two LOCAL copies of each colliding name exist.
+for s in dup_global dup_second dup_weak dup_export unique_global; do
+	in_symbols vmlinux |
+		awk -v n="$s" '$5 != "LOCAL" && $NF == n' | grep -q . &&
+		probe_skip "linker did not localize hidden symbol '$s' in vmlinux"
+done
+[ "$(count_input_symbols vmlinux dup_global)" = 2 ] ||
+	fail "hidden vmlinux: expected 2 dup_global symbols in vmlinux"
+
+run_diff
+
+assert_klp_sympos dup_global 1
+assert_klp_sympos dup_second 2
+assert_klp_sympos dup_weak 1
+assert_klp_sympos dup_export 1
+assert_klp_sympos unique_global 0
+
+for pair in "dup_global,0" "dup_global,2" "dup_second,0" "dup_second,1" \
+	    "dup_weak,0" "dup_weak,2" "dup_export,0" "dup_export,2"; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$pair([[:space:]]|\$)" &&
+		fail "hidden vmlinux: wrong sympos emitted ($pair)"
+done
+
+got_sympos="$(klp_func_sympos dup_target)" ||
+	fail "hidden vmlinux: could not read sympos for dup_target in .init.klp_funcs"
+[ "$got_sympos" = 1 ] ||
+	fail "hidden vmlinux: expected dup_target klp_func sympos 1, got $got_sympos"
+
+# --- Segment 3: module (symbol table order: LOCAL precedes GLOBAL/WEAK) ---
+
+cleanup
+setup
+add_exports klp_testmod dup_export
+add_exports other_mod ext_export
+
+# make_vmlinux_pair() / Segment 2 left orig_obj=vmlinux.o; reset for module diff.
+orig_obj=orig.o
+patched_obj=patched.o
+
+build_one sympos_global_local.c orig_local.o \
+	-DTU_LOCAL -DTEST_MODULE_EXTRA -DMODNAME='"klp_testmod"'
+build_one sympos_global_local.c orig_global.o -DTEST_MODULE_EXTRA
+build_one sympos_global_local.c patched_global.o -DTEST_MODULE_EXTRA -DPATCHED
+
+partial_link "$workdir/orig.o" "$workdir/orig_local.o" "$workdir/orig_global.o" ||
+	probe_skip "partial link unavailable"
+partial_link "$workdir/patched.o" "$workdir/orig_local.o" "$workdir/patched_global.o" ||
+	probe_skip "partial link unavailable"
+
+has_in_sym orig.o LOCAL  OBJECT dup_global     || fail "module: no LOCAL dup_global"
+has_in_sym orig.o GLOBAL OBJECT dup_global     || fail "module: no GLOBAL dup_global"
+has_in_sym orig.o LOCAL  OBJECT dup_second     || fail "module: no LOCAL dup_second"
+has_in_sym orig.o GLOBAL OBJECT dup_second     || fail "module: no GLOBAL dup_second"
+has_in_sym orig.o LOCAL  OBJECT dup_weak       || fail "module: no LOCAL dup_weak"
+has_in_sym orig.o WEAK   OBJECT dup_weak       || fail "module: no WEAK dup_weak"
+has_in_sym orig.o LOCAL  OBJECT dup_export     || fail "module: no LOCAL dup_export"
+has_in_sym orig.o GLOBAL OBJECT dup_export     || fail "module: no GLOBAL dup_export"
+has_in_sym orig.o LOCAL  FUNC   event_fn       || fail "module: no LOCAL FUNC event_fn"
+has_in_sym orig.o GLOBAL OBJECT event_fn       || fail "module: no GLOBAL OBJECT event_fn"
+has_in_sym orig.o LOCAL  FUNC   dup_target     || fail "module: no LOCAL FUNC dup_target"
+has_in_sym orig.o GLOBAL FUNC   dup_target     || fail "module: no GLOBAL FUNC dup_target"
+has_in_sym orig.o LOCAL  OBJECT ext_export     || fail "module: no LOCAL ext_export"
+in_symbols orig.o | awk '$7 == "UND" && $NF == "ext_export"' | grep -q . ||
+	fail "module: no SHN_UNDEF ext_export"
+has_in_sym orig.o LOCAL  OBJECT local_vs_undef || fail "module: no LOCAL local_vs_undef"
+in_symbols orig.o | awk '$7 == "UND" && $NF == "local_vs_undef"' | grep -q . ||
+	fail "module: no SHN_UNDEF local_vs_undef"
+has_in_sym orig.o LOCAL  OBJECT global_vs_init || fail "module: no LOCAL .init.data global_vs_init"
+has_in_sym orig.o GLOBAL OBJECT global_vs_init || fail "module: no GLOBAL global_vs_init"
+has_input_section orig.o .init.data || fail "module: no .init.data section"
+
+run_diff
+
+# ELF places all STB_LOCAL symbols before STB_GLOBAL/STB_WEAK, so every
+# colliding non-local is at sympos 2 in the module symtab.  Cross-module
+# ext_export belongs to other_mod (not klp_testmod), so it must stay at 0.
+# global_vs_init only collides with an .init.data local dropped from
+# core_kallsyms, so it must also stay at 0.
+assert_klp_sympos dup_global 2
+assert_klp_sympos dup_second 2
+assert_klp_sympos dup_weak 2
+assert_klp_sympos dup_export 2
+assert_klp_sympos event_fn 2
+assert_klp_sympos unique_global 0
+assert_klp_sympos global_vs_init 0
+assert_klp_sym ext_export other_mod
+assert_klp_sympos ext_export 0
+assert_no_klp_sym ext_export klp_testmod
+
+for s in dup_global dup_second dup_weak dup_export event_fn; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$s,[01]([[:space:]]|\$)" &&
+		fail "module: wrong sympos (0 or 1) emitted for duplicated non-local '$s'"
+done
+
+got_sympos="$(klp_func_sympos dup_target)" ||
+	fail "module: could not read sympos for dup_target in .init.klp_funcs"
+[ "$got_sympos" = 2 ] ||
+	fail "module: expected dup_target klp_func sympos 2, got $got_sympos"
+
+# Also check the local half in the module: STB_LOCAL copies precede STB_GLOBAL
+# and must get sympos 1, while local_vs_undef and local ext_export (whose only
+# same-named peers in orig.o are SHN_UNDEF) must stay unique at sympos 0.
+build_one sympos_global_local.c patched_local.o \
+	-DTU_LOCAL -DPATCH_LOCAL_TU -DTEST_MODULE_EXTRA \
+	-DMODNAME='"klp_testmod"' -DPATCHED
+partial_link "$workdir/orig.o" "$workdir/orig_local.o" "$workdir/orig_global.o" ||
+	probe_skip "partial link unavailable"
+partial_link "$workdir/patched.o" "$workdir/patched_local.o" "$workdir/orig_global.o" ||
+	probe_skip "partial link unavailable"
+
+run_diff
+
+assert_klp_sympos dup_global 1
+assert_klp_sympos dup_second 1
+assert_klp_sympos dup_weak 1
+assert_klp_sympos dup_export 1
+assert_klp_sympos local_vs_undef 0
+assert_klp_sym ext_export klp_testmod
+assert_klp_sympos ext_export 0
+
+for s in dup_global dup_second dup_weak dup_export; do
+	out_symbols | grep -qE "\.klp\.sym\.[^.]+\.$s,[02]([[:space:]]|\$)" &&
+		fail "module (local side): wrong sympos (0 or 2) emitted for '$s'"
+done
+
+pass "sympos computed for global and weak symbols colliding with locals in vmlinux and modules"
-- 
2.56.1.987.g2ec0ab4260-goog

