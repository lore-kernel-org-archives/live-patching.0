Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363209;
	b=NEImOpr1EHKLw7i5X2UVmX8KTZ7Yuf7M0Kq0I5s72dOrAGnUjWKBG4nujWEwOvlahqON
	 QkymQrwVTiY4E0VNGzQiULRKfw9uRNPFCvQX1fQg1QeGvdDYIeBEiX7LzvxXburBeJxpX
	 3peOiDIUOR0VbQ8jGyALHn6teFZ5mCH+drpXQO2GHq4AgsqHy5gJZjmxShOYC+wYIQw20
	 hGB84z+/PRWgg8OvwtzD9a6LR5W2mZEk+Kqb9jg4sv2MOQVSSowOe6oZkmlwUadEWl4TK
	 z4NafgqDWgVNO+EN8XmehGyzdw+WfpbbSvZaJDR4X3Przg9LPRlNzCKWLckhqbUxezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363209;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FWRJfsP2qbOoxz3UYOYjACxu+/qx2fjNYmjzbcOOP+U=;
	b=PF8m6rTKkGV4ldLz5KtkWzu84v6H8hxdwWZWhG4CPIkpIcgTKdmQhmIp+Ih49uExjIQf
	 4RnKjpKWHceX0weRyro95H8nPcdNa8VsC76sOIY8l4R8QtHrXTdpe110N0l0MGHFZ0rCM
	 44Fpfl+jZQMc0QPl5APJCf9RZbzFUg+5ADEuAF9L8/RLJ5zl7m5OBpytKywEK3oZrgdGq
	 0tjqkONzDfOkpW8WvfC4N7uf97RgjClg2MsOtmNZYM5Pef9HqWj6/7or4DavbSvOS0pel
	 nFmrjwNhBjADeIZxcrAcLYFzCIho++0N9zLE0xsPpMGw10MUOI5TbJXDyAsoRnKB5/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/iKqFE6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9169606A31D
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:33:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/iKqFE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CD5C1F01565;
	Tue, 15 Dec 2026 19:33:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363209;
	bh=FWRJfsP2qbOoxz3UYOYjACxu+/qx2fjNYmjzbcOOP+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X/iKqFE6SxeV9WZNAivZ0WeXXSzA/rM3Hf2MWI98jNQspe2LeI0JrGCf/4RwaCDTq
	 kSW9L+/ZmH7qux/7cWFxbesv3/s4wIq/G1neK8QF0ByKAMeaYjbCfc8Kf3p/94lmfS
	 sJipsXQyFX8CtlKfsYfLWWJBN2tjuptLxgD5W1n/iDhCTz4/NHDyymFAUh9pzGw+pU
	 cUTD8iM4VChizL3u7bkwlZ/jvJMYBody+G/0MYoap6vkIumJCK4AtGx8s0ftDE3elO
	 mKsxQVQ34vLINtzGgiEWD2qrAr1UhkCRQ1qTUgVqa/siC0/Rij3Pxk5v0RjcUqNFvw
	 v/VfwX4xSz+sg==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id F3969198003A;
	Tue, 15 Dec 2026 14:33:25 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 14:33:27 -0500
X-ME-Sender: <xms:BZYha-IsnsofWtY_hfHzCNimPWzUYRklkdqRJLfigNPcEjhHXjrIxA>
    <xme:BZYhay10rssSgHLGF7NlGrwbuciAU-Gz1Gouwi-B08wtSKV0O5FlLAPgWc6CqYKIn
    yg3eHvrOMANhvTtNE42J4gnIuGFySf6Fkl_rGDuc8dp8pSOjRbvl38l>
X-ME-Received: <xmr:BZYhaynIEQ-X8_Gt5iz2z6hsa8kSReVrzcx9ckJBiFdD2izU_-NDUyUbCA>
X-ME-Proxy-Cause: dmFkZTGHK+yUC1O7sfGDXUku6cZUGPtPNn+2qUBjBnE4hK+/WrnQBGZw/HG/x5VH1np8G3
    +EYx4mfP8La2XH+K6kWEQrWj65rx9guaeuNQVGqsfI5AifbVaZM3DXxYeKXbCn48ZqX5MB
    pQzn1YW8QB+dCwrSlC7emKhU/dKNSyxrV/iPfsNMjennZA1NXJHoUJJtX24dC5ntAIc/x5
    QD9xvDzJIB+55bD7pxXaNSYFVeXVS0twHaTytSaCWrn2rcNpuHX/0IUrDDJhm3teey/ZAS
    n6LyDvxpEf2csz/Li+XbIJn+RClR3AbJT1qQg64V8hPHbjlepLLoadyZrBcJT3F4W1u8WS
    pnpKOISie774wHEGWlSC56577DN+yvWsphwQONTNfdNzUXMk8Mxkgj06/LrabYoURsB475
    4PKBsFhxTMEpAw0KKNLnUEer4Wrxjm+qg9F2w8qRJm0G2ZrMnDiCIRVYeLL1hfk7Jdzs9t
    SyFuqUkCyntGuVXGP7xaCydMG/7l1gQvbfiIBk7lgo8YCMOCrPER0T8k1vZS+JjtBVWPSS
    wDL4+fca0XHf1wVMIuzlpSFzQBe+w7oqnt34ay/k584TO5wgQqLhR5n3RH08HF9GA9h1dX
    j1eajtnypO6SSANSS6T7PxlKCzjgJojh8zgekYhuCE9Ia/y5QU91vSNuuiSQ
X-ME-Proxy: <xmx:BZYha9gC-RXsgznVhhC9SozSqUAT5eNs0UmfIHiIqtY4uhMWpbc2eQ>
    <xmx:BZYha5STK8r_uRB_nh-7rd7BTrTOsx7Il2qCmeR0zz4IrX5GcL4YWg>
    <xmx:BZYha38VFdCKpYbGYDo0mKsJcADDm1uSXrftwuNxmtK2QwnjItNOEA>
    <xmx:BZYhayPJyJykhY3izziRlSGXNiBRJ2EeTNp2w1wiBSfOU6WvgXD3Ow>
    <xmx:BZYhawhVlYp6M2DvR38kQwloxAMyXK5PwHQ0LlM-gMCTzWPbXHTHp_ph>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 14:33:24 -0500 (EST)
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
Subject: [PATCH v2 2/3] objtool/klp: Demangle Clang .cold subfunction names
Date: Tue, 15 Dec 2026 11:33:11 -0800
Message-ID: <20261215193314.676198-3-kas@kernel.org>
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
index 7e0194efa05f..1508eb4fe84c 100644
--- a/tools/objtool/elf.c
+++ b/tools/objtool/elf.c
@@ -554,6 +554,23 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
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
@@ -569,19 +586,6 @@ static int elf_add_symbol(struct elf *elf, struct symbol *sym)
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

