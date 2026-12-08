Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692923;
	b=iTP5eou1mpkz4SoPBXUEC6P7Q/883MQQWKdiuCgjdCAxAUkBWWrv385xOTDLbtX7H2C7
	 BwN2SNUQfXnxpOEsDadsd3WGvEWEmatD6S24T16RxjZ63fZo/xx47sjqLq2gevtEOtse5
	 UPwXHJdHfruyfm0WKURW/7LqMPaHyahvFlaZxTX393cMzylFwlxYNJiuKmMms0WvfX42U
	 9SjK1Dm4F3WjdMU1BmXyJgKqdpNC5n9AmIkxW35BEzCj7MSGt/Woi5DyUxJ2V7pvXxinE
	 lIr4R/sbK0+JyJswkrmpF0PE+wrpzaatJA72cHtlFqHC2DmFqpwEZaxUVvFK+I0ASqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nQGBp0i9g7Ts4j5DxW3zUX2rgfGknlInCyDNDJDOmLo=;
	b=fHADTD9QKdcWPjnHG+TIYQ73rFmxqPexhW47ohdwhFEA1FpffdyiU9Ak384b474AUFcX
	 Ac4+5n7Fubw9GQ6DacSygCqdHyaexDhv5bz7PkztWbfrNxxCqpu6mmuFsUy8OlRd2QMwh
	 57OrK8D4xQpNHikhCUYDoXuLUO/yWXBH8DGOQEi64HyDQzXkq5XuZXyLAUhwXwPOlx7KA
	 g7EfEEZ4z02m32cYOZ48Yf6oV7NUALgrQZdPCDcHKYFxASZYc6Eje13qnzpHNy4dHY5Ms
	 yGHecuxUQ2zgdsdBIk74mEBA53QDeDTzh3fJFmA0+IRGc5RgMVwjU0CuNVvq6G6CEuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFzq4m6C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4212606A31D
	for <live-patching@vger.kernel.org>; Tue,  8 Dec 2026 01:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iFzq4m6C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737C91F0092B;
	Tue,  8 Dec 2026 01:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796692923;
	bh=nQGBp0i9g7Ts4j5DxW3zUX2rgfGknlInCyDNDJDOmLo=;
	h=From:To:Cc:Subject:Date;
	b=iFzq4m6Cuv9iz4ZDNclmTtJcHvr7thMVqvJagTDuVHIpzRi+9lv9u4FEdAFkdJBcr
	 PTeZ4XhE7/EvbMypEeJ3/HOKVL1yh0sxasl8Tb95449uPOGCONMHqZs0hvgrnXSmAd
	 rxxmDYTEHa9xO2ZhqkG6X9zHqd0mbgHmrENM3mSaQEPO1KQRHykskNTWmgM1yCoaDp
	 w+tVfI2GBtd3dI6phXEohH+1oW2Im2EPJ2iXT657xsKuxQYcv27p4xGlw8+Hwbwbyf
	 VLOtIqu/n01zUGnQhSia8e4iq+M9dd6+0y1JRPCrrPWaOkAfsHLHTjoXUhyWdR6XBD
	 9A4zHpj8DxXmg==
From: Song Liu <song@kernel.org>
To: live-patching@vger.kernel.org
Cc: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	Song Liu <song@kernel.org>
Subject: [PATCH 0/2] livepatch: Handle .cold parts of functions
Date: Mon,  7 Dec 2026 17:21:51 -0800
Message-ID: <20261208012153.999193-1-song@kernel.org>
X-Mailer: git-send-email 2.53.1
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

With CONFIG_AUTOFDO_CLANG, Clang moves the blocks that the profile says
are cold out of a function and into a separate "<func>.cold" symbol,
which the function enters with a jump.  The livepatch stack check only
covers the function's own symbol, so it misses a task sleeping in a call
made from the .cold part.  When unpatching, the livepatch module can then
be removed while such a task still has a return address into it.

Patch 1 makes the stack check cover .cold parts as well.  Patch 2 adds
selftests for the .cold parts of both the old and the new function.  The
tests use GCC's __cold to create .cold parts without a profile, so they
need GCC 14 or newer.

Song Liu (2):
  livepatch: Check .cold parts of functions in the stack check
  selftests/livepatch: Test functions with .cold parts

 include/linux/livepatch.h                     |  16 ++
 kernel/livepatch/core.c                       | 143 +++++++++++++++++-
 kernel/livepatch/transition.c                 |  24 +++
 tools/testing/selftests/livepatch/Makefile    |   3 +-
 tools/testing/selftests/livepatch/README      |   3 +
 .../testing/selftests/livepatch/test-cold.sh  | 141 +++++++++++++++++
 .../selftests/livepatch/test_modules/Makefile |   2 +
 .../test_modules/test_klp_cold_mod.c          |  84 ++++++++++
 .../test_modules/test_klp_cold_patch.c        |  74 +++++++++
 9 files changed, 488 insertions(+), 2 deletions(-)
 create mode 100755 tools/testing/selftests/livepatch/test-cold.sh
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_mod.c
 create mode 100644 tools/testing/selftests/livepatch/test_modules/test_klp_cold_patch.c


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.53.1-Meta

