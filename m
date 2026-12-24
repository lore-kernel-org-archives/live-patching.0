Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078693;
	b=MN/r94oEFXUKgpW6VqUnmTOPfRvp/OzUaMo2pPqLN3LVnzB+LbaEjLpZUtI+toBRjPhc
	 c+T7WYMHaDSmIs9UFS8blDoPcYOLm97zPKG7SDeAKoJa9bVNJ3LHIDFdbkVATNoAm4Lp8
	 pkh1cRNEkV5w+VhuJmU+bo2ejo/oZfuoaTs7+fwOFD/pEOnWtD3zLghny8uDFGdTahXkQ
	 E8LaaxGNJKuuek1c+HZfHUGYltdL92tQAqmJ3hzxBZS+LgTJ4HFeTFLgnXwWU30r349Eq
	 r8fhbf+zFsAdZsnvf6TQwpxwbuarOF8og5mCHyWQaAMLsfVWOBmw6Xcfrmb7UPf6Big==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
	b=l31xhvZfzvB/ihODcVGxywiECeEz/fMH4MtNIgrjtQe6jt6cX9RD1Jc38uubo53wXcYI
	 4In8wyIpppfvkddG7d8JZYIi30Wb5j1XfHMDWwf2bTTRPFTOe2o6v5Y98BxCpi89oIzQb
	 xPm1/FJnRlg5hckTQDYyOwG62DK0bIOA4s+HH5fDSbYRkcVwfs2U+1S3u+3cLhyEaq1C9
	 o6O14BR9gUBSmOlJHaxwiPJCRlTx5hLzY8vBTQd0ZIxG/KLXuAqpELo0qAQvlfxhCEmfC
	 +cHloA44xPn+cEHLb0/2p26VN/j4MlIaVvD03VQ08yeUG3QQHmNMgUtJ7l+yXTIhrNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcsqbGEx;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EC4606A31A
	for <live-patching@vger.kernel.org>; Thu, 24 Dec 2026 02:18:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OcsqbGEx
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1207155a12.2
        for <live-patching@vger.kernel.org>; Wed, 23 Dec 2026 18:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798078692; x=1798683492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
        b=OcsqbGEx2gIxobyVEtlfFqoDWX1xHrzty8sEhgpTZ8tNXvWOa/UpOQCqZGwxQqYLsl
         qWeku93BM0L6357lcJZrnwDqIaqMQa857YGmyrlUXnIAveM+/1LoDRR1EXFemhdjSj88
         CPI+aw/EZsWG0Dlv/ndbpHQoJTH2jgbDRmY9Bv7sLgYYT1yTWBbbw82wyxxtooCl0g6H
         s3sh7CzA8j9q7RYsJPSrydKF7hJbqPYO2XykwjRGWJsXrwI4A01C55vVlzL6ydgRaZg3
         +mXhSa3y4SneLZ5dsORcTP+tQH56EH5SS5dppoydT7qIqoiptlXcGVrHcFkQ+YAJAOcC
         zW5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798078692; x=1798683492;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVMCOfYrTnNqvEwLKjUgUiD2Mpwo/QTanJRHeCGuPe8=;
        b=rxtsTPTRQ1aOHrg6My00YT5vRa4iPMr3KnsCGviII0lS24W2xJ0quaeijkyvxxIXG6
         EvObSJoR9sagfIqNDREAXLb6JgLRpBPaHQKb0livKiKYbg1iLz9/3jbSIexsLouEIeaJ
         JYjhWQmSTgRww+6iGyttf6BGz//oGo4LxXhDUwWGR1u5ft8y2q8mYYd0YFOePdcxZOI5
         upTD6vp3pyUXrd5pqrD4sbMz3TrouS5BN2DqUet+JO5Fh7TSDp87TFG5CNS+yYNbCSJ2
         nzOvsYLc5p7GW+MhMV3R7MJ33zoBh2kD2EOf876PFbhuAWtb5T8St6KtkCP/wsl9Lv64
         HcRA==
X-Gm-Message-State: AB4q+uEQow4lvY+Czs5zPXMKhFU/dXUQUYijVeB23TYBzGVJLQTba7Wl
	2l4u/J8/WdZa9f87vzu9PSziC0qtWC4u04rRNLb2rJPgIB0KQXh5AO/ig53qEvQs9NQ=
