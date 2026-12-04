Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359905;
	b=MXYBB9aiZIq4dKIQ+4Fb3pR1a16kri2usX/T3V6HDxAYhDW2FfsID/5GicRSqPcfZjBw
	 I1JnKr/+yp2DGSLBANmVlsUZa0bDzmM5gE1D3RX4M8C+UtdV1CfMADqNoOlhMQxJaTDjU
	 IjF+i0N+eiqt9Zrvu4yNOaEFxT39q046+LMf0xLtr+V8TCG5IAQgPf5jImhFWyk7MOrQ/
	 ieYOJfAQDPsAKbL90HRGxb/1BS2TGqylqeF0+fQstaTyUZGZBN4p51eqRNjygOk+FzL6G
	 X+c0H9YQd+R2vhWavPVylp2jPA17YMQlLaL3p9RoDxOe8OYqrNUuVxoeod1QzireQ+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=qneSmtOgEb1U41H009tfBvh0dJjzfLp8eCKiG/cyVtU=;
	b=nNft/bVwRWNiOIjsVWakINX5RanhZCxMWG/miJesyWd2Tq03s5BCvojB5OwNHsFVLUPS
	 3Bn3yqZtAst53e9H03Ss4EV6lM0vfQ/rpu+6yur3CYZ1NQIh/bkMzJ3s/dreZlbTOuryR
	 SOlQY/wjH/ggbSxt/9bxj5/LX6FyV/X7WXW2GRz/jwAkICuGR3Oj8pmYXdWBmYL6kPO7v
	 l+xxgdvtRHk94wLWyftNhHydfgIbmJbCzUjlt4rDJmgNh6rrGk7syRWFJLZ/9TbCzWFtz
	 9z5SKtiEKOl7kbJlUzdn1TzYrklR6d/GC+/a5oiZVcfvXD3WGzpw0XmVve81vCxhE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dheJ2Ixa;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F17E0606A684
	for <live-patching@vger.kernel.org>; Fri,  4 Dec 2026 04:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F17E0606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dheJ2Ixa
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso1035830eec.0
        for <live-patching@vger.kernel.org>; Thu, 03 Dec 2026 20:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796359904; x=1796964704; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qneSmtOgEb1U41H009tfBvh0dJjzfLp8eCKiG/cyVtU=;
        b=dheJ2IxazKOYI/Be1KJ2CPscahWd3KgQsddlXwfbeIfKIEHLVR0n3GzByFls/c9tFQ
         5BeeLH5UZ5VevmUmip+iVYFou7QAa9xwMEDyaYnzCzA00YPVlPy3M2MAuIJVhnHin15M
         sl1EScidZNVnw57TIZ6BCT3HTNBWVsLk3zw6zJemp/GwZCNiE9Z7Q+StFCgHjyDMP7u3
         LbB3AhwCyIgACnNHknhwvA6OWnafcZFbtP+yGJtJrR7SwqvIaQhyU14JTx8VyHUuy5A+
         4MJqqC/FZRaJrXxWqI9L73kfBVXls6ElC5lbrIl6ctufy2STR8lrgI/4tzofuvdMCCAX
         ByAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359904; x=1796964704;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qneSmtOgEb1U41H009tfBvh0dJjzfLp8eCKiG/cyVtU=;
        b=OKxxUGs4j68qqH1Vt2tZUXJSUhawjcVxLecSPidc6ql3C5DBUjsLL3nvxHDL1YyGbA
         dzw7L+NyE4h/fxzLxNjYT1jb4n8sGuo1kvlcc4Ur3wazYVMtlHd6kNEcBX1//b2k2H3G
         dKefBqSLqaq0bJoZb82GHHVGigrje+PkHt2ZD5yEtAOxTo+PPjENAFePQfHvy7sEMlH1
         5hW4M0hihPuImsZrM3wlDnBTr8zxeDhN3ltsh2cGY8JW0UF7PVLMizFwLjRJQxfYgawm
         W+edX/K7DIUS9wiQfBlGqdNvb3Kj8DRnM6cL/TfW8hwLm8fpyZPitbyzvBKuqrEB+//5
         sYwA==
X-Gm-Message-State: APuU4Z+GfaDT2YUUdSy47VQxf2S68FF+iKM+Gz05c61TgPTkPg0V2PiK
	ISuZma/3mN9oQX1FTH1To5RWceA2mLI9XpCzACSmsLFuPeyW2JiD3DGRYkYDo+MeX8d0XD2dOm1
	xVvH5fg==
X-Received: from dychz24.prod.google.com ([2002:a05:7301:8618:b0:36e:f67b:23ab])
 (user=chuyee job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:831a:b0:383:b90a:3535
 with SMTP id 5a478bee46e88-387521b3227mr916763eec.24.1796359903901; Thu, 03
 Dec 2026 20:51:43 -0800 (PST)
Date: Fri,  4 Dec 2026 04:51:40 +0000
In-Reply-To: <cover.1796357900.git.chuyee@google.com>
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <cover.1796344045.git.chuyee@google.com> <cover.1796357900.git.chuyee@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <b838ad3e5cc17ad4246357738533f12ce150e7c4.1796357900.git.chuyee@google.com>
Subject: [PATCH v2 2/3] livepatch: look up klp_ops in a hash table
From: "Zhu, Yi" <chuyee@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Dylan Hatch <dylanbhatch@google.com>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

klp_find_ops() walks a global list with one entry per patched function.
It is called for every patched function when a function is patched or
unpatched, and for every patched function of every task in
klp_check_stack_func() during a patching transition. That makes the
per-task stack check O(N^2) in the number of patched functions. With a
synthetic 5,000-function livepatch and ~1,900 tasks, the first
transition pass takes 156 seconds and triggers soft lockups.

Key the klp_ops on the patched function in a hash table, keeping the RCU
rules of the list it replaces.

Signed-off-by: "Zhu, Yi" <chuyee@google.com>
---
 kernel/livepatch/patch.c | 20 +++++++++++---------
 kernel/livepatch/patch.h |  4 ++--
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/kernel/livepatch/patch.c b/kernel/livepatch/patch.c
index 7330a189d6d0..10b32edd4a9c 100644
--- a/kernel/livepatch/patch.c
+++ b/kernel/livepatch/patch.c
@@ -12,6 +12,7 @@
 #include <linux/livepatch.h>
 #include <linux/list.h>
 #include <linux/ftrace.h>
+#include <linux/hashtable.h>
 #include <linux/rculist.h>
 #include <linux/slab.h>
 #include <linux/bug.h>
@@ -21,19 +22,20 @@
 #include "transition.h"
 
 /*
- * All klp_ops.  Updates are serialized by klp_mutex.  Lookups normally hold
- * klp_mutex too, but the stack check can also run from __klp_sched_try_switch()
- * with only preemption disabled, so entries are added and removed with the RCU
- * list primitives.
+ * All klp_ops, keyed on the patched function.  Updates are serialized by
+ * klp_mutex.  Lookups normally hold klp_mutex too, but the stack check can
+ * also run from __klp_sched_try_switch() with only preemption disabled, so
+ * entries are added and removed with the RCU list primitives.
  */
-static LIST_HEAD(klp_ops);
+#define KLP_OPS_HASH_BITS 10
+static DEFINE_HASHTABLE(klp_ops_table, KLP_OPS_HASH_BITS);
 
 struct klp_ops *klp_find_ops(void *old_func)
 {
 	struct klp_ops *ops;
 
-	list_for_each_entry_rcu(ops, &klp_ops, node,
-				lockdep_is_held(&klp_mutex)) {
+	hash_for_each_possible_rcu(klp_ops_table, ops, node, (unsigned long)old_func,
+				   lockdep_is_held(&klp_mutex)) {
 		if (ops->old_func == old_func)
 			return ops;
 	}
@@ -156,7 +158,7 @@ static void klp_unpatch_func(struct klp_func *func)
 		 * klp_find_ops() readers may still see it until a grace
 		 * period has elapsed, hence kfree_rcu().
 		 */
-		list_del_rcu(&ops->node);
+		hash_del_rcu(&ops->node);
 		list_del_rcu(&func->stack_node);
 		kfree_rcu(ops, rcu);
 	} else {
@@ -224,7 +226,7 @@ static int klp_patch_func(struct klp_func *func)
 		 * is fully set up, so that the error path above can free it
 		 * right away.
 		 */
-		list_add_rcu(&ops->node, &klp_ops);
+		hash_add_rcu(klp_ops_table, &ops->node, (unsigned long)ops->old_func);
 	} else {
 		list_add_rcu(&func->stack_node, &ops->func_stack);
 	}
diff --git a/kernel/livepatch/patch.h b/kernel/livepatch/patch.h
index bf3b9017910a..67570bbf02c6 100644
--- a/kernel/livepatch/patch.h
+++ b/kernel/livepatch/patch.h
@@ -15,14 +15,14 @@
  * struct's func_stack list.  The winner is the klp_func at the top of the
  * func_stack (front of the list).
  *
- * @node:	node for the global klp_ops list
+ * @node:	node in the global klp_ops hash table, keyed on @old_func
  * @old_func:	the patched function shared by all klp_func's on @func_stack
  * @func_stack:	list head for the stack of klp_func's (active func is on top)
  * @fops:	registered ftrace ops struct
  * @rcu:	for freeing after lockless klp_find_ops() readers are done
  */
 struct klp_ops {
-	struct list_head node;
+	struct hlist_node node;
 	void *old_func;
 	struct list_head func_stack;
 	struct ftrace_ops fops;
-- 
2.56.1.987.g2ec0ab4260-goog

