Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798792210;
	b=PGlybc2n12W+12RqLXikAQUjy+zEAfcj6VhupAzd2fnLEAgZIuYFNBXjqqLMvoUHeD2H
	 l6QBn9vbEhvFnSiCF3QjxumLJyFeqXoOZqDC/dhdsQMmd4rliP8hc3XwqqbIh7z0hEbxA
	 317JXbE33hK2zvXwPRAEUm0G4mq+1B9HXFUOQRGnQ0qPSrAJlbfrqqrYPQGFJ1rA4kPp7
	 ZwXCYARKFh3y5QC8mlOiIEhC+JdetU4TFB1v/+UL7gJtjyIrLtBW5c7TWWHivfFQsdY74
	 uPKbK12itW9Re0aC56nmG17AcQ/r+hRvvyuyfLn6XdPguhiOBUBtsES6Jj/BlObtQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798792210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
	b=VNZjnnzKM7ni2y6Z3lVACJbG3pVXsXmnNPNdDwM0bKHEHuTcFD0gNTF3DsRo7xPRkJmR
	 l6ehWFftOCJwcetMKt4e6tRc1uUVXlYCxfPRrwydk4BuGkLUT8Y1daIoZJzddpMcDmezt
	 mMaYBK3KKslmWYXtaXSM69e6PA2VgzQiEhyF7Xzr0820CMjDZyreF0EPZeOzCANBQWQs+
	 nfp/T2TLizpNhPo1amxutCC+xT/IWtZnnN/shh2JpuKYbxOBGCqati4ZkP8yMlEcyWhVQ
	 /vbDwxisi2PrOKMhN64wHgnH5VXySlu7zGfWijzNfcgzE358h7M4RNSPWUKYnNpCqKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LkFK/FAT";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88926606A68A
	for <live-patching@vger.kernel.org>; Fri,  1 Jan 2027 08:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88926606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LkFK/FAT
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso34654535e9.3
        for <live-patching@vger.kernel.org>; Fri, 01 Jan 2027 00:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798792208; x=1799397008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=LkFK/FAToLBrrSqOE3DVLNRbJTdCRGO/jjrpsXPBbxvNmZNHqTe93xki3D3XQmPhro
         oMx95CTq1v8TkbJnyPyP/Ipbud2XkyYztacgGaG0vWYCQ0XAEJNsRIm81R6qvy27jdKn
         9Bm383foTANkwE4S8AnltAHKmwBT/rddVSw1r94TBnXCeB499Yv9/ZTX4t+kpyubnVfW
         a1GDrYrl5IaomDCWDBcImqBF3VYe73+oBT0+ccajYAmq/Jq3Rjlb6bu0OP4LntIBQUJu
         9YL05GzmPIxfPRPe+Uz7LsOzb67VAvIGM29sOqcUPvXYXkDmX8qGQBbYoACgfbf7cwYp
         0w7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798792208; x=1799397008;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GQ1mBz1g8SmAouCpn/yCMMpvP7v7AgPLSrCI56CI6Pc=;
        b=sgH3At0pug7qiqUHRhDVF8HrGsPdE8036HnrnI7TuwLYyh2pF+Hp7cUi3ipwxK8bnE
         XcKcy0iKvdi5ksNEsoM7ADfu5+ugTUkew4CviYUF506snrXAswT6EjHf5xP/PzLjp0m5
         nGywE6wwFXbW61Jud41fH/wLAdgU02+1Fqqkhw40mmIjXfMKR+x8GMFthotxVMIGbYIz
         WeI8lupI5VWesnaGu/xbXrRoRpsYgtbvdYwVTNdSfUJlxsCC2Wc6BXvAFaHdhftdVnED
         rPKv7ADNiE9ygz2TciYoNOJScYNy/T+kbads/5Af+t2A2GLnac5kyfbhxjCCGXkgqQ0L
         zdKA==
X-Forwarded-Encrypted: i=1; AL+hErEL8oPvfJo154RbO9xO0YP66vXnLZolA/+vMWm07pP38n56IoPxtjQb6OiaMc3irfQmX2dQVPFW3OiOKcZD@vger.kernel.org
X-Gm-Message-State: AB4q+uE3vudMvSnjOwMFMz1G4izfhrZN6/FRXy5lWrCv2rfSFyr3FBZK
	Fp9hH5GV+aK1QAjbGCMVuF9AhfurcOqK2uviytP2LjldMAr9JPm3nf/N
