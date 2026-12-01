Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136026;
	b=3NsoVbsvRUGL5bXH34Xq24UQBmkCrM6WdchBuW5kOQvQFiF77R2XYV2tPEPYxgWy7Cjb
	 fLgD2KqccyHL4HTSW7d21bzQjEdOccIVWgFEIAljJ3JdXdGMCtbF1RZrCUJ8V2NMbUI1T
	 Y9iVA36LtK2P9GvImr3eqv3dFnMC8M6sJCuee7uQ8h0G7auSMiAM9oE8HPMOtAWeZuN8l
	 Yr6ojfsBmm7PKH96lD9UV4GTKmf1pJrcroXsMTGlk0kwLWgs12OOKHkOV11F3cnn/YjE8
	 8OMXBpqyDB2hQvXjqCUDCB+GAy9D6LhbdnnGn1AOmXz/LnGZcGzxDNHELPm0qU39YPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136026;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nZ8FI9Ae/Ubw8YQxrmuZbFfetxx9Kp8KfxMgETC2ZU4=;
	b=EstHJl/D8YGa+DqDl75I1egBdd7Y8bov1DZheHBADat1kDkDhI0uwJtAipycWzsD3Ylo
	 1NpQv33/OHfOVOYa8AlG/gQWszg4meoCTNzPx1Qd7Yb7+R3+nCXYJD9Snx1wGdgXkJCXI
	 nx7EmWWs/8ldsjIrMDaRJlIjBui4BvHru6LcAf/QIKb6RTLa7iA5KbW5qy1MVJ4GyqVme
	 2n+triLlwjxEorywPDCyrwSmfNeNYBo7EfnNzJcUAzUwj1JZ31dNj1yYQR7+zMGlyStU8
	 /bU2kZ9ss4cDwBoFnzc9N2JyKAgeDpGJkM1AmjbIjBad68aAWzOykhTujQA4cpKEQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Vkt9pzDI;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F1F606A32C;
	Tue,  1 Dec 2026 14:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83F1F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Vkt9pzDI
Received: from omf09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id AF454404F6;
	Tue,  1 Dec 2026 14:40:23 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf09.hostedemail.com (Postfix) with ESMTPA id D882820025;
	Tue,  1 Dec 2026 14:40:21 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:40:20 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 kernel-team@meta.com
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
Message-ID: <20261201094020.21093f44@gandalf.local.home>
In-Reply-To: <CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
References: <20261023011049.1164625-1-song@kernel.org>
	<20261023011049.1164625-8-song@kernel.org>
	<20261023093256.20d3e300@gandalf.local.home>
	<CAPhsuW78w86tV3gwRWQMOdWUK7Rcc8dSsp==XypKdB5BMP6QiQ@mail.gmail.com>
	<20261028210844.105c431f@fedora>
	<CAPhsuW54Tco1Y_khWHeomq_ZTxvDoHFuX77w9cqojuXCrhGKWg@mail.gmail.com>
	<20261029134721.66bb584c@gandalf.local.home>
	<CAPhsuW5t2OqERqVm5LDCGDjae17LNpijqRgB3mbi8Mmv41P2RQ@mail.gmail.com>
	<20261116103450.4575d61b@gandalf.local.home>
	<CAPhsuW6p79QFdHUg6RBprTbOVPuhFmd9mNrQqFBJuadMX-bKzQ@mail.gmail.com>
	<20261130131001.4ad016a9@gandalf.local.home>
	<20261130131151.1f2bbae6@gandalf.local.home>
	<CAPhsuW6qqFgkeneda8iXpZV_rzb8TtSXLnxYs+9kkq9rkcv3eQ@mail.gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: D882820025
X-Stat-Signature: 687adskf44nyxccbfidb48oqgdmq7gzq
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+IioqaHlc34F9W57vnhLImONU18cclLgI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nZ8FI9Ae/Ubw8YQxrmuZbFfetxx9Kp8KfxMgETC2ZU4=; b=Vkt9pzDIcE+19rnXYSnxde9n08jERJGTWXGbaIaeZ0nVTzTDmbhjsm+8/Vc3449sRujiuzY2qIvLH0igO4Y3sMb2/zF4+kuNmSbhWH5krWwDnUQ9FtmtNtvCg+lTarwnP09SyFZ6g9kyuyuGcpEofxqa2aX4wluKVDBCFNMDccY=
X-HE-Tag: 1796136021-442452
X-HE-Meta: U2FsdGVkX19WDes7xjPktDr2GX2IjDyj4sMVL+Y/tQ1AsJJBMPPRyWUBvTxAaZClXci+BzZ//w9kq2to9CnhkZ3/VzFTe3COUUNufYZm/Mlvlm15fJVtWS+0hu/+kcgY11Qz01eLVqfOehqaxubtOM+3JqFiADTlVcIG21QWwb0LDNMQCju7e/RC9k/yYaNRskxdJUtm51kDPLyZXRTG2IJ97uZ1ninE3goi/PqIQQGo/AF0hzbZy6vNKD7qhZi9U//MLTCqPMQbFeBv/yeYCzJSpZq2qVscRzB9dAzSry0UNOEoF+8iOpCvlHQt7hIR2psHtHt69zttqzNSKv6DFMyvrCEWA5bC

On Mon, 30 Nov 2026 20:40:43 -0800
Song Liu <song@kernel.org> wrote:

> > They no longer apply to mainline. Can you send another version and rebase
> > on either rc4 or rc5?  
> 
> Please find v3 here:
> 
> https://lore.kernel.org/lkml/20261201042201.3199928-1-song@kernel.org/
> 
> It includes a few more notrace annotations.

Yeah I see that. It also has a lot of comments from the AI bots, not to
mention Peter's complaint.

I'll wait a bit more for things to settle down before pulling this in.

-- Steve
