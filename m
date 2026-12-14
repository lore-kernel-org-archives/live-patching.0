Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233351;
	b=LIiKcuUl3tObfBDVbD+EYCfyQlmFkxe9Fxt3BrTZazfCEgITkVsy52rEIfutPsGT5ySj
	 d1x3TbfB9I2LxEtkVElVbUFmyI/lB8rMgzdRPkQYVDTQsvEsh7bIsQBX1nK1JeNFwzGX9
	 TYn1vt+W0OBkK82/UB2C4K06a7RlA8dWpejDlD4Gwr+xT7TehZLvVoUK/AHxruNx46TE/
	 BsgQNDmqER9qihG1W1iRR2ro6WA0+BZGtl0g6i9mLnkKmAeV8Oo3bF6AX4+8nLOotF1GY
	 P83keuVvboHtoDe4oybkW+KzSWZTJX6EZbCit8MdWI7HNSeeqHhrGvhTAobmzvmjXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233351;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	b=zCLRXN/lndMnePA1riFjL6Lbu7n9b9tiB+xZ3y2c2ZNdj3jq32Y4UYGvfy3ttgScsW+r
	 y7eERRKY80XJwR+oGFrNTeOuQxsRNtMaGNq96sarJOzSSAi0RRgQx2MKxPe5nRcC5Lq8f
	 FGU7r3AO1FG/YLiVp5aoECQdlzKewVdx/+58YUenUK8785FP8gJQkl2pxGR2+VDKvzmSu
	 sQ0O56PGfgfYVyp2CnhDnlBJIdPEueeeHXGY1wktzMmdVJ6xAqd1nkM20tfc6cPQjFTPn
	 RBKAf4OAJVOCvkS5t28pWaT5uoz2m4fcZMkALo8U/UVLgbuNuvU11PDgl+YlAanmtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI2KAhuM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667DE606A6A7;
	Mon, 14 Dec 2026 07:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JI2KAhuM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BF61F01568;
	Mon, 14 Dec 2026 07:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233351;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JI2KAhuMKE+h5zvQhGd3nt0ufG0+vFg5nCIhxz3B/EH5l4kiAXszeD7g+sJljBWPB
	 AZiptUaX9dhIhifDp+2gKMJ/P0Ns7KBAgxSlW2FYdPefJbP3cw5BVA9oayDe4uFGTK
	 oK2QV/Msaiv4AN612e4cxyS2jyexi9W74rK1FXHsjcIv1z4t57h2JCNRnEK3/Rvnlc
	 M72IILW/5VJ9Qu7fGyo6a287MaqvWtINN83F3nZpUI3E0RBOF89AJu5JNUYHh0dHWC
	 XhR2o3JeQYgasvSnQMjAzDDBN9Uly/dnWZ/HI0sJQoHZuZ/c6O/fef1XcFzx5B39Aw
	 eOnEi/Cj6zKkQ==
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: x86@kernel.org
Cc: linux-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	Peter Zijlstra <peterz@infradead.org>,
	Joe Lawrence <joe.lawrence@redhat.com>,
	Song Liu <song@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Mark Rutland <mark.rutland@arm.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	Miroslav Benes <mbenes@suse.cz>,
	Petr Mladek <pmladek@suse.com>
Subject: [PATCH v5 01/22] klp-build: Reject patches to init/*.c
Date: Sun, 13 Dec 2026 23:28:16 -0800
Message-ID: <51f6fbccb28d8123b2691fbf5d4630628a890f0f.1797232818.git.jpoimboe@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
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
Message-ID: <20261214072816.XbWxuiTPT6KIgKqRhNS3Q4mYbDc81yiiaeErsvNEWxU@z>

init/Makefile hard-codes -fno-function-sections and -fno-data-sections,
overriding the klp-build flags needed for patch generation.

Don't allow any changes to those files; being init code they aren't
really patchable anyway.

Acked-by: Song Liu <song@kernel.org>
Acked-by: Miroslav Benes <mbenes@suse.cz>
Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
---
 scripts/livepatch/klp-build | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/livepatch/klp-build b/scripts/livepatch/klp-build
index 1fd405d43ef43..a303a15c4d2e7 100755
--- a/scripts/livepatch/klp-build
+++ b/scripts/livepatch/klp-build
@@ -378,7 +378,7 @@ check_unsupported_patches() {
 
 		for file in "${files[@]}"; do
 			case "$file" in
-				lib/*|*/vdso/*|*/realmode/rm/*|*.S)
+				lib/*|*/vdso/*|*/realmode/rm/*|init/*|*.S)
 					die "${patch}: unsupported patch to $file"
 					;;
 			esac
-- 
2.56.1

