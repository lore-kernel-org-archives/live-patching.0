Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277033;
	b=WSY/bWx6xkAz9DZBug8QsXRCOn2V7CvVCRf1LXQgxIlPfi/IM0Oi0MlyfZF+F0xcQwKm
	 zGgiC20iwPLW2vLggfoTnoIMksg+fP0v4mT1Mr9VLOgyzhHoAtrXUYsSNDjRIxUAVoRma
	 6Ysh0oNSaH08U2SRfj4cZKKkxeq6/NGZ7jC2cnchwnAeO0XOaqLIQi1mzew3f1EdUv7P2
	 1V+3tPVW0DBW2bazDi8PEy0a3ZmcyaFoWd3R+phDaSHPGrYL7DYu+Owq/+5jkn3tAiaHc
	 K0WIbnLP/SOsB7yYHPHTWzCd0NJzF4LaAIuIQaBh3zrWE4On3qLYfuR7dKHso23bC3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277033;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BmNnLSkIxcixwGCeDxTv89VPsp5MD8/KTE3N2WtBNUk=;
	b=5FYDxGJgcTvJhlxogzVklcXpG3G40SEKJSIJaZ4opLxS4/W1enUERxNVXnXwBKIwcHL0
	 yMjqXokwpCgk4eGY1055+6hqNHmEgLERZ7YIm/1qzCArpdURrdbHHdKsFNpsyP9NMCrJ9
	 rgMECIYibyIxBniG21PBAUH50O8TLOfXOIapsIu8dzSSuMGi8oELzV1Y9DCzmkpQfhd/1
	 /D/wpbgmHLAXx3etzJzWmXdm71VwFdZhelEwJO41GSUZwjyNdvKRnkwmHJxpRGHtfFzAE
	 dacvDanU0x0E+XEtHCZ7sU9WHe+128032iXApyceAjw+I1gMS1dM7VPoexJNz3ZYIDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wusWN0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56253606A33E;
	Mon, 14 Dec 2026 19:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3wusWN0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341541F0156A;
	Mon, 14 Dec 2026 19:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797277033;
	bh=BmNnLSkIxcixwGCeDxTv89VPsp5MD8/KTE3N2WtBNUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K3wusWN0YxwhSRdq+RldBsyyzFFAjQFIGRawQ6LaVBzXoaqnfxhGaw4Fgodym7W+N
	 goFUDcC/h9H6GMHMPcr5WyS+u0Vxyf99H+0axhI3zT1XfgFMbH+g/DVdl+OLpU0zDX
	 YAoVRZgEH8OOmEFWVD1HANL0b1tiqxMnGTeQKHFx/GJo2SvP30B4VoS19mLRmstKfx
	 QzbleEYa6CaFxDnxqfppoD3MaTg7FmBIbYuhn2YTXjnbk1zeZVWJKeStlRtvyLDdIi
	 fcZkaLbeuFX/gkONy7rPplrfHqupu69CQ2DLCDW6d67aiS1EgcnZ35r81MA6pYWxgY
	 ZV1GH8gOmdDNg==
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfauth.ams.internal (Postfix) with ESMTP id A57F81980047;
	Mon, 14 Dec 2026 14:37:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:37:10 -0500
X-ME-Sender: <xms:ZUUgaxT6soQv_3eQkuPu4cd-rR0P4FZ4kD5xbB5RfrW9fh17HsMCaw>
    <xme:ZUUga3e-_DxFn71_idHNMGaXySVEC_eiJDhqnsBgDjU58TGNI4gW937r2VdiEvtTP
    Cpv5pvaQlHj_O7tLOWePjHDuXGUOeB-G-A1CkDcOXSIbiIRMHxDDfnp>
