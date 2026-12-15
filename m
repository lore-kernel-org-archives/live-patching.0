Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344503;
	b=KPxhZLsgKlr/ro/RfHu22NWY3VGRzIxJITRB5UbSKWqI3ViU3GjlaKG/VzHqfS35ai+I
	 KVSkscEO5cH1HyUG4ayJDNJVXvppJGM3zOHWLd8P108zJ9WZhGZ3qRxejNSyTRToyIrFB
	 V8DDqFM9yuTAsQcIjwygCEGB4gAlzdIGWz2etwFcwFYVNqYE/8qFo4EyD3bNg3s1/Pwqj
	 HL8XI4opXHxDNbsfYYV8/fShA9ZRR2W126TIEHefLKiMl+rydzWMG5Z0jvea/Nbp379my
	 mQkpheAUTiIUVc2NdklWCxwBITIh20JpVYw03zid2oLe195VrURk76moZ070t4XZpLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344503;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XNBPwW5Tb3RvMPdkz2hMudUcw1UiRfgMS/nXlbCP6bA=;
	b=lLYIzBYuIOraxFa4b2Ru1LiXLnin2cu+i7HpFgK3cNmU1keu+oQah62zHQuatx4nC2OB
	 US2yCELy7UyS0+r1BaE9Xb/V/tpziORrXripbYSBvLRsCzYcpptJDHEz4Ljam6B0ygDKZ
	 zwC/MHOiGeZWX4ZFYhcX9zrBBijDa2OGwvNfWRBPRfWKBJ7IKE3afdpN7rupZaHie+nxf
	 obVinCEbvUW49ObrYus9A5adGJjlmI87KSx2CXtjLAS/rgrl9NakkgMoWsXdBl20lenny
	 rbqBCOYuObOaEpYHeO5WlsINU2RK+p3s0tT1sYZDTWoJXi3iWjhpLzPm/gipQZDRXqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EjaunfN0;
	arc=none smtp.remote-ip=95.215.58.143
Received: from mta1.migadu.com (out-143.mta1.migadu.com [95.215.58.143])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 853F3606A321
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 14:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 853F3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=EjaunfN0
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PXnqS4br0tGlFLn9otPnL6ehx83YY1PxuXRkTpnCQUw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797344500; v=1; x=1797949300;
 b=EjaunfN09cNLEUzCg5gD7Rmh7SuOOORXDsimIKCMBItdjUmav9JXOAURgEMMmsi5T8mqL74D
 V/ZRzEGu5q7tBiUkw3u9QU63+xAp0zeax7ANbrfqujYQgvKsA5tJblFGB6QlopEYwdAImt9aw3Z
 qx7lKg177JnGUQpNFdqboZP4=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c6167b2956ce063d;
	Tue, 15 Dec 2026 14:21:40 +0000
X-Mizu-Trace-ID: c6167b2956ce063d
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
Subject: [PATCH v5 13/19] livepatch/klp-build: Use extreme code model for LoongArch static data
Date: Tue, 15 Dec 2026 06:19:10 -0800
Message-ID: <20261215141916.16384-14-dongtai.guo@linux.dev>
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

A function cloned into a livepatch module still refers to the static
variables of its vmlinux object file. On LoongArch the module is
loaded too far from vmlinux for the normal code model to reach them:
vmlinux runs in a direct-mapped window, and modules are mapped at the
top of the virtual address space. arch_klp_convert_reloc_to_got() turns
an address reference (pcalau12i + addi.d) into a GOT load, but a direct
load or store, such as

	pcalau12i $a0, %pc_hi20(task_struct_cachep)
	ld.d      $a0, $a0, %pc_lo12(task_struct_cachep)

cannot be converted in place, because the GOT access needs one more
instruction. klp diff rejects it, so for example no livepatch that
changes copy_process() can be built. Global variables do not have this
problem: klp-build compiles with -fPIC, so they are reached through the
GOT. Static variables are always addressed directly.

