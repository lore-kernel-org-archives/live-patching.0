Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973395;
	b=mAdU7AN0zFLxeSdkHuubeypm8uTWiaXwHFheLaUFV9U/C4EzWvs2/gk8yLWk1vYr5AVg
	 QFt5bKFaXgiicTQtf7IC5kfB4f8jsBtvIzAGYMsOSMKRgbWq8nqm4+ecQU6lhBwTqOozg
	 jXp7v2imR5s8x/marjY7cahXXM3Vs+RCMn9IcONC/m0JX3kpmi8boQAxwJQ3OvazlwnZq
	 fOygwCQ1Sr+oUX/wrUTirNUgKVv0DAgcu/AjcCxgWsFsPM6eoO1B6YBVFsiJynnpu+meJ
	 /jXPkKInRQ/wVBeAKN5mXR9ZqnKadidtrFnZO1eH5vg2CBrOO8S90l5qfeqvLWnNoEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=hM89gvBtu7oDw9rq5e1xay5eEgxOUzjgsQVNjCIIk7w=;
	b=z4nKJw7sd6gPPYJ8AkjAqsmBwbann/Z2JppFcZYJcoLzgy7do7W45QYQ6xw4CMn64C0X
	 fVvxRfvBIk12NINsqWQF2yR3QyEhLCJqV3ERCLeeu4uyOXoK9EAm85y3/kuWXWEDEzHpO
	 5Egf1SZn7Dih8JnkN64+Gx+CdfwSwm0fVLUtI/Ztk3y2O6aIzvq4KEp7/UTf4kbBMTefo
	 hMqKkeI474f6GySBvdVmdLmdxNPDmYPI0qiCTa8h+lTfzina7BV9/0o7UzLaxgDsbV6dN
	 0x62LKr+M3pQuHI7iFFMwu5paWtjeEAr9oMbAZJjYM0qSYGlssNPIMR2jLDyKJj8d4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=bZMGNUam;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64453606A331
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 07:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64453606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=bZMGNUam
Received: (wp-smtpd smtp.wp.pl 16219 invoked from network); 11 Dec 2026 08:16:25 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796973385; bh=hM89gvBtu7oDw9rq5e1xay5eEgxOUzjgsQVNjCIIk7w=;
          h=From:To:Cc:Subject;
          b=bZMGNUamQhndOSPNWCoMOZ3Yx1v4hvpaxy5PFdT6MFpHD4JxuTsUFouWQOMKjKiSR
           bFxu+bCl4nyKfYPlqkwjSI4aY5B8yqNnmwVHf67FKxcoPMcB7n9ysAH6/vTqtgObVl
           NrLoifydT0wrx2X8QQv28NMI4M+v1+8/QwDnOfhTkK3TAzIJTGget/G04a2ZUw/qa3
           neai6wOliQnCZgA8k636Nm+S6/PWtFsNUJvPmkrV5WWBHqgo1bOnh46N4HAd8vnp44
           6I9fBQ2bXXSC0tC/0FfuplggZrY7AO2QX8AeVRpVGq8BmzWZ5nducMVErSZh2wmQWY
           xTQ2y4uM0kDcQ==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linux-modules@vger.kernel.org>; 11 Dec 2026 08:16:25 +0100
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
Subject: [PATCH v4 1/3] module/kallsyms: include empty names in is_ignored_kernel_symbol()
Date: Fri, 11 Dec 2026 08:16:21 +0100
Message-ID: <20261211071623.20407-2-stf_xl@wp.pl>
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
X-WP-MailID: 5c486111de52420e03278a3b880f814e
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [YfME]                               

Both modpost and find_kallsyms_symbol() reject empty symbol names.
Handle them in the shared helper to avoid duplicating this check.

This also lets is_core_symbol() reject empty names referenced by a
nonzero st_name. The reserved ELF null symbol at index 0 is preserved
before calling the helper.

Reviewed-by: Petr Pavlu <petr.pavlu@suse.com>
Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>
---
 include/linux/module_symbol.h | 6 ++++--
 kernel/module/kallsyms.c      | 7 +------
 scripts/mod/modpost.h         | 2 +-
 3 files changed, 6 insertions(+), 9 deletions(-)

diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
index 698d3db2b37e..b93ef616a3f1 100644
--- a/include/linux/module_symbol.h
+++ b/include/linux/module_symbol.h
@@ -8,11 +8,13 @@ enum ksym_flags {
 };
 
 /*
- * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
- * not useful for the kernel, for example, they should not appear in kallsyms.
+ * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
+ * These symbols are not useful for the kernel and should not appear in kallsyms.
  */
 static inline bool is_ignored_kernel_symbol(const char *str)
 {
+	if (!str[0])
+		return true;
 	if (str[0] == '.' && str[1] == 'L')
 		return true;
 	if (str[0] == 'L' && str[1] == '0')
diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
index 65537faeb2df..f0808484f8ef 100644
--- a/kernel/module/kallsyms.c
+++ b/kernel/module/kallsyms.c
@@ -292,12 +292,7 @@ static const char *find_kallsyms_symbol(struct module *mod,
 		if (sym->st_shndx == SHN_UNDEF)
 			continue;
 
-		/*
-		 * We ignore unnamed symbols: they're uninformative
-		 * and inserted at a whim.
-		 */
-		if (*kallsyms_symbol_name(kallsyms, i) == '\0' ||
-		    is_ignored_kernel_symbol(kallsyms_symbol_name(kallsyms, i)))
+		if (is_ignored_kernel_symbol(kallsyms_symbol_name(kallsyms, i)))
 			continue;
 
 		if (thisval <= addr && thisval > bestval) {
diff --git a/scripts/mod/modpost.h b/scripts/mod/modpost.h
index 666beca685e4..eb01108702be 100644
--- a/scripts/mod/modpost.h
+++ b/scripts/mod/modpost.h
@@ -196,7 +196,7 @@ static inline bool is_valid_name(struct elf_info *elf, Elf_Sym *sym)
 {
 	const char *name = elf->strtab + sym->st_name;
 
-	if (!name || !strlen(name))
+	if (!name)
 		return false;
 	return !is_ignored_kernel_symbol(name);
 }
-- 
2.52.0

