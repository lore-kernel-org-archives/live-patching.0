Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851386;
	b=biGWAbsAb2xDIdCbg6la1HH+hHZrbLMxxquR6SwI7ikxKD342jM0fhEybwVhAmWxavIs
	 Nbvh9Gf5hjiPpitGmnwQ+QZA87tils2tPAP3ofDgeNkwTvCtNpO6lXurQkDHT3baAPgwn
	 0FvkZ6FUHWkonSYmRWY0sCh6RaoL3vGucF3iNuP10WVLsOaTC9uYzbMy2uyId5G3NB2KF
	 jVQ5fW9O+N+liKbLbe8u+s4xECB90tQdxX4zdAhhLR09QtINMSdqfbJLA3yTb6WFJ8PhZ
	 e1Nqzd9nlaPcyLMnqe2myLrDelZNuU7kZMTlsAcrbJJzcM3mXZRMLkej+v0djxzJFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851386;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z0qWmbEAImyv2cJW6xoj1m/aBoeBFj3mMB9ppxHo5dg=;
	b=ZVkgRyFwj9W+DRReKx8mSnggMx4jp4JT+AxGmVgoE/AHLYBqSoLfX0ThY7z1Kc9a2YV5
	 i3S4trBLadPT6olgpv58jM8yDppXBHj+voR8FZQWsifIyqN5Icwmjg7a3qpxFPvJZGSDX
	 gLHz1mPhODzYkFII1iZ+amj/DsT+eyeTY5mYYMamOmtx7YbNNyfAGjHr0PoHusBBCfSqA
	 6YhRnMIbnWF5hrk922zVnon4FPrn+LcbkiOgZ3hOHXVuJdNcD1J13Q94W1hNt6XM2PDlx
	 K5Wwc+OSwXRcOf0mps0qA60w9zIjCiziy7KGcRQIoOuBhgEVI8hILVGGaKH8fpt2SHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRVJgTrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E23606A31A;
	Wed,  9 Dec 2026 21:23:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRVJgTrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6111F0092B;
	Wed,  9 Dec 2026 21:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796851386;
	bh=Z0qWmbEAImyv2cJW6xoj1m/aBoeBFj3mMB9ppxHo5dg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRVJgTrNj4tMJ/G2mF0MBIrTdDsy/8rDUsZ5OUQBWRegdZ2FR2xr7mKvL/DniDZ9o
	 7PQ+QVhgR2nYXESdK9HyrwaYOmx2/edrIWAU4rm0wqUWpan3XeR4cUSTxFH2h+nawr
	 o+pNQpPR8ujyZK4/oFXq4y3JLdjMvj3TwixiqC7CV4fEavxVMVy+7c3nNw6hHlYDa6
	 McqdAU/UmGi9pqeiETMZgvZUQZo6UCiXXe7CUfW2GJBC4P5FgAFlSWU+KeUhFrBko9
	 KZETwbBG2T6aaW9Ovzgamb0Zt3JnifNWimxpzZXXzlWRvbc3LcZkOdHJ6F8Nx0CjrA
	 Db6JT8r14FZ3Q==
Message-ID: <sashiko-outbox-259745@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 31/31] compiler_types: Move notrace from inline to
 __always_inline
Reply-To: sashiko-reviews@lists.linux.dev
To: "Song Liu" <song@kernel.org>, linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, "Christophe Leroy" <chleroy@kernel.org>
In-Reply-To: <20261208212023.2149318-32-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-32-song@kernel.org>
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
Date: Wed, 09 Dec 2026 21:23:05 +0000

Thank you for your contribution! Sashiko AI review found 22 potential
issues to consider:
- [High] arm: plain inline arch timer helpers exposed to ftrace in
  noinstr readers
- [High] s390: plain inline entry, NMI and ftrace helpers lose notrace
  protection
- [High] loongarch: plain inline trap helpers exposed to ftrace in
  noinstr handlers
- [High] s390/kvm: plain inline sie64a() helpers exposed to ftrace in
  noinstr entry
- [High] loongarch: plain inline exception_era() and on_irq_stack() in
  noinstr paths
- [High] s390: plain inline helpers in notrace and noinstr paths become
  traceable