The extreme code model reaches any distance, and klp diff keeps its
sequences as they are. Calls must keep the normal model, so
-mcmodel=extreme cannot be used. Both compilers can set the model per
variable, though: GCC with the model("extreme") attribute, and LLVM
with a per-global code model, which is what Clang's attribute sets. So
add a compiler plugin for each that applies it to every file-local
static variable:

 - loongarch_model_extreme_plugin.c, a GCC plugin, adds model("extreme")
   to each static variable when it is declared. It skips variables that
   already have a model attribute, such as per-CPU variables in modules,
   and those the attribute does not allow: automatic, register and
   thread-local variables.

 - loongarch_model_extreme_pass.cpp, an LLVM pass plugin, sets the large
   code model on each internal global variable that has none. It runs
   at the start of the optimization pipeline.

klp-build builds the plugin for the configured compiler in its tmp
directory and adds it to KCFLAGS in both the original and the patched
build, so the change cancels out in the diff. Only the cloned functions
in the livepatch module run with it. The running kernel is built
without it, its data symbols are the same either way, and the livepatch
module refers to them by name. So the plugin is not a kernel option,
and the running kernel's .config can be used as it is. The cost is
three more instructions per static data access, and only in the
cloned functions.

Building the plugin needs the GCC plugin headers, or clang++ and
llvm-config for the same LLVM version as the kernel's Clang. The
sequences only exist on 64-bit, so require CONFIG_64BIT.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 scripts/livepatch/klp-build                   | 97 +++++++++++++++++--
 .../loongarch_model_extreme_pass.cpp          | 80 +++++++++++++++
 .../loongarch_model_extreme_plugin.c          | 75 ++++++++++++++
 3 files changed, 245 insertions(+), 7 deletions(-)
 create mode 100644 scripts/livepatch/loongarch_model_extreme_pass.cpp
 create mode 100644 scripts/livepatch/loongarch_model_extreme_plugin.c

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index f7f0cb57b551..fafbf2b67d43 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -299,6 +299,10 @@ validate_config() {
 			die "LoongArch klp-build requires CONFIG_AS_HAS_EXPLICIT_RELOCS=y"
 		[[ -v CONFIG_RELOCATABLE ]] ||			\
 			die "LoongArch klp-build requires CONFIG_RELOCATABLE=y"
+		# The data model plugins (see build_data_model_plugin()) emit the
+		# 64-bit PCALA64 sequence, which only exists on LoongArch64.
+		[[ -v CONFIG_64BIT ]] ||			\
+			die "LoongArch klp-build requires CONFIG_64BIT=y"
 	fi
 
 	return 0
@@ -455,25 +459,98 @@ validate_patches() {
 	revert_patches
 }
 
+LLVM_PREFIX=""
+LLVM_SUFFIX=""
+
 cross_compile_init() {
 	if [[ -v LLVM && -n "$LLVM" ]]; then
-		local prefix=""
-		local suffix=""
-
 		if [[ "$LLVM" == */ ]]; then
 			# LLVM=/path/to/bin/
-			prefix="$LLVM"
+			LLVM_PREFIX="$LLVM"
 		elif [[ "$LLVM" == -* ]]; then
 			# LLVM=-14
-			suffix="$LLVM"
+			LLVM_SUFFIX="$LLVM"
 		fi
 
-		OBJCOPY="${prefix}llvm-objcopy${suffix}"
+		OBJCOPY="${LLVM_PREFIX}llvm-objcopy${LLVM_SUFFIX}"
 	else
 		OBJCOPY="${CROSS_COMPILE:-}objcopy"
 	fi
 }
 
+# LoongArch: a livepatch module is loaded too far from vmlinux for the normal
+# 32-bit PC-relative addressing to reach vmlinux static data, and a direct
+# load or store of such data can't be rewritten into a GOT access.  Build a
+# compiler plugin which gives every file-local static data variable the
+# "extreme" (64-bit PC-relative) code model, while calls keep the normal model.
+# klp-build loads it into both the original and patched builds, so it cancels
+# out in the diff, and the running kernel doesn't need it.
+#
+#   GCC:   loongarch_model_extreme_plugin.c, loaded with -fplugin=
+#   Clang: loongarch_model_extreme_pass.cpp, loaded with -fpass-plugin=
+#
+# Sets DATA_MODEL_PLUGIN_FLAG to the compiler flag that loads the plugin.
+DATA_MODEL_PLUGIN_FLAG=""
+build_data_model_plugin() {
+	local src so
+
+	if [[ "${CONFIG_CC_IS_CLANG:-}" == "y" ]]; then
+		local clangxx="${LLVM_PREFIX}clang++${LLVM_SUFFIX}"
+		local llvmconfig="${LLVM_PREFIX}llvm-config${LLVM_SUFFIX}"
+		local llvm_ver
+
+		src="$SCRIPT_DIR/loongarch_model_extreme_pass.cpp"
+		so="$TMP_DIR/loongarch_model_extreme_pass.so"
+
+		if [[ ! -f "$so" || "$src" -nt "$so" ]]; then
+			command -v "$clangxx" >/dev/null ||		\
+				die "LoongArch klp-build needs $clangxx to build its LLVM pass plugin"
+			command -v "$llvmconfig" >/dev/null ||		\
+				die "LoongArch klp-build needs $llvmconfig to build its LLVM pass plugin"
+
+			# The plugin resolves LLVM symbols from the clang that
+			# loads it, so it must be built for the same LLVM major.
+			llvm_ver="$("$llvmconfig" --version)"
+			[[ "${llvm_ver%%.*}" -eq $(( CONFIG_CLANG_VERSION / 10000 )) ]] || \
+				die "$llvmconfig is LLVM $llvm_ver, but the kernel is configured with Clang $(( CONFIG_CLANG_VERSION / 10000 )); set LLVM= to pick matching tools"
+
+			# shellcheck disable=SC2046
+			"$clangxx" $("$llvmconfig" --cxxflags) -fPIC -shared	\
+				-o "$so" "$src" ||				\
+				die "failed to build LLVM pass plugin $src"
+		fi
+
+		DATA_MODEL_PLUGIN_FLAG="-fpass-plugin=$so"
+	else
+		local cc="${CROSS_COMPILE:-}gcc"
+		local hostcxx="${HOSTCXX:-g++}"
+		local plugin_dir
+
+		src="$SCRIPT_DIR/loongarch_model_extreme_plugin.c"
+		so="$TMP_DIR/loongarch_model_extreme_plugin.so"
+
+		if [[ ! -f "$so" || "$src" -nt "$so" ]]; then
+			plugin_dir="$("$cc" -print-file-name=plugin)"
+			[[ -e "$plugin_dir/include/plugin-version.h" ]] ||	\
+				die "LoongArch klp-build needs the GCC plugin headers for $cc (gcc-<version>-plugin-dev or gcc-plugin-devel)"
+
+			# Same flags as scripts/gcc-plugins/Makefile.  A
+			# version mismatch is caught by plugin_init() when
+			# gcc loads the plugin.
+			"$hostcxx" -fPIC -shared -fno-rtti -fno-exceptions	\
+				-fasynchronous-unwind-tables -Wno-narrowing	\
+				-Wno-unused-variable -Wno-format-diag		\
+				'-DPLUGIN_VERSION="klp-build"'			\
+				-I "$plugin_dir/include"			\
+				-I "$SCRIPT_DIR/../gcc-plugins"		\
+				-o "$so" "$src" ||				\
+				die "failed to build GCC plugin $src"
+		fi
+
+		DATA_MODEL_PLUGIN_FLAG="-fplugin=$so"
+	fi
+}
+
 do_init() {
 	# We're not yet smart enough to handle anything other than in-tree
 	# builds in pwd.
@@ -592,6 +669,9 @@ build_kernel() {
 	#    through the GOT.  Add -fPIC via KCFLAGS.
 	#  - -mdirect-extern-access replaces GOT access for an extern global with
 	#    direct addressing.  Disable it.
+	#
+	# A static variable can't go through the GOT, so instead a compiler
+	# plugin gives it 64-bit addressing; see build_data_model_plugin().
 	if [[ -v CONFIG_LOONGARCH ]]; then
 		ARCH_KCFLAGS="-fPIC"
 
@@ -601,7 +681,10 @@ build_kernel() {
 			ARCH_KBUILD_CFLAGS_KERNEL="-mno-direct-extern-access"
 		fi
 
-		status "LoongArch detected: adding $ARCH_KBUILD_CFLAGS_KERNEL to KBUILD_CFLAGS_KERNEL"
+		build_data_model_plugin
+		ARCH_KCFLAGS+=" $DATA_MODEL_PLUGIN_FLAG"
+
+		status "LoongArch detected: adding $ARCH_KBUILD_CFLAGS_KERNEL to KBUILD_CFLAGS_KERNEL, ${DATA_MODEL_PLUGIN_FLAG##*/} to KCFLAGS"
 	fi
 
 	cmd=("${MAKE[@]}")
diff --git a/scripts/livepatch/loongarch_model_extreme_pass.cpp b/scripts/livepatch/loongarch_model_extreme_pass.cpp
new file mode 100644
index 000000000000..6cd3a7f7c9c6
--- /dev/null
+++ b/scripts/livepatch/loongarch_model_extreme_pass.cpp
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * LLVM pass plugin: set code_model "large" on every file-local static data
+ * global, so the LoongArch backend addresses it with the 64-bit PCALA64
+ * sequence (a livepatch module can reach far-away vmlinux statics) while call
+ * addressing stays at the module default (normal).  It reuses the per-global
+ * code model machinery (LoongArch lowering reads GlobalVariable::getCodeModel()),
+ * which is what Clang's model("extreme") attribute sets.
+ *
+ * This is the Clang counterpart of loongarch_model_extreme_plugin.c.  klp-build
+ * compiles it and loads it into both its builds with -fpass-plugin, which runs
+ * it at the start of the optimization pipeline.  The plugin is not linked
+ * against the LLVM libraries: it resolves them from the clang that loads it, so
+ * it must be built with the headers (llvm-config) of that same LLVM version.
+ *
+ * Manual use:
+ *   clang++ $(llvm-config --cxxflags) -fPIC -shared \
+ *       -o loongarch_model_extreme_pass.so loongarch_model_extreme_pass.cpp
+ *   clang --target=loongarch64-linux-gnu -O2 \
+ *       -fpass-plugin=./loongarch_model_extreme_pass.so -c foo.c
+ * or, with opt: -load-pass-plugin=... -passes=loongarch-model-extreme
+ */
+
+#include "llvm/IR/Constants.h"
+#include "llvm/IR/GlobalVariable.h"
+#include "llvm/IR/Module.h"
+#include "llvm/IR/PassManager.h"
+#include "llvm/Passes/PassBuilder.h"
+// LLVM 22 moved PassPlugin.h from Passes/ to Plugins/; support both.
+#if __has_include("llvm/Plugins/PassPlugin.h")
+#include "llvm/Plugins/PassPlugin.h"
+#else
+#include "llvm/Passes/PassPlugin.h"
+#endif
+#include "llvm/Support/CodeGen.h"
+
+using namespace llvm;
+
+namespace {
+struct LoongArchModelExtreme : PassInfoMixin<LoongArchModelExtreme> {
+	PreservedAnalyses run(Module &M, ModuleAnalysisManager &)
+	{
+		bool Changed = false;
+		for (GlobalVariable &GV : M.globals()) {
+			// file-local, defined-here data (C static -> internal linkage)
+			if (!GV.hasInternalLinkage() || GV.isDeclaration())
+				continue;
+			// don't override an explicit code model (e.g. percpu)
+			if (GV.getCodeModel().has_value())
+				continue;
+			GV.setCodeModel(CodeModel::Large);
+			Changed = true;
+		}
+		return Changed ? PreservedAnalyses::none()
+			       : PreservedAnalyses::all();
+	}
+};
+} // namespace
+
+extern "C" LLVM_ATTRIBUTE_WEAK PassPluginLibraryInfo llvmGetPassPluginInfo()
+{
+	return {LLVM_PLUGIN_API_VERSION, "LoongArchModelExtreme",
+		LLVM_VERSION_STRING, [](PassBuilder &PB) {
+			// auto-apply at the start of the optimization pipeline
+			PB.registerPipelineStartEPCallback(
+				[](ModulePassManager &MPM, OptimizationLevel) {
+					MPM.addPass(LoongArchModelExtreme());
+				});
+			// also runnable by name: -passes=loongarch-model-extreme
+			PB.registerPipelineParsingCallback(
+				[](StringRef Name, ModulePassManager &MPM,
+				   ArrayRef<PassBuilder::PipelineElement>) {
+					if (Name == "loongarch-model-extreme") {
+						MPM.addPass(LoongArchModelExtreme());
+						return true;
+					}
+					return false;
+				});
+		}};
+}
diff --git a/scripts/livepatch/loongarch_model_extreme_plugin.c b/scripts/livepatch/loongarch_model_extreme_plugin.c
new file mode 100644
index 000000000000..0b7afb967d77
--- /dev/null
+++ b/scripts/livepatch/loongarch_model_extreme_plugin.c
@@ -0,0 +1,75 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * LoongArch: address all file-local static data with the extreme code model.
+ *
+ * Apply the existing model("extreme") variable attribute to every file-local
+ * static data variable, so it is addressed with the 64-bit PCALA64 sequence.
+ * This lets a livepatch module reach far-away vmlinux statics while call
+ * addressing stays normal.  The target's own attribute machinery does the
+ * rest (loongarch_classify_symbol(): "extreme" -> SYMBOL_PCREL64); no
+ * compiler change is needed.
+ *
+ * This is not a kernel config option: klp-build compiles this plugin and adds
+ * it to both its original and patched builds, so the addressing difference
+ * cancels in the diff.  The running kernel is built without it; the livepatch
+ * module's references are resolved by name.  The Clang counterpart is
+ * loongarch_model_extreme_pass.cpp.
+ */
+
+#include "gcc-common.h"
+#include "stringpool.h"
+#include "attribs.h"
+
+__visible int plugin_is_GPL_compatible;
+
+static struct plugin_info loongarch_model_extreme_info = {
+	.version = PLUGIN_VERSION,
+	.help = "apply model(\"extreme\") to all file-local static data\n",
+};
+
+static void add_model_extreme(tree decl)
+{
+	static const char model[] = "extreme";
+
+	if (!decl || TREE_CODE(decl) != VAR_DECL)
+		return;
+	/*
+	 * Only file-local, defined-here, real data objects with static storage.
+	 * These are the same restrictions GCC's model attribute handler enforces
+	 * (no automatic, register or thread-local variables); the handler is
+	 * bypassed here, so check them explicitly.
+	 */
+	if (TREE_PUBLIC(decl) || DECL_EXTERNAL(decl) || DECL_ARTIFICIAL(decl))
+		return;
+	if (!TREE_STATIC(decl) || DECL_REGISTER(decl) || DECL_THREAD_LOCAL_P(decl))
+		return;
+	/* don't override an explicit model attribute (e.g. percpu) */
+	if (lookup_attribute("model", DECL_ATTRIBUTES(decl)))
+		return;
+
+	DECL_ATTRIBUTES(decl) = tree_cons(get_identifier("model"),
+		build_tree_list(NULL_TREE, build_string(sizeof(model), model)),
+		DECL_ATTRIBUTES(decl));
+}
+
+static void finish_decl_cb(void *gcc_data, void *user_data)
+{
+	add_model_extreme((tree)gcc_data);
+}
+
+__visible int plugin_init(struct plugin_name_args *plugin_info,
+			  struct plugin_gcc_version *version)
+{
+	const char * const plugin_name = plugin_info->base_name;
+
+	if (!plugin_default_version_check(version, &gcc_version)) {
+		error(G_("incompatible gcc/plugin versions"));
+		return 1;
+	}
+
+	register_callback(plugin_name, PLUGIN_INFO, NULL,
+			  &loongarch_model_extreme_info);
+	register_callback(plugin_name, PLUGIN_FINISH_DECL, finish_decl_cb, NULL);
+
+	return 0;
+}
-- 
2.53.0

