Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052169;
	b=bPfNgQU96zZOqhtGSi8M3eYZA8EpfX86B6Dg3B9qxQjwy46umxVbIC2hqqcrOFJK34pS
	 yvWTYPvofLpL86glJ5MVInKLuEOmlg/sj1lo3HKBDwFEDiykKla+MXVzo06hGEk+JS6Xr
	 Qr5AZ2bPzJZbU5NXcKX2gFdVG5BIrz2j0ByhyUe2UPsX4/jqFT59Ha69KdomJsP+fcC8S
	 zIzMbTHu7PTx63RdBPVEtzFJ+x567PfsVIo0qcxq0sG48kkrGgDJB0NnftnWyBKubP4W0
	 ObZ+gSH5/dK29vgToFMQQzikxRRssFQhWxT+JUwOqaebyxB5Coy2w8DVxde9MOPmwsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
	b=PaKbMyzduKDkfv+Ir9JWsnTf0u49nhzAt3OXeueWKLN3HfOV7CibXF32LyxYz55Ez5+D
	 Zxrm9b8z1IE9fjy8TUBLFhsMy04Q0DBwbfCg91T9n7jUGTOR3b0cXLop24Mv59BIip7zW
	 Oy04DNSKTl0wbJavZbVKz44TiPwlLeeV+qDW+dAXkyG7Zug1h6dlrWNrLEgZg2gx4e2ov
	 1Tns4q1YQ2rW9tcbx/AvO0GYrYcdYE7E6EvHxoOLJ2ZTIyEHF7yc3XpyK2IelNeOqqvBv
	 vmNjvMtTA766aaKwkOlaIpvE38H0OvVxiIOGONMiNJcAH+8MANDihYdjunz0bs8pWxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RbheRDy1;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE6606A31F
	for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 18:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RbheRDy1
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so20339485e9.1
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 10:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798052167; x=1798656967; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
        b=RbheRDy1ND7y9wGTeqUDlGZWSOm/IH+NWjhG3Sk8mbZLQZsFUjzbyNGTThqwbCFPKP
         PzWTXrc75y7S9ClLXUI4VJnmZDEsHNGbfyG/Y8teocZV+Ah+/nko6/HoUqB/yMBe6wr3
         ynkSix+OWHzsm20gxZfiADENMhvNffCBnj7IjqcyoZB/tCsVPSyRj9DCmO+gbrTScd9q
         CGR6M57LTUE7RvIjzbd/Kpt9EBJzPEAauWCOYXYhzkDOU0dTp7a3u0SRjpHxAngYmgq5
         jmRygfCDplrFlha7XRH0rRSRAs5Cz8bcTMhgeSwfRJBQCyujWvDVnIucbmBFNOBXgXok
         KFsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052167; x=1798656967;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARcxaHJCgz78Q/asJ4CNryd/F+aNc79rgd3wR2Z8Jzs=;
        b=rWaf7kCHxn1+7eJL8QPIS8wf5/Yg+Q44DHu7K7bwJSFNkY3AqLP42tK155D0tzwtsh
         63Px72vToUvO7a7l0gbUvlUbgI00gGGiFfnC2Hf6PpKuirhqDUg+zvg0v2y6YZ205gNk
         yKdLRH0lj9A0ut3azaCW0RH5fP/Z5omgBl7lHjrpGLEwtFy04aS1TXcnoz7SzXwcVuPq
         VZDwz9kAx0KLrf5avlOdZZINK3BvD3fTQe7JxjNvSgINhwkkVh6bs7WphHdQlcfNpztR
         hU7CrM36X/1nlZyZoMbF01X19FvCxglbKU+JPruQNemcNJ9I+LSuTcU8RbxLgxf35xrm
         HY+g==
X-Forwarded-Encrypted: i=1; AL+hErHPAA5YGTtN0IeWwhBKgZteidcZYdktmuo23ASIoZjmFKL5etjJZCysDWyC6gyfQ5Ho5YNbqhy50uuKaIqK@vger.kernel.org
X-Gm-Message-State: AB4q+uFMuB7FQXWRkbJiNKQuGtN0lGymyndyZdnOs3+VpHJc5pT7Fvaa
	SQSSV19kfdKiUWBP+JBIzic9wUes8jNXikyV9yvWSAt/Mtfi/liSZ/F3hAdJhTvKLZ0v+sQ9nsB
	eX173S0o=
