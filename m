Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348951;
	b=IpjrTAIfe0dZOdxLXHgPQzisi25hjJCeMQs5ujRRTzHFeiVYaUajh3MRw703xuSeHQVR
	 ZX39t4DV8TmnqfXEjhCNpiX4IraVJmUoZT5Z42paSPIp8PkzjaOSs0b6cuq2I0Trgxb3G
	 0+hCcnpb07tvd5T8lEDVKIRiSRHfqmpJ9RANTaceLQY+D/LdfOBmuAzatstxx7Vu/MVTo
	 czbCp2AyQwKVi2/BexUsaf7+OjrTOPdApL1x6lOQ9gnT4oIQ9uwd7LH5tdetA3+xeiWEm
	 /1POP10lk9AaXGVVNfNyX4IRci6kNB1Eryf+71GqcQgYzRG2vtycNTD+EGZVMbs5T8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348951;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RNorH/YcDducY2P46UWqW9do6+a6Wrzcug6DmAczVHs=;
	b=zPS0Gok/QtYIa5uvPsm1zi/+9qVsjMHCCZaeqetVrbwGIMq4c6x50+AmILoreu0DX6Yu
	 gqRCwdLgFY4AV7xQHFkmZ6FVCiBt8gmAbY5HaUKGAJWB+gmiqPDSfyye7ijzQkvpSG4TO
	 y8bVMMbyEV8CkamyQXAFZx99FKCtxp1RpPH+pU+OfTmMuMtndfxz8AZXyMHsfTnkFszqa
	 SHBi46UVVXbR2PMSSI3AJTB+8Kgz2q7RBdrH4ZKZKwHZd6tEn+jw6dLbPaKIObjlE+MH1
	 V2qvtz3+GfooB9HeN1tv67ccca0zmItpqFi6TDHjuxcO+FZtIko/D+fRxFe14I/X7ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsCYw4Z1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E00606A31D;
	Tue, 15 Dec 2026 15:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GsCYw4Z1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4CF31F00936;
	Tue, 15 Dec 2026 15:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348951;
	bh=RNorH/YcDducY2P46UWqW9do6+a6Wrzcug6DmAczVHs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=GsCYw4Z1SusJgGhP5FKb/in7znGa3vBkWXjl4vr4RcsDdooZksLSz0Ty3G02h+u3k
	 nTLyBTZx+rCEABCQW8YGJ0pqRVUeJ++W2xate3IA9HIyDBI0qtnlTMHg3a/XPgDSot
	 cTC26bQEk4fVyI4KXVzXJLG7VJw7e7uUzXGCHk/x3cqjO8I5McaG5nX57u8Nlyno07
	 sgbO0f3ylrX2Jd9KmeuTtxIV774rIRcde//YDltAKIzt2aUfrCAy222WNYEKzu73Zp
	 Pgjq9CSoqRfU54D3v1or/5Nwz+0WxjrfRByPMNJ73FBP/E27GCKR1YQkku3ZQZmuxs
	 D0BpLmyXU+LMg==
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] objtool/klp: Find ftrace call sites in
 __patchable_function_entries
From: Miroslav Benes <mbenes@kernel.org>
To: George Guo <dongtai.guo@linux.dev>
Cc: jpoimboe@kernel.org, puranjay@kernel.org, peterz@infradead.org, 
 joe.lawrence@redhat.com, song@kernel.org, guodongtai@kylinos.cn, 
 live-patching@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <20261215025438.40243-1-dongtai.guo@linux.dev>
References: <20261215025438.40243-1-dongtai.guo@linux.dev>
Date: Tue, 15 Dec 2026 16:35:46 +0100
Message-Id: <179734894629.110076.168356020395959905.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4445; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=t0hmYPBKQVvH7Cvo+Mgqw9Cv9rjr8YmHofulkT8pFZU=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmzFuJAND8zfS0sLb+W9+sq7nitjwp49/zbNmqz2cH6b1
 ksW/TqLTkZ/FgZGDgZLMUWW13ud5Qyn5BpoVr+7CzOIlQlkirRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkYMXJwCMNVvp3AwbJ9rrWOqw5YgFDEr6PmMRJ+r3wSO/bebUFdhM1H533KBNyseTfv5VzX
 d8avRKeGXXXV2OZ3qxzyZ7mi8ZiqqTS0SEc6U2TH93abXyqt+v3q0uFuB2cbv9lT9goijabkG4S
 xdd/u7uItnZEUrHl5lqJPzIE6sZdWi4ykf/rqKbcsMfeO8rkRqr1dyXqpedYfHi7aC+gfLH21uS
 GLKVouWvRd9/fgjhesP9yR8T2x/UXTwe6biI/esn3er5HQjEvw4A8/t4H7L+918xjPzExd6l/27
 572Oc9/mi5sNa7cLzBXjeTPr60qVjctS4leuEXy//f3Bf7f9S61jp01x2vzmorPKGwfZIDats+z
 +FTK3AQ==
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA

> klp diff rejects a changed function which has no __mcount_loc entry in
> the original object, since such a function has no ftrace call site for
> livepatch to redirect.
> 
> An architecture which selects FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY,
> such as arm64 or LoongArch, has no __mcount_loc in its objects.  The
> compiler records the call sites in __patchable_function_entries instead,
> and MCOUNT_REC() in the linker script collects that section into the
> same table.  So klp diff rejects every changed function there:
> 
>   error: objtool: target: no ftrace call site, can't patch
> 
> Mark the functions recorded in __patchable_function_entries as
> traceable as well.  The entry need not be at the start of the function:
> it is before it with arm64 CALL_OPS and after it with arm64 BTI.  So
> subtract the offset read_pfe_offset() found in the patched object, as
> the original one was built the same way.
> 
> Fixes: dee7e5a566e7 ("objtool/klp: Reject changed functions without an ftrace call site")
> Signed-off-by: George Guo <guodongtai@kylinos.cn>
> ---
> This is against Josh's klp-build-arm64 branch: it needs read_pfe_offset()
> from "objtool/klp: Add arm64 support for prefix/PFE detection".  In
> objtool/core only x86 selects HAVE_KLP_BUILD, so it doesn't show there.
> 
> Tested with the objtool klp self-tests, built for arm64 with Clang 22
> and the arm64 kernel's CC_FLAGS_FTRACE added to CC:
> 
>   flags                            before              after
>   -fpatchable-function-entry=2     10 pass, 34 fail    44 pass, 0 fail
>   -fpatchable-function-entry=4,2    9 pass, 34 fail    43 pass, 0 fail
> 
> All 34 failures were "no ftrace call site, can't patch".  The second
> row is the CALL_OPS layout, with the entry before the function.  The
> x86 results are the same before and after.
> 
> The self-tests don't catch this as they are, because lib.sh sets
> FTRACE_CFLAGS only for x86, so the arm64 fixtures have no ftrace call
> sites at all.  I can send a patch to add the arm64 flags if you want.
> 
> LoongArch selects FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY too, and
> its klp-build support needs this as well.
> 
>  tools/objtool/klp-diff.c | 40 ++++++++++++++++++++++++++++++----------
>  1 file changed, 30 insertions(+), 10 deletions(-)
>
> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index ba7b8da8c1d4..e92ad3e45561 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -1238,22 +1238,42 @@ static int mark_changed_functions(struct elfs *e)
>  	return !changed ? 1 : 0;
>  }
>  
> -static void mark_traceable_functions(struct elf *elf)
> +static void mark_traceable_functions(struct elf *elf, int pfe_offset)
>  {
>  	struct section *sec;
>  	struct reloc *reloc;
>  
>  	sec = find_section_by_name(elf, "__mcount_loc");
> -	if (!sec || !sec->rsec)
> -		return;
> +	if (sec && sec->rsec) {
> +		for_each_reloc(sec->rsec, reloc) {
> +			struct symbol *func;
>  
> -	for_each_reloc(sec->rsec, reloc) {
> -		struct symbol *func;
> +			func = find_func_containing(reloc->sym->sec,
> +						    reloc->sym->offset + reloc_addend(reloc));
> +			if (func)
> +				func->traceable = 1;
> +		}
> +	}
>  
> -		func = find_func_containing(reloc->sym->sec,
> -					    reloc->sym->offset + reloc_addend(reloc));
> -		if (func)
> -			func->traceable = 1;
> +	/*
> +	 * With FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY the call sites are
> +	 * recorded in __patchable_function_entries, one section per function
> +	 * with -ffunction-sections.  The entry is pfe_offset bytes from the
> +	 * function's start, and may be before it (arm64 CALL_OPS).
> +	 */
> +	for_each_sec(elf, sec) {
> +		if (strcmp(sec->name, "__patchable_function_entries") || !sec->rsec)
> +			continue;
> +
> +		for_each_reloc(sec->rsec, reloc) {
> +			unsigned long target = reloc->sym->offset + reloc_addend(reloc);
> +			struct symbol *func;
> +
> +			func = find_func_containing(reloc->sym->sec,
> +						    target - pfe_offset);
> +			if (func)
> +				func->traceable = 1;
> +		}

Is there a reason not to use the same approach in code structure as is
already there for "__mcount_loc" section? That is something like

sec = find_section_by_name(elf, "__patchable_function_entries");
if (sec && sec->rsec) {
	  ...
}

Sashiko has interesting comments...

-- 
Miroslav

