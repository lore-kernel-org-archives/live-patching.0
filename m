Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004795;
	b=NnAG718g409bCEtDCszFpoN1a+tbPrSPANS2NkMVfPUcd+afJ6zd2JJ8lEJvEkl9Ft1D
	 QkONwgFRS4qEe8HJ+oxFS/QaZh1QJ724PRqP9eRwvfUw+mPg8XyE0R/4teU/SpIhGKwld
	 +stURckgiqNnZcOmRev8AlzxC7uBg6pgC7Rm/LzEa50NjhQr9myXAjqC7h3/xSd2BqO71
	 5CAthRu3i6voVGqPOVYCfrvqJpPXTJIJB+WXGQmZiuA9kBT15xhcDnhsEcWA+W6KzzOCN
	 bQipUcDIe1fuBFM1tDutmpABJ7HamO3ZPQ27cASSVmWKexLGRGe7jXvTCgUh+vUVKzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
	b=KCqA/mJ2oiTjwRHEUi2kiurqErggDegQa/lxieQl0Lb7aK42fH+WO877fX9pBWreCGOS
	 VmQNMHCaJhXKbhSdHxh9RlpcBleLFbNCuI+rNw0mXCC+b4FDXJDppgfnkFPiVFtXAf/P7
	 O28iH7DdjMS5f5Qvl2FdK5hMsOTCmCw988J0UA0da8jKQMbAUu1fHmnMVGgEF90dIL9dP
	 i7UXBy2tQsrOYmUVhnX7PcLs1axnFgUtKqpznshnAbavekimUwTQYu65g6qqg6UqSg/mr
	 Dm9ZRJ1uiC170ktOwE+44zy5/HV0McAmBBGg5Y5AuAIA5K5rJkhWnM6ih8VB7UYpVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WDRx2g/H";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEFB606A31D
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 15:59:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEFB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WDRx2g/H
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cdac6d19ddaso541030a12.2
        for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 07:59:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004794; x=1797609594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
        b=WDRx2g/HBr2f0k68z25EQiNZDGjWJ58NPm4QFccC7D+OoV6VajIZBhhk0wOa+rycfh
         cY14vKVOFrir9OlhIZOYsXilrcws9yJhEgonRBCZP/m46RGKMkePNa6zS154iw/qwZc8
         KPuNsNubOJMKmoBg2x+DYun39opCzW2/P2oUy52Oe9sm/ehmViG+ol14D3BQZWLDhKWn
         z2D5A1o/Q5gV4QPoqkSgpB5As0gpj3WyYjokRIPTTP40lYaOAuawJclGWr40RVy2/K3B
         qxUKBHKH3IU0UcU8UVMT8xEesNEcfPwfZ6Rx3ukSsBOPBYyMJ/FzuVMVv1n+2vTSJAg/
         A3MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004794; x=1797609594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=19dk/hI2bii7CGjje5wflHxHFUvlsZyOkDz1EZWWr4k=;
        b=c+CS0t0jaLqgTsUfKTe1sGF+c9s1Q2Il+QzbZ4WeUXGDq+hm3AvPlqmEP0/lviwBb1
         LFPWUtWLqalQ38P6jJAqU+3mLZ8z+kEC9l4z0ap5/gIKFlCiIMeJMO3m6iPlTUX5eHkA
         I+4L+tigMdxrl/aOwGUhwq6mgDS4PMcR7HPz1kyxalU1cDPLNu2EJ/r2K1RpElFBf1Fp
         BooPwqPAFwqrbzXOb5LoJU3fYHU/b3ByRSYxKq5onM+EvLRu42+xcyfIEW6CLuiGT21u
         7346G5rXvLcvVgZlJUgscfV2S8Q7o9ghjCPCAtmUGqGsYi/Bmz3IJB/qn00lpuCutUeH
         30cg==
X-Gm-Message-State: AB4q+uHYsAKSAvjZ9J3d0lzRiX3gRimQokSQYDI9/bPaa9ahB1qeTewB
	4W/88Do0lyRPWoSVaksQsxZ9GengTzqAG07WRf/cPaE3zaeCRtN+YDO9
