Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797233335;
	b=jaWYH/HGqftiAxdoLs3Gw5J7Xoog/MRRszKcQw6qaiy7SoZA3AYxrEurCKARRH3OOrEa
	 T4dUyy5ewwqCGiCf3EBC1KmY+yQU5rDlpOYCx2rfXMy17cbHyYVn9ORabwXcyAX2t8pVf
	 viGVwZ4mAVjjW09uXdPXSlvwKdZzh3UH4R0pTUSyEvYwRGbJY7PY0bwzMMvX9YYeuXk4a
	 a+mn5Sx2bEvhgwAyw8QT5bBvxqT1YfbidG3rSA66DLQ49JxqGavsL8rJKNIVr+VYSqI/a
	 0GeBJkwHbz0sh1ucaq9+MX4RFjtSiNFygIQ1oxfkpEXwjBY7O10N/uTL6h2OVdkc49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233335;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	b=FxJNutyoTr6DotiMXdlEmh/Z+ZpWlsXfyxrrB8Uk/BGDdjxKk2Du/QUL2KUv94nyz2Qj
	 SUPkomHLqSKMGTIgeHJBWqNtaHImJpFgjOsKQVHMmGkUIgNyKRXWH8+WB8p0SZZNqgLln
	 uKB4U/7Fxk2QiIgxJAa+ANTjejXJeU1ChqhqpRSqhUh/snUDOqq7kNqyrFLQFfzp8Ogai
	 J9HZmko2CKhwMGkxARieZTSafnleHCSNEpn3EnHNigTTiMf1b6rcxKapOMOVudJfW9c6q
	 Sk/EKM5w88rWgjVuFLkrmDRB18r7Pt4XgMhTM73vn4wG4CmSymtOv19x1M1gm8JvqXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx1nLUiR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4694606A334;
	Mon, 14 Dec 2026 07:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fx1nLUiR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 052AD1F01565;
	Mon, 14 Dec 2026 07:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797233334;
	bh=NsSRKS8hUrdYVoP5tfWe8WD2eEXqp4jWYPD79l2b23I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fx1nLUiRAELMlPna/ddNFh7t26fh325gBkqiUWATUBv7q7NNbTmLl3LXepomBO6B6
	 xlOtub/pRRxzZscErAoo5lSaUN1S1vzQtY3lGjopjTSBfTbWlRly07kAwReDbk9StP
	 +vS5IXISn6V4tF2VKwdvDy4D5hM8CS+FIXC+JFqwTV0ODrfBDtEV/ZsHW4uTE6g0Ea
	 eCogMwPQet+UfdVi0J611PGo6SKhL4NiONAE2D0Qzf4/qU2+9MUKFGUBM/HoPFGNK0
	 UT8V+hDy1GHRFRIIxLYw0FoXbTCZxiqLwTPzwtiiwsMNiUxQl0uElqOt3+1pzQQ9UW
	 s3wqkkX+8ecLA==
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
Date: Sun, 13 Dec 2026 23:27:53 -0800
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