X-Gm-Gg: AZFdTZcp4RGAcAFK7g1XCQpCNbtbUKyVCxY2NK4+E1ZNamxmluKBo8QYy+FGKRJNbXb
	HsrdkBAy2uHVjvyceMzZOKenzI7B+2U+mWY+r+ak6qt5wile/6VoBHK60ZDW3acOE6HvPJxqQOF
	9R9/CfzP09pzQ0/iY5VdwQSQLgGkR7+4dvrZE2DE+UF1AFCYY+GtLFOA5i55ySX6/ybHp8U47n6
	6LO9YJwM+UFYtt6F+joosF9yaSr3vMs9T3Cm/UFkcn5KkLcd9cvQuRHopX9fyLuRlNk/FUTAJOC
	wLh2p47wWDr8nqq9ZKpGBe7Uu4cRAp3jnJutW0l8eLzXtgXUNNAg/JXlo7P1oPvrS1WwjJjhXT8
	/HD9D6ZSh1o6tBR4Rxn9vL6tnyL5X2U/g92wLKAzPS0g2lXJ5D/4Zv2LFQaiPILNRRUGCxekdpH
	tkyxK/kRbBSnz+OIQUF/e47rYAtfvb3k3Z0G7IKLUJZuoiOJNS0eQEci+LSIQkZzpiD/4F2Qpmt
	tcUeQ0Hns9SLBpJ41IoLzHFPQBQHwl4ADBSQk7wqbflTYCgu5sMxWj2PSGyJZQZ/MpUQAloCYsY
	tL8vQGtd1BXegpXObb8KH5SJvhnkE1K1zcLlPVQ8aJUZQyvfvmyBbtfgQKN44A0o26APQTqm97d
	3/km3pHtzQlNJ2guEM6m5sTRZg7DI+Z9e
X-Received: by 2002:a05:6a21:ed0d:b0:42d:c156:39f0 with SMTP id adf61e73a8af0-430dd41bdd7mr7211669637.49.1798078692270;
        Wed, 23 Dec 2026 18:18:12 -0800 (PST)
Received: from yafangs-Air ([240e:46e:1b00:3f6e:41d9:d74d:bef7:e815])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm12286895a12.14.2026.12.23.18.18.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 18:18:11 -0800 (PST)
From: Yafang Shao <laoar.shao@gmail.com>
To: jpoimboe@kernel.org,
	mbenes@suse.cz,
	pmladek@suse.com,
	joe.lawrence@redhat.com,
	song@kernel.org
Cc: live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yafang Shao <laoar.shao@gmail.com>
Subject: [PATCH v5 0/2] livepatch: Reduce tasklist_lock contention
Date: Thu, 24 Dec 2026 10:17:57 +0800
Message-ID: <20261224021759.37443-1-laoar.shao@gmail.com>
X-Mailer: git-send-email 2.50.1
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

Patch #1 fixes a pre-existing issue on PREEMPT_RT, which patch #2 relies on
Patch #2 reduces the lock contention in the livepatch transition

Changes:
v4->v5:
- Patch #1: use preempt_disable() for current task (sashiko)
- Patch #2: use preempt_disable_nested() in klp_copy_process() (sashiko)

v4: https://lore.kernel.org/live-patching/20261211155923.77140-1-laoar.shao@gmail.com

v3->v4:
- Patch #1: move the preemption disabling from klp_check_stack() into
  klp_try_switch_task() and use preempt_disable_nested() there, only
  for the current task (Petr)
- Patch #2: improve the commit logs and convert
  preempt_disable_nested() into preempt_disable() (Petr)

v3: https://lore.kernel.org/live-patching/20261126072829.97792-1-laoar.shao@gmail.com/

v2->v3:
- fix a pre-existing issue on RT (sashiko-bot)

v2: https://lore.kernel.org/live-patching/20261123024119.16154-1-laoar.shao@gmail.com/

v1->v2:
- improve further by skipping the second pass if the first pass fail
  (Josh)
- fix race between klp_try_complete_transition() and
  klp_copy_process() (sashiko-bot)

v1: https://lore.kernel.org/live-patching/20261117130848.65142-1-laoar.shao@gmail.com/

Yafang Shao (2):
  livepatch: Disable preemption in klp_try_switch_task() for current
    task
  livepatch: Avoid blocking tasklist_lock too long during transition

 kernel/livepatch/transition.c | 64 ++++++++++++++++++++++++++++++-----
 1 file changed, 55 insertions(+), 9 deletions(-)

-- 
2.52.0

