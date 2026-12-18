Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606854;
	b=0rZuh1m/gFR7QoWsE8v1Rjsq+L11hWq74VcVO24gfQuUgqRHwdrTi1q5m8UNrtDMGnnd
	 xx1PkBH2pT1j6Tf4KkEr8bRKqJkGr3JDthH8cbZkXiKYgHAJnZH3k9nY2kyZNQpQT7Dss
	 4m9RTrnT2cezEbd6RYuc2g/xmBhGSz0asDkmFNyqBBoG8knxMGcgWLK06Ify+6PqPvHmn
	 T8zsxi6p3R/sFvT279Ac85a8sJYb23WNtCEHtJY5KIt5QXUdFGRL4yGYMMzrrdmICktx6
	 crmWXxj7cB5XRDDzkC2mSWOQ1nEaR2pIskNySHyvgpjRNSfXa+0TY/LMCHHgz2YMKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jS0s7AyB0ONlDH830pQQspuJm0iCB6eVQ8cXwIuv/dw=;
	b=BpaVmB90RfQnMLlwA/PMjoZWchJPj9vHCJyK2laNg04wQ3MUEzWGksDyoVONcuwXdV5H
	 sd4gjhpd24ujNzXT5yx/8kwToKoxQh22IBTGINx6cgpNanDGGTdW0gqjYyGL1R3k6yoNA
	 AHajsrrA9d2jwnBLeL24ch//ckJyLhyK1AJxS/E1m4XJA0wsCql9KwHnHdMjvkSjZXG+v
	 FSVnaGS9nxbQR23HB7XGsZ9+2Ree+YiJsOWt6MXSS7K8HxozCk5KpEVlr6G5xk8X7b11M
	 okcQ4F73C7TlWjRl7C3cnL9WNmXwkmrdnwwf5DBb4vSh6Nm7OxXMQumkuhYqOx/RDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPVjcSrM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17944606A331
	for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 15:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17944606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fPVjcSrM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so20414745e9.1
        for <live-patching@vger.kernel.org>; Fri, 18 Dec 2026 07:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797606851; x=1798211651; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jS0s7AyB0ONlDH830pQQspuJm0iCB6eVQ8cXwIuv/dw=;
        b=fPVjcSrMVW8gz/LArf5dO+g8gx4ZqcpePnhdajZv4sECnwEzjll0vi6BAIqBH2nOQN
         PH0e3cjRdLcSjrmMG08lL7CfRjc1LaqqkPGRm4rZj6iPf3VjzBxlqq5vDwQ4E6TsqWHR
         ibgF8CwCqYB6vqbDnw/pk6dSjSnnTbjrmo1N14thENwlQW3CsARnmQPkc3oR/9uo5GcM
         nPpW7TJO3iRFJIbLu0ZpT/Rbd2so5rF6XjP2jtmVHa1+S3AQZhlm4B5JSKOoI4FdxObx
         5uoKmbpmSXSvmDCa62I65n+Kg5AldG6RWNvx40lX3LhpbJckF5DpTPZewwfulLF1c2kJ
         nqyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606851; x=1798211651;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jS0s7AyB0ONlDH830pQQspuJm0iCB6eVQ8cXwIuv/dw=;
        b=VjDqV4D68eLH+m55zbbJzokiC2LtL5xxnkKblRSOm4VmvrVo0ZYmho9hqIHpeIJPfl
         dnTxWr3bKdTqcrvyxKyjUBJRYlFgoIgID2g1sF9+dUprUMkeL9UyZPkWjTqyMSZxiYpr
         lg8bkqCnifouC7fEs5E0BabxTPGV/F8EDXn6lNiXJzBeYzB3iUhkfFSjHDzJZZquV7oW
         mO3gi3Lc4valJyZUd1jYpQs/w6DqJIPElDNF9ZqfHKuvS7Fu78ephgztTuZAIz2qwujE
         8Zhilbgocw8DcX+1KFjdGEyPsQyIBAZMVwa0qd9Pe1uF4nmINHo+EFilcfyMrjlWBa8j
         L2vg==
