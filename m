Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200280;
	b=sVFQ1EVsloIqs2mbg+h6pfhz75ID2URqGGWXTN61tlNdK32dGkVq8FHuodHQK3IxmnwO
	 U0XUMV+Ka18Q/m++4SMhbnt8VYfP6JqfdZ/l2Lb8MCAk62dw5T7qTsgShcs5hfvSfe461
	 009R8oH29Szqp3CF81ktyJQ8X1sq9tsmlVujgZ1qgIwC6I+q1p86mqBzb/I5iESXBNtTH
	 m4RYRkVlQcv/bV+IlllogjfdP6IzETljRJXcpXRVIQXNohXicPDOwFliAEfCZ6RrF9TaZ
	 X3WsqjD7LqexPWD0yExM9GnvATuMNO/+YvlEr7ah3E55/aEDjuxcGqWJrZi+1rqqCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200280;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=aqQ1sCv3Kh1f8rf/smBKrN/KcDpJfIZFaqCi9rlS/AE=;
	b=wWXMsplnAvAR0kpHiBneF38OKfkxjjn/hBDVclU/gi6uVrKZE+or7BZcKYT/4D0yXgDV
	 U/8NXjuP0UgrYt6DntRvGjXb4iZBGWN0ThmP9kEWgTAkR/qAO2J7vGBdV1FLHIciWNns8
	 fu+QKB4L9UtUR7jzlDvNg/HJKjTLUTgFkzb7dq2FtGbGmOYW8ifkVHCKCdA9R1wMjhNwd
	 n5bmCgO0tbUu0fkjLgaAYLMxhyDXBMYYLgkXRWIj86Vu57fC3jlP1p9I5xM9btkKCfasj
	 vaxgR7uN/gKBI8monLiv5GimeLUkLT5Hg5azO3zeQ62OnIpaEhpM45xMuiTw2RtmXXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VDyA+yyv;
	arc=none smtp.remote-ip=115.124.30.131
Received: from out30-131.freemail.mail.aliyun.com (out30-131.freemail.mail.aliyun.com [115.124.30.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED2E606A32F;
	Wed,  2 Dec 2026 08:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED2E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=VDyA+yyv
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796200271; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=aqQ1sCv3Kh1f8rf/smBKrN/KcDpJfIZFaqCi9rlS/AE=;
	b=VDyA+yyv770kIjDMBsoeacpdcl6Vbdt5RQSFiymNN5Y5rr/OQa1/Y/APf/V4gFD0SMg95DzkHV1lpG/DgVVZnDwFDljYrS/ZRnIvoyG0wKmeI+Rhy94dfNOARLUtKDrmxkq3h5KXiv3H5G88f+SqGAy+7YEFEr2XMp7COTHqIvQ=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R881e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=xueshuai@linux.alibaba.com;NM=1;PH=DS;RN=33;SR=0;TI=SMTPD_---0XG8NoWa_1796200268;
Received: from 30.246.164.13(mailfrom:xueshuai@linux.alibaba.com fp:SMTPD_---0XG8NoWa_1796200268 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 16:31:09 +0800
Message-ID: <15263562-1e0a-493b-a0b9-e29323b45be5@linux.alibaba.com>
Date: Wed, 2 Dec 2026 16:31:08 +0800
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 04/10] riscv: stacktrace: Add frame record metadata
To: sashiko-reviews@lists.linux.dev, palmer@dabbelt.com, pjw@kernel.org,
 aou@eecs.berkeley.edu
Cc: alex@ghiti.fr, oleg@redhat.com, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, mingo@redhat.com,
 acme@kernel.org, namhyung@kernel.org, alexander.shishkin@linux.intel.com,
 jolsa@kernel.org, irogers@google.com, adrian.hunter@intel.com,
 james.clark@linaro.org, jpoimboe@kernel.org, jikos@kernel.org,
 mbenes@suse.cz, pmladek@suse.com, joe.lawrence@redhat.com, shuah@kernel.org,
 mpdesouza@suse.com, martin@kaiser.cx, kmehltretter@gmail.com,
 oliver.yang@linux.alibaba.com, zhuo.song@linux.alibaba.com,
 jkchen@linux.alibaba.com, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, live-patching@vger.kernel.org
References: <20260914092648.51254-1-xueshuai@linux.alibaba.com>
 <20261110013750.36800-1-xueshuai@linux.alibaba.com>
 <20261110013750.36800-5-xueshuai@linux.alibaba.com>
 <sashiko-outbox-206003@kernel.org>
From: Shuai Xue <xueshuai@linux.alibaba.com>
In-Reply-To: <sashiko-outbox-206003@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/10/26 9:54 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] riscv: entry: use call instead of tail for handle_bad_stack()
> --
> 
> commit ed05329452fecde9e16a00910af1efec91f2922b
> Author: Wang Han <wanghan@linux.alibaba.com>
> 
> riscv: stacktrace: Add frame record metadata
> 
> This commit adds a metadata frame record to struct pt_regs and initializes
> it across exception, overflow, boot, and task-creation entry boundaries
> for frame-pointer stack unwinding.
> 
>> diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
>> index 61b7a77166971..4c69132d59785 100644
>> --- a/arch/riscv/kernel/entry.S
>> +++ b/arch/riscv/kernel/entry.S
> 
> [ ... ]
> 
>> @@ -354,6 +376,19 @@ SYM_CODE_START_LOCAL(handle_kernel_stack_overflow)
>>   	REG_S s3, PT_BADADDR(sp)
>>   	REG_S s4, PT_CAUSE(sp)
>>   	REG_S s5, PT_TP(sp)
>> +
>> +	/*
>> +	 * Create a metadata frame record for the overflow pt_regs. The
>> +	 * overflow path is entered from kernel context, so this is a nested
>> +	 * pt_regs boundary and the unwinder can resume from the pre-overflow
>> +	 * frame pointer saved in PT_S0.
>> +	 */
>> +	REG_S zero, (S_STACKFRAME + FRAME_RECORD_FP)(sp)
>> +	REG_S zero, (S_STACKFRAME + FRAME_RECORD_RA)(sp)
>> +	li t0, FRAME_META_TYPE_PT_REGS
>> +	REG_S t0, S_STACKFRAME_TYPE(sp)
>> +	addi s0, sp, S_STACKFRAME + STACKFRAME_RECORD_SIZE
>> +
>>   	move a0, sp
>>   	tail handle_bad_stack
>>   SYM_CODE_END(handle_kernel_stack_overflow)
> 
> [Severity: Medium]
> Should this use "call handle_bad_stack" instead of "tail handle_bad_stack"?
> 
> Because tail does not update ra, handle_bad_stack()'s prologue saves a
> frame record on the overflow stack that pairs the new s0 (pointing at the
> overflow pt_regs metadata record) with the interrupted pre-overflow ra.
> When panic() unwinds from handle_bad_stack(), the unwinder consumes
> regs->ra before reaching the pt_regs metadata record, and if that return
> address was hooked by function_graph or kretprobes, recovering it with the
> overflow-stack fp fails and aborts the stack trace before reaching the
> overflowed task stack.
> 

Yes, will use "call handle_bad_stack".

Thanks.
Shuai