X-Gm-Gg: AZFdTZeSI8yXXC/A3oh52vEt9kjmz97X8dcSR6fcd8nwnJrPwullkWTW0LsqHCxD3VB
	FyNIcJRlTw088E1Ez+nYZXaPuHqtIoE4ibM9jM8pjsjuZGo+iiMu9zNIgBs4hd4WI+MWu4/vq2i
	KgjiLb74Ced+qBz/3UZKseFHMrUaJRDzHh0MJRYg2KiohDeLNp5KVoDSvjFzj5hjX663O4/ZPGd
	qYjT8/2yE7SgCW5shLEWm0aHxrBzp0C47L5of3g04cn0Oe7g4WbRa1XBuULrDjBUlN/F3yl1P8x
	DBFz/Znka8pEaNLF0ceWgeELyUZDoVM775QvFQtLqnHm98Jm6OuIGv5RyuxlDFBdHmxj8YC3FqI
	onuTOs9dAX83iihBU02xhJV3mF1ym1sdAhLtuglsLlQBxk/Qs6pH9j6RRhuXBU2D38+1CP86H7W
	ZgBhUYkFOL2i+Kxcu8VGBzY3/L+xseGcOKeQzwse9icxurv1ZmrKBIfODVLnFosOa5qPB+Vtm8Y
	YYQug07mNNFazeCYnvhx1+wikstaXIfEfIAsCNKK9n08ZuVVgBZlhrb9YlibhbPoiyG6kG04jEE
	LyGnOTDcs0c4GCxjteTLex6pjB9TLQsmueBZt+bd/huO2xdrgxM4LCZ168kbYXjwTsBPxOSxDxh
	d20cDOqgR9I+8T57x2/E736Ekj8BooO0=
X-Received: by 2002:a17:90b:4fc5:b0:3b3:b71e:b2f3 with SMTP id 98e67ed59e1d1-3b8ba87cdc0mr2714687a91.45.1797004793936;
        Fri, 11 Dec 2026 07:59:53 -0800 (PST)
Received: from yafangs-Air ([240e:46c:2210:543:740a:5877:815a:700a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cf6f5sm2166014a91.2.2026.12.11.07.59.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 07:59:53 -0800 (PST)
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
Subject: [PATCH v4 1/2] livepatch: Disable preemption when checking current's stack
Date: Fri, 11 Dec 2026 23:59:22 +0800
Message-ID: <20261211155923.77140-2-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261211155923.77140-1-laoar.shao@gmail.com>
References: <20261211155923.77140-1-laoar.shao@gmail.com>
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

klp_check_stack() must be called with the preemption disabled
because it stores the unwound stack into a percpu buffer.

On PREEMPT_RT, If the current task gets preempted in the middle of the
check, __schedule() might try to switch it also via klp_sched_try_switch().
The nested klp_check_stack() would then use the same percpu buffer:

CPU0:

klp_try_complete_transition()
  klp_try_switch_task()
    klp_check_and_switch_task()
       klp_check_stack()
	 *entries = this_cpu_ptr(klp_stack_entries);
	 stack_trace_save_tsk_reliable(entries)

   Interrupt

	__schedule()
	  do_sched()
            klp_sched_try_switch()
              __klp_sched_try_switch()
                klp_check_and_switch_task()
                 klp_check_stack()
	           *entries = this_cpu_ptr(klp_stack_entries);
	           stack_trace_save_tsk_reliable(entries)

The nested stack_trace_save_tsk_reliable() would store another stack
into the same klp_stack_entries[] array. It would break the result
of the outer call.

The problem is fixed by disabling the preemption around the check
of the current task in klp_try_switch_task(). preempt_disable_nested()
is used because it is a NOP with a lockdep assertion on !PREEMPT_RT
and it really disables the preemption on PREEMPT_RT. The lockdep
assert in klp_check_stack() is kept so that it still guards the
contract that all callers must have the preemption disabled.

The direct check of the current task was added by the commit
383439d3d400 ("livepatch: Skip task_call_func() for current task").
It was safe with the original static buffer. The percpu
requirement was introduced later by the commit e92606fa172f
("livepatch: Convert stack entries array to percpu"). Hence the
Fixes tag below targets the latter commit.

Reported-by: sashiko-bot <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/live-patching/sashiko-outbox-228569@kernel.org/
Fixes: e92606fa172f ("livepatch: Convert stack entries array to percpu")
Co-developed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Yafang Shao <laoar.shao@gmail.com>
---
 kernel/livepatch/transition.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index 2351a19ac2a9..d97b398427bf 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -323,10 +323,21 @@ static bool klp_try_switch_task(struct task_struct *task)
 	 * functions.  If all goes well, switch the task to the target patch
 	 * state.
 	 */
-	if (task == current)
+	if (task == current) {
+		/*
+		 * Make sure that the preemption is disabled even with
+		 * PREEMPT_RT where read_lock(&tasklist_lock) is a sleeping
+		 * lock. Otherwise, __schedule() might try to switch
+		 * the current task also in klp_sched_try_switch().
+		 * The nested klp_check_stack() would corrupt
+		 * the klp_stack_entries[] array for this outer call.
+		 */
+		preempt_disable_nested();
 		ret = klp_check_and_switch_task(current, &old_name);
-	else
+		preempt_enable_nested();
+	} else {
 		ret = task_call_func(task, klp_check_and_switch_task, &old_name);
+	}
 
 	switch (ret) {
 	case 0:		/* success */
-- 
2.52.0