X-Forwarded-Encrypted: i=1; AL+hErFAZc13hZuQA2+bpk+l16Sl93h0fpPOA4trnavKfQu40XBnnS8waDgb4PkACxRyctJnvLJjFUs1IXtLrElw@vger.kernel.org
X-Gm-Message-State: AB4q+uEzrd5GwL0/qT5f6HZ2O6wLeCYkP2ngILUVpamoSfsHo13LV/L4
	qg7AO9dmXV6yN020Y3agFEkv8gpDbyMt4JVQ6X3yqXYKfD+ZTmeAXZIDsgftZ/UPgSU=
X-Gm-Gg: AZFdTZeNZ3Kc6InvWiN9VebzuKwSiv4xkYnnREydRE8JbSzYwwPOy0LYDCA5+6NGImQ
	d3R+xEYVwmASWsTKMWuUWYsw8AXIskIuAksV0lLW+y7L3lvXkpbLZASUJYHTrAWVtuJGTQqGA5E
	vMQR3fK2eADp/QTWGBN4wOfKtIW3i4IX5QZq2QZYWKRExQUP+XKRzTzYl42Fnsb1u5CbR+LpVVh
	P7V9ALD45Fg6+JSZ9xtCENnFxeR55ZrcMV4/mPGxWvIfQhe6SdLcJJxerm9txOJcyAEjlazdyOw
	1FlcY6TmsLci955KC6dpzxQswZB7a5F9Ft+1Af1voM3IXU9f99mYrkmlcm9JT7I66TbBldndQY7
	JZ2kaEr1Dgxr76DKKZnNwibpLbVpXxck2tGungLHdk+B8hAupU8WuKnhMxJnG7LTjFMo/mub2tp
	MeSuslkisy4MHM8IZ0wV9CGEDChtuSIusGO9rp6wHLO+1NC1pFHlhiBb7rWqEWdmF2NzllZJNQo
	NvV4+1f45Pw/qJWsFSvGLqiNlrW/7na3wbOxBOtKQ+oR4+Pl5Y6atxM6y15sNJMbQMuu5xNymDq
	KMKyzmu20W/NmoFNj2zpVtonV7AeIG+6D9MP7KqixcEABFDZvYT1
X-Received: by 2002:a05:600c:8b27:b0:4bd:95c1:1454 with SMTP id 5b1f17b1804b1-4bd9e0b422dmr102050535e9.5.1797606851278;
        Fri, 18 Dec 2026 07:14:11 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm1654925e9.5.2026.12.18.07.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:14:10 -0800 (PST)
Date: Fri, 18 Dec 2026 16:14:08 +0100
From: Petr Mladek <pmladek@suse.com>
To: "Zhu, Yi" <chuyee@google.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Miroslav Benes <mbenes@suse.cz>,
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>,
	Wilson Felipe Pereira <wfelipe@google.com>,
	Dylan Hatch <dylanbhatch@google.com>, live-patching@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>
Subject: Re: [PATCH v2 1/3] livepatch: fix racy klp_ops lookup in
 klp_check_stack_func()
Message-ID: <ayVNwA2dSNj19nZr@pathway.suse.cz>
References: <cover.1796344045.git.chuyee@google.com>
 <cover.1796357900.git.chuyee@google.com>
 <2c9187f276d603835bf98ab8c60374e68deb1c03.1796357900.git.chuyee@google.com>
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
In-Reply-To: <2c9187f276d603835bf98ab8c60374e68deb1c03.1796357900.git.chuyee@google.com>

Adding Andrea Parri into Cc just to make him aware ;-)