X-Gm-Gg: AZFdTZeBNKCmtVTH+aBbCIGHyrkOoSbcUg24tvOPE+/CRQ6oo2l2+BZrBoiRXiLGMTN
	pgw/ACextNswLyjDZkAJ5bstl5fCa9EitS9+KV4+1HQoIjNn1SLRFWL7AFqoRbJtgcMmhCzM2u0
	3+BBuFVRncgSlimV8L2+quwo2m0Zw8qCLuc4FltzDI5Quq+StnKT0Fy7g6QfMc29tueu7sbKvUs
	Eyzh3yjeQQC9tGJwy9kkZ8TYRZBrtyTArWS0nevh2CItnoCQLWs4VNZOsZ4jFBb0bf2BqUTEUAC
	n+IeLqBBkhrnfqOpZJg2KGKwHF809dtk/0a7oVpCpzoHtvEupwMbOnIPQFbj6RbeOzY7MUI4epK
	NZ+XdVbW4mBf/Wt4htD+t1L6KeafUqJWMwABmZyCqPAf6MO+s8sxSvcbwHXT8qQomgyQhEd/0Sn
	TUR47B/i/r0Tmk6dAj9mgnry0oUN8VB2PP2b+JJwv3gfYqzvTbC1lf6EaLtD3yLUokg5zdS2W6J
	C8o6Cs0TK0eY8IMu1rAnEBFUChKgAqMtM5r8Fx9fi5/+OkOGiFO2PDyjwHYZO9N4i8BkUQvZ85w
	4rM8l/g14wWtEVjjaIBTflWm8GoZNEUpJWL5RzNUC/EdXtRM99Zu
X-Received: by 2002:a05:600c:42d1:b0:4bd:b781:bde9 with SMTP id 5b1f17b1804b1-4bdccf5d10dmr102915835e9.13.1798052167050;
        Wed, 23 Dec 2026 10:56:07 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm32505499f8f.23.2026.12.23.10.56.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:56:06 -0800 (PST)
Date: Wed, 23 Dec 2026 19:56:04 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, live-patching@vger.kernel.org
Subject: [GIT PULL] livepatching for 7.5
Message-ID: <aywZRK0jHPZsvavu@pathway.suse.cz>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Linus,

please pull the latest livepatching changes from

  git://git.kernel.org/pub/scm/linux/kernel/git/livepatching/livepatching.git tags/livepatching-for-7.5

================================================================

- Replace the wild non-replace mode with a scoped atomic replace one.
  It allows to install more non-conflicting livepatches in parallel
  and update them separately using the atomic replace.

  Two livepatches are conflicting when they either livepatch the same
  function, or change the same system state or use the same shadow
  variable ID. It is just the best effort and a co-ordination between
  the livepatch authors is important.

  The use of a single scope, aka an accumulative livepatch, is still
  the preferred and the most safe solution. Though, some users clearly
  want to use separate livepatches, for example, for tuning particular
  drivers or subsystems which are not affected by other livepatches.

  The feature removes the `replace` field in `struct klp_patch` and
  `stack_order` sysfs attribute. Instead, it adds `provides` and
  `obsoletes` fields into `struct klp_patch`, see
  Documentation/livepatch/cumulative-patches.rst for more details.

  The feature has been discussed and approved during the Livepatching
  MC at Linux Plumbers 2026, see the summary at
  https://lore.kernel.org/r/asdwx-BENZy6dajG@pathway.suse.cz

- Fix building and running of the livepatch selftests in more scenarios

- Update Miroslav's mail address

----------------------------------------------------------------

The "scoped atomic replace" feature is controversial and has been
heavily discussed. The motivation is:

  + There are companies which use this mode in practice.

  + It provides at least some safety over the original wild
    non-replace mode which allowed to install any livepatches
    in parallel and the behavior was unclear.

  + It prevents adding workarounds, like `stack_order` sysfs attribute,
    which were needed to manage the wild non-replace mode from the user
    space.

By other words, it seems to be a step in the right direction.
All maintainers accepted it in the end.

