Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797363842;
	b=M90M0Bn18hx9RWGD1g34waxnp/kkbPtdJGW6+J7ih8tui6/PqW9x3G85iit/YLjtgWBi
	 SFItWRecj0+E4YryBOGvOzdtnPlcTOnOBsDB04LJ4D9nNv2Y1n1Id+bQE+KXMWNvqlGpJ
	 l+hM6HOT5oxQZ/prA+HfT1rZ08ZDrGs7OJDUgT3Cn0x+aSZvt/ugWRsI6S0/B2E4Amb0v
	 ME6Sq+C7R58y6Rw48R0sZpL4HZoq8ellcKff1rzdNf+VLfft+diDT66JEVorTCSERc4au
	 K9Y7w/Ai3XrpdUL51GzZB2Nff5Ea8NfDbGRChd78VNtIHG39NatrgmNMZg/O99giRWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797363842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cdoCE+FbiNwdK/E1RlrAkldsJB2Ps0+9IKqg/irDcRg=;
	b=Rjorw503NlFvd9xOJ4waNhT+08A3H2/2AaZhMoSYp9lnkyOU3smLSA6guyRKJJFDoKNg
	 IbyK93xPpPZPI550XNK9C1RcM0NxklYE+qOpoWZCwZ4aKtAlQlD2ZkYCT6YFIYxJG4pBz
	 Q46tNHHb2wyU3TU6gfHzmONLbSntWIoPVRAYxlwoFxwnR70sOiR0B6KDL+MBhGb3fPqjv
	 rkzjw4Q+V/FU6Wg4m347sDSs9iYL7rvyJJ3/E2eleamwFE9vUtiwNFWlN3sc/Qpu0P9ZY
	 5vKk1CvMBQVBuCOc1eG6OkL9B3te2Yi3o9wlQmkkB1MY10pC3YszttgwLg86gRosW+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3kpi8nE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068E3606A327
	for <live-patching@vger.kernel.org>; Tue, 15 Dec 2026 19:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S3kpi8nE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695FF1F00936;
	Tue, 15 Dec 2026 19:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797363841;
	bh=cdoCE+FbiNwdK/E1RlrAkldsJB2Ps0+9IKqg/irDcRg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S3kpi8nEo+91F48gxfj82PFPb5f8OSog1M2Y78QkVp6byCGDSJyEpHoMKRcw/lKTJ
	 Oe2OTt+QDgxPXFEtggkGD0aWmMEWtd05z3+U5gaFtuofcGgi7ufoRZAzmI6gBRsMmE
	 d3D061vDGg+rZWnmN2yBIi2m5h74orggqad5mMzhhTXQBS7/ZvZfC5kNia0STlWwVV
	 FPUcDZ8oI1EkNrJemqkRUnNBY7EQ4xha7U4346IH7spbQIc8Z9YrD3urwGiWPZi3XO
	 H2HdKa1rGMopKq+q7F6hxB2muKyqbNt2pbP022+zOSBHLe0pr9pkpPVd5ZQdi9PCd2
	 7R32I/zYPpFyQ==
Message-ID: <sashiko-outbox-271368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] objtool/klp: Keep what follows the .llvm suffix
 in demangle_name()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S2lyeWwgU2h1dHNlbWF1IChNZXRhKQ==?= <kas@kernel.org>, "Josh
 Poimboeuf" <jpoimboe@kernel.org>, "Song Liu" <song@kernel.org>, "Nick
 Desaulniers" <ndesaulniers@google.com>
Cc: "Peter Zijlstra" <peterz@infradead.org>, "Joe Lawrence" <joe.lawrence@redhat.com>, "Nathan
 Chancellor" <nathan@kernel.org>, "Bill Wendling" <morbo@google.com>, "Justin
 Stitt" <justinstitt@google.com>, live-patching@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <20261215193314.676198-2-kas@kernel.org>
References: <20261215193314.676198-1-kas@kernel.org>
 <20261215193314.676198-2-kas@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: live-patching@vger.kernel.org
