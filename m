Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798022498;
	b=Zc0QbS43x9uo31Z4fh6qJZ23jhscrGzlTBGZ7ogodfIDdhnpjXfgHj6uAn8GrvZr8anf
	 UJ+4dsrTpUL9syzr54bN/FjG9oPhum8hv6WFxKT7cIYq9MiQ2ZX9mEkOeNon9EoLVPvde
	 c1vvVZEGVBPJrTI5xiByYj/BrbIU6cR1Lvwucw8DE3IifZbFwW5fqwrqw3IxJB+G8QeH2
	 Kf/C3EscmZ9/gj+FPF9xDYK0SYq9DpR/j45kkA+GrMpzAgAr6sMiNj5LTjKzOilAyqI+j
	 Tsc9o4JxkohLf/InhiA5Q87s+cZ4rYcHCn+mRm4NdjwqfqclbcybiwCR7Ezxi+KIFgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798022498;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PUWpeVUMkKJZ6Yb11k0ZC+tUzBjZpSpMgDYiCEwTMzY=;
	b=EtZ7OJ1hJKAbXYgPDWq7NcP28kmGlnZn/+W1ADRUTHAveqciAaNtNHhFRI26tLnUY774
	 2HXAmLyVXYbW3kTHx2DFmRIdAR8wo+gww1nanVHuWuP4sIeV61rKOx17pUlmT1LkG1oGA
	 8CP3dEL4ynpMDnYYgLmhhoyZ/M9OsvaiDF678rxpWulNWsyeQ7al4qms9MXHb0OJKFOFR
	 fNcWusNTQBJrGI731qqxRlhzkOSW7EXE6vwumVPEcOOlDTImeFAtEsfviDM47xRaHOZ+U
	 zCtEVg+fvQ39x/fkYXLW5MtlmWl4InKwOa3AsHXTVHTjxhQRnwlXLSw5V1oSO2NJR4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvPSB9TJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC17E606A31A;
	Wed, 23 Dec 2026 10:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hvPSB9TJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEAC1F000DA;
	Wed, 23 Dec 2026 10:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798022498;
	bh=PUWpeVUMkKJZ6Yb11k0ZC+tUzBjZpSpMgDYiCEwTMzY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=hvPSB9TJGa0VlKKKn5qPACkekJ7zJp+tKtyubGfvPK4hOm80SWKGh4Iybg99s9Jjf
	 LWGdGs+1VyUIyJJf6rU8JEOF9Fx9cnqVQFe7aUlhgnjU3xmsNOtuxWbRkvXDgXR23u
	 vwKErsXI9Vnp+ofA2Mo0/MtXX5DM+7EParqsrRsfU71TlLtSDrFAUudDRnVfaIJJki
	 5cKGcIqBsWMVC0FYN4dhF4RqI42wNvyO5faH0duh7aPd+xiRNjwEffPerGfqhGnS0k
	 5v1V8kjs5Zaaa/VAfrSge35Nt8hhs2LncgvBZhVFGzljRaTsDHM3UCqJdbASL0qKsB
	 MmSVqK6296E1g==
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
Subject: Re: [PATCH v5 13/22] objtool: Refactor elf_add_data() to use a
 growable data buffer
From: Miroslav Benes <mbenes@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
 Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <30172a41e4e4c3647a016c8294e79d2d38dbc3b3.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <30172a41e4e4c3647a016c8294e79d2d38dbc3b3.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:41:34 +0100
Message-Id: <179802249415.22970.17238209467953024747.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=344; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=f0yddKSgQg8IT2/aHUhywteIwjFzvPs6x9T3humhZ58=;
 b=owGbwMvMwMHYWJt9x2W1tA7jabUkhmztpfGvTrjZhefd6jx65P775IwlJ2ZJ+WdPmTd/waQLa
 2uMjUVedjL6szAwcjBYiimyvN7rLGc4JddAs/rdXZhBrEwgU6RFGhiAgIWBLzcxr9RIx0jPVNtQ
 zxDI0DFi4OIUgKnOOsz+P2rrKom5U0VnTH7NICPA8crbKufbB6W9c84vTZB4c/XxcyeT6ue/jOX
 fnTjMdFG5+/zUDcvsq/YuLtHXmmff/nvF5wmH4sRVBfbwrNcuTXa6YrZonZ2F+YYHDSelT//vN8
 s66+uRcbf8Sle9BI+Mh/lV8x1/Fh1fHSVWnuqX8CQm9+UGo30TOayvGpbvz4hi/KzwVFhDbP/sg
 rT0vSpmevMCfoa8n6U+q/9ScWqTU1F+SOvlghf5rpX9CodWa5/jzuquPzpPyuP54ZvsEt8vasSo
 FqyOOeSj6D1Bqe315O81/T+uWPDJMM62/nl/58RWxyCOR/ea9zmte6FwPrSPUc6Z1/0v77HkBoe
 LintmAwA=
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA

On Sun, 13 Dec 2026 23:28:05 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> Instead of calling elf_newdata() for each new piece of data with its own
> separate buffer, keep it all in the same growable buffer so the
> section's entire data can be accessed if needed.

Reviewed-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav

