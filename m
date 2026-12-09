Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819764;
	b=loejhNWS4YztyXMQTw6nuMQlDeVypI36CTpK6yDoWZHCu22I5fuophUVQqgQOS37jGdo
	 QXPO5vojvEtCJGf8hhsiw3ValVxNPhj6LyYz2UKA3nFVne8xjYnKOL6ezaFub/0xt2lB6
	 V2Tg8KFq9kQiPdcytFK6YSj1zj/f/vu1iYJ6Dd+/ajmxDWnep7rbIXQtm5Ff15S9u/MPe
	 RSxSfDC0e/V1xyD/iFO5h75ILNZVf8Z20ueYraGiOAMdAM2x3yhy+Pqz4n/FvhmwMRAD6
	 K46+NNtNe5ZFrm8fBougZyIYr2VD9BKA+jCuc9cmTN2scqXszgOu5C40b/31JiFbi8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=hfc8TrLY7+ffputfAbOMiMjskIEgEZlXzMXsyD6Igvs=;
	b=lJ2Mbmtc2Jr0MPsiioJvlH979gbbCwT+GvSwUqSYfgOx27B3IyfOG7T03LV8jEtX9zEQ
	 q4yXjgNIuPaW7+sIYs624dF1OB1wMoHW8U06Jn+rvD8yRbLWHNHafNpzgRc24DG8/r0Qg
	 KAiT2HAu6zRchp38ZZPJXsfbRBrTFS21Toph/728S0R7AbrsGHBnGk/5zKW0I4kmpI2q9
	 KOXnXVusNqt319QGhhobP0o4KMDXf7P/n13cK50SaOKqj1QmgZ9/bA5T5urw/ylG4Stdb
	 T3cPzkgukqSzSNWa/AAGnXG789xwTo6DHUBxIodabR4Fo2RvX9ZCgZChaCp/MnBzXGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P3ZFMBN3;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467C8606A32F
	for <live-patching@vger.kernel.org>; Wed,  9 Dec 2026 12:36:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 467C8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=P3ZFMBN3
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so7972975e9.1
        for <live-patching@vger.kernel.org>; Wed, 09 Dec 2026 04:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796819763; x=1797424563; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hfc8TrLY7+ffputfAbOMiMjskIEgEZlXzMXsyD6Igvs=;
        b=P3ZFMBN3fKJQXf6vStW3BOkUHxzxv24DT5UJ62+/KVXp2MR2tIzOqjbf4LS7BJszjj
         lNtFMUs8FMsTLdIELXdXMU9/E+QcEkkzCizS/jepopgJjqLLjbDijvvfA7LbQegGHZN5
         tFpJ+MNbtC1deS7OdFAxAyTxKVdcwVsHfSp9B3q/3M7Ql4IQkKzOqp2jm2YKLBumJe0A
         M6UVof25JgsJWeZYdBM1lvtzkqK0NGWChULOwMM23GGv9y+ZMk8tQs3Ep8iyRZhFjg4P
         JSIcXr7iLrGNDIjf96cL0lT3uENTM7RW2D3c4z/9L8a/hXCWFmzviHttkXe+Hk9NLGez
         eQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819763; x=1797424563;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hfc8TrLY7+ffputfAbOMiMjskIEgEZlXzMXsyD6Igvs=;
        b=O73TViS5MGiGuN9fogvQK5Sbjq0wPJZGpgBm3bocOtWBP9YeHzXnGGOF6NK+73OFeD
         8ZZN5Z2IsA3HYqPUDmDoSrCudDHdFOpuIu3+Hb9sw+j7qJkKLPq3NXssc6gIftRSb9rX
         BQBL77koFU05oMhObUh9N/+hf4o4I7uCYZxTxfQ5PEy+rKSOcbZ+meyhpOxZAGAfpBm7
         F+4D91BTzB0NjjGprREWoNLd0DdlAe3GK29LcLUjmFH85xNRq2iTZiCPiYHnP8/3D6FS
         uhwZUFrL0My55FD2cVLusfcaVeu4Ilca/Wz9b9vRzmM2yRBZe6S73IerfQmsXMh7niYS
         kj2Q==
