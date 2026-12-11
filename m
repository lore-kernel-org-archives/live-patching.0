Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978087;
	b=BUT01tIUyspYrZ34ZEoJxT4RSl+wEpgFpI91k+DpeWNTl5K/EXNehqjH4fs9uJKv6m+9
	 JZhXXtaFOfx5/NUDJo9RSOySmcnMYDKOpWbbCnvAN1OWuIRUynHvlUpvmJQzdpUkI8lID
	 +X/ganP4MmXJdpXEFYvuRxJYjKfXG6fN+YBd8j+cab6c1u4GWmDjsUYFH6txK5uTjRTJG
	 4VPGafrwWZPc5rMmcvT98KTSHrTS95Bq978++nKWb3k95Y5Xs8j7tMt+5ysvqyRIAlVYT
	 AxcIBSuW1fZgFSSziY8CaPD93YbDB2Ws5y+YW//ynGMdAVRZvt8G2kqEI1ka+BrYhWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978087;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=BsnR3kfEzRbB3mwx2MySyYP3sWdqdHMR8+bS08Fq2G8=;
	b=SmF7HG74JBzCPPhncgWpf8qDv/tMHstUaN3r1VMo9cLJvmWpRwYyCeObhbuiZxifnycr
	 ct3pHmCrT/ux3mivIAzTDSPQfBgOsic3bBNGgp69tTLj8cz8n7pfBDbLfLVpvTBw+yZRm
	 olSVidDVTkI7HZ7Hci5yThn2qEo2Ir7tuBmsL/8BLhx+I+sbffF6hegYmVl2U252us42p
	 0L0jzuw/Q+qQApmp2XyHwgBNicVy7N4uqdR1lpXrONjibMB1d9ZguulopcuHK1zJBdTJp
	 JXBYPONxjLHOKJFs0kt9IFdgFOtbAt3SUlUGYSR58PXVgzvoIgk7kuzXAsIki7o8kLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b="py/ZPp+7";
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034E660A383F
	for <live-patching@vger.kernel.org>; Fri, 11 Dec 2026 08:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034E660A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=py/ZPp+7
Received: (wp-smtpd smtp.wp.pl 22691 invoked from network); 11 Dec 2026 09:34:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796978074; bh=BsnR3kfEzRbB3mwx2MySyYP3sWdqdHMR8+bS08Fq2G8=;
          h=From:To:Cc:Subject;
          b=py/ZPp+7/uMZHnEKSOJKby+b/wZ+l8upgAZTLHwWaFLvA215+pv8+Ym8HjGzwXFuS
           KNxp/yHFMwYdLhnK8FU9Aqei+eKmsXvTLTbp48pjQw2eRQTo7IbdLNZOGkyaO5rs0v
           T+xlDqb8EuL2oeverOw4GSJlAf4Aa/ZA5YbANH8S9XyX5/MvV/vPxfQNuw6zDqsUBC
           punpCmWTd66MDgXy7UZgudPoD+mZhtpaN7UpUy+xgnBxPTO5qbUHlBIIvGbcxp+dhx
           4081hlYXDUOFtcvMuiOouEB0pKE+NK3TEsxJ6C5/0bcAqI/lViBvTE/+hTYOsS9mv8
           D3t1xm11mEixg==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <sashiko-reviews@lists.linux.dev>; 11 Dec 2026 09:34:34 +0100
Date: Fri, 11 Dec 2026 09:34:33 +0100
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
Subject: Re: [PATCH v4 1/3] module/kallsyms: include empty names in
 is_ignored_kernel_symbol()
Message-ID: <axu1mRJGQ0SiqziZ@wp.pl>
References: <20261211071623.20407-1-stf_xl@wp.pl>
 <20261211071623.20407-2-stf_xl@wp.pl>
 <sashiko-outbox-262774@kernel.org>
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
In-Reply-To: <sashiko-outbox-262774@kernel.org>
X-WP-MailID: 4189f79a30ccd6849811028a7fc4c101
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [EfMU]                               

On Fri, Dec 11, 2026 at 07:25:55AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] module/kallsyms: is_ignored_kernel_symbol() mirrors miss
>   empty-name check
> --
> 
> commit 1c13071e120d48eb5e64f820fbce5eba3c560e72
> Author: Stanislaw Gruszka <stf_xl@wp.pl>
> 
> module/kallsyms: include empty names in is_ignored_kernel_symbol()
> 
> This commit moves the empty symbol name check into
> is_ignored_kernel_symbol() and removes the duplicate checks in
> find_kallsyms_symbol() and modpost's is_valid_name().
> 
> > diff --git a/include/linux/module_symbol.h b/include/linux/module_symbol.h
> > index 698d3db2b37e1..b93ef616a3f14 100644
> > --- a/include/linux/module_symbol.h
> > +++ b/include/linux/module_symbol.h
> > @@ -8,11 +8,13 @@ enum ksym_flags {
> >  };
> >  
> >  /*
> > - * Ignore local labels (.L*, L0*) and mapping symbols ($*). These symbols are
> > - * not useful for the kernel, for example, they should not appear in kallsyms.
> > + * Ignore empty names, local labels (.L*, L0*) and mapping symbols ($*).
> > + * These symbols are not useful for the kernel and should not appear in kallsyms.
> >   */
> >  static inline bool is_ignored_kernel_symbol(const char *str)
> >  {
> > +	if (!str[0])
> > +		return true;
> >  	if (str[0] == '.' && str[1] == 'L')
> >  		return true;
> >  	if (str[0] == 'L' && str[1] == '0')
> 
> [Severity: Low]
> Should the two in-tree mirrors of is_ignored_kernel_symbol() in
> scripts/faddr2line and tools/perf/util/symbol.h also be updated to reject
> empty names?

It makes sense to me to make them consistent. I'll post separate
patches for those once this series is merged.

