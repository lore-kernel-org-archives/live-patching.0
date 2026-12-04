Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796359904;
	b=0JJFugEL9gKbANNx+/+TwoaRFQRHL9QyWB86mGzKBZyCjoEpFl/8GYb8EHyLamllP7o9
	 GL351G9amvKR7iOX1cMQlCtty56F4guyuv1aitY2zL/wuE0Dqrm3o7NHu2xAYjblUmmp6
	 egJNkarkiYdcFXL9fEOE2PuRlbQLYGCTfA+mMhUfgsx/SUx/U4WzWbv6Y8ieFYfNFVLTn
	 lROhdyLroEhVCgs6zICXtoPWeUdYBpu4xyuMbVTmGIOsE7ZWyVB/oPLyShDuO4qBfJYcM
	 6/psPZr0xmq8N+HEyaH8En2AXqFv+eugTcZenwugwInGLPiRIklfPV6ZvAw4w4UnigQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796359904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=wGKFZhqprk215hqYU7Cjsj3HIVfgl43xMt4wc5IR5iI=;
	b=bYQHk9ti1uzGAwD1QW+t9nVWAeciuLhwyoDEyyR/3m5TKvVdoGDzeebmTtb/P4+xZ1gH
	 8RFnS3J3fDcEPF8cHY8TnsUxqOwxswgrOQ4rR8J4lOd3tlMvxftOr/R5gZIZawWoAlmE0
	 qpZdQAPw7p5qOg61XLwE7hgM+HlFK8DWdOI2hHOc+sn1gBUdMWEF0qiOEoHsUGrHpw393
	 xEB35NOZv9hF2xFBGW9tsKGE7QNN31m5kGrKqxsuMF2T3m+IdPk8c8q1OTCOPeiLZCerU
	 hFVbB9QnR+0w3JgducLGRmiK0qog0yUgljuX4YM9LCDdyLz1+HPI+8dfI32yzLFcSKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QeSstuxP;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CF3606A33A
	for <live-patching@vger.kernel.org>; Fri,  4 Dec 2026 04:51:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41CF3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--chuyee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QeSstuxP
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5e46459so1121376c88.0
        for <live-patching@vger.kernel.org>; Thu, 03 Dec 2026 20:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796359903; x=1796964703; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wGKFZhqprk215hqYU7Cjsj3HIVfgl43xMt4wc5IR5iI=;
        b=QeSstuxPRAn16tdsM1VUM3yU5V2TM0SfPLA8LyFQIpv3NRYoRVPyPzvl7Nh0UHI6oD
         CxdUWQMMxxsr7dQE9h3BKQ5aSAZ7imc5XVMli5+DTZ/gk6LWuTYvmMLOefhmyNiINLhx
         isXQ9hkIiC2Aqs9js/xTm6AYgCDDh6I+80vMZaf8YuDhFcMDVrXsHR03NfKs4UiOAgWG
         TsZ6a3uAi+qT4C3gzNAHZ6YsAwbNfvVtRTY/4+sOPXkS5TtdMGzAA37TKXH5p/+wpOX1
         A7uELvIyrEkA9EAnzzxp6aTVG4HDHhrwns6OmYJ+ScpUalsxEMlWAN83Rcb/g0yfsdCv
         JfHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796359903; x=1796964703;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wGKFZhqprk215hqYU7Cjsj3HIVfgl43xMt4wc5IR5iI=;
        b=0rMLKtUGd+m2gqPwlJfW3EtFX3pzbZHSZrj7jMjIorXFTwt+Ju/A07kDdpvaEk0C3Q
         IdogRLe+aEuor7wGALwDSgMv1oB+KHdv0XpCSxRrr0+iY6z+2+wexUOXlT5ivBEx2ZLc
         FupW2kwp1mKvoDOIMrPyo4wTnHk7j8mT5hMKe8hd/RYqSBtJy94cbk/DePBaRFXlPVbM
         WqRxiPXlGgPKrrk5dKbU8/kpHBlkSbCvR2loWoxDPa12zUFhgtWsSzXR6EJxcKTLfXRg
         wePWXth9pd8SohunJrIwPXkmc5QjgKeaWDuBkFIDPpQL2mb8AWi/z0bZ5xsucBFeyZ38
         Hbyw==
