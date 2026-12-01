Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123617;
	b=gAprM5Oo5drG8AKjeAxZaJLJVswRLe9aJK2rd3RM27Fw35maG+b92dpX17K4BNsvW1qL
	 88vrUf1Ln6o/vE7MOHmytka5aZgODbzwdz+l3D8GKbpulHVqD5YexaYWcij8LoC9cPl9A
	 iyFuELxlQjclFTs4RcZ11yocWabsCQioJpK4JeVfLZzVDpaq6XOY96LdBQyM/St6KVnQ1
	 I5oeap/jyHAVYzT3oXJDFxb720RFQ5iPbQLTHy8K1bmZUC6JnmrU5jPBfoDRax6F6Yy4n
	 DVBTogSIFjeq76YbFzO5WhdYZwkvAEtFidBMMRBZOL48K7j1JjBk9LIoWwsAW9h5HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	b=jrBGAoydRFvrwHma/gcxBgWJs2K+th8d7L5xNffT7992UNVj4NMhLoiUikkHxJvhScCr
	 5QicezZpxH2SmZ/B4NpfeG0FkA2X5Uh71mArz2OTrtJ6MvIWUZ7+C/rHIhtPC3AG0JZPK
	 z/Jc0ldfNR8cqCw4AQnOvUtNGEc1XdudaN9ji6f4f9r6Dhfc++/bJxqGmRDQhpYd5euS3
	 7Zl9sgQ3iC/ErRm7eeavZEIYl0iS9oZHpjFkUf0keOhWR9/G9E+UOT1DJaqK5SybEfKzH
	 N0PpK8gKWhG0V+1hl6Nz5GmfEGDBGvdh8AqotiIO6oDeEoXcBz2jQ6kz4J5X8z+0O3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C36B606A692
	for <live-patching@vger.kernel.org>; Tue,  1 Dec 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C36B606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so109199655e9.2
        for <live-patching@vger.kernel.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ZhxyI3rYfK6NLinxd+DpvfGnAIH6gox5gyyZU7wepBblsYMSfAmo+6N4yHVQBqJ5uJ
         egspR5zGGyO4weOYZ64SWeqqEVjHqH13B6EaWCjLZiB74loungX/74pYrabzMX946aq3
         Vfh+1Q6tcUwdvQS1HrpSrY0sb11RVbqiJLtpSLPb2KxGd4JksaNm01VdaAW3fv4SJwIC
         ZOwr7X4l+mxfM7J1VcgbmczXrUQ2MNYbjdlG4CrYH5C4EqI5IgJs407Lfj35dfty9JIE
         mEcg/YCNPKvyK/NUupJReb4SE6DHixLCNpUVQcVBjvTOBV4Za7OdadfnfJUM/k8/8Jiy
         LXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=H6cY7FxGCNrXhM8aOpuf0pV1sKjrJvgE5L7COrOkldb18YlFSYx6UIG9Vq3YqkKy93
         CGb8lR/q9ndpG4aOn8miZcxH/gewzjd6A5AnkKTrmOguZTRJCXVdJkD7De1rRlyGxdbx
         8yWwVY6h2hSfFNnT2MpRPSlcRKorqumPtqPmxXIGEWw+QVd/okwIwdz2I4RZcy1cpFI9
         F43we1D/SN4ViGpTAKLszoaPJ9Ipblfk8ZA5grw1F5IdaXXfQV0/BGfV7W9kaLiG9MmE
         2Vz3fIKHihKDsS7A0EOIVG5o72M76MMXJ9xNTuDngjbZlxN1hTUGRiZR773oc+TopD8S
         WypQ==
X-Forwarded-Encrypted: i=1; AL+hErHshR2/IIksDTbsJuIiE6O3W5wVY0c7XvbgisDR/SH2fuIs6spUZs6hL7iGo9NbQyKJ1o5vFCyqXZNwtkuc@vger.kernel.org
X-Gm-Message-State: APuU4Z+qzDd92h0kjQcvJiA4tdzyZvMViftybv7KGRFe8lmCqns4/oT1
	UBEDKYEhw4xj+EHUn2Fo2N784dq1Cc10uSwNdk0SCuhlQ3emGtPdJalQ
X-Gm-Gg: AZFdTZde0sB0rd777ODiVV22NHcMdIMEbbMwJCzgLYjTtXcF8lAPgjumfxbJoKDwJTY
	HWEc56Ntgk1ZL0cPmJ8puumjDuK6A6/6JJeDPqyL20iqU99QjZwIYwmoNNFZQsMh9wLRQfc8ggZ
	002rrplDY1pCFDvkqHz2iOFpkyMrRy9Zj/VHx2yCAEVqTr/pAE+Unz0WNW94rT+Y6VnECcPNAlT
	sZZOiczNWXRX4hS9pjJ2pFon+b1EhUIqwIQqFr2Blih055VKBmpqksa7clhGWKOrD/oBR6HrQLR
	VFl8bVHSZIZVISebGD5OZhz0TLKL8sVCsRdYymhvosM5FVwFZyEJ/Ev9d0+D22bSOTweYA5yOB6
	pdInXj0Ry2v5RsGsu8lD9FDSdADQ6qrb9PuycdIoLj8xMpt65Qf6BpAfXF+5asy3iv8LHgFlGXM
	1aZmY8Mk4tJLJ1/AJyohAA+jy/8VgdXwVOV7WXYroeCcovFhqjfli0DYfPsv0dLD5cyteCgme5K
	F/Yvq1ptk++C0aGiONReR8l/dlI14dvVYWW5Kl55TQAIVrlRRrVsNxGuvsGGyKK6ZJkMytW8nQJ
	8KJttCveeOvNScSkrJwQ9cyLg6EW7kan3yy90V6MNBzQYjoWQhC6pKYO8ftIFMzB
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David