On Fri 2026-12-04 04:51:39, Zhu, Yi wrote:
> Since commit e3ff7c609f39 ("livepatch,sched: Add livepatch task switching
> to cond_resched()"), klp_check_stack() can run from
> __klp_sched_try_switch() with only preemption disabled and without
> klp_mutex. klp_module_coming() and klp_module_going() can patch and
> unpatch an object of the transition patch at the same time, under
> klp_mutex, and the stack check's klp_find_ops() lookup isn't safe
> against that:
> 
>  - klp_find_ops() walks the global klp_ops list with plain list
>    primitives while klp_patch_func() adds to it and klp_unpatch_func()
>    removes from it and frees the klp_ops with kfree() right away.
> 
>  - klp_unpatch_object() only clears obj->patched after all funcs are
>    unpatched, and unregister_ftrace_function() sleeps for each of them.
>    Meanwhile the stack check still visits the object, and
>    klp_find_ops() returns NULL for funcs that are already unpatched,
>    which klp_check_stack_func() dereferences.
> 
>  - Removing the last func from a func_stack leaves it empty, so both
>    klp_find_ops() and the list_is_singular()/list_next_entry() logic in
>    klp_check_stack_func() can treat the list head as a klp_func.
> 
>  - klp_patch_object() sets obj->patched without ordering it after the
>    func_stack and klp_ops updates.
>
> Store old_func in struct klp_ops and match on it, so a lookup doesn't
> depend on the func_stack contents. Add and remove klp_ops with the RCU
> list primitives, publish one only once its ftrace ops is registered,
> unpublish it before emptying its func_stack and free it with
> kfree_rcu(). Readers already run with preemption disabled.
> 
> In klp_check_stack_func(), skip a func whose klp_ops is gone, and find
> the previous function through func->stack_node.next, which
> list_del_rcu() leaves intact. Such a func belongs to a module that is
> coming or going, so none of its code can be on a stack, and the core
> doesn't check stacks when it patches or unpatches such an object anyway.
> 
> Set obj->patched with smp_store_release() and read it with
> smp_load_acquire() in klp_check_stack(). klp_free_object_loaded() also
> clears func->old_func and, for NOPs, func->new_func right after
> unpatching, so mark those accesses with WRITE_ONCE()/READ_ONCE() and use
> the immutable ops->old_func once the lookup succeeds.

This looks very similar to the patch which Andrea Parri sent some time
ago, see
https://lore.kernel.org/all/20261012140546.154730-1-parri.andrea@gmail.com/

Back then I suggested to synchronize a single klp_check_stack() using
a spin_lock(). Note that we could use try_spin_lock() in sched() to avoid
contention or stalls.

But maybe, the spin_lock was not a good idea after all. The
try_spin_lock() might reduce the effectivity of transitioning
tasks during the scheduling. The rcu approach might be worth
the complexity after all.

> --- a/kernel/livepatch/core.c
> +++ b/kernel/livepatch/core.c
> @@ -724,11 +724,12 @@ static void klp_free_object_loaded(struct klp_object *obj)
>  
>  	obj->mod = NULL;
>  
> +	/* klp_check_stack() may still read these locklessly. */
>  	klp_for_each_func(obj, func) {
> -		func->old_func = NULL;
> +		WRITE_ONCE(func->old_func, NULL);
>  
>  		if (func->nop)
> -			func->new_func = NULL;
> +			WRITE_ONCE(func->new_func, NULL);
>  	}
>  }
>  
> diff --git a/kernel/livepatch/patch.c b/kernel/livepatch/patch.c
> index 3f54a017bbf6..7330a189d6d0 100644
> --- a/kernel/livepatch/patch.c
> +++ b/kernel/livepatch/patch.c
> @@ -20,17 +20,21 @@
>  #include "patch.h"
>  #include "transition.h"
>  
> +/*
> + * All klp_ops.  Updates are serialized by klp_mutex.  Lookups normally hold
> + * klp_mutex too, but the stack check can also run from __klp_sched_try_switch()
> + * with only preemption disabled, so entries are added and removed with the RCU
> + * list primitives.
> + */
>  static LIST_HEAD(klp_ops);
>  
>  struct klp_ops *klp_find_ops(void *old_func)
>  {
>  	struct klp_ops *ops;
> -	struct klp_func *func;
>  
> -	list_for_each_entry(ops, &klp_ops, node) {
> -		func = list_first_entry(&ops->func_stack, struct klp_func,
> -					stack_node);
> -		if (func->old_func == old_func)
> +	list_for_each_entry_rcu(ops, &klp_ops, node,
> +				lockdep_is_held(&klp_mutex)) {
> +		if (ops->old_func == old_func)

I would rather use the solution proposed by Andrea:

	list_for_each_entry_rcu(ops, &klp_ops, node, lockdep_is_held(&klp_mutex)) {
		func = list_first_or_null_rcu(&ops->func_stack, struct klp_func,
					      stack_node);
		if (func && READ_ONCE(func->old_func) == old_func)
			return ops;
	}

IMHO, we would need to use the same trick also in klp_check_stack_func().
And we really need to check ops->func_stack a safe way in
klp_check_stack_func() so the added ops->old_func won't help there.

>  			return ops;
>  	}
>  
> @@ -147,9 +151,14 @@ static void klp_unpatch_func(struct klp_func *func)
>  		WARN_ON(unregister_ftrace_function(&ops->fops));
>  		WARN_ON(ftrace_set_filter_ip(&ops->fops, ftrace_loc, 1, 0));
>  
> +		/*
> +		 * Unpublish ops before emptying its func_stack.  Lockless
> +		 * klp_find_ops() readers may still see it until a grace
> +		 * period has elapsed, hence kfree_rcu().
> +		 */
> +		list_del_rcu(&ops->node);
>  		list_del_rcu(&func->stack_node);
> -		list_del(&ops->node);

The change of the ordering does not guarantee anything without
a memory barrier. Is the ordering important when traverse both
lists using RCU?

> -		kfree(ops);
> +		kfree_rcu(ops, rcu);
>  	} else {
>  		list_del_rcu(&func->stack_node);
>  	}
> @@ -191,8 +200,7 @@ static int klp_patch_func(struct klp_func *func)
>  				  FTRACE_OPS_FL_IPMODIFY |
>  				  FTRACE_OPS_FL_PERMANENT;
>  
> -		list_add(&ops->node, &klp_ops);
> -
> +		ops->old_func = func->old_func;

We should not need ops->old_func if we use list_first_or_null_rcu()
in klp_find_ops.

>  		INIT_LIST_HEAD(&ops->func_stack);
>  		list_add_rcu(&func->stack_node, &ops->func_stack);
>  
> @@ -211,7 +219,12 @@ static int klp_patch_func(struct klp_func *func)
>  			goto err;
>  		}
>  
> -
> +		/*
> +		 * Publish ops for lockless klp_find_ops() readers only once it
> +		 * is fully set up, so that the error path above can free it
> +		 * right away.
> +		 */
> +		list_add_rcu(&ops->node, &klp_ops);