X-Forwarded-Encrypted: i=1; AL+hErGXDil8uNydxRxOF+0S4FzoRp2gccitLU6qrhLkNgOKBUDVBSQ9YXUtmLhQdj/jYtQOoxU58RPKHjhUajDf@vger.kernel.org
X-Gm-Message-State: APuU4Z968lTTe1inxficyfJw/IQqyJOs+UqtVZnd1RbS6vlZbhMQpBBQ
	Rpj/imyDO1qXE9Yp3n0e5fNiPiOrkxu893OEjSlTJV+LRqAtSp5E9wIbw4JagW41iUI=
X-Gm-Gg: AZFdTZcl4HEvBKrordFvBnnI2U57G6BtQLDbW1qs7TeBZpWrjWDaD6XPVTiJyUUk9kH
	XKqJxUktnjAUwWZABTBTuWBD7ohJVkC3Bh/iGZXhoMU2LIn2WM0gF+v730HLODm6/+IowlPftIw
	1QhL6P8YCcOEs/90ZTeeZlYf9bw6P/aJBO3KaQEGmrDi9wuInhXjkAnfeoAFlduN7y2hFKSaKt1
	7/hQ5InhiCivvmXO9YvZzBXFypU7uQ1VO++WwFoysDnxDbNU8OsirpJ6mwC92fzxss9gLzep7mi
	bwXqJ/X3tC33K8ULjF5Z4jxMM8729pjX8jYo7qD/PFTkzm5sPpHMTzkO5BAdMt7MWrXh0QAH6Nf
	jHa4hoNrk4GaN6xKEBSy95CQLJGuiJQIOD1/f93UM0ce5vAdJAKHVzkpsVikTz3Ow3biHAl5Cce
	uhwcUTQqoC0R0EQlMb4Erz3G8v9AJXwHWIK+Uk/dnAFZdO3MDaL07KugWgrlSx3GJ2spkuYt2k7
	e/c1YDnEgTx9k3P1xXatk+M/9c+8ElyZxbUrw3YNQEq7e20o5rXCFvqqSdh0Xl9+JVojmeO9cYn
	3UU8queKCsQDZ3Ku9jqLiR0Q5J9Kb0y6x9ZUeq/39NplDtwQylSYrDJhsyxAqrTWyw==
X-Received: by 2002:a05:600c:1e22:b0:4a1:88de:9e8b with SMTP id 5b1f17b1804b1-4bc0ed3ba5cmr52517325e9.5.1796819762545;
        Wed, 09 Dec 2026 04:36:02 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm6158144f8f.52.2026.12.09.04.36.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:36:02 -0800 (PST)
Message-ID: <0a5fe3b6-0319-4448-9839-c110d6f51bab@suse.com>
Date: Wed, 9 Dec 2026 13:36:01 +0100
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] module/kallsyms: sort text symbol indices and use
 binary search
To: Stanislaw Gruszka <stf_xl@wp.pl>
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
 Luis Chamberlain <mcgrof@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 Daniel Gomez <da.gomez@kernel.org>, Aaron Tomlin <atomlin@atomlin.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Jordan Rome <linux@jordanrome.com>,
 Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-3-stf_xl@wp.pl>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261118145125.29399-3-stf_xl@wp.pl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/18/26 3:51 PM, Stanislaw Gruszka wrote:
> Module symbol lookup via find_kallsyms_symbol() performs a linear scan
> over the entire symtab when resolving an address. The number of symbols
> in module symtabs has grown over the years, largely due to additional
> metadata in non-standard sections, making this lookup very slow.
> 
> Build a separate array of indices to core text symbols and sort it by
> resolved address during module load. Binary-search this array for core
> text address lookups to avoid scanning the entire symbol table.
> Sorting only the index array preserves symbol-table order for existing
> consumers.
> 
> The additional module load overhead is small. In repeated module load
> tests [1], this change increased load time by up to 4%, depending on the
> kernel configuration. No measurable increase was observed with cold
> caches or with configurations enabling other features that increase
> module load time.
> 
> Sorting could theoretically be done at build time, but would require
> reproducing the kernel's symbol address resolution. Keeping that logic
> in sync with the module loader would be error-prone. Build-time sorting
> would also increase kernel build time, contrary to recent efforts to
> reduce it [2].

I suggest dropping the last sentence about not wanting to do the sorting
during the build because it would increase the build time. As you point
out, the problem is that the module layout isn't known until runtime. If
it were known at build time, the sorting should definitely be done then,
so that it is performed only once.

