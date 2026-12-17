Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522103;
	b=PHIrMUvcO64wJ1FUXGdNdv8opJj2AT6/Jbj6DF8INbF7O8vcyMgRVf4zNyksdBCoFf6x
	 NEiDzkUODna6DVABXN+Rt4LuNxLoXtE9lvaKASbg5u40s13mD9/P6PG9gPPvRx9j0dQ/s
	 PmXMqDsq9ifsopc/vKhRA4RKySj9bAjOK4rk19DH0Gxqe9H8fHKvGStw+eZzqABI5knEh
	 JeZxCMJcB7w2g9C8LJk9JNwDNcOBgEpdjbCFq1vV+b6yArjFcqPQgqJUkITS0a9B6rdYf
	 gkeee6VMKKwP0hWVdEGZcQzv7TcOQV1d2wxVr1D3RkkhgDitZ71uV1PQUZQGSz8HtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522103;
	h=Received:DKIM-Signature:Date:From:X-X-Sender:To:cc:Subject:
	 In-Reply-To:Message-ID:References:User-Agent:MIME-Version:
	 Content-Type;
	bh=SXhZm+OhvjOAwNJNAlConafstFFzX918eVRXDlI7Dho=;
	b=4R7ZNH6jqv+rwwWUcSXYpWKpHWzF5qNBX/9nMoRbHTwVBFeesZ+5LkhF9c3+kjbEXNR+
	 ziQd47h85lDHGV68jVLIsQFdWg+h0HlKeotRFZZjDrZXEHOna8jJQMfurIYIUIdPM4NOB
	 FWQmU4/Cm5+wfc5cxWoLne7Z52KpSWwY+bUHz0iHKZz5P5lcuACc3OOAoJCvBn7JYcWqI
	 k89LlQjssaxTADqzTy/QrFG2mORizygTgkUXXQBGb5Bb/aZhAmAVzfMN4sO29DpOsJusR
	 S/nn3uiMFrQeY2/x6s05XMp14gKD2PZjSDyci8j+HQx5WuKMOiKt7ilRfMDpBDBwoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSLKEYXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B66D606A31D;
	Thu, 17 Dec 2026 15:41:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bSLKEYXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD63D1F000D9;
	Thu, 17 Dec 2026 15:41:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797522103;
	bh=SXhZm+OhvjOAwNJNAlConafstFFzX918eVRXDlI7Dho=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=bSLKEYXWajvnQwMlzuvUEQO6DYElZkcdPatBewPRQCzSzhZk46uw+ZM8k0gudsxYx
	 Is4fZjkL6vpZMKWTuk+K9yw0ilz/3OmVjZgdyfYVLWKNNHiqjsXfMnP0UFfBxvv6TS
	 CGKxejZ9px0BCmjvk0Pbu5QRI9+eKDUfKafZfY0Wqv+kgpX9d903wSlD1v5Y9RMUPr
	 O9S4Qw9CM4ffjhyTZj0KkUjrYgkM8FRrEgwQbd0GMH1z5m5NUwiH+UZZtd9P+2GZDl
	 VpQ4jvj08K+mbHsdqg75oRz6WOtpLpUYULm+9WIiC9nXNehrmkdFiR01C732ciwtp8
	 4/eluppYVwWMg==
Date: Thu, 17 Dec 2026 16:41:41 +0100 (CET)
From: Miroslav Benes <mbenes@kernel.org>
X-X-Sender: mbenes@pobox.suse.cz
To: George Guo <dongtai.guo@linux.dev>
cc: jpoimboe@kernel.org, puranjay@kernel.org, peterz@infradead.org, 
    joe.lawrence@redhat.com, song@kernel.org, guodongtai@kylinos.cn, 
    live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in
 __patchable_function_entries
In-Reply-To: <20261217153025.64401-1-dongtai.guo@linux.dev>
Message-ID: <alpine.LSU.2.21.2612171640480.12937@pobox.suse.cz>
References: <179734894629.110076.168356020395959905.b4-review@b4> <20261217153025.64401-1-dongtai.guo@linux.dev>
User-Agent: Alpine 2.21 (LSU 202 2017-01-01)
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

On Thu, 17 Dec 2026, George Guo wrote:

> Hi Miroslav,
> 
> On Tue, Dec 15, 2026 at 04:35:46PM +0100, Miroslav Benes wrote:
> > > +	for_each_sec(elf, sec) {
> > > +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> > > +			continue;
> >
> > Is there a reason not to use the same approach in code structure as is
> > already there for "__mcount_loc" section? That is something like
> >
> > sec = find_section_by_name(elf, "__patchable_function_entries");
> > if (sec && sec->rsec) {
> > 	  ...
> > }
> 
> Yes.  With -ffunction-sections, an object has one
> __patchable_function_entries section per function, while __mcount_loc
> is a single section.  Each PFE section is SHF_LINK_ORDER and linked to
> its function's text section, so the linker can discard the entry along
> with the function.

Ok, that explains it. Thank you.
 
> For example, the basic self-test object built for arm64 has:
> 
>   [ 3] .text.untouched
>   [ 4] __patchable_function_entries   flags WAL, link 3
>   [ 6] .text.changed
>   [ 7] __patchable_function_entries   flags WAL, link 6
> 
> find_section_by_name() would return only one of them, so klp diff
> would still reject the other function.  read_pfe_offset() and
> create_prefix_symbols() in check.c walk the PFE sections the same way.

I admit I have not got to Josh's patch set in much detail yet 
unfortunately.

Miroslav
