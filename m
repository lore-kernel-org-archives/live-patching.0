Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004790;
	b=Fp4k70RGaMcGgy3JtT8AlS3JuhAOgvJyE7oYaYDUT+lEb4hnnUglO+FL+/KiruuyCc7b
	 i7aiziVaccllhesfTh+rRefRm5MXXhfckWdOi3Xqx4EggtbGBBoE1OdWs5E6Zga42ieZt
	 CR9zjj0LwX23AeJ0pSlIOYcxYzZiLDCtQ8awgTXICFFxxZrQOJo/GsXnypbwmNpSaE36q
	 ZTjHmeWHKVpXcjxPwiuK+GG8U7PY4EXp3kYM7A+HZPHXJ7iW3YHMXfXx/PkAlySihmJRL
	 nVIDwJVrz92lgnIKOc/PWrwuoXYfowMoIP/UeXT4HRSty+107SPuXqATZCx5W2FuedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
	b=xvVyKGo9n2d3ehEreiKZlcDzGjwgZi2cVqCcWqsVlfy+179zdJkVqzAtK4aCdXyOznOL
	 3+fqm2IYWrgUUtAcLw+gqn4ByKCfRlaNqyE2Q9bmXn2tLIxALfV+emfRD71FvRIs0xX1/
	 wJIz2dXSckurQFJHWAOEaa4yRLAfWKPXHK6O2Fj3Xbs4UZtHVlMMdVB21yIFkQJnZ8Xww
	 Fv7i06QBrnTS1inOjGNnMyHOUBVHsfPm+IHP0z/gAQfhBvk0ri/5L24E0x8SZ7KMP81k5
	 6AuOQZcuflNPBB8zCQvOnVdBf9n1Tu87MxzjGkBZ16r4ZGX/C86NuaXke0gqOB8S4UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcx52jCp;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DD1606A329
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 15:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DD1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vcx52jCp
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b54096b2d0so738578a91.1
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 07:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004789; x=1797609589; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
        b=vcx52jCp9Z38LLEVezYeW5FRQqW3RJoJBgj0616vmgsZwV+o17GuSCPPadzSVcKtEY
         /IDPWOdvfQeSlVs0i5eE7FcDsjv1YH2dVV+7jyaFra7+eTTtAGK+VBlNYwLajotQljXu
         Jtvks+ET8cGo/rt6QQ28xxMfDPWct50j3EtmvxO8wbzD9avferbJJDfEv0yQK32IHPxp
         61b8zn6Crq+yOrkFCWrwlHSzX8EtEpf+Vf5Z9CRAtNeiG2KNMyZqoobhINDxgvSeDMwd
         sLiISx1YGRWbeXNZTCTHb5HRQkmrdAKfjsIjxeAokGu/HIWbTE62hLewqV99ZRtHIMOO
         tm/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004789; x=1797609589;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aPr1NGP5g6Ts+sYBtVWPgQIuVYhEShnM9ovoHLxc0BM=;
        b=kjy+Z2WdLdG16Ee+PgFVWJJ1Eh2s7Pryi7P0a5HmELv1Bs9bWbQblc86eE3646/92Z
         Va3VGIG/V6rp9b7LLyqzb20AuFw3+x2lyW4eRNd/eRgLXGnAbnq1wJ3Vt/hXMbha163b
         AjjOF+1HF/UHca5zHP/Y341pBXIF+rKNyXOTBu+VEl2crWaj8PJFjP0lCb3eqait9lHN
         FLXDyRv0E3r2AkdCtD7VBK2qsmoZcLNQ7rn/W+JI2tuhVUj7N1rOI2TNtawSKl0cqlPW
         EDmcLQV1q09coI3sWircGTXLL6c8xS+t1z0vFNE6C2kBHYghhkZ9KGWhLQv0U3tyTRQQ
         5UuA==
X-Gm-Message-State: AB4q+uGC5C3XThKRPpsrI7E3cV+m1vACWXbCoYLCtgMmu6Vsnf+tePe5
	7O7yHSkfHn47UuzFfAflvLKUSrhmyueK+e41Bx+ck9HZTRrQj3Vxpm+0
X-Gm-Gg: AZFdTZfc9q+32blw02ySq95nTRWzmWtYQ9PqVtTOl2pbLK/QuhYeGrtkO3H89w/Ujg6
	fCYYjNlfFwqacex1wfVl+MYNlvzA1g1hQTleCbf+C3mL3rRTomcFdmP3X5yCRkF1v1P6TBydPBm
	KJ8F7RWHTxYlwpJcr6MHaGjGUOo6zs2zb1UAoTeBDtRGGjfYG+w8yRaXVtSn8hvtsYak5GJc9+C
	Z9DPYW+muSjT14N4FRPpojLVxoq4H1pl2+LL8lAie3IWdEqqtTx9ZKPecNGVeSHSknNE/ufybyh
	vOGGCs6kp+Q6M+TzQkZciYjUZJwkAGQ9+WJukBfI3s98A3WgDBcqFO1IzTGY2Uge34ASvdLfvGZ
	5g2oP19Pta6p7l/EEdDPOuJYTfIlN3248XJiRuRUdcPOYSJfdco7V6cSPb6LaUqj4Bbzsa3QwMH
	iWrvRmCmLaH73ciYv+i2Zby6ABoRXfjobUMZyCqVUuJwjyDjTLCgSp7X5eBLxNWdhtVJ+OnFYYJ
	m8pPKkvb0E18HerKS7t1S21GYAtebGdqpjhgxkJeHKu9vbtInPaWb+71TiekiKqsJlOOFrAr7iG
	sxdcEPqZAwhARZxlaKJA1QbCRnA6kP9GL7KoDVfNDnRut48Y/fdI/dI6HKlcNJis8nDyfZVqN57
	FiibFzRq9NA==
X-Received: by 2002:a17:90b:57c8:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b8ba1c739fmr2716976a91.3.1797004789051;
        Fri, 11 Dec 2026 07:59:49 -0800 (PST)
Received: from yafangs-Air ([240e:46c:2210:543:740a:5877:815a:700a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2166014a91.2.2026.12.11.07.59.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 07:59:48 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v4 0/2] livepatch: Reduce tasklist_lock contention
Date: Fri, 11 Dec 2026 23:59:21 +0800
Message-ID: <20261211155923.77140-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Patch #1 fixes a pre-existing issue on PREEMPT_RT, which patch #2 relies on
Patch #2 reduces the lock contention in the livepatch transition

Changes:

- Patch #1: move the preemption disabling from klp_check_stack() into
  klp_try_switch_task() and use preempt_disable_nested() there, only
  for the current task (Petr)
- Patch #2: improve the commit logs and convert
  preempt_disable_nested() into preempt_disable() (Petr)

v3: https://lore.kernel.org/live-patching/20261126072829.97792-1-laoar.shao@gmail.com/

v2->v3:
- fix a pre-existing issue on RT (sashiko-bot)

v2: https://lore.kernel.org/live-patching/20261123024119.16154-1-laoar.shao@gmail.com/

v1->v2:
- improve further by skipping the second pass if the first pass fail
  (Josh)
- fix race between klp_try_complete_transition() and
  klp_copy_process() (sashiko-bot)

v1: https://lore.kernel.org/live-patching/20261117130848.65142-1-laoar.shao@gmail.com/

Yafang Shao (2):
  livepatch: Disable preemption when checking current's stack
  livepatch: Avoid blocking tasklist_lock too long during transition

 kernel/livepatch/transition.c | 65 ++++++++++++++++++++++++++++++-----
 1 file changed, 56 insertions(+), 9 deletions(-)

-- 
2.52.0

