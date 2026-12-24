Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078697;
	b=AiAu6H8OVxjeeZUjYwSh+9LMhC6Nw+JZDfV0VtJ9jJD9l68gDAsdMTsQTPKUpwTzZJjd
	 vQ8j5TVQVbWT3dbDqF72DIJO/grFIBaMPAyE+TtdvyJRM9WxR9fAqi3SnW3KoNeeXGN46
	 ZabdgvEEtTGSlO9nfB6iiapYoFS5zs1Kw9q6n8UhTxoog4xpBEJ2rmhygNQVtF3k+4L//
	 BNwyXVpgxXtUqEfhjx7qcWkU7++OfTyatxq9vf+S3Nm+a+541atkXFN19Dkoz2jFyqArg
	 p20FtNBa0+vLwXEu7e7lgj493vzj6ibcO7fpH83OHVztTJ5N/nHwkrLY4Dd/y5cZPwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
	b=jqbZZ/06k4GZdjwwQh1TA6Jq3/Oq8p+XE/6GfVn3vOqJQAuFQYqviTX9UM7+OiTJXSet
	 qC03T6LaK/xqWhLtEBCrueyK/OS2GQJ09+w6vLqxQ/vviY+G+Vph3Y8HkwautzTIBxxXI
	 aTxoomjSz6tYCC/y0aA6owO+lsKOa/U/uSbux3oEtLYoZVItb+HbkesFmmNnqxy1cGPJ+
	 OLNJ6TxhkvLHm3JgDm9kvuO/lSVWLcyJwrZgHSc40FZ7tIm9ujCoAiBmn3dO4Hw93cGtv
	 b5LpJ+3X4ZnArfjRLk8TrfMXxVrCFgmVr/YSme0XgPVvZJAY5UVuPa/MC5YEPrWmESQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG1FpsWl;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C7B606A33C
	for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8C7B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qG1FpsWl
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso1135286a91.2
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078696; x=1798683496; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
        b=qG1FpsWl7KWKpCmzNKeiC4ZqoAWpcqlWNillvvIVdbEujnfvA3ZBOQyF50jCqlUMM7
         ul/8KeEHmEv0Ajga6l6mBVbYkrtWd0SPnKee2zQBelpmMxRpCoPKW5YffDbPt2rx4iI8
         X4o7SrMNKAyZ5mSMCxQAMb4cjUoX44CTvaqWBwC5dWlRVtfjw9rKkyu6a89tkWcbn5HY
         dfFj//QccK2M/qk+7E8LNCyYnvwZnc3KBWLKO6N1L6gJsqde65t+ZO3MEjB2KoygoCco
         b14C9FYoOLbHrJBapxTrPF1QsBVN8Sw2pFbLo36g+DvJdlq5pRP4r2CFCJxeG7nTW1s5
         0IQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078696; x=1798683496;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HKihyolLH4A3hAyW3GR1oAnhslUYtJKkYVagEwnHMaA=;
        b=bzm7I7uPfibQ//HXVplitpLmhfKCwZhFvisf9tOPY39eRtMF/7k5qOrAT1g4BWDcrG
         YIv9+5CyLhBOlm/BoqhxCn1f4eD8sCy0DeFMFjwRd7/IsxzdYZw2ggSEn13DYkahKgWC
         bzPFmX7sXROs3e7d2cSGiSJzZH+Tjg1QiL4sp63OyTF8VCBvna0FQHPBVR6lcoRpefMu
         38PcVOip9Txe3nsnTExuMXzGz0G8R4Z7cfeCLBpk3PmZQPBvQ36x6SfemqLe0gCH7hhH
         Wsa+CFPbvTn/Sd941+GvSSB6LPHxNvq+dz3Y3wPPGUrmXxiLfo+6jkqHuE1VTIfEP89s
         ZQ+A==
X-Gm-Message-State: AB4q+uE/SEKhOr4T+AMc+H6w+pLUsYZgB9vAdZ7wevbw45OYPeTrEeLL
	zCCN2HMvHs2JFw+grUG/jUfL7LXCEdB4gn959JeJ8B4B48WRN660qc6f