- [High] parisc: plain inline spinlock and atomic helpers risk ftrace
  self-deadlock
- [High] compiler_types: dropping notrace from inline exposes
  noinstr/notrace callees
- [Medium] powerpc: exit_must_hard_disable() exposed to ftrace after
  user_enter_irqoff()
- [Medium] clocksource: plain inline helpers exposed to ftrace in
  notrace sched_clock()
- [Medium] x86: native_lkgs() remains plain inline and becomes traceable
- [Medium] x86/paravirt: asm/desc.h helpers called by pv_ops remain
  plain inline
- [Medium] riscv: get_cycles64() helpers called by riscv_sched_clock()
  lack notrace
- [Medium] mips: plain inline local_t helpers break notrace guard in
  bpf_mem_alloc
- [Medium] arm: plain inline __arch_xchg() and __cmpxchg() break BPF
  notrace guards
- [Medium] math64: 32-bit mul_u64_u64_shr() loses notrace when called
  from sched_clock()
- [Medium] x86/desc: force_reload_TR() becomes traceable in 32-bit
  doublefault_shim()
- [Medium] xtensa: plain inline arch_atomic_*() can be traced in noinstr
  code
- [Medium] asm-generic: plain inline UP cmpxchg/xchg helpers lose
  notrace protection
- [Medium] context_tracking: user_enter_irqoff()/user_exit_irqoff()
  stubs lack notrace
- [Medium] x86: !CONFIG_CPU_SUP_AMD amd_clear_divider() stub lacks
  __always_inline
- [Medium] irqflags: lockdep_hardirqs_on/off() stubs lack
  __always_inline
--

commit bc478e8664e6ebd2a20cdcd6c979873ca08483f3
Author: Song Liu <song@kernel.org>

compiler_types: Move notrace from inline to __always_inline

This commit moves the __always_inline definition from
include/linux/compiler_attributes.h to include/linux/compiler_types.h,
attaches notrace to __always_inline, and removes notrace from the inline
macro.  It also restores a local __always_inline definition for the
powerpc boot decompressor and updates Documentation/trace/ftrace.rst.

> diff --git a/include/linux/compiler_types.h b/include/linux/compiler_type=
s.h
> index c5921f1390079..2566f8f9a1682 100644
> --- a/include/linux/compiler_types.h
> +++ b/include/linux/compiler_types.h

[ ... ]