X-Gm-Message-State: APuU4Z+ohKP26hygjM9Z07qVRGUXjyD25lxku40R0afIc6Ao4Q8vLe7b
	Tj1R5fU4JK9eZAe2C/nuspKD1r5rlsZbrrly7cr1ssaG/pbbrXnqqeuwEWob5sgoG8Qdk6jwhOs
	SSYPU+Q==
X-Received: from dlgp34-n1.prod.google.com ([2002:a05:7022:b162:10b0:1b5:b713:6bba])
 (user=chuyee job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e41:10b0:1ac:1022:b60c
 with SMTP id a92af1059eb24-1b5d7063c6bmr858738c88.1.1796359903158; Thu, 03
 Dec 2026 20:51:43 -0800 (PST)
Date: Fri,  4 Dec 2026 04:51:39 +0000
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
Message-ID: <2c9187f276d603835bf98ab8c60374e68deb1c03.1796357900.git.chuyee@google.com>
Subject: [PATCH v2 1/3] livepatch: fix racy klp_ops lookup in klp_check_stack_func()
From: "Zhu, Yi" <chuyee@google.com>
To: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Wilson Felipe Pereira <wfelipe@google.com>, Dylan Hatch <dylanbhatch@google.com>
Cc: live-patching@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Since commit e3ff7c609f39 ("livepatch,sched: Add livepatch task switching
to cond_resched()"), klp_check_stack() can run from
__klp_sched_try_switch() with only preemption disabled and without
klp_mutex. klp_module_coming() and klp_module_going() can patch and
unpatch an object of the transition patch at the same time, under
klp_mutex, and the stack check's klp_find_ops() lookup isn't safe
against that:

 - klp_find_ops() walks the global klp_ops list with plain list
   primitives while klp_patch_func() adds to it and klp_unpatch_func()
   removes from it and frees the klp_ops with kfree() right away.

 - klp_unpatch_object() only clears obj->patched after all funcs are
   unpatched, and unregister_ftrace_function() sleeps for each of them.
   Meanwhile the stack check still visits the object, and
   klp_find_ops() returns NULL for funcs that are already unpatched,
   which klp_check_stack_func() dereferences.

 - Removing the last func from a func_stack leaves it empty, so both
   klp_find_ops() and the list_is_singular()/list_next_entry() logic in
   klp_check_stack_func() can treat the list head as a klp_func.

 - klp_patch_object() sets obj->patched without ordering it after the
   func_stack and klp_ops updates.

Store old_func in struct klp_ops and match on it, so a lookup doesn't
depend on the func_stack contents. Add and remove klp_ops with the RCU
list primitives, publish one only once its ftrace ops is registered,
unpublish it before emptying its func_stack and free it with
kfree_rcu(). Readers already run with preemption disabled.

In klp_check_stack_func(), skip a func whose klp_ops is gone, and find
the previous function through func->stack_node.next, which
list_del_rcu() leaves intact. Such a func belongs to a module that is
coming or going, so none of its code can be on a stack, and the core
doesn't check stacks when it patches or unpatches such an object anyway.

Set obj->patched with smp_store_release() and read it with
smp_load_acquire() in klp_check_stack(). klp_free_object_loaded() also
clears func->old_func and, for NOPs, func->new_func right after
unpatching, so mark those accesses with WRITE_ONCE()/READ_ONCE() and use
the immutable ops->old_func once the lookup succeeds.

Fixes: e3ff7c609f39 ("livepatch,sched: Add livepatch task switching to cond_resched()")
Signed-off-by: "Zhu, Yi" <chuyee@google.com>
---
 kernel/livepatch/core.c       |  5 ++--
 kernel/livepatch/patch.c      | 43 ++++++++++++++++++++++++-----------
 kernel/livepatch/patch.h      |  4 ++++
 kernel/livepatch/transition.c | 37 ++++++++++++++++++++++++------
 4 files changed, 67 insertions(+), 22 deletions(-)

diff --git a/kernel/livepatch/core.c b/kernel/livepatch/core.c
index b83715272e8c..92fbb524165a 100644
--- a/kernel/livepatch/core.c
+++ b/kernel/livepatch/core.c
@@ -724,11 +724,12 @@ static void klp_free_object_loaded(struct klp_object *obj)
 
 	obj->mod = NULL;
 
+	/* klp_check_stack() may still read these locklessly. */
 	klp_for_each_func(obj, func) {
-		func->old_func = NULL;
+		WRITE_ONCE(func->old_func, NULL);
 
 		if (func->nop)
-			func->new_func = NULL;
+			WRITE_ONCE(func->new_func, NULL);
 	}
 }
 
diff --git a/kernel/livepatch/patch.c b/kernel/livepatch/patch.c
index 3f54a017bbf6..7330a189d6d0 100644
--- a/kernel/livepatch/patch.c
+++ b/kernel/livepatch/patch.c
@@ -20,17 +20,21 @@
 #include "patch.h"
 #include "transition.h"
 
+/*
+ * All klp_ops.  Updates are serialized by klp_mutex.  Lookups normally hold
+ * klp_mutex too, but the stack check can also run from __klp_sched_try_switch()
+ * with only preemption disabled, so entries are added and removed with the RCU
+ * list primitives.
+ */
 static LIST_HEAD(klp_ops);
 
 struct klp_ops *klp_find_ops(void *old_func)
 {
 	struct klp_ops *ops;
-	struct klp_func *func;
 
-	list_for_each_entry(ops, &klp_ops, node) {
-		func = list_first_entry(&ops->func_stack, struct klp_func,
-					stack_node);
-		if (func->old_func == old_func)
+	list_for_each_entry_rcu(ops, &klp_ops, node,
+				lockdep_is_held(&klp_mutex)) {
+		if (ops->old_func == old_func)
 			return ops;
 	}
 
@@ -147,9 +151,14 @@ static void klp_unpatch_func(struct klp_func *func)
 		WARN_ON(unregister_ftrace_function(&ops->fops));
 		WARN_ON(ftrace_set_filter_ip(&ops->fops, ftrace_loc, 1, 0));
 
+		/*
+		 * Unpublish ops before emptying its func_stack.  Lockless
+		 * klp_find_ops() readers may still see it until a grace
+		 * period has elapsed, hence kfree_rcu().
+		 */
+		list_del_rcu(&ops->node);
 		list_del_rcu(&func->stack_node);
-		list_del(&ops->node);
-		kfree(ops);
+		kfree_rcu(ops, rcu);
 	} else {
 		list_del_rcu(&func->stack_node);
 	}
@@ -191,8 +200,7 @@ static int klp_patch_func(struct klp_func *func)
 				  FTRACE_OPS_FL_IPMODIFY |
 				  FTRACE_OPS_FL_PERMANENT;
 
-		list_add(&ops->node, &klp_ops);
-
+		ops->old_func = func->old_func;
 		INIT_LIST_HEAD(&ops->func_stack);
 		list_add_rcu(&func->stack_node, &ops->func_stack);
 
@@ -211,7 +219,12 @@ static int klp_patch_func(struct klp_func *func)
 			goto err;
 		}
 
-
+		/*
+		 * Publish ops for lockless klp_find_ops() readers only once it
+		 * is fully set up, so that the error path above can free it
+		 * right away.
+		 */
+		list_add_rcu(&ops->node, &klp_ops);
 	} else {
 		list_add_rcu(&func->stack_node, &ops->func_stack);
 	}
