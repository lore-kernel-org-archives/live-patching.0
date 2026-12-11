Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973396;
	b=s09YH5k/v/7Ls4ECIic8J4czdbFC/3JUhcvWeN7FlAuby4yCxHlKdFLDENNaQyuhRBoG
	 9iO9qdz4xrB8bCG50ZGEltjJ546BPrub0O7QwuxMwfD7nsF04XJPBm4HJNj4p98/ZPiCE
	 QbzuxKmJdb+AelC1IE3Ycy/WbtPe/dFxF0sYi46CmAcS/k4INJ0f9jY4CHtrWf1JoH/rg
	 N3xA8P7KPHeB/DVTTMA64Mfcnw8MBWkqcd+rS/pYqzZcUV8aU2mQBeuatQphmAusm8XwG
	 Tu17/ojBUyrz3rz27uNTTJNej6MAuhtWP5f+QHen7H0oKxkTIrPtIV4qzFiRca2V1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973396;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=3JDF10FWxQ/p6XzzqX4WFJAGdWGgKHNG7Pe9a/Txj0I=;
	b=Ci7pFMZ3qPRnYKVaWVeni38ngLO3pLAxBNCEj4taFzf+E389VFZyQMT6K2hCFJgzE5Te
	 wmfd4JYiC5XoUqNkgV8gdoklS7Mb7Hnr63huE7P9QuJyFDaexkHGVoc7uCchSepfSZO3c
	 Bh5bZX/fpv2qCwfvkbzfjbFS0Ovwycw1pNsAbi1JCINoeipdNKgh7LP9ftBmGA+5zK1X1
	 fMWZZqBUbHaNjDgCjcp/oVuWk/h1w/1VSUfksyLoXzi5vV45Ym1EgLXsHySpIG1Z1PNeg
	 11FlzqkzNmcNNbPOdKx88x2umIbsvwJTZxLB7ixID0IvwW9rYskow2xqYOxu6Lag1ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b="rGwiPR/L";
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7502C606A684
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 07:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7502C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=rGwiPR/L
Received: (wp-smtpd smtp.wp.pl 24470 invoked from network); 11 Dec 2026 08:16:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796973387; bh=3JDF10FWxQ/p6XzzqX4WFJAGdWGgKHNG7Pe9a/Txj0I=;
          h=From:To:Cc:Subject;
          b=rGwiPR/LOiExMh+NJfhGiESsriwJmRrFY27kL1isye2nSyoQu/tUsMq5zPiw0N1GT
           EbAMoU57eXNHT1ZOqG11EsmNlZrWdTMigv1USlNba4GzIkeBYxa8PepBTuhvV28F/B
           Y9NIX4xeT08RzZPZkRJydjY8ITcpTbi0oxcHqO4C6qz1vsn0WTgppjEF0PpryLzsPq
           Tp/do5S5J83Ge8Ri9FblWKdaWVF6Gy5hVk7fGSU1ueNK259lkQjXcI8aR+AwY/I7Kc
           kkhLuXuFSqnG54f7WuVsJFduYKPOV7M1DsZeLU7Hxm//EZEUq/STYil4GxUsToFn2L
           q6c7tWey4XGxw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linux-modules@vger.kernel.org>; 11 Dec 2026 08:16:27 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: linux-modules@vger.kernel.org,
	Sami Tolvanen <samitolvanen@google.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Daniel Gomez <da.gomez@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jordan Rome <linux@jordanrome.com>,
	Viktor Malik <vmalik@redhat.com>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v4 3/3] module/kallsyms: enable indexed text lookup for livepatch modules
Date: Fri, 11 Dec 2026 08:16:23 +0100
Message-ID: <20261211071623.20407-4-stf_xl@wp.pl>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261211071623.20407-1-stf_xl@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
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
X-WP-MailID: fbb698920641d2fd35cb0dbde3e5d724
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [weP0]                               

symbol_classify() returns early for livepatch modules, preventing their
core text symbols from entering the sorted index. Address lookup
therefore falls back to a linear scan.

Allow eligible core text symbols to be indexed while preserving all
livepatch symbols, so core text address lookups can use binary search.

Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
---
 kernel/module/kallsyms.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
index 12239bdd519b..ccf71ac44d1c 100644
--- a/kernel/module/kallsyms.c
+++ b/kernel/module/kallsyms.c
@@ -89,17 +89,19 @@ static enum symbol_class symbol_classify(struct module *mod,
 {
 	const Elf_Shdr *sec;
 	enum mod_mem_type type;
+	enum symbol_class lp_or_ignored =
+		is_livepatch_module(mod) ? SYM_CORE_OTHER : SYM_IGNORED;
 
-	if (symnum == 0 || is_livepatch_module(mod))
+	if (symnum == 0)
 		return SYM_CORE_OTHER;
 
 	if (src->st_shndx == SHN_UNDEF ||
 	    src->st_shndx >= info->hdr->e_shnum ||
 	    !src->st_name)
-		return SYM_IGNORED;
+		return lp_or_ignored;
 
 	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
-		return SYM_IGNORED;
+		return lp_or_ignored;
 
 #ifdef CONFIG_KALLSYMS_ALL
 	if (src->st_shndx == info->index.pcpu)
@@ -113,7 +115,7 @@ static enum symbol_class symbol_classify(struct module *mod,
 	    || !(sec->sh_flags & SHF_EXECINSTR)
 #endif
 	    || mod_mem_type_is_init(type))
-		return SYM_IGNORED;
+		return lp_or_ignored;
 
 	return (type == MOD_TEXT) ? SYM_CORE_TEXT : SYM_CORE_OTHER;
 }
-- 
2.52.0

