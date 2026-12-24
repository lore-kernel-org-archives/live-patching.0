Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074389;
	b=KDSdShNMCM9kIUue23xw44im2hr8MEB14N+HKiEpv5TjzICV1Rt+BgRAqoB4/8X4ABRc
	 U3lLL9Wj/hIVy3GkDyqoDBkDGP4F1M3Vf/zVd6W7/kmpmax54QWrDvb+N8KjO0XV2m9k5
	 p+8FfyB6qt1OecwfERJIng46youfBWK3tMkFCyqlRQ2rW4AkO36juF628KdLEGTGqa7sh
	 qI4n3NHUj9Lg3WNqj54ABO8eFiv+UAHo9GMgOcI17hqXYpHghqki+JYiUyOeMMCbY+KXh
	 ZGdJNlTs9ZVEX52Y3/rJIEJYGNP89r+7Ktbw/B7FG/T3zIcyJfmnys3PqQKSJp53CUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074389;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=eHHys88fynMJuAMQhyLK7mUeU2AlrU4MnEp+7nzCTO4=;
	b=h+GAzYp4Syk3ug4JVxO7bRWvktQbYZErLSsu611xiPXIxIdJANVnkrpOlf93aupfdpvZ
	 aFJk1VVDtOpy45uu2OH+JJQN7dsy+DALO1L1dcTN8pF+ji7dLktPm+lIlR9Z0rmxIRmJM
	 DL/Sr0bNssfywd8lnz8heO2ZgYCYLjJ9dwh2Ac2Vcy1oY1Z20grquf2zcPLswa3Kt/YTl
	 rx+FxVmL6soYMqvXgeo8Ha3fEFlVXXBnbrktva5gW9TmZDORHL+KjnhikR+U8xeDsz65c
	 YXt/1IqiPgcOcd8xoJAQYk3NJrj4mn1TTjj0HKcke67BVhbetyWsiqoMdrjlfL9pgZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHGj9zCN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E00606A31A;
	Thu, 24 Dec 2026 01:06:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHGj9zCN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03BB81F000DA;
	Thu, 24 Dec 2026 01:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074389;
	bh=eHHys88fynMJuAMQhyLK7mUeU2AlrU4MnEp+7nzCTO4=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VHGj9zCNzVYXkCdygewFNbQ33wHZC3bgW0BoCzqHVAmc4ji1Ec+kiVLvFpF7ca7NP
	 dU28vpszoajsX/ixLdvRLUPKGTgOnmflzsSQphdKhjj7CWTf/8Oj38mb096R5Hccpa
	 u2alOW4iuqUzkPeSkKP9FLtzimGonBgTJ8fNawtwG7BYNG3vz4RmeEsx5wGs3JA/OH
	 jkbwbhevSEbrf1tDvszLWbnyVNJPYEI1ZSVSFlWa5nAxRCFvMsEpDDpe9Gv4e/MUwm
	 mvfhR9JtwHdmO1JLBqZlONcj4SHK11kajEk67QYRCiCS0IhGqBbnd1ND7QPR5r2MY3
	 EQuh3H82dZbpw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EA0F13808236;
	Thu, 24 Dec 2026 01:06:28 +0000 (UTC)
Subject: Re: [GIT PULL] livepatching for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <aywZRK0jHPZsvavu@pathway.suse.cz>
References: <aywZRK0jHPZsvavu@pathway.suse.cz>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <aywZRK0jHPZsvavu@pathway.suse.cz>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/livepatching/livepatching.git tags/livepatching-for-7.5
X-PR-Tracked-Commit-Id: 4ecbb9336bd3a428591d419f90c840a7645c8634
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9d410ea8db8d81e9c82abe1949f06a515f196d84
Message-Id: <179807438749.2072735.14418747084399354970.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 01:06:27 +0000
To: Petr Mladek <pmladek@suse.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, live-patching@vger.kernel.org
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 23 Dec 2026 19:56:04 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/livepatching/livepatching.git tags/livepatching-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9d410ea8db8d81e9c82abe1949f06a515f196d84

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
