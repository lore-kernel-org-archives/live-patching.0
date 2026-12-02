Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217913;
	b=ksa/GM+Q8YvKIGoI6mLcP9cQo6NCD2I9OH1kSxLAPaqHaWGx0P71l4geXPBYTib16gNe
	 8jvhTRPv7iz7kj0Obyjjz1uB3FGRxKstCuCeI6FInrPm9wr3qRPPuF4Ip4R6Fp7jI91pA
	 9c7xLo6RCax+Mpk5RtDtM2/M2QCisoQ7Y+zmgtFtlxWOCXE+zqTg1S4LefS5j8r+EVcKE
	 /nl8Ufa16C4iNErk6dDDtz9KUk2Txpq2mFqJm/bCbiPBYKj9MiFNwVbpXX7LgTp+qp0Z6
	 aBwYx5MxF1rga9c8fpiOZj+LIPbFAbP6IbBlNzRX5KvMuFZz7MElR+ZD8ywOTE4C97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=ix3SsslDNfKXUJs0ifwpBVxkR/hgebF1mqfVBTA8oZY=;
	b=38wJZNFbQlbIZhOT814cukeMX745lrpBpStGUy5o+W403QVnaQwT1Cw6Hij4Df0TadVy
	 roxDX1uN5AKB3c20sag1hboK3GsNMGaEOptjis33aMzs2mdXNd1vlYHpNhPj9I1g2FTTw
	 JywqVtrClkHWWQifZ42AEY+8mkVJSKoDtxKgm/yejLh2E63OM31ykUGwsPr2wackG5pDB
	 YP9a37/vEnDRJhwvj7qdGYkKawJIOEuQxEFt2hiLP2OSKpekeOX85HAu7v+XaY2YbGe7J
	 /RiJJ4Imz5Oakr+tXLx7yeGFiu7OCJz99hIDlmOk/rHhTQerJrGisITIv9WXJPtOVAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=EG3iCei1;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF737606A32F
	for <live-patching@vger.kernel.org>; Wed,  2 Dec 2026 13:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF737606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=EG3iCei1
Received: (wp-smtpd smtp.wp.pl 20712 invoked from network); 2 Dec 2026 14:25:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796217908; bh=ix3SsslDNfKXUJs0ifwpBVxkR/hgebF1mqfVBTA8oZY=;
          h=From:To:Cc:Subject;
          b=EG3iCei1lVaOZvzMckrqae+iTItMLl4zHVHL2d/EkuXBd8pu2dxrAdEFZToN3i5+7
           UoOpwSRZ28hzEK8EPMS27Bk38+oJL+8WXNbjT3yEzoPiz/au6eAV1R0FmMMMNUBeeN
           e1yUaR2SnPDkTNdGNIXPW2ihlLenpT+SQ8JcE8/u/Xn8j1M4As/mjx2PjwLPSyd7zs
           8jgZKFSbUfJn9561Lk5NgrduQRME7E7uboTmevvoNY2gJhu4qlr/9pFcvMMczrjJRE
           EJzlOnBQvytgcL6hBFYsFcauuUmvSxHvapiSGBlSko9rNZz+qIug5Kd1n9VR+snvfu
           tF5MpG548+VQw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <sashiko-reviews@lists.linux.dev>; 2 Dec 2026 14:25:08 +0100
Date: Wed, 2 Dec 2026 14:25:07 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: sashiko-reviews@lists.linux.dev
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Daniel Gomez <da.gomez@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jordan Rome <linux@jordanrome.com>,
	Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v3 2/3] module/kallsyms: sort text symbol indices and use
 binary search
Message-ID: <axAcMx5yKtQwMOK0@wp.pl>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-3-stf_xl@wp.pl>
 <sashiko-outbox-221282@kernel.org>
 <av75gob9XzeqglD7@wp.pl>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <av75gob9XzeqglD7@wp.pl>
X-WP-MailID: 85464b2cb64fabcdaa7cb5ba14ae6464
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [UeO0]                               

On Thu, Nov 19, 2026 at 02:28:34PM +0100, Stanislaw Gruszka wrote:
> On Wed, Nov 18, 2026 at 03:02:42PM +0000, sashiko-bot@kernel.org wrote:
> > > +// static void pr_tab(unsigned int *tab, unsigned int n, Elf_Sym *syms)
> > > +// {
> > > +// 	int i;
> > > +// 	// printk("\n");
> > > +// 	for (i = 0; i < n; i++) {
> > > +// 		printk(KERN_CONT "%d,", tab[i]);
> > > +// 	}
> > > +// 	printk("VALUES \n");
> > > +// 	for (i = 0; i < n; i++) {
> > > +// 		printk(KERN_CONT "0x%08llx,",
> > > +// 		       (unsigned long long)syms[tab[i]].st_value);
> > > +// 	}
> > > +// 	printk("\n");
> > > +// }
> > > +//
> > 
> > [Severity: Low]
> > Was this commented-out pr_tab() debug helper left in by mistake?

Any other feedback regarding the set?
I would like to post v4 soon. 

Regards
Stanislaw
