Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462277;
	b=L/2/9F1xMYe8Vzse7dnOKWEbb6SloKVWMwvvwetGjLK3dobs/Nctu4aUidPZhKtCADn3
	 N8/8KRvdU72ZQh2dkyR5R679lLj4+Axg+tDW7vNABRWmI+jRknQsxACAoaD9UpzQlTCXJ
	 3fCCC4BV/QoJC5XLgeXKmGMLwjpNVOF+wt+HmMtqkDj7M9xh6HAax/fJH3/PuIiu+IuMB
	 hWsrM99Zho1SwG53x6/TMDrF0TKm37H4SWuuwHkGg5OSQbQxy0/Y9cdFKEHSLeFQaooYj
	 iXke+z4a2DEmhwYigUc1XbEuO0i6f4kJoshMmI99w/9EoRmbiM9vOvkd14egP46boNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462277;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=btuaTt+aJ1DKR0stDUdav/Ln0pTfG+IgnxLhmJtDnQo=;
	b=nU85yIZvbiHyHWpwPuguMG7i9UTgBj5Rpw7YTbJ3g8mDX6sEo2zGuC2noYqGU+7WL+/m
	 no7ryUE6qQGyn7PhPuU/fwV56oR3IAZ/vNblZN+L/QdC4O9pf/bjwPeQki3EnXrZ+3yi1
	 ZAmuscGTXbyM5rPg5vjvrjo4SXGzAPmlSp23ePRzDLDzayUlZBbb00R6bIE49M4MCC31T
	 IZkZ6AqQadj3AN9Wb1mTQosZIe/VGQXwAOdEJsv7qp+hJ58Va8v3P9wANvB8FLimsKYeI
	 60cdfSc7DiX3HI2FWWBaOdujZ05T8SkP1kaKYtkFW0lPRm++6q5++yqYEY4tWJemPvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="r/4Aa3Ag";
	arc=none smtp.remote-ip=91.218.175.102
Received: from out-102.mta0.migadu.com (out-102.mta0.migadu.com [91.218.175.102])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2C2606A31F
	for <live-patching@vger.kernel.org>; Mon, 28 Dec 2026 12:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA2C2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r/4Aa3Ag
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ULIQuUFEqvHwRz0fyNoqmmIp6covrm8zjvuEzENs0s4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798462275; v=1; x=1799067075;
 b=r/4Aa3AgNDoXvGpkFSg3zReEwexxYHnbh0kCbg7QvY42TYxd6Fjp/3fWkKqsbebmp0SCrppu
 2DjkDS7fBn5a7nYnbGC1aIaYWYlPFe0gDNRX6vi7kWOrMQpJlRw52BobgDq9YgYFasyGjnlaorC
 ABGABSDm+apSOvmm2g2F5k3Y=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 49971e5f83d671b1;
	Mon, 28 Dec 2026 12:51:14 +0000
X-Mizu-Trace-ID: 49971e5f83d671b1
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: jpoimboe@kernel.org,
	puranjay@kernel.org
Cc: peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/9] objtool/klp: Ignore R_NONE when inferring special section entry size
Date: Mon, 28 Dec 2026 04:50:37 -0800
Message-ID: <20261228125043.92863-4-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228125043.92863-1-dongtai.guo@linux.dev>
References: <20261228125043.92863-1-dongtai.guo@linux.dev>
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

For a special section without sh_entsize, create_fake_symbols() infers
the entry size from the first relocation.  The linker can turn a
relocation to a discarded section into R_NONE.

On arm64, arch_reloc_size() returns 4 for R_NONE, while each
__patchable_function_entries (PFE) entry is 8 bytes.  If the first
relocation is R_NONE, klp diff rejects a valid patch:

  error: objtool: __patchable_function_entries: missing special section entsize or annotations

Use the first non-R_NONE relocation to infer the entry size.  If all
relocations are R_NONE, skip the section as it has no entries to keep.

This was only reproduced with hand-written PFE entries.

Fixes: dd590d4d57eb ("objtool/klp: Introduce klp diff subcommand for diffing object files")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/objtool/klp-diff.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
index 50667d906aae..167bfbc2acc2 100644
--- a/tools/objtool/klp-diff.c
+++ b/tools/objtool/klp-diff.c
@@ -2016,7 +2016,17 @@ static int create_fake_symbols(struct elf *elf)
 
 		entry_size = sec->sh.sh_entsize;
 		if (!entry_size) {
-			entry_size = arch_reloc_size(sec->rsec->relocs);
+			for_each_reloc(sec->rsec, reloc) {
+				if (reloc_type(reloc) != R_NONE) {
+					entry_size = arch_reloc_size(reloc);
+					break;
+				}
+			}
+
+			/* Nothing but R_NONE: no entry to keep */
+			if (!entry_size)
+				continue;
+
 			if (sec_size(sec) != entry_size * sec_num_entries(sec->rsec)) {
 				ERROR("%s: missing special section entsize or annotations", sec->name);
 				return -1;
-- 
2.53.0

