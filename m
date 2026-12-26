Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798283822;
	b=As/uTmoh5d2j6c/uE283yzrQpbFx+6Zar9mb4P9O+YerkBhTaixkeOS9bycp/n+Pe8QL
	 zOfeVwJ3sHBSpCrTj5LRCC0ltjvKxaD/JJAWccwAeW1OCBPBGMRUnuePi2Bp1sQRIBuBV
	 WfbnPoCxEa/rJzLKFhCrupwigikrdbV2R567TLRM2OYkbIttuN97kWF+J+v4/dEwxaIxU
	 eNPEBpJeEpeRRANy/mvKbB8iZ1sb1YYssC0s/i+ELTfPPFMCiJTEwfaN6INQ2D7HByO1a
	 vTHWgPBXGOo4GDorkr7jZwzHv/RUe+19VMR3jJESM+Vf0NKgTVJ26UPR43RHfLZDELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798283822;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1OHjldunm0ytUE34EH1lGgDQ4+ZIooY0QnzPbvyEtEo=;
	b=IjDaHE0c3tJuBZvuLUDljZd0Un7O1VpTNDXF/fJuwdCs/PV861g2KmbwrlXoT9o7f+Gu
	 6PB1zTL8DXlGI1ou4l4DzS8Nt+V7pFytRpD2+tD3DSbA7BKAMlsXmKFAk3ZHOn0VA96ih
	 OJidMtGDERb7kaSEiGHwcaXJe40hH2n/O+dA8ebUlsyYcO74LU2BkwLx6F00KYmHlBh7V
	 +1D2Jyate8eOF/tVf2vnPYeeEBedc+t4FGnTsvnqfR6GGLocYfLWANp66pl+ecr+Slkr7
	 VuDnmzGkYgigRV1LTrlot/YwcNLsEDglpJFvxO3ypZh1DxNa0yrcoJVf1fWa9LLv3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="Zf0M/D6q";
	arc=none smtp.remote-ip=95.215.58.21
Received: from out-21.mta1.migadu.com (out-21.mta1.migadu.com [95.215.58.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C3606A31A
	for <live-patching@vger.kernel.org>; Sat, 26 Dec 2026 11:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Zf0M/D6q
X-Envelope-To: live-patching@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GncnVq9ING+BSyX5DXqC34sY+ECN/lwqMy0DVXrV7xg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798283820; v=1; x=1798888620;
 b=Zf0M/D6qAb+vqkN+l5yDPOmx0WWezqJc+MdVjsSHQpUtRCjg9AdZh8okJ/eVwv2o2ntXvtZj
 dpVbw15z46Ufmabgg5DTNy3M5tzDDPV52LTnppdlQcLXngKJmbl7oc586Nu7AbLcb/vdUDqdFtX
 4ZytQkGI7dSPR+oJKGLc7YdQ=
X-Envelope-To: live-patching@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a26b8cebeaaec9a4;
	Sat, 26 Dec 2026 11:17:00 +0000
X-Mizu-Trace-ID: a26b8cebeaaec9a4
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: sashiko-reviews@lists.linux.dev
Cc: jpoimboe@kernel.org,
	puranjay@kernel.org,
	peterz@infradead.org,
	joe.lawrence@redhat.com,
	song@kernel.org,
	mbenes@kernel.org,
	guodongtai@kylinos.cn,
	live-patching@vger.kernel.org
Subject: Re: [PATCH v2 3/5] objtool/klp: Build arm64 test fixtures with ftrace
Date: Sat, 26 Dec 2026 03:16:42 -0800
Message-ID: <20261226111642.187984-1-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-280508@kernel.org>
References: <sashiko-outbox-280508@kernel.org>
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

On Sun, Dec 20, 2026 at 04:04:52PM +0000, sashiko-bot@kernel.org wrote:
> Does computing FTRACE_CFLAGS only from CC break arm64 ThinLTO tests when
> THIN_CC is overridden?

Yes, in both directions.  The ThinLTO tests compile with $THIN_CC, and
the test docs suggest setting it when $CC's clang has no matching lld.

v3 no longer looks at $CC.  On arm64, FTRACE_CFLAGS is
-fpatchable-function-entry=2 by default, and KLP_TEST_PFE=4,2 selects
the CALL_OPS layout, so $CC and $THIN_CC get the same flags.  The
preflight output shows the layout in use.

Thanks,
George