Nice trick.

>  	} else {
>  		list_add_rcu(&func->stack_node, &ops->func_stack);
>  	}
> @@ -222,7 +235,6 @@ static int klp_patch_func(struct klp_func *func)
>  
>  err:
>  	list_del_rcu(&func->stack_node);
> -	list_del(&ops->node);
>  	kfree(ops);
>  	return ret;
>  }
> @@ -240,7 +252,7 @@ static void __klp_unpatch_object(struct klp_object *obj, bool nops_only)
>  	}
>  
>  	if (obj->dynamic || !nops_only)
> -		obj->patched = false;
> +		WRITE_ONCE(obj->patched, false);
>  }
>  
>  
> @@ -264,7 +276,12 @@ int klp_patch_object(struct klp_object *obj)
>  			return ret;
>  		}
>  	}
> -	obj->patched = true;
> +
> +	/*
> +	 * Publish the object to klp_check_stack() only after all of its funcs
> +	 * are on their func_stacks.  Pairs with smp_load_acquire() there.
> +	 */
> +	smp_store_release(&obj->patched, true);
>  
>  	return 0;
>  }
> diff --git a/kernel/livepatch/patch.h b/kernel/livepatch/patch.h
> index d5f2fbe373e0..bf3b9017910a 100644
> --- a/kernel/livepatch/patch.h
> +++ b/kernel/livepatch/patch.h
> @@ -16,13 +16,17 @@
>   * func_stack (front of the list).
>   *
>   * @node:	node for the global klp_ops list
> + * @old_func:	the patched function shared by all klp_func's on @func_stack
>   * @func_stack:	list head for the stack of klp_func's (active func is on top)
>   * @fops:	registered ftrace ops struct
> + * @rcu:	for freeing after lockless klp_find_ops() readers are done
>   */
>  struct klp_ops {
>  	struct list_head node;
> +	void *old_func;
>  	struct list_head func_stack;
>  	struct ftrace_ops fops;
> +	struct rcu_head rcu;
>  };
>  
>  struct klp_ops *klp_find_ops(void *old_func);
> diff --git a/kernel/livepatch/transition.c b/kernel/livepatch/transition.c
> index ef70ff582da1..07e786c2d812 100644
> --- a/kernel/livepatch/transition.c
> +++ b/kernel/livepatch/transition.c
> @@ -214,25 +214,47 @@ static int klp_check_stack_func(struct klp_func *func, unsigned long *entries,
>  		  * Check for the to-be-unpatched function
>  		  * (the func itself).
>  		  */
> -		func_addr = (unsigned long)func->new_func;
> +		func_addr = (unsigned long)READ_ONCE(func->new_func);
>  		func_size = func->new_size;
>  	} else {
> +		struct list_head *next;
> +
>  		/*
>  		 * Check for the to-be-patched function
>  		 * (the previous func).
>  		 */
> -		ops = klp_find_ops(func->old_func);
> +		ops = klp_find_ops(READ_ONCE(func->old_func));
> +
> +		/*
> +		 * klp_module_coming() and klp_module_going() can patch and
> +		 * unpatch an object of the transition patch while this runs
> +		 * from __klp_sched_try_switch() without klp_mutex.  Then ops
> +		 * may already be gone, or func may already be off its
> +		 * func_stack.  The module's code can't be on any stack at that
> +		 * point, and the core doesn't check stacks when it patches or
> +		 * unpatches such an object anyway, so there is nothing to check.
> +		 * For the same reason, func->old_func and func->new_func may be
> +		 * cleared by klp_free_object_loaded() meanwhile; use the
> +		 * immutable ops->old_func once ops is found.
> +		 *
> +		 * list_del_rcu() leaves func->stack_node.next pointing to the
> +		 * previous func or to the func_stack head, so use it rather than
> +		 * list_is_singular(), which an emptied func_stack would defeat.
> +		 */
> +		if (!ops)
> +			return 0;
>  
> -		if (list_is_singular(&ops->func_stack)) {
> +		next = READ_ONCE(func->stack_node.next);
> +		if (next == &ops->func_stack) {

This is using implementation details of the linked list. And we miss
all the checks of the RCU API, see below.

>  			/* original function */
> -			func_addr = (unsigned long)func->old_func;
> +			func_addr = (unsigned long)ops->old_func;
>  			func_size = func->old_size;
>  		} else {
>  			/* previously patched function */
>  			struct klp_func *prev;
>  
> -			prev = list_next_entry(func, stack_node);
> -			func_addr = (unsigned long)prev->new_func;
> +			prev = list_entry(next, struct klp_func, stack_node);

This looks racy. It reads the "next" pointer again but it might have
changed in the meantime.

My proposal is to use Andrea's solution with the
list_next_or_null_rcu() API.

> +			func_addr = (unsigned long)READ_ONCE(prev->new_func);
>  			func_size = prev->new_size;
>  		}
>  	}
> @@ -267,7 +289,8 @@ static int klp_check_stack(struct task_struct *task, const char **oldname)
>  	nr_entries = ret;
>  
>  	klp_for_each_object(klp_transition_patch, obj) {
> -		if (!obj->patched)
> +		/* Pairs with smp_store_release() in klp_patch_object(). */
> +		if (!smp_load_acquire(&obj->patched))
>  			continue;
>  		klp_for_each_func(obj, func) {
>  			ret = klp_check_stack_func(func, entries, nr_entries);


Conclusion:

It seems that we are converging to the 1st variant from Andrea Parri,
see
https://lore.kernel.org/all/20261012140546.154730-1-parri.andrea@gmail.com/

Especially, I would use the list_next_or_null_rcu() API from Andrea's
patch.

That said, I like the trick with the moved list_add_rcu(&ops->node,
&klp_ops) in klp_patch_func() which simplifies the "err" path.

AFAIK, Andrea does not have time to work this.
Zhu, Yi, would you mind to integrate his patch into this patchset
for v3, please?

Best Regards,
Petr

PS: I am going to continue with the review next week when time
permits.