X-Gm-Gg: AZFdTZe1ayoZYSVW4m3KWKgFLfp5he3ppT29Cvyu3Cgnh2nHuIKzifwsycXi6ACEP11
	Dkpypcjg2SZ2+Nuk8f1cBJRNU6Qbpa4sGnhxFFnqSzDhtjprku/0MmO/VEE0M51bqwMRIZb+asY
	C0k7JOmpW5rzRRIQ8Iu9p5t6bh2z9+62Rkn05i8kMfFQRT6IW/3AdPKBFaLgMKx2IrJjcrUAI9M
	bXJ1p3Jj9F/A54UTrCVwZnyxsjUlNBeZz+CPHv2aWNKLXSjZ5x089Tg1KTayYlC2bJ5P0curBj6
	AMLk8aBNb2l/9Ua3107Gri8anAzNkNycmvxIeWMdSyColsFAgYmNWGojLGObIfEyAVtkQjxN2Xz
	NgiJV15cD3uTYT1K9kq9iY0AKdXgK0BU0sfN3m8V6GUfKhLZEBFJpkrD7LezzOUKdfE19eyhIz4
	5nIVqT+8P6KFB2lzVCB/NJs6h31o+VfpYpsPXsvMDeaF6IV9RRIYikJVl37Td1gWY+js0EUKKwI
	S8JBofHj2sHrLheZhonY5ltCnxI75fhttOAhQzBI0U54kDNBi077wzVtcAo7o1J2HT052PXlmqE
	2G1fhIiGMT9o1++FTm0pZ259Fotlu4g3Xy7UZZPvxOr/0bBEOxavAwAcnoO/gWItjZXRuMQOK64
	Dg8loSlIP3O5LJIJlIUYnYHs5dCsvPk+t
X-Received: by 2002:a17:90b:4c45:b0:3b9:b949:1379 with SMTP id 98e67ed59e1d1-3bbbb7d39demr6938615a91.56.1798078696107;
        Wed, 23 Dec 2026 18:18:16 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:41d9:d74d:bef7:e815])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm12286895a12.14.2026.12.23.18.18.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:18:15 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>,
	sashiko-bot <sashiko-bot@kernel.org>
Subject: [PATCH v5 1/2] livepatch: Disable preemption in klp_try_switch_task() for current task
Date: Thu, 24 Dec 2026 10:17:58 +0800
Message-ID: <20261224021759.37443-2-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224021759.37443-1-laoar.shao@gmail.com>
References: <20261224021759.37443-1-laoar.shao@gmail.com>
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

When klp_try_switch_task() is called with task == current, it invokes
klp_check_stack() directly without going through task_call_func().
klp_check_stack() relies on preemption being disabled to protect the
percpu klp_stack_entries[] array.

On PREEMPT_RT kernels, rwlocks are converted into sleeping locks and do not
disable preemption. As a result, running livepatch transition on PREEMPT_RT
triggers a lockdep splat and allows another task scheduled onto the same
CPU to enter __klp_sched_try_switch() and corrupt klp_stack_entries[].

Explicitly disable preemption for current to ensure preemption is always
disabled regardless of the caller context or PREEMPT_RT configuration.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@kernel.org/
Fixes: 383439d3d400 ("livepatch: Skip task_call_func() for current task")
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..ed3310f3507c 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
+	if (task == current) {
+		/*
+		 * When called from klp_try_complete_transition(), only
+		 * read_lock(&tasklist_lock) is held. On PREEMPT_RT, it is a
+		 * sleeping lock and does not disable preemption. Explicitly
+		 * disable preemption as required by klp_check_stack() to
+		 * prevent another task scheduled onto this CPU from calling
+		 * __klp_sched_try_switch() and corrupting klp_stack_entries[].
+		 */
+		preempt_disable();
 		ret = klp_check_and_switch_task(current, &old_name);
-	else
+		preempt_enable();
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */
-- 
2.52.0