----------------------------------------------------------------

Miroslav Benes (1):
      livepatch: Use my kernel.org address

Petr Mladek (2):
      Merge branch 'for-7.5/scoped-atomic-replace' into for-linus
      Merge branch 'for-7.5/selftests-build' into for-linus

Sasha Levin (4):
      selftests/livepatch: skip the tests on kernels without livepatch
      selftests/livepatch: clean the test modules without a kernel build directory
      selftests/livepatch: build the test modules against the kernel in O=
      selftests/livepatch: run the tests with prebuilt test modules

Yafang Shao (10):
      selftests/livepatch: Clarify test module file names
      selftests/livepatch: Adapt atomic replace tests to provides/obsoletes
      livepatch: Make klp_find_func() non static
      livepatch: Call klp_init_patch_early() earlier
      livepatch: Implement provides and obsoletes for scoped atomic replace
      livepatch: Remove stack_order
      selftests/livepatch: Add provides/obsoletes test scenarios
      selftests/livepatch: Add state test for provides/obsoletes
      selftests/livepatch: Add function test for provides/obsoletes
      livepatch: clear internal flags at init

 .mailmap                                           |   1 +
 Documentation/ABI/removed/sysfs-kernel-livepatch   |  16 +
 Documentation/ABI/testing/sysfs-kernel-livepatch   |  26 +-
 Documentation/livepatch/cumulative-patches.rst     | 115 +++-
 Documentation/livepatch/livepatch.rst              |  27 +-
 Documentation/livepatch/system-state.rst           |  22 +-
 MAINTAINERS                                        |   3 +-
 include/linux/livepatch.h                          |   8 +-
 kernel/livepatch/Kconfig                           |  15 +
 kernel/livepatch/core.c                            | 128 ++--
 kernel/livepatch/core.h                            |   2 +
 kernel/livepatch/state.c                           |  72 ++-
 kernel/livepatch/transition.c                      |  15 +-
 scripts/livepatch/init.c                           |  18 +-
 scripts/livepatch/klp-build                        |  23 +-
 tools/testing/selftests/livepatch/Makefile         |  29 +-
 tools/testing/selftests/livepatch/functions.sh     |  55 +-
 .../testing/selftests/livepatch/test-callbacks.sh  |  43 +-
 tools/testing/selftests/livepatch/test-ftrace.sh   |   2 +-
 tools/testing/selftests/livepatch/test-kprobe.sh   |  15 +-
 .../testing/selftests/livepatch/test-livepatch.sh  | 108 ++--
 .../selftests/livepatch/test-provides-obsoletes.sh | 656 +++++++++++++++++++++
 tools/testing/selftests/livepatch/test-syscall.sh  |   2 +-
 tools/testing/selftests/livepatch/test-sysfs.sh    |   9 +-
 .../selftests/livepatch/test_modules/Makefile      |  38 +-
 .../test_modules/test_klp_callbacks_demo2.c        |  12 +
 .../{test_klp_kprobe.c => test_klp_cmdline_kp.c}   |  10 +-
 ...{test_klp_livepatch.c => test_klp_cmdline_lp.c} |  21 +-
 ..._klp_atomic_replace.c => test_klp_meminfo_lp.c} |  32 +-
 .../livepatch/test_modules/test_klp_meminfo_lp2.c  |   2 +
 .../livepatch/test_modules/test_klp_state.c        |  38 +-
 .../livepatch/test_modules/test_klp_state2.c       |  46 +-
 ...est_klp_syscall.c => test_klp_syscall_getpid.c} |   4 +-
 33 files changed, 1344 insertions(+), 269 deletions(-)
 create mode 100644 Documentation/ABI/removed/sysfs-kernel-livepatch
 create mode 100755 tools/testing/selftests/livepatch/test-provides-obsoletes.sh
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_kprobe.c => test_klp_cmdline_kp.c} (78%)
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_livepatch.c => test_klp_cmdline_lp.c} (66%)
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_atomic_replace.c => test_klp_meminfo_lp.c} (57%)
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_meminfo_lp2.c
 rename tools/testing/selftests/livepatch/test_modules/{test_klp_syscall.c => test_klp_syscall_getpid.c} (95%)