@@ -222,7 +235,6 @@ static int klp_patch_func(struct klp_func *func)
 
 err:
 	list_del_rcu(&func->stack_node);
-	list_del(&ops->node);
 	kfree(ops);
 	return ret;
 }
@@ -240,7 +252,7 @@ static void __klp_unpatch_object(struct klp_object *obj, bool nops_only)
 	}
 
 	if (obj->dynamic || !nops_only)
-		obj->patched = false;
+		WRITE_ONCE(obj->patched, false);
 }
 
 
@@ -264,7 +276,12 @@ int klp_patch_object(struct klp_object *obj)
 			return ret;
 		}
 	}
-	obj->patched = true;
+
+	/*
+	 * Publish the object to klp_check_stack() only after all of its funcs
+	 * are on their func_stacks.  Pairs with smp_load_acquire() there.
+	 */
+	smp_store_release(&obj->patched, true);
 
 	return 0;
 }
diff --git a/kernel/livepatch/patch.h b/kernel/livepatch/patch.h
index d5f2fbe373e0..bf3b9017910a 100644
--- a/kernel/livepatch/patch.h
+++ b/kernel/livepatch/patch.h
@@ -16,13 +16,17 @@
  * func_stack (front of the list).
  *
  * @node:	node for the global klp_ops list