X-Gm-Gg: AZFdTZdKl84aOcISSNGkyyTZ0ri6jbj0QXaHcWGAz1dc4f+h3XJ3+PtxQOgr1wIIR5u
	nzM10OZgsIB/LDl54Vfa5pM5nrTU9h3AHOM9iCvvykdTZ9qisVlWAkTxST+C4aJ6sQ68D9lpysM
	2/Aa2E4SSzVzZLVSXURMe21rHoKwHv+E0VCB8/fZsQ2llJlWyKcMDF55gfIG9Rf1+Hm23o+AJqr
	oCi2R0IhZu1a7PneQNmRfcPYVwfi4QP1uK43FXdMBH/ETlz6QzId2G39d1r+9W4Oryg/xcJHUSm
	jtOMeA2otRzx/O81XsDGGwcIp0RIkyLI20+xPRNojkj0aE8UOGtnNSy6FlmV3TPL+e2F7SDsOnC
	Xda7fd7uSYMr0Z9iLFGdce3Bh3lX5nu72Rd50f0/Kjmw4PIy6oQlw/shCBc2jTSmjsTIs5/VTns
	J700EE4abrKe9fbPGpjK4FMHzFMfniUQwvQB9mrrNZTtHF5o8K2UVgvvnRutcGfy2U1IISrxJfa
	hXhVpORS0UdPMcJX15ihcG3+e95k3J6HnLY47t7YOaAuP6RGPRSyPAqYBvaPiRbFzOf8z1J++w7
	g0sFwM9VLjUgtLxqZ5MFKz220ofzgRmqB14ZAt5HCQIFoW1ifGSKjI59Jzg9azLKeiapwndL6Yy
	EuNilYBbE2jpUratutPk21nR7UCjvKYtlEaM8Rq8mh0bEuOAldl979Wef1pLS2zI/RzgPkZ6Y0w
	U=
X-Received: by 2002:a05:600c:1d20:b0:4bd:c375:cc13 with SMTP id 5b1f17b1804b1-4bdcf8b8af8mr483892695e9.27.1798792207533;
        Fri, 01 Jan 2027 00:30:07 -0800 (PST)
Received: from Developer ([216.234.217.192])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef86d7efacsm74480260f8f.38.2027.01.01.00.30.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:30:05 -0800 (PST)
From: Seke Kazuru <kazuruuni@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	live-patching@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: [PATCH 6.1.y] ftrace: Fix BPF fexit with livepatch
Date: Fri,  1 Jan 2027 10:29:57 +0200
Message-ID: <20270101082957.105780-1-kazuruuni@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.1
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

From: Song Liu <song@kernel.org>

commit 56b3c85e153b84f27e6cff39623ba40a1ad299d3 upstream.

When livepatch is attached to the same function as bpf trampoline with
a fexit program, bpf trampoline code calls register_ftrace_direct()
twice. The first time will fail with -EAGAIN, and the second time it
will succeed. This requires register_ftrace_direct() to unregister
the address on the first attempt. Otherwise, the bpf trampoline cannot
attach. Here is an easy way to reproduce this issue:

  insmod samples/livepatch/livepatch-sample.ko
  bpftrace -e 'fexit:cmdline_proc_show {}'
  ERROR: Unable to attach probe: fexit:vmlinux:cmdline_proc_show...

Fix this by cleaning up the hash when register_ftrace_function_nolock hits
errors.

Also, move the code that resets ops->func and ops->trampoline to the error
path of register_ftrace_direct(); and add a helper function reset_direct()
in register_ftrace_direct() and unregister_ftrace_direct().

Fixes: d05cb470663a ("ftrace: Fix modification of direct_function hash while in use")
Cc: stable@vger.kernel.org # v6.6+
Reported-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Closes: https://lore.kernel.org/live-patching/c5058315a39d4615b333e485893345be@crowdstrike.com/
Cc: Steven Rostedt (Google) <rostedt@goodmis.org>
Cc: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Acked-and-tested-by: Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
Signed-off-by: Song Liu <song@kernel.org>
Reviewed-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/r/20251027175023.1521602-2-song@kernel.org
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Steven Rostedt (Google) <rostedt@goodmis.org>
[ Backport to 6.1.y: the functions are still called
  register_ftrace_direct_multi() and unregister_ftrace_direct_multi(), and
  the error path already calls remove_direct_functions_hash(). ]
Signed-off-by: Seke Kazuru <kazuruuni@gmail.com>
---
Hi Greg and Sasha,

I ran into this while testing live patches on Debian 12, and I think
6.1.y is missing one half of a two-patch series.