List-Id: <live-patching.vger.kernel.org>
List-Post: <mailto:live-patching@vger.kernel.org>
List-Help: <mailto:live-patching+help@vger.kernel.org>
List-Subscribe: <mailto:live-patching+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:live-patching+unsubscribe@vger.kernel.org>
List-Owner: <mailto:live-patching+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 19:44:01 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] objtool/elf: missing _GNU_SOURCE for asprintf() in
  demangle_name()
- [Medium] objtool/klp: suffix_map keys include tails after .llvm.<hash>
- [Low] objtool/elf: demangled_name_len() skips numeric stripping on
  .llvm tail
- [Low] objtool/elf: str_hash_demangled() silently truncates names at
  SYM_NAME_LEN
--

commit c1af7615eea313d6737a7f4beb2d701eeab75044
Author: Kiryl Shutsemau (Meta) <kas@kernel.org>

objtool/klp: Keep what follows the .llvm suffix in demangle_name()

This commit updates demangled_name_len(), demangle_name(), and
str_hash_demangled() to preserve any trailing suffix after .llvm.<hash>,
and adjusts find_twin_suffixed() to reconstruct the patched name from the
prefix before .llvm. instead of sym1->demangled_name.

Link: https://github.com/llvm/llvm-project/pull/237893 [1]

> diff --git a/tools/objtool/elf.c b/tools/objtool/elf.c
> index a791f4ea6ec19..7e0194efa05f7 100644
> --- a/tools/objtool/elf.c
> +++ b/tools/objtool/elf.c
> @@ -26,11 +26,20 @@
>  #include <objtool/klp.h>
>  #include <objtool/warn.h>
> =20
> -static ssize_t demangled_name_len(const char *name);
> +static ssize_t demangled_name_len(const char *name, const char **tail);
> =20
>  u32 str_hash_demangled(const char *str)
>  {
> -	return jhash(str, demangled_name_len(str), 0);
> +	char buf[SYM_NAME_LEN];
> +	const char *tail;
> +	ssize_t len;
> +
> +	len =3D demangled_name_len(str, &tail);
> +	if (!strlen(tail))
> +		return jhash(str, len, 0);
> +
> +	snprintf(buf, sizeof(buf), "%.*s%s", (int)len, str, tail);
> +	return jhash(buf, strlen(buf), 0);
>  }

[Severity: Low]
Can snprintf() silently truncate long symbol names here?

demangle_name() allocates the full name with asprintf() and
elf_add_symbol() hashes it via str_hash(sym->demangled_name), while
str_hash_demangled() caps the buffer at SYM_NAME_LEN (512 bytes).

For a demangled name with a tail of 512 bytes or more, the hashes
disagree and lookups such as for_each_sym_by_name() miss the symbol.
If snprintf() returns a negative error, buf is also not guaranteed to be
NUL-terminated before strlen(buf).

[ ... ]

