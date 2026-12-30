Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634694;
	b=CzLZBClUBY/f6MCw+1z0QaNTDQTmtfbOCLdqSnAYZGs/g3OYOrd+D5wzCMZdH1e2kTgv
	 F0V3pc4Fi+hktPTUw6poiAoTRbmTcCg80x5PQzst23EzzvIzneOiU2Vo9eSS0WciajdI4
	 kzUJwSJppR2MXp4WsEBQifiuEpLvSLIs2GZQe4txWZUicdDr/Bzk01bEECykJWCfWG2E4
	 eWQZB1iCPiMuPYZoT+WVVdj/7KnZ4tpd2kVZpKdUzYqz60z/N2DCfsfU9vyl9XY8hkNMq
	 FKWvK8N2cykGN/A/oN0e96VP34AGHqIRPp3u4N4ekYgj7UNmN0eZ6l+9lJyUuMWyZMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
	b=3p9WQ6ZL3lyBhzv9rXLu/FTBYKfGZ8h6F51rZuloOUUjd9yUnaXSYOw2nZdoHRTK9Dun
	 v+OyuRp3ByEgo6pVbAR8KiLR+O3UtWQQrdvtujcQ4cWpcp7pnqU916yzVXLXSepvUTOx6
	 fwToR+q8/tHVCwT8LQ4gcS3O+1+EwRPZTmX7nobuSG4fGU9gC0FGnZk/dEFNrrXqe2y1I
	 eM+yCoCSR6Xkah/Uf+UCxBwM3t1zei8dt7gUk2hNEizsbmyGJPVZlCOC7lkWnsLlJ7PAV
	 4KdZbmd/tkKvAxeNEc5y2svLNzxlT62gN4fenqjtzJuNNBS33O0Non2XTD6hOX9d5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A8CA606A31F
	for <live-patching@vger.kernel.org>; Wed, 30 Dec 2026 12:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A8CA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w7F1Oted
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso55699665e9.1
        for <live-patching@vger.kernel.org>; Wed, 30 Dec 2026 04:44:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798634692; x=1799239492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=w7F1Oted1h5n7hXNercU+vJXSTLiBD3zY7v/2wNlcjkz9uZK6SXiCwbqPaxYLs3QvI
         IjCp5YKPsEinpkcY74fMzycgw+L9pBeferASabPrBdr+9pcOExD3AVvppg7QaVghn/qi
         zJVhQbIsyWL5ByIj01KQIMFZ4UG9Tko10NKPNj2p5bkGUCPoafBI2Q7XsheDR/b+Ngxi
         7jr4wRmQ4p/xHNcqTea09Zx3uyYfJT36V7DQDKVkUcE1fFvNqpQ7hiXbQiOxd3nXqnBT
         lhWPLkFHC31FUl1ifOqZzAtLsPae/I91yj16FQfQIkjG6YQE5KEhBQ5m05+FcQiJ8uxz
         uvhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634692; x=1799239492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yv/0JC1gmzASEy5tUpp4vspZvF+eF7N5EOpoq84siaM=;
        b=RKr7ECcP5ydMxt2UOURi296mhZE2znr+viV4Mn/X0xHXrh16nm+DdDXCoQ89T8ixXv
         BEYQAF+B5dnPLS9kCIMVoMrQSv+gByTtJSS+VUOHXmCEBtePgab+xst71mpPOBcw+iLc
         k2ek+lrQosTbPwJ9kYm81mwG9pyfF+5Y2Zp+nkNxE32e9WgBImHOsWbhDZm7wPpv7xWN
         kZvVXcMakXlCR3mLkWINkH8uRMxH9xlYP1y8CB/1Wde79Ah7c7Zo1HNt3eBCsw2hJF6X
         DxcASp1uRDBopFK8zFi5nU0A4FqKhZtMVjTSHAGtZX3nY4dfKfGnaK9gIJMNbZBcK7JY
         44Ow==
X-Forwarded-Encrypted: i=1; AL+hErGm6fZw5lecUCF/2wddoMY/gMv9cZR2DWJAUdjOWWKtYalc2TShOe5GCe6gSAib57EQFdkCS0Uh574wCo4N@vger.kernel.org
X-Gm-Message-State: AB4q+uFWaEvVwLTcb07NU1eneOJZNLjpDH+a9DX+cz4DUoxKUcfhJ9iJ
	zOlf+LDE6GVBVALp0RLl4/6n29qJV59KqE8Ufd9lVLoOS6O2sDb0LKPY