> @@ -230,9 +245,8 @@ struct ftrace_likely_data {
>   * externally visible function. This makes extern inline behave as per g=
nu89
>   * semantics rather than c99. This prevents multiple symbol definition e=
rrors
>   * of extern inline functions at link time.
> - * A lot of inline functions can cause havoc with function tracing.
>   */
> -#define inline inline __gnu_inline __inline_maybe_unused notrace
> +#define inline inline __gnu_inline __inline_maybe_unused

[Severity: High]
Does removing notrace from inline expose the ARM32 arch timer helpers in
arch/arm/include/asm/arch_timer.h to ftrace inside noinstr readers?

__arch_counter_get_cntpct(), __arch_counter_get_cntpct_stable(),
__arch_counter_get_cntvct(), and __arch_counter_get_cntvct_stable() are
plain static inline and are called by noinstr and notrace sched_clock()
readers such as raw_counter_get_cntpct_stable() in
drivers/clocksource/arm_arch_timer.c.  Under Clang, noinstr carries
__no_profile and prevents inlining plain static inline callees lacking
__no_profile, so out-of-line copies become ftrace-instrumented and can
recurse through the trace clock.  Marking those four helpers
__always_inline would match arm64 and keep them untraced.

[Severity: Medium]
Can exit_must_hard_disable() in arch/powerpc/kernel/interrupt.c now be
traced after user_enter_irqoff()?

syscall_exit_prepare(), syscall_exit_restart(), and
interrupt_exit_user_prepare() call prep_irq_for_enabled_exit() right after
user_enter_irqoff() while RCU is not watching.  The other helpers called by
prep_irq_for_enabled_exit() were converted to __always_inline earlier in
the series, but exit_must_hard_disable() remains plain static inline with a
static_branch_unlikely() body in a traced file, so an out-of-line copy
under -Os or sanitizers would run ftrace while RCU is not watching.
Marking exit_must_hard_disable() __always_inline closes this gap.

[Severity: High]
As reported by bot+bpf-ci@kernel.org on v3 [1], does this leave s390
noinstr entry, NMI, and ftrace helpers exposed to ftrace hotpatch
instrumentation?

In arch/s390/kernel/traps.c, noinstr __do_pgm_check() calls plain static
inline set_pt_regs_flag() from arch/s390/include/asm/ptrace.h before
percpu_entry() and irqentry_enter(), so an out-of-line copy (deterministic
under Clang because of __no_profile mismatch) runs ftrace or BPF fentry
before lowcore per-CPU state is saved and while RCU is not watching.
Plain static inline clear_pt_regs_flag(), test_pt_regs_flag() (called by
arch_ftrace_get_regs()), update_timer_sys(), update_timer_idle(),
update_timer_mcck() in arch/s390/include/asm/vtime.h, and
set_clock_comparator() and set_tod_programmable_field() in
arch/s390/include/asm/timex.h have the same issue in noinstr IRQ/syscall
handlers and notrace machine-check handlers.  Converting these helpers to
__always_inline keeps them untraceable.

[Severity: High]
Are LoongArch's exception_era() and on_irq_stack() helpers still plain
static inline in noinstr trap and IRQ entry paths?

In arch/loongarch/kernel/traps.c (compiled with CC_FLAGS_FTRACE), noinstr
do_bce(), do_bp(), and do_ri() call exception_era() from
arch/loongarch/include/asm/branch.h before irqentry_enter() while RCU is
not watching, and noinstr do_vint() calls on_irq_stack() from
arch/loongarch/include/asm/irq.h.  Under Clang (or GCC -Os), out-of-line
copies will receive ftrace instrumentation and fire in early noinstr entry
context.  Both helpers should be marked __always_inline.

[Severity: High]
Does dropping notrace from inline expose s390 KVM's sie64a() path inside
noinstr kvm_s390_enter_exit_sie()?

kvm_s390_enter_exit_sie() in arch/s390/kvm/s390/s390.c calls sie64a()
between guest_state_enter_irqoff() and guest_state_exit_irqoff(), while RCU
is not watching.  sie64a() in arch/s390/include/asm/kvm_host_s390.h and its
callees virt_to_phys(), __phys_addr(), and __pa_nodebug() in
arch/s390/include/asm/page.h are plain static inline, so Clang will emit
traced out-of-line copies in s390.o that run ftrace or BPF fentry inside
KVM guest RCU extended quiescent state.  Converting these helpers to
__always_inline avoids tracing in guest-entry context.

[Severity: Medium]
Can non-trivial plain static inline helpers called by notrace sched_clock()
implementations now recurse through the trace clock?

When emitted out of line under -Os or multi-caller heuristics, plain static
inline helpers in traced files gain ftrace instrumentation on the
trace_clock_local() -> sched_clock() path.  Examples include
get_tod_clock_monotonic() in arch/s390/include/asm/timex.h (which uses
preempt_disable_notrace() specifically for tracing safety), 32-bit
mul_u64_u64_shr() in include/linux/math64.h called by PPC32 sched_clock(),
get_cycles64() in arch/riscv/include/asm/timex.h, mchp_pit64b_cnt_read() in
drivers/clocksource/timer-microchip-pit64b.c, and readl_relaxed() in
include/asm-generic/io.h.  Marking these helpers __always_inline or notrace
prevents trace-clock recursion.

[Severity: Medium]
Was native_lkgs() in arch/x86/include/asm/gsseg.h missed when
native_load_gs_index() was converted to __always_inline?

native_load_gs_index() calls plain static inline native_lkgs() on
X86_FEATURE_LKGS CPUs, and is reached from pv_ops.cpu.load_gs_index,
notrace __restore_processor_state() in arch/x86/power/cpu.c, and
__notrace_funcgraph __switch_to() in arch/x86/kernel/process_64.c.  If
native_lkgs() is emitted out of line in any of those traced translation
units, ftrace or function_graph can fire during resume or context switch.
Marking native_lkgs() static __always_inline matches native_load_gs_index().

[Severity: Medium]
Do the arch/x86/include/asm/desc.h helpers called by __always_inline pv_ops
functions still rely on inline implying notrace?

native_load_tr_desc(), native_load_tls(), and native_set_ldt() were
converted to __always_inline, but their direct callees get_cpu_gdt_rw(),
get_cpu_gdt_ro(), set_tssldt_descriptor(), and native_store_gdt() remain
plain static inline.  Because arch/x86/kernel/paravirt.c takes their
addresses in a traced translation unit and they run during early secondary
CPU bringup in cpu_init_exception_handling() and in __notrace_funcgraph
__switch_to(), an out-of-line copy (especially of the larger
set_tssldt_descriptor()) becomes traceable in unsafe contexts.  Converting
these four helpers to __always_inline keeps the pv_ops paths untraced.

[Severity: Medium]
Could out-of-line copies of get_cycles64(), get_cycles(), or
get_cycles_hi() in arch/riscv/include/asm/timex.h be instrumented inside
notrace riscv_sched_clock()?

drivers/clocksource/timer-riscv.c is built with CC_FLAGS_FTRACE and calls
get_cycles64() from three sites including notrace riscv_sched_clock(), with
a do/while retry loop on 32-bit RISC-V.  An out-of-line copy under -Os or
Clang now receives patchable-function-entry instrumentation and can cause
ftrace recursion through sched_clock().  Marking these helpers
__always_inline keeps riscv_sched_clock() untraced.

[Severity: High]
Under Clang builds on LoongArch, won't noinstr callers in
arch/loongarch/kernel/traps.c deterministically emit traced out-of-line
copies of exception_era() and on_irq_stack()?

Because noinstr includes __no_profile, Clang refuses to inline plain static
inline functions lacking __no_profile into noinstr do_bce(), do_bp(),
do_ri(), and do_vint().  Without notrace on inline, those out-of-line
copies get -fpatchable-function-entry instrumentation and run ftrace or BPF
probes before irqentry_enter() while RCU is not watching or inside IRQ
dispatch without instrumentation_begin().

[Severity: High]
As reported by bot+bpf-ci@kernel.org on v3 [1], can s390's
load_user_fpu_regs() and SMP notrace helpers now be traced in unsafe
contexts?

load_user_fpu_regs() in arch/s390/include/asm/fpu.h is plain static inline
and is called by arch_exit_to_user_mode() inside exit_to_user_mode() after
user_enter_irqoff(), so Clang emits a traced out-of-line copy that fires
while RCU is not watching on every return to user mode.  Similarly,
arch_spin_trylock_once(), arch_spin_lock(), and arch_spin_unlock() in
arch/s390/include/asm/spinlock.h (called by notrace smp_emergency_stop()),
pcpu_running() in arch/s390/kernel/smp.c (called by notrace
arch_vcpu_is_preempted()), get_tod_clock_monotonic(), and
set_pt_regs_flag() lose notrace protection when emitted out of line.

[Severity: Medium]
Was arch/mips/include/asm/local.h missed when converting local_t helpers
for bpf_mem_alloc?

local_add_return(), local_sub_return(), local_cmpxchg(),
local_try_cmpxchg(), and local_add_unless() remain static __inline__, and
__inline__ expands to inline.  In kernel/bpf/memalloc.c, notrace
unit_alloc(), unit_free(), and unit_free_rcu() call local_inc_return() ->
local_add_return(), so an out-of-line copy of the 32-line
local_add_return() becomes traceable and allows reentrant BPF attachment
that can corrupt per-CPU free_llist lists.  Marking these MIPS local_t
helpers static __always_inline matches x86, powerpc, and loongarch.

[Severity: High]
Can tracing an out-of-line arch_spin_unlock() or atomic helper on SMP
PA-RISC self-deadlock the CPU?

On SMP PA-RISC, plain static __inline__ arch_atomic_*() and
arch_atomic64_*() helpers in arch/parisc/include/asm/atomic.h disable local
IRQs and protect accesses with __atomic_hash[4] via plain static inline
arch_spin_lock() and arch_spin_unlock() in
arch/parisc/include/asm/spinlock.h:

arch_atomic_add()
  raw_local_irq_save()
  arch_spin_lock(&__atomic_hash[h])
  ...
  arch_spin_unlock(&__atomic_hash[h])
    ftrace_caller()
      ...
        atomic/local_t op hashing to h
          arch_spin_lock(&__atomic_hash[h])  <-- deadlocks with IRQs off

Any atomic or local_t operation inside ftrace that hashes to the same
bucket permanently hangs the CPU.  In addition, plain static inline
__arch_xchg(), __cmpxchg(), and __cmpxchg_local() in
arch/parisc/include/asm/cmpxchg.h lose notrace protection inside
bpf_spin_lock() and bpf_mem_alloc.  Converting these PA-RISC spinlock,
atomic, and cmpxchg helpers to __always_inline avoids the deadlock and
reentrancy.

[Severity: Medium]
Were __arch_xchg(), __cmpxchg(), and __cmpxchg_local() in
arch/arm/include/asm/cmpxchg.h missed for 32-bit ARM BPF notrace guards?

notrace bpf_spin_lock() in kernel/bpf/helpers.c reaches __arch_xchg() via
atomic_xchg(), and notrace unit_free() and unit_free_rcu() in
kernel/bpf/memalloc.c reach __cmpxchg() via llist_add() -> try_cmpxchg().
Because those multi-case helpers remain plain static inline, an out-of-line
copy becomes traceable, allowing reentrant BPF or ftrace attachment that
can deadlock bpf_spin_lock or corrupt free_llist.  Marking them static
__always_inline matches arm64.

[Severity: Medium]
Can the 32-bit fallback mul_u64_u64_shr() in include/linux/math64.h cause
trace-clock recursion or a noinstr violation?

Unlike the 64-bit mul_u64_u64_shr() and 32-bit mul_u64_u32_shr() right
above it, the 32-bit mul_u64_u64_shr() is a roughly 40-line plain static
inline function.  It is called from PPC32 notrace sched_clock() via
mulhdu() in arch/powerpc/kernel/time.c and from x86-32 noinstr
read_hv_sched_clock_tsc() via hv_read_tsc_page_tsc() in
drivers/clocksource/hyperv_timer.c, both compiled with CC_FLAGS_FTRACE.  An
out-of-line copy becomes ftrace-instrumented and can recurse from
sched_clock() or violate noinstr.  Converting it to static __always_inline
keeps it consistent with the adjacent math64 helpers.

[Severity: High]
As reported by bot+bpf-ci@kernel.org on v3 [1], is dropping notrace from
inline safe before auditing architectures without HAVE_NOINSTR_VALIDATION
and drivers/clocksource/?

Only x86_64 selects HAVE_NOINSTR_VALIDATION, so other architectures have no
compile-time objtool check for plain static inline callees invoked from
noinstr or notrace code.  Removing notrace from inline globally leaves
unguarded callees across s390 (traps.c, irq.c, syscall.c, time.c, nmi.c,
fpu.h), LoongArch (exception_era(), on_irq_stack()), PPC32
(mul_u64_u64_shr()), and multiple drivers/clocksource/ sched_clock
callbacks (mchp_pit64b_cnt_read(), ftm_readl(), tpm_read_counter(),
gpt_readl(), rttm_get_counter(), reg_count(), and generic readl()/
readl_relaxed()), exposing them to ftrace while RCU is not watching or
recursively inside sched_clock().

[Severity: Medium]
Does this expose force_reload_TR() and its callees to ftrace inside 32-bit
x86 noinstr doublefault_shim()?

doublefault_shim() in arch/x86/kernel/doublefault_32.c (which does not
strip -pg) calls force_reload_TR() while TR still points to the
double-fault TSS and before exc_double_fault() runs irqentry_nmi_enter().
In arch/x86/include/asm/desc.h, force_reload_TR(), get_current_gdt_rw(),
and the 32-bit native_load_tr_desc() remain plain static inline (only the
64-bit native_load_tr_desc() was converted), so Clang will emit traced
out-of-line copies in doublefault_32.o that can fault or triple-fault
during a double fault.  Marking all three static __always_inline closes
this gap on X86_32.

[Severity: Medium]
Can plain static inline arch_atomic_*() helpers in
arch/xtensa/include/asm/atomic.h be traced inside noinstr context tracking?

All three Xtensa variants of arch_atomic_add(), arch_atomic_sub(),
arch_atomic_add_return(), arch_atomic_sub_return(), and
arch_atomic_fetch_*() remain plain static inline.  In
kernel/context_tracking.c (compiled with CC_FLAGS_FTRACE), noinstr
ct_kernel_enter_state(), ct_kernel_exit_state(), __ct_user_enter(), and
__ct_user_exit() call these helpers via ct_state_inc() and raw_atomic_*()
while RCU is not watching, so an out-of-line copy gets _mcount()
instrumentation and can trigger RCU-not-watching warnings or RCU
use-after-free during ftrace_ops unregistration.  Converting the helpers in
arch/xtensa/include/asm/atomic.h (and cmpxchg.h) to static __always_inline
prevents this.

[Severity: Medium]
Do the UP fallback helpers __generic_cmpxchg_local() and __generic_xchg()
in include/asm-generic/ lose kprobe protection on UP ARM < v6 and UP C-SKY?

notrace unit_free() and unit_free_rcu() in kernel/bpf/memalloc.c call
llist_add() -> try_cmpxchg() -> __generic_cmpxchg_local().  Without notrace
on inline, an out-of-line .constprop copy of __generic_cmpxchg_local() or
__generic_xchg() gains an ftrace location, so within_notrace_func() in
kernel/trace/trace_kprobe.c no longer rejects BPF_PROG_TYPE_KPROBE
attachment inside the raw_local_irq_save() critical section.  A mid-function
breakpoint kprobe fires even with IRQs off and can reenter unit_free(),
causing the outer store to overwrite and leak the inner llist node.
Marking __generic_xchg(), __generic_cmpxchg_local(), and
__generic_cmpxchg64_local() static __always_inline preserves notrace
protection.

[Severity: Medium]
Should the !CONFIG_CONTEXT_TRACKING_USER stubs for user_enter_irqoff() and
user_exit_irqoff() in include/linux/context_tracking.h be __always_inline?

Their CONFIG_CONTEXT_TRACKING_USER=3Dy implementations and adjacent stubs
(exception_enter()/exception_exit(), context_tracking_guest_enter()/
context_tracking_guest_exit()) are already __always_inline, but these two
empty stubs remain plain static inline.  Under KCSAN or KCOV, sanitizer
hooks prevent inlining empty static inline stubs into noinstr callers such
as enter_from_user_mode() and exit_to_user_mode() (and PowerPC notrace
syscall_exit_restart()), so without notrace on inline those out-of-line
copies become ftrace-instrumented in non-instrumentable entry/exit code.

[Severity: Medium]
Can the !CONFIG_CPU_SUP_AMD stub for amd_clear_divider() in
arch/x86/include/asm/processor.h be traced after user_enter_irqoff()?

The CONFIG_CPU_SUP_AMD definition is static __always_inline, but the empty
!CONFIG_CPU_SUP_AMD stub remains plain static inline.  arch_exit_to_user_mo=
de()
calls amd_clear_divider() after user_enter_irqoff() while RCU is not
watching from noinstr callers like irqentry_exit() and exc_machine_check();
under KCSAN or KCOV, the stub is emitted out of line and now gets ftrace
instrumentation in RCU-not-watching context.  Marking the stub static
__always_inline matches the enabled variant.

[Severity: Medium]
Should the !CONFIG_PROVE_LOCKING stubs lockdep_hardirqs_on_prepare(),
lockdep_hardirqs_on(), and lockdep_hardirqs_off() in
include/linux/irqflags.h also be __always_inline?

Their real lockdep implementations are noinstr, and they are called from
noinstr and __cpuidle paths such as irqentry_nmi_enter(),
arm64_enter_el1_dbg(), guest_state_exit_irqoff(), and ct_cpuidle_enter()
while RCU is not watching or outside ftrace_nmi_enter().  Under KCSAN,
KCOV, or CONFIG_DEBUG_SECTION_MISMATCH, empty plain static inline stubs in
traced files can be emitted out of line and now receive ftrace
instrumentation in those non-instrumentable regions.

[1] https://lore.kernel.org/r/3dd6b7d0de023189488bafae726a17478821c03b0c522=
10fcaf44fddd24e9d40@mail.kernel.org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208212023.2149=
318-1-song@kernel.org?part=3D31
