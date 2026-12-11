Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973394;
	b=ymdsutldw1fuxh3qHwDu96pM/hUj6FM6KytwFkfkezFHKs5bxtjls5KgebR26KsYoKHe
	 JtbGncl30XT2ZDBfrTaMIJP2RAqo0zK0YGF4F56qHbWFa+XDyo2dmiyF+iZVBB4nUAT09
	 nORq/Zafv85HCXZJ5TmJkrlqgFxP4R6gEhKXd3lmHSCM9r5IivbXmTAH96MVIVrpAZa67
	 ORYF7AjKliG7EEqmLwBaOLA5VC0yXSinoquIt/oiJJ7OwJhD6lXFzd2fK76fIFqjzl8OR
	 F/YJgjNqGNjtH9Iz/+B1546DSJWl5TruHntcL8qi0YRv8cktAD/0MYEAvUZpmJOyYcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=5dX3aLEqi63FMqEOPITZUygOAQfPiq5+fkf6VgBmCPU=;
	b=wa/z9ff+gRER/bokyAZFWV+qA3mEYMunBWIVSH+UdUUIa2D5Jg0LhioQ3mKRPw2K8Ofv
	 DTEbcxNdxi+9Q8CpGqXT5e9V6axFXRUM6NI3F7w10pcluXp3rWe872UC1lBH+N1h/V9zY
	 dJkW1y8fvzX75lfnqTU0hO78V2XUchpKlzJ7WuKeI70I2liO9mSjlI+vMZVlv1n1AtCQk
	 kyt63g6GMS1ak+JZKQIih7PrkkHo/mq/vn8GYIMcWr7zLbXPGACZO74Bzd9u7neN9bCxt
	 FjqhlwIK2qvZ48WNiCLpGlKu/IYMc+PmStL0yYa57U9TzTtl3fDbTEDSIKV2rVHiiaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=DBUC8xAY;
	arc=none smtp.remote-ip=212.77.101.9
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09460606A327
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 07:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09460606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=DBUC8xAY
Received: (wp-smtpd smtp.wp.pl 31427 invoked from network); 11 Dec 2026 08:16:24 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796973384; bh=5dX3aLEqi63FMqEOPITZUygOAQfPiq5+fkf6VgBmCPU=;
          h=From:To:Cc:Subject;
          b=DBUC8xAYS4lLaoS/KvXXiAXnxN4oP8rXCbi4rbCTUoHWftAMR/7IU+jgh8vg5GRPE
           O4MT10aeH/gfNVAQIrb3kQzYbhetz+UEbaGcRePRQNYPSpuq4a4g+LEfH9Fh5hJzbL
           OLSRv3u9kKE9o6eDf5JD+R7kKOUkdqdmDb63tu/qONAR6chZFhTuK6yLv4oFL3LlzQ
           ZFhDf/oOwgBf2BjaHSEkmNrNhG464i5HnSx7LIB31IkiAZKhHnLIxNVlVolURhQSK8
           G65hov88iqyKjfClveKj3sC03dkk4ZEu+GIWr+CCr9D67i51a/WemsbAWoxo0VNHbG
           hP6e40NJdUJCw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <linux-modules@vger.kernel.org>; 11 Dec 2026 08:16:24 +0100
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
Subject: [PATCH v4 0/3] module/kallsyms: sort function symbols and use binary search
Date: Fri, 11 Dec 2026 08:16:20 +0100
Message-ID: <20261211071623.20407-1-stf_xl@wp.pl>
X-Mailer: git-send-email 2.52.0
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
X-WP-MailID: 72d5546d320f5647e19931b60985379d
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [IVP0]                               

This series enables binary search over a separate index of core text
symbols, preserving symbol-table order and supporting livepatch modules.

v4:
 - drop sentence about built time increase
 - add memory additional memory usage information
 - use symbol_classify name and enum
 - remove unnecessary +1 offset from binary search indices
 - remove commented-out debug code
 - initialize core_kallsyms fields in order in which the data is laid out in layout_symtab()

v3:
 - preserve core symtab order by sorting a separate index array
 - index core text symbols rather than only function symbols
 - enable indexed text lookup for livepatch modules
 - rebase and update commit messages and subjects
 - sort equal-address by descending symbol index so binary search
   selects the same alias as linear search

v2: https://lore.kernel.org/linux-modules/20260327110005.16499-1-stf_xl@wp.pl/
 - fix searching data symbols for CONFIG_KALLSYMS_ALL
 - use kallsyms_symbol_value() in elf_sym_cmp()

v1: https://lore.kernel.org/linux-modules/20260317110423.45481-1-stf_xl@wp.pl/

Stanislaw Gruszka (3):
  module/kallsyms: include empty names in is_ignored_kernel_symbol()
  module/kallsyms: sort text symbol indices and use binary search
  module/kallsyms: enable indexed text lookup for livepatch modules

 include/linux/module.h        |   2 +
 include/linux/module_symbol.h |   6 +-
 kernel/module/internal.h      |   2 +
 kernel/module/kallsyms.c      | 195 +++++++++++++++++++++++++---------
 scripts/mod/modpost.h         |   2 +-
 5 files changed, 154 insertions(+), 53 deletions(-)

-- 
2.52.0