+ * @old_func:	the patched function shared by all klp_func's on @func_stack
  * @func_stack:	list head for the stack of klp_func's (active func is on top)
  * @fops:	registered ftrace ops struct
+ * @rcu:	for freeing after lockless klp_find_ops() readers are done
  */
 struct klp_ops {
 	struct list_head node;
+	void *old_func;
 	struct list_head func_stack;
 	struct ftrace_ops fops;
+	struct rcu_head rcu;
 };
 
 struct klp_ops *klp_find_ops(void *old_func);
diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
index ef70ff582da1..07e786c2d812 100644
--- a/kernel/livepatch/transition.c
+++ b/kernel/livepatch/transition.c
@@ -214,25 +214,47 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
 		  * Check for the to-be-unpatched function
 		  * (the func itself).
 		  */
-		func_addr = (unsigned long)func->new_func;
+		func_addr = (unsigned long)READ_ONCE(func->new_func);
 		func_size = func->new_size;
 	} else {
+		struct list_head *next;
+
 		/*
 		 * Check for the to-be-patched function
 		 * (the previous func).
 		 */
-		ops = klp_find_ops(func->old_func);
+		ops = klp_find_ops(READ_ONCE(func->old_func));
+
+		/*
+		 * klp_module_coming() and klp_module_going() can patch and
+		 * unpatch an object of the transition patch while this runs
+		 * from __klp_sched_try_switch() without klp_mutex.  Then ops
+		 * may already be gone, or func may already be off its
+		 * func_stack.  The module's code can't be on any stack at that
+		 * point, and the core doesn't check stacks when it patches or
+		 * unpatches such an object anyway, so there is nothing to check.
+		 * For the same reason, func->old_func and func->new_func may be
+		 * cleared by klp_free_object_loaded() meanwhile; use the
+		 * immutable ops->old_func once ops is found.
+		 *
+		 * list_del_rcu() leaves func->stack_node.next pointing to the
+		 * previous func or to the func_stack head, so use it rather than
+		 * list_is_singular(), which an emptied func_stack would defeat.
+		 */
+		if (!ops)
+			return 0;
 
-		if (list_is_singular(&ops->func_stack)) {
+		next = READ_ONCE(func->stack_node.next);
+		if (next == &ops->func_stack) {
 			/* original function */
-			func_addr = (unsigned long)func->old_func;
+			func_addr = (unsigned long)ops->old_func;
 			func_size = func->old_size;
 		} else {
 			/* previously patched function */
 			struct klp_func *prev;
 
-			prev = list_next_entry(func, stack_node);
-			func_addr = (unsigned long)prev->new_func;
+			prev = list_entry(next, struct klp_func, stack_node);
+			func_addr = (unsigned long)READ_ONCE(prev->new_func);
 			func_size = prev->new_size;
 		}
 	}
@@ -267,7 +289,8 @@ static int klp_check_stack(struct task_struct *task, const char **oldname)
 	nr_entries = ret;
 
 	klp_for_each_object(klp_transition_patch, obj) {
-		if (!obj->patched)
+		/* Pairs with smp_store_release() in klp_patch_object(). */
+		if (!smp_load_acquire(&obj->patched))
 			continue;
 		klp_for_each_func(obj, func) {
 			ret = klp_check_stack_func(func, entries, nr_entries);
-- 
2.56.1.987.g2ec0ab4260-goog