X-ME-Received: <xmr:ZUUga6vlXUzJLCK7w1U7-q-lyU3mSgCSTvgedmN0QoIqln6lTzjnBVb1oA>
X-ME-Proxy-Cause: dmFkZTFE9MY/l1j5vFjDHEFXyF5Dgu7Y3Wqlv5abeFe8sr4UKaoqNU+wPBjOipI4idEI6G
    hDGVReMxa3f0Ka0k8L7XrfVm5ZzplmXuTUw9EwD5HxdMkABhbtxqaxgn1+Rm6Vh/cGYGVH
    LgeKlf5G5DWV1QEMRmQmSX/FDTKPF5QG0qZYg4ip+UmuParc16N3S5YuvT1VG9NrRAks1w
    GrbjNsVzp0iOuHOhhgnDlpuvvExJRkQ6UEzoWjDqOOD2O8viZvTytvQPdRCB8XVSbb6F4R
    rMN2sZColPe77UUnY6MP/zdPMUBI97Gcwas9VbyrLF3UdXrqcgIAblLtqJcfUksWx7+MrS
    f9tfIt3zmKQv1XOSiXOyeu8KJwUreAPsfg3f8EfhAFBUz5QotVn1Ehz/YuRGIC9n0xoEZq
    nPLJtKBPJaQw7FMqmJwvSpiujwNxouBklhf0xLUvUk3D9sir6Pxk5YYWqkkv684zX+/HUX
    4vl8Yd8vA7oJnf+zHOBB96MmFI0IVlwznrRCyqZ2Qu4QxNCqMSc8ewDU6x57i1qe0d6gRM
    QbUICySFQJAvp3Zh37G3iW+C3xp1j2cD5D0xRuJgI5fNAelERUeoZlvvSrSBtoCZgEtF2z
    7rJYOUs17nwnno+US24l+sweovo36QyDX9rZeDs5IT5UcKPP66q9781j0dmQ
X-ME-Proxy: <xmx:ZUUgazJfvIGjXP1U0ZRgj71zBaPYEZRokJwWA6EhWJWVQcJ5uFu-XQ>
    <xmx:ZUUga-bBSmAqGPwagl4WOXlozRpYhNbLhe9X68sFCxIL4WjoOTBpyQ>
    <xmx:ZUUga2l6kY7o0XobRsruExixA0lB_MpDD9JWS9nQDVcvq1o2I81K1w>
    <xmx:ZUUga8X8IW6ZvFMvSR6lL9RmB98FGnDSYcCC-MCX_0emmCYCts5K3g>
    <xmx:ZUUgawLdS-eklYO45yepyKt5PKwmGCjSrDracTObCCAwSjgICl3pm0vW>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 14:37:08 -0500 (EST)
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
Subject: [PATCH 1/2] objtool/klp: Demangle Clang .cold subfunction names
Date: Mon, 14 Dec 2026 11:36:59 -0800
Message-ID: <20261214193703.143922-2-kas@kernel.org>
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

Clang does not mark cold subfunctions STT_FUNC.  elf_add_symbol() marks
them, but only after demangle_name(), which skips anything that is not a
function or object.  When ThinLTO promotes a split function, its cold
subfunction foo.llvm.<hash>.cold therefore keeps the hash in its
demangled name.

That hash changes with any change to the translation unit.  The parent's
checksum covers the demangled name of its cold subfunction, so every
promoted function in the unit that has one is reported as changed.  The
cold subfunction fails to correlate and shows up as a new function.  The
livepatch carries functions the patch never touched, and if any of them
is notrace, klp diff rejects the patch.

On a ThinLTO kernel, a one-hunk change to __filemap_get_folio_mpol()
pulled in folio_wait_bit_common() and do_read_cache_folio() this way.
folio_wait_bit_common() is inline, hence notrace, so the patch could not
be applied.

Mark cold subfunctions as functions before demangling them.

Fixes: 020b71dcafee ("objtool/klp: Remove .llvm suffix in demangle_name()")
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
---
 tools/objtool/elf.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
index a791f4ea6ec1..9bbdcd87d6d1 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -538,6 +538,23 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 		entry = &sym->sec->symbol_list;
 	list_add(&sym->list, entry);
 
+	if (strstarts(sym->name, ".klp.sym"))
+		sym->klp = 1;
+
+	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
+		sym->cold = 1;
+
+		/*
+		 * Clang doesn't mark cold subfunctions as STT_FUNC, which
+		 * breaks several objtool assumptions.  Fake it.
+		 *
+		 * Do this before demangling: demangle_name() only handles
+		 * functions and objects, so an STT_NOTYPE foo.llvm.<hash>.cold
+		 * would keep its TU-specific hash in the demangled name.
+		 */
+		sym->type = STT_FUNC;
+	}
+
 	sym->demangled_name = demangle_name(sym);
 	if (!sym->demangled_name)
 		return -1;
@@ -553,19 +570,6 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
 	     strstarts(sym->name, "__pi___cfi_")))
 		sym->prefix = 1;
 
-	if (strstarts(sym->name, ".klp.sym"))
-		sym->klp = 1;
-
-	if (!sym->klp && !is_sec_sym(sym) && strstr(sym->name, ".cold")) {
-		sym->cold = 1;
-
-		/*
-		 * Clang doesn't mark cold subfunctions as STT_FUNC, which
-		 * breaks several objtool assumptions.  Fake it.
-		 */
-		sym->type = STT_FUNC;
-	}
-
 	sym->pfunc = sym->cfunc = sym;
 
 	return 0;
-- 
2.54.0

