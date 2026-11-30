Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062317;
	b=4kIV6UrjETSEVFU2FVpLhqn6vQD+uE3IzxbQA+wjAZmvb0dAdXbKHAp1IVprAJ2/eimT
	 dRT3S5k60tomemn7Kl76klF91Sa2sfsqc21zgVquUYiTjz5cVq5Eqbgb9cSM70pmGhR2X
	 CCSCrXyrqFixAYR7SS2hlGDsQpfh9BzyPOef35GLt7MM+7h39wM3e10+IjgbfoBEgXHT8
	 rx0rdhBmzDAliLB689+aqz2NwTGmn2iuMRm1nvYXPgP4dma1un81oqpKqlHxIh8VsQtCj
	 b4vy10kfWoMjndhWeh7XWYbxLBVrlb11JjDtR7QWIM8YdrAs+pwGzQF1Zks1M/h1tSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062317;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=+pHzR3MefIVKBIgxqoM+mh2p6DAHd8neZqlhujpYY7Q=;
	b=MqUtdx3/D4YU/vP2ymQ/xfXgK8MczhOtbhEFNxLaaArIDtqKfCQPR7TViXdi186s1V0G
	 dPbvRTG+AI8rsbHEanwP4hno8rZyehdDkoBJGMgIJfAvRGDMXJen3uKHsiAQeJfWXiN9I
	 5xTkgR/NFqIe7wrp+qnPzmh4FxrHvjAFDcIWJE4VD9DmmVWivCmZYetT976IjRme9VpWA
	 f6K7k5rCRcAPzvccIWbvVpAfrbr/fmazKtMeN4B3UpjqrTIhIoikWBIncH8jVlMraVbrt
	 oBmrgwi7ZIIqj/0Rk8VCzaFEzTiSfdD9XBp3vEbplJLefOXQyZQO+iNX6YlHfEZK5yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qndhL2Af;
	arc=none smtp.remote-ip=216.40.44.12
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EBF606A320;
	Mon, 30 Nov 2026 18:11:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EBF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=qndhL2Af
Received: from omf13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1453CA0BDA;
	Mon, 30 Nov 2026 18:11:55 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf13.hostedemail.com (Postfix) with ESMTPA id 0F5A420011;
	Mon, 30 Nov 2026 18:11:52 +0000 (UTC)
Date: Mon, 30 Nov 2026 13:11:51 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 kernel-team@meta.com
Subject: Re: [PATCH v2 07/16] tracepoint: Mark __do_trace_##name() notrace
Message-ID: <20261130131151.1f2bbae6@gandalf.local.home>
In-Reply-To: <20261130131001.4ad016a9@gandalf.local.home>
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
X-Rspamd-Queue-Id: 0F5A420011
X-Stat-Signature: t77tnenn1erctsx7j6m3f5bn48oxp4gr
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19SL5f3/ZrRqSgXcnDsJVc69SEOdLzBRsw=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=+pHzR3MefIVKBIgxqoM+mh2p6DAHd8neZqlhujpYY7Q=; b=qndhL2AfpyETi44HpyRBwRMOrm9nD8bYLHCnAF36YnWAd6+3aoexyMENXmSAh8cAFmPbJBojN2fINg4aEZjCVzCbJ1LhpwAE5Y++KJi4gGrzR29nmj7Jf3b+9nV5+kAypnbL/sKDRdIVTo4judP6ApZCr4BQkV9oFOnnxaN3lz4=
X-HE-Tag: 1796062312-536820
X-HE-Meta: U2FsdGVkX18tx5N+AGOVPFpGBl5UAqcn37LFRLDAo3lWsqlN5BkkpFTzirWmoIMgbduGQ232d3l2Mqe9Kc90NShPgzzL72PsDVnJor+ZXHfPkG1qoSYfmx9hLiwOP+K2s8JyZMFKyRa438dtwuQ4fgpW/J9B8h63dGpzE+hA8qB7II4pD+DzX/8BCa2QdgMwQRsk+FpUCXVFAEsrOlJ+AX6x7KooYqNgns1GyAkfUNaR0SIHKM3KViyiCgpoyfjljQ3Jv8JY4svdNyWY9ygy/G1NFtzrW3M5St4LyjQqAd/eDF2XSfOzSiCQ9RPp6IxIqZ0r5BUubvIOFNtwjWdfEWZkj0VyLo03At0J8pZMd69L2V9j1AMrf+FQD+THZqmdAAp+qAEJQPVx85Ls0GXjJg==

On Mon, 30 Nov 2026 13:10:01 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> Ah, I never updated Patchwork to delegate these patches to me and was still
> thinking they were going through the BPF tree.
> 
> I'll pull them into a separate branch and start testing them.

They no longer apply to mainline. Can you send another version and rebase
on either rc4 or rc5?

Thanks,

-- Steve