6.1.160 picked up 3e9a18e1c3e9 ("ftrace: bpf: Fix IPMODIFY + DIRECT in
modify_ftrace_direct()"), but not the patch before it, which was only
marked for v6.6+. With just the one, attaching a BPF program to a live
patched function can turn ftrace off:

  WARNING: CPU: 1 PID: 577 at kernel/trace/ftrace.c:7660 arch_ftrace_ops_list_func+0x193/0x1d0

After that the live patch no longer does anything until the next reboot,
although sysfs still shows it as enabled.

As far as I can tell, modify_ftrace_direct_multi() can now return
-EAGAIN, and bpf_trampoline_update() then clears tr->fops->func while
the ops is still registered. This patch moves that reset into ftrace, to
the places where the ops really is no longer registered.

It is easy to reproduce with the livepatch selftest module:

  insmod test_klp_livepatch.ko
  bpftrace -e 'fentry:cmdline_proc_show { @a = count(); }' &
  bpftrace -e 'fexit:cmdline_proc_show { @b = count(); }' &
  cat /proc/cmdline       # shows the original text again

I saw it on 4 out of 4 boots with Debian's 6.1.0-59 (6.1.195). One of
them also crashed with a NULL pointer dereference in
bpf_trampoline_update() when I disabled the live patch afterwards.
Without a live patch, the same two programs were fine in 3 boots.

The latest 6.1.197 (Debian's config, cut down to the modules my VM
needs) shows the same: the live patch was lost on 4 out of 4 boots, and 3 of them also hit a NULL pointer
dereference. With this patch on top, 4 out of 4 boots were fine: no
warnings, and the live patch stayed in force the whole time.

Song, Jiri, could you please check that I got the backport right? There
are two small differences: 6.1 still has the _multi names, and it already
removes the hash entries when the registration fails, so that part of the
patch is smaller.

Thanks a lot for your time, and happy new year!

Seke

 kernel/bpf/trampoline.c |  4 ----
 kernel/trace/ftrace.c   | 19 +++++++++++++------
 2 files changed, 13 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/trampoline.c b/kernel/bpf/trampoline.c
index b509357..bb5af4c 100644
--- a/kernel/bpf/trampoline.c
+++ b/kernel/bpf/trampoline.c
@@ -496,10 +496,6 @@ again:
 		 * BPF_TRAMP_F_SHARE_IPMODIFY is set, we can generate the
 		 * trampoline again, and retry register.
 		 */
-		/* reset fops->func and fops->trampoline for re-register */
-		tr->fops->func = NULL;
-		tr->fops->trampoline = 0;
-
 		/* reset im->image memory attr for arch_prepare_bpf_trampoline */
 		set_memory_nx((long)im->image, 1);
 		set_memory_rw((long)im->image, 1);
diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 2369a91..01fa120 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -5668,6 +5668,17 @@ static void remove_direct_functions_hash(struct ftrace_hash *hash, unsigned long
 	}
 }
 
+static void reset_direct(struct ftrace_ops *ops, unsigned long addr)
+{
+	struct ftrace_hash *hash = ops->func_hash->filter_hash;
+
+	remove_direct_functions_hash(hash, addr);
+
+	/* cleanup for possible another register call */
+	ops->func = NULL;
+	ops->trampoline = 0;
+}
+
 /**
  * register_ftrace_direct_multi - Call a custom trampoline directly
  * for multiple functions registered in @ops
@@ -5737,7 +5748,7 @@ int register_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
  out_remove:
 	if (err)
-		remove_direct_functions_hash(hash, addr);
+		reset_direct(ops, addr);
 
  out_unlock:
 	mutex_unlock(&direct_mutex);
@@ -5765,7 +5776,6 @@ EXPORT_SYMBOL_GPL(register_ftrace_direct_multi);
  */
 int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 {
-	struct ftrace_hash *hash = ops->func_hash->filter_hash;
 	int err;
 
 	if (check_direct_multi(ops))
@@ -5775,12 +5785,9 @@ int unregister_ftrace_direct_multi(struct ftrace_ops *ops, unsigned long addr)
 
 	mutex_lock(&direct_mutex);
 	err = unregister_ftrace_function(ops);
-	remove_direct_functions_hash(hash, addr);
+	reset_direct(ops, addr);
 	mutex_unlock(&direct_mutex);
 
-	/* cleanup for possible another register call */
-	ops->func = NULL;
-	ops->trampoline = 0;
 	return err;
 }
 EXPORT_SYMBOL_GPL(unregister_ftrace_direct_multi);
-- 
2.51.0.windows.1