X-Gm-Gg: AZFdTZdD5mauYXbEJ8leuMwAYWZy/yepYu3wiSEfgyPAwjDziWxjyB767FLBw8YUkJw
	T7MCEiGZRN+KS5RuJF+yPkZMJ3LtTU8Q007IlSh2aEXb+ONtiOqgNxrCnD98iLxpmpPeKneCGLg
	GaTP5F/m+xJvC2XiB/LTH+ecquxSu51Fzf202DAgJByyZH2GlK6mFNE6F+OdoaBZnTTy09P367r
	LwSlxrKBIaq8lNaEfA9N9GXrZBKDk7a6D96rhH4KwaAi+OUX+E+znBfs6lmO09Ij6F1P5SgCdgD
	lBiuqqzyxPB+52Zq4ZZ+9O2qYoIlKvNtKzybrvaRt+zpKUP5DjxM78XsrE/6K86bPqYrUupJ74K
	A4I5kDuDOOu5TDFEjSRTVnuVhKz9ocgMEbVYgOfVwedsULE58NI+JfG2UyrD3Puf9x1XH6Zzgr0
	w7tIhqumDogYmLE21YPhkqRcTCQ92zlrwU+4PUrXi8s8mGKA89XOwLZmvStTj1tSFN+fs0ORXUm
	19Awn79PnBMJVz12oTHQEd1qDxBXRH9lvEOmCMvwnmjf6HU2MbHgx3mmDUU4cQecD/Sfu7Z3XHb
	abzUCVloMyONvUfqIC1NZ0weOFERkzoW4lzgqx7esWZJi0S+WP4zNcA+1z1ve923cKCpE8mu8hu
	hxJifUDbm/h9Be+S7mlYkEdXFRjlMUXTq9TQl36mzy95h0AgMmisw0ipjUAkJeYXnPZJRRzdVsw
	==
X-Received: by 2002:a05:600c:620c:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdcf8e49ffmr436394025e9.30.1798634692120;
        Wed, 30 Dec 2026 04:44:52 -0800 (PST)
Received: from Developer ([216.234.217.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm877398345e9.6.2026.12.30.04.44.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:44:51 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>,
	Miroslav Benes <mbenes@kernel.org>,
	Petr Mladek <pmladek@suse.com>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	live-patching@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] Documentation: livepatch: Kretprobes no longer conflict with livepatches
Date: Wed, 30 Dec 2026 14:44:44 +0200
Message-ID: <20261230124444.36858-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

The list of limitations says that a kretprobe and a livepatch cannot be
used on the same function. This has not been true since commit
0bc11ed5ab60 ("kprobes: Allow kprobes coexist with livepatch"). Only
kprobes with a post_handler still register their ftrace handler with
FTRACE_OPS_FL_IPMODIFY, and a kretprobe has none.

Tested with the test_klp_livepatch selftest module and probes on
cmdline_proc_show(), on distribution kernels from 5.14 to 7.0, in both
orders. Kretprobes and kprobes without a post_handler kept firing while the
patch was enabled. A livepatch was refused with -EBUSY when a kprobe with
a post_handler was there first, and such a kprobe did not work when the
livepatch was there first.

Describe the conflict that is left.

Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
 Documentation/livepatch/livepatch.rst | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/Documentation/livepatch/livepatch.rst b/Documentation/livepatch/livepatch.rst
index 2567e09..8cd3cbd 100644
--- a/Documentation/livepatch/livepatch.rst
+++ b/Documentation/livepatch/livepatch.rst
@@ -445,12 +445,15 @@ The current Livepatch implementation has several limitations:
     this is handled on the ftrace level.
 
 
-  - Kretprobes using the ftrace framework conflict with the patched
-    functions.
+  - Kprobes with a post_handler conflict with the patched functions when
+    they use the ftrace framework.
 
-    Both kretprobes and livepatches use a ftrace handler that modifies
-    the return address. The first user wins. Either the probe or the patch
-    is rejected when the handler is already in use by the other.
+    Both these kprobes and livepatches use a ftrace handler that is allowed
+    to modify the instruction pointer. The first user wins. Either the probe
+    or the patch is rejected when the handler is already in use by the other.
+
+    Kretprobes, and kprobes without a post_handler, do not conflict. They
+    can be used at the entry of a patched function.
 
 
   - Kprobes in the original function are ignored when the code is
-- 
2.51.0.windows.1