> 
> The improvement can be observed when listing ftrace filter functions.
> 
> Before:
> 
> root@nano:~# time cat /sys/kernel/tracing/available_filter_functions | wc -l
> 74908
> 
> real	0m1.315s
> user	0m0.000s
> sys	0m1.312s
> 
> After:
> 
> root@nano:~# time cat /sys/kernel/tracing/available_filter_functions | wc -l
> 74911
> 
> real	0m0.167s
> user	0m0.004s
> sys	0m0.175s
> 
> (there are three more symbols introduced by the patch)
> 
> Link: https://gist.github.com/sgruszka/09f3fb1dad53a97b1aad96e1927ab117 [1]
> Link: https://lwn.net/Articles/1105642/ [2]
> Signed-off-by: Stanislaw Gruszka <stf_xl@wp.pl>

It would be helpful to add some numbers showing how much additional
memory this optimization requires per module.

The patch looks ok to me overall. Below are some minor comments.

> ---
>  include/linux/module.h   |   2 +
>  kernel/module/internal.h |   2 +
>  kernel/module/kallsyms.c | 194 ++++++++++++++++++++++++++++++---------
>  3 files changed, 154 insertions(+), 44 deletions(-)
> 
> diff --git a/include/linux/module.h b/include/linux/module.h
> index f6f90cd88f15..8e9d049d1e07 100644
> --- a/include/linux/module.h
> +++ b/include/linux/module.h
> @@ -374,8 +374,10 @@ struct module_memory {
>  struct mod_kallsyms {
>  	Elf_Sym *symtab;
>  	unsigned int num_symtab;
> +	unsigned int num_text_syms;
>  	char *strtab;
>  	char *typetab;
> +	unsigned int *text_idxtab;
>  };
>  
>  #ifdef CONFIG_LIVEPATCH
> diff --git a/kernel/module/internal.h b/kernel/module/internal.h
> index 061161cc79d9..00538644772f 100644
> --- a/kernel/module/internal.h
> +++ b/kernel/module/internal.h
> @@ -71,6 +71,8 @@ struct load_info {
>  	bool sig_ok;
>  #ifdef CONFIG_KALLSYMS
>  	unsigned long mod_kallsyms_init_off;
> +	unsigned long num_text_syms;
> +	unsigned long text_idxtab_off;
>  #endif
>  #ifdef CONFIG_MODULE_DECOMPRESS
>  #ifdef CONFIG_MODULE_STATS
> diff --git a/kernel/module/kallsyms.c b/kernel/module/kallsyms.c
> index 5dae0832714a..4e7a1c5a3b8b 100644
> --- a/kernel/module/kallsyms.c
> +++ b/kernel/module/kallsyms.c
> @@ -10,6 +10,7 @@
>  #include <linux/kallsyms.h>
>  #include <linux/buildid.h>
>  #include <linux/bsearch.h>
> +#include <linux/sort.h>
>  #include "internal.h"
>  
>  /* Lookup exported symbol in given range of kernel_symbols */
> @@ -75,26 +76,27 @@ static char elf_type(const Elf_Sym *sym, const struct load_info *info)
>  	return '?';
>  }
>  
> -static bool is_core_symbol(struct module *mod, const struct load_info *info,
> -			   unsigned int symnum, const Elf_Sym *src)
> +static unsigned int is_core_symbol(struct module *mod,
> +				   const struct load_info *info,
> +				   unsigned int symnum, const Elf_Sym *src)
>  {
>  	const Elf_Shdr *sec;
>  	enum mod_mem_type type;
>  
>  	if (symnum == 0 || is_livepatch_module(mod))
> -		return true;
> +		return 1;
>  
>  	if (src->st_shndx == SHN_UNDEF ||
>  	    src->st_shndx >= info->hdr->e_shnum ||
>  	    !src->st_name)
> -		return false;
> +		return 0;
>  
>  	if (is_ignored_kernel_symbol(&info->strtab[src->st_name]))
> -		return false;
> +		return 0;
>  
>  #ifdef CONFIG_KALLSYMS_ALL
>  	if (src->st_shndx == info->index.pcpu)
> -		return true;
> +		return 1;
>  #endif
>  
>  	sec = info->sechdrs + src->st_shndx;
> @@ -104,9 +106,96 @@ static bool is_core_symbol(struct module *mod, const struct load_info *info,
>  	    || !(sec->sh_flags & SHF_EXECINSTR)
>  #endif
>  	    || mod_mem_type_is_init(type))
> -		return false;
> +		return 0;
> +
> +	return 1 << (type == MOD_TEXT);
> +}

is_core_symbol() should be renamed to something like symbol_classify()
or symbol_category() now that it no longer returns just true/false. It
would also be clearer if it returned a proper enum value instead of
using magic numbers, for instance:

enum symbol_class {
	SYM_IGNORED,
	SYM_CORE_TEXT,
	SYM_CORE_OTHER,
};

> +
> +static unsigned int bsearch_text_symbol(struct mod_kallsyms *kallsyms,
> +					unsigned long addr,
> +					unsigned long *bestval,
> +					unsigned long *nextval)
> +
> +{
> +	unsigned int mid, low = 1, high = kallsyms->num_text_syms + 1;
> +	unsigned int sym_idx, best = 0;
> +	unsigned long thisval;
> +
> +	while (low < high) {
> +		mid = low + (high - low) / 2;
> +		sym_idx = kallsyms->text_idxtab[mid - 1];
> +		thisval = kallsyms_symbol_value(&kallsyms->symtab[sym_idx]);
> +
> +		if (thisval <= addr) {
> +			*bestval = thisval;
> +			best = sym_idx;
> +			low = mid + 1;
> +		} else {
> +			*nextval = thisval;
> +			high = mid;
> +		}
> +	}
> +
> +	return best;
> +}

bsearch_text_symbol() seems to use unnecessarily +1 offset. The main
loop can start with low=0, high=kallsyms->num_text_syms and then use
kallsyms->text_idxtab[mid], which is a bit simpler.

> +
> +static const char *kallsyms_symbol_name(struct mod_kallsyms *kallsyms,
> +					unsigned int symnum)
> +{
> +	return kallsyms->strtab + kallsyms->symtab[symnum].st_name;
> +}
> +
> +static unsigned int search_kallsyms_symbol(struct mod_kallsyms *kallsyms,
> +					   unsigned long addr,
> +					   unsigned long *bestval,
> +					   unsigned long *nextval)
> +{
> +	unsigned int i, best = 0;
> +
> +	/*
> +	 * Scan for closest preceding symbol, and next symbol. (ELF
> +	 * starts real symbols at 1).
> +	 */
> +	for (i = 1; i < kallsyms->num_symtab; i++) {
> +		const Elf_Sym *sym = &kallsyms->symtab[i];
> +		unsigned long thisval = kallsyms_symbol_value(sym);
> +
> +		if (sym->st_shndx == SHN_UNDEF)
> +			continue;
> +
> +		if (is_ignored_kernel_symbol(kallsyms_symbol_name(kallsyms, i)))
> +			continue;
> +
> +		if (thisval <= addr && thisval > *bestval) {
> +			best = i;
> +			*bestval = thisval;
> +		}
> +		if (thisval > addr && thisval < *nextval)
> +			*nextval = thisval;
> +	}
>  
> -	return true;
> +	return best;
> +}
> +
> +static int sym_idx_cmp(const void *a, const void *b, const void *priv)
> +{
> +	const Elf_Sym *syms = priv;
> +
> +	unsigned int idx_a = (*(unsigned int *)a);
> +	unsigned int idx_b = (*(unsigned int *)b);
> +
> +	unsigned long val_a = kallsyms_symbol_value(&syms[idx_a]);
> +	unsigned long val_b = kallsyms_symbol_value(&syms[idx_b]);
> +
> +	if (val_a < val_b)
> +		return -1;
> +	if (val_a > val_b)
> +		return 1;
> +	/*
> +	 * For equal-address symbols (aliases), make bsearch_text_symbol()
> +	 * select the same symbol as linear search.
> +	 */
> +	return (idx_a < idx_b) - (idx_a > idx_b);
>  }
>  
>  /*
> @@ -121,7 +210,7 @@ void layout_symtab(struct module *mod, struct load_info *info)
>  	Elf_Shdr *symsect = info->sechdrs + info->index.sym;
>  	Elf_Shdr *strsect = info->sechdrs + info->index.str;
>  	const Elf_Sym *src;
> -	unsigned int i, nsrc, ndst, strtab_size = 0;
> +	unsigned int i, nsrc, ndst, ntxt, strtab_size = 0;
>  	struct module_memory *mod_mem_data = &mod->mem[MOD_DATA];
>  	struct module_memory *mod_mem_init_data = &mod->mem[MOD_INIT_DATA];
>  
> @@ -135,9 +224,14 @@ void layout_symtab(struct module *mod, struct load_info *info)
>  	nsrc = symsect->sh_size / sizeof(*src);
>  
>  	/* Compute total space required for the core symbols' strtab. */
> -	for (ndst = i = 0; i < nsrc; i++) {
> -		if (!is_core_symbol(mod, info, i, src + i))
> +	for (ndst = ntxt = i = 0; i < nsrc; i++) {
> +		unsigned int sym_type;
> +
> +		sym_type = is_core_symbol(mod, info, i, src + i);
> +		if (sym_type == 0)
>  			continue;
> +		if (sym_type == 2)
> +			ntxt++;
>  
>  		strtab_size += strlen(&info->strtab[src[i].st_name]) + 1;
>  		ndst++;
> @@ -147,7 +241,11 @@ void layout_symtab(struct module *mod, struct load_info *info)
>  	info->symoffs = ALIGN(mod_mem_data->size, symsect->sh_addralign ?: 1);
>  	info->stroffs = mod_mem_data->size = info->symoffs + ndst * sizeof(Elf_Sym);
>  	mod_mem_data->size += strtab_size;
> -	/* Note add_kallsyms() computes strtab_size as core_typeoffs - stroffs */
> +	/* Note add_kallsyms() computes strtab_size as text_idxtab_off - stroffs */
> +	info->text_idxtab_off =
> +		ALIGN(mod_mem_data->size, __alignof__(unsigned int));
> +	mod_mem_data->size =
> +		info->text_idxtab_off + ntxt * sizeof(unsigned int);
>  	info->core_typeoffs = mod_mem_data->size;
>  	mod_mem_data->size += ndst * sizeof(char);
>  
> @@ -161,12 +259,28 @@ void layout_symtab(struct module *mod, struct load_info *info)
>  	mod_mem_init_data->size = ALIGN(mod_mem_init_data->size,
>  					__alignof__(struct mod_kallsyms));
>  	info->mod_kallsyms_init_off = mod_mem_init_data->size;
> +	info->num_text_syms = ntxt;
>  
>  	mod_mem_init_data->size += sizeof(struct mod_kallsyms);
>  	info->init_typeoffs = mod_mem_init_data->size;
>  	mod_mem_init_data->size += nsrc * sizeof(char);
>  }
>  
> +// static void pr_tab(unsigned int *tab, unsigned int n, Elf_Sym *syms)
> +// {
> +// 	int i;
> +// 	// printk("\n");
> +// 	for (i = 0; i < n; i++) {
> +// 		printk(KERN_CONT "%d,", tab[i]);
> +// 	}
> +// 	printk("VALUES \n");
> +// 	for (i = 0; i < n; i++) {
> +// 		printk(KERN_CONT "0x%08llx,",
> +// 		       (unsigned long long)syms[tab[i]].st_value);
> +// 	}
> +// 	printk("\n");
> +// }
> +//

This debug code should be removed.

>  /*
>   * We use the full symtab and strtab which layout_symtab arranged to
>   * be appended to the init section.  Later we switch to the cut-down
> @@ -174,7 +288,7 @@ void layout_symtab(struct module *mod, struct load_info *info)
>   */
>  void add_kallsyms(struct module *mod, const struct load_info *info)
>  {
> -	unsigned int i, ndst;
> +	unsigned int i, ntxt, ndst;
>  	const Elf_Sym *src;
>  	Elf_Sym *dst;
>  	char *s;
> @@ -199,15 +313,20 @@ void add_kallsyms(struct module *mod, const struct load_info *info)
>  	mod->core_kallsyms.symtab = dst = data_base + info->symoffs;
>  	mod->core_kallsyms.strtab = s = data_base + info->stroffs;
>  	mod->core_kallsyms.typetab = data_base + info->core_typeoffs;
> -	strtab_size = info->core_typeoffs - info->stroffs;
> +	mod->core_kallsyms.text_idxtab = data_base + info->text_idxtab_off;
> +	strtab_size = info->text_idxtab_off - info->stroffs;

Please move the mod->core_kallsyms.text_idxtab and strtab_size
assignments before the mod->core_kallsyms.typetab setting to match the
order in which the data is laid out in layout_symtab(). It actually
confused me and I thought strtab_size was being calculated incorrectly
until I looked at layout_symtab() again.

>  	src = kallsyms->symtab;
> -	for (ndst = i = 0; i < kallsyms->num_symtab; i++) {
> +	for (ndst = ntxt = i = 0; i < kallsyms->num_symtab; i++) {
> +		unsigned int sym_type;
>  		ssize_t ret;
>  
>  		kallsyms->typetab[i] = elf_type(src + i, info);
>  
> -		if (!is_core_symbol(mod, info, i, src + i))
> +		sym_type = is_core_symbol(mod, info, i, src + i);
> +		if (sym_type == 0)
>  			continue;
> +		if (sym_type == 2)
> +			mod->core_kallsyms.text_idxtab[ntxt++] = ndst;
>  
>  		mod->core_kallsyms.typetab[ndst] = kallsyms->typetab[i];
>  		dst[ndst] = src[i];
> @@ -219,9 +338,14 @@ void add_kallsyms(struct module *mod, const struct load_info *info)
>  		strtab_size -= ret + 1;
>  	}
>  
> +	WARN_ON_ONCE(ntxt != info->num_text_syms);
> +	sort_r(mod->core_kallsyms.text_idxtab, ntxt, sizeof(unsigned int),
> +	       sym_idx_cmp, NULL, dst);
> +
>  	/* Set up to point into init section. */
>  	rcu_assign_pointer(mod->kallsyms, kallsyms);
>  	mod->core_kallsyms.num_symtab = ndst;
> +	mod->core_kallsyms.num_text_syms = ntxt;
>  }
>  
>  #if IS_ENABLED(CONFIG_STACKTRACE_BUILD_ID)
> @@ -244,11 +368,6 @@ void init_build_id(struct module *mod, const struct load_info *info)
>  }
>  #endif
>  
> -static const char *kallsyms_symbol_name(struct mod_kallsyms *kallsyms, unsigned int symnum)
> -{
> -	return kallsyms->strtab + kallsyms->symtab[symnum].st_name;
> -}
> -
>  /*
>   * Given a module and address, find the corresponding symbol and return its name
>   * while providing its size and offset if needed.
> @@ -258,7 +377,10 @@ static const char *find_kallsyms_symbol(struct module *mod,
>  					unsigned long *size,
>  					unsigned long *offset)
>  {
> -	unsigned int i, best = 0;
> +	unsigned int (*search)(struct mod_kallsyms *kallsyms,
> +			       unsigned long addr, unsigned long *bestval,
> +			       unsigned long *nextval);
> +	unsigned int best;
>  	unsigned long nextval, bestval;
>  	struct mod_kallsyms *kallsyms = rcu_dereference(mod->kallsyms);
>  	struct module_memory *mod_mem = NULL;
> @@ -269,6 +391,11 @@ static const char *find_kallsyms_symbol(struct module *mod,
>  			continue;
>  #endif
>  		if (within_module_mem_type(addr, mod, type)) {
> +			if (type == MOD_TEXT && kallsyms->num_text_syms > 0)
> +				search = bsearch_text_symbol;
> +			else
> +				search = search_kallsyms_symbol;
> +
>  			mod_mem = &mod->mem[type];
>  			break;
>  		}
> @@ -281,28 +408,7 @@ static const char *find_kallsyms_symbol(struct module *mod,
>  	nextval = (unsigned long)mod_mem->base + mod_mem->size;
>  	bestval = (unsigned long)mod_mem->base - 1;
>  
> -	/*
> -	 * Scan for closest preceding symbol, and next symbol. (ELF
> -	 * starts real symbols at 1).
> -	 */
> -	for (i = 1; i < kallsyms->num_symtab; i++) {
> -		const Elf_Sym *sym = &kallsyms->symtab[i];
> -		unsigned long thisval = kallsyms_symbol_value(sym);
> -
> -		if (sym->st_shndx == SHN_UNDEF)
> -			continue;
> -
> -		if (is_ignored_kernel_symbol(kallsyms_symbol_name(kallsyms, i)))
> -			continue;
> -
> -		if (thisval <= addr && thisval > bestval) {
> -			best = i;
> -			bestval = thisval;
> -		}
> -		if (thisval > addr && thisval < nextval)
> -			nextval = thisval;
> -	}
> -
> +	best = search(kallsyms, addr, &bestval, &nextval);
>  	if (!best)
>  		return NULL;
>  

-- 
Thanks,
Petr