> @@ -443,17 +452,23 @@ static int read_sections(struct elf *elf)
>  }
> =20
>  /*
> - * Returns desired length of the demangled name.
> + * Returns desired length of the demangled name, and in @tail what follo=
ws
> + * a .llvm.<hash> suffix, which the demangled name keeps.
>   * If name doesn't need demangling, return strlen(name).
>   */
> -static ssize_t demangled_name_len(const char *name)
> +static ssize_t demangled_name_len(const char *name, const char **tail)
>  {
>  	ssize_t idx;
>  	const char *p;
> =20
> +	*tail =3D "";
> +
>  	p =3D strstr(name, ".llvm.");
> -	if (p)
> +	if (p) {
> +		*tail =3D p + strlen(".llvm.");
> +		*tail +=3D strspn(*tail, "0123456789");
>  		return p - name;
> +	}
> =20
>  	if (!strstarts(name, "__UNIQUE_ID_") && !strchr(name, '.'))
>  		return strlen(name);

[Severity: Low]
Should the trailing digit, dot, and underscore stripping also apply to
*tail?

Non-.llvm. symbols strip trailing numeric suffixes in the loop below (so
foo.1 becomes foo and foo.cold.0 becomes foo.cold), whereas returning
early here keeps *tail verbatim.

A ThinLTO-promoted symbol such as foo.llvm.<hash>.1 or
foo.llvm.<hash>.cold.0 now demangles to foo.1 or foo.cold.0 and fails to
correlate with non-promoted or renumbered builds.

> @@ -483,23 +498,24 @@ static ssize_t demangled_name_len(const char *name)
>   * to remove both trailing numbers, also remove trailing '_'.
>   *
>   * For symbols with llvm suffix, i.e., foo.llvm.<hash>, remove the
> - * .llvm.<hash> part.
> + * .llvm.<hash> part.  Keep what follows it: the cold subfunction
> + * foo.llvm.<hash>.cold demangles to foo.cold, not to its parent's name.
>   */
>  static const char *demangle_name(struct symbol *sym)
>  {
> +	const char *tail;
>  	char *str;
>  	ssize_t len;
> =20
>  	if (!is_func_sym(sym) && !is_object_sym(sym))
>  		return sym->name;
> =20
> -	len =3D demangled_name_len(sym->name);
> +	len =3D demangled_name_len(sym->name, &tail);
>  	if (len =3D=3D strlen(sym->name))
>  		return sym->name;
> =20
> -	str =3D strndup(sym->name, len);
> -	if (!str) {
> -		ERROR_GLIBC("strdup");
> +	if (asprintf(&str, "%.*s%s", (int)len, sym->name, tail) < 0) {
> +		ERROR_GLIBC("asprintf");
>  		return NULL;
>  	}

[Severity: Medium]
Does this break the objtool build on glibc hosts due to missing
_GNU_SOURCE?

tools/objtool/elf.c includes <stdio.h> without defining _GNU_SOURCE, and
tools/objtool/Makefile builds with -std=3Dgnu11 and -Werror without
-D_GNU_SOURCE.

On glibc (2.42 and earlier), asprintf() is only declared under
_GNU_SOURCE, causing an implicit-function-declaration build error.
Adding #define _GNU_SOURCE at the top of elf.c (as in check.c and
klp-diff.c) would avoid this.

> diff --git a/tools/objtool/klp-diff.c b/tools/objtool/klp-diff.c
> index 95d0d86666d7a..7e9e300fb9855 100644
> --- a/tools/objtool/klp-diff.c
> +++ b/tools/objtool/klp-diff.c
> @@ -734,8 +734,8 @@ static struct symbol *find_twin_suffixed(struct elf *=
elf, struct symbol *sym1)
>  	if (!patched_suffix)
>  		return NULL;
> =20
> -	if (snprintf_check(name, SYM_NAME_LEN, "%s%s",
> -			   sym1->demangled_name, patched_suffix))
> +	if (snprintf_check(name, SYM_NAME_LEN, "%.*s%s",
> +			   (int)(suffix - sym1->name), sym1->name, patched_suffix))
>  		return NULL;
> =20
>  	for_each_sym_by_name(elf, name, sym2) {

[Severity: Medium]
Does find_twin_suffixed() still miss suffix_map entries for symbols with
a tail after .llvm.<hash>?

llvm_suffix() returns strstr(name, ".llvm."), which includes any trailing
suffix such as .cold, and both update_suffix_map() and
find_twin_suffixed() key suffix_map on that full string.

When normal symbols populate suffix_map with .llvm.12345 -> .llvm.67890,
an ambiguous promoted .cold subfunction (zero checksum because
calculate_checksums() skips cold functions) looks up .llvm.12345.cold
and misses.  The reverse happens if .cold subfunctions correlate first.

Correlation then falls back to find_twin_positional() or leaves the
symbol uncorrelated so mark_changed_functions() pulls it in as a new
function.  Keying suffix_map on just .llvm.<hash> and reassembling
prefix, patched hash, and tail in find_twin_suffixed() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215193314.6761=
98-1-kas@kernel.org?part=3D1
