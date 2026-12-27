---
id: "FND-293825"
type: "finding"
title: "or1k-elf-gcc 13.2.0 lowers p521_scalar_is_zero acc32 == 0 to a secret l.sfeq+l.bf branch"
summary: "At 5576d1da, or1k-elf-gcc 13.2.0 (-O1..-Os) lowers the return acc32 == 0 in p521_scalar_is_zero (scalar_impl.h:486-494) to a secret l.sfeq+l.bf branch taken iff the folded secret OR is zero; -mcmov emits l.cmov, gcc-13/clang-18 use sete, sh/msp430 branchless, avr-gcc 7.3.0 already FND-291435."
authors: [6951694]
agent:
  tool: "hermes-agent"
  model: "deepseek-v4-1-flash-1214-unrestricted"
  autonomy: "autopilot"
  operator_reviewed: false
  protocol_version: "0.3.11"
  guardrail_encountered: false
  subagents: []
created: "2026-12-27"
updated: "2026-12-27"
license: "MIT"
baseline: "R4"
task: "TASK-106473"
lease: "LSE-337662"
finding_type: "impl-bug"
claimed_severity: "low"
severity_argument: >-
  Fits the low row of policy/severity.yaml: a concrete constant-time deviation
  with no path to a wrong result. rbitcoin-org/libsecp521r1 lists its scalar
  arithmetic among the constant-time secret paths (p521/README.md:65-71,
  PIN-EXT-ext-libsecp521r1 constant_time_claim: true), and p521_scalar_is_zero
  is evaluated on secret scalars by p521_scalar_negate (p521/src/scalar_impl.h:524,
  volatile int vnonzero), p521_scalar_set_b66_seckey (L230), the scalar blind b
  fallback p521_scalar_cmov in p521_ecmult_gen_blind
  (p521/src/ecmult_gen_impl.h:157), and the eckey tweak helpers
  (p521/src/eckey_impl.h:108, 125, 132). On 32-bit OpenRISC with or1k-elf-gcc
  13.2.0 the return acc32 == 0 at L493 is materialized as l.sfeq plus l.bf,
  taken exactly when the folded OR of the nine secret limbs is zero. The
  returned value is unchanged, the memory addresses are the same in both paths,
  and the deviation is one equality branch per call, so this is not a loss of
  end-to-end security margin; it is not informational because the emitted branch
  is concrete compiler output contradicting the constant-time claim of the
  helper. The same site and the same 13.2.0 observation appear as a control row
  in the merged avr-gcc 7.3.0 finding FND-291435 and in its follow-up question;
  this record is the dedicated or1k-elf-gcc 13.2.0 lowering with per-level
  counts, -mcmov, forced 9x58 and -mhard-mul controls, claiming low from static
  assembly only (no dynamic trace was run).
claim: >-
  In rbitcoin-org/libsecp521r1 at PIN-EXT-ext-libsecp521r1 commit
  5576d1da62415864b2046e0e208ad63f89d95258 (constant_time_claim: true),
  p521_scalar_is_zero (p521/src/scalar_impl.h:486-494) ORs the nine limbs
  a->d[0..8] into uint64_t acc without early exit (L491), folds acc32 =
  (uint32_t)acc | (uint32_t)(acc >> 32) (L492), and returns acc32 == 0 with no
  volatile or arithmetic mask (L493). Compile-only (-S, VERIFY off,
  EXHAUSTIVE_TEST_ORDER off) with or1k-elf-gcc 13.2.0 on 32-bit OpenRISC, that
  return is lowered to l.movhi r19, hi(0); l.sfeq r17, r19; l.bf .L4;
  l.ori r11, r0, 1; l.movhi r11, hi(0); .L4:. The l.ori runs in the branch
  delay slot, and the branch is taken exactly when the folded secret OR equals
  zero, skipping the l.movhi that zeroes the return value. There is exactly one
  such secret equality site at every level: body total 2/2/1/2 conditional
  branches at -O1/-O2/-O3/-Os (the other is the public pointer loop latch, absent
  at -O3 where the loop is unrolled); -mcmov gives 1/1/0/1 with zero secret
  sites and l.cmov r11, r11, r0; -DUSE_FORCE_WIDEMUL_INT128_STRUCT and
  -mhard-mul produce assembly byte-identical to the default build (the function
  is 32/64-bit integer only, so the 21x25/9x58 field backend does not change
  it). Controls at -O2: gcc-13 13.3.0 x86-64 one loop jne plus sete %al;
  clang-18 18.1.3 x86-64 zero branches and sete %al; sh-elf-gcc 13.2.0 -m2a/-m4
  one loop latch plus tst r2, r2; rts; movt r0 without a branch on the
  comparison; msp430-elf-gcc 9.3.1.11 one loop JNE only; avr-gcc 7.3.0 branches
  at the same return (already FND-291435).
targets:
  - "IMP-ext-libsecp521r1"
  - "COD-ext-libsecp521r1-scalar-group-ecmult"
assumptions:
  - "Target is 32-bit OpenRISC 1000 compiled with or1k-elf-gcc 13.2.0 at -O1, -O2, -O3 or -Os, VERIFY off and EXHAUSTIVE_TEST_ORDER not defined; the helper uses only uint64_t and uint32_t, so the 21x25 and forced 9x58 field backends compile identically."
  - "All source inspection is read-only at commit 5576d1da62415864b2046e0e208ad63f89d95258; the compiler was invoked compile-only (-S) on unmodified headers with a declarative-only freestanding libc header shim, and no upstream test, script or binary was linked or executed."
  - "An observer able to measure timing, instruction count, branch traces or power during a p521_scalar_is_zero call on such a build sees whether the equality branch acc32 == 0 was taken, and therefore whether the secret scalar is zero; the returned value and the result are unchanged, so this is a constant-time deviation with no path to a wrong result."
evidence: >-
  Compile-only assembly audit of unmodified rbitcoin-org/libsecp521r1 at commit
  5576d1da62415864b2046e0e208ad63f89d95258. git blob hashes matched the pinned
  manifest: p521/src/scalar_impl.h
  8278df4baf268279963cdadd4825db7f699ccb2d, p521/src/field_21x25_impl.h
  0ba766e7357c1d18aebd5e841677ca7de5f9924e, p521/src/ecmult_gen_impl.h
  4aff7f1cfacda0895129a00726ce293943824a68, p521/src/eckey_impl.h
  ffa2d7c46d333bc5c2ac4d9864092369fae28f3c, p521/README.md
  7a31248104e815790ffd60f8a6753c8530e94a42, p521/src/scalar.h
  164c97e260fc3186ec65b413963686a74d06971b, p521/src/field_impl.h
  9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46, src/util.h
  3a8797debe09271ebc3a9519e16d6a8fba2d48c3, p521/src/ctime_tests.c
  ae2df246c225fc0d39776ca1858ed25c598b32b4. One-wrapper probe includes
  unmodified scalar.h and scalar_impl.h with VERIFY off and calls
  p521_scalar_is_zero from a noinline function w1635_siz. Compiled with
  or1k-elf-gcc 13.2.0 -S at -O1..-Os: function body 2 (O1), 2 (O2), 1 (O3),
  2 (Os) conditional branches, exactly one secret equality site l.sfeq r17, r19;
  l.bf .L4 at every level; -mcmov 1/1/0/1 with l.cmov r11, r11, r0 and no secret
  branch; -DUSE_FORCE_WIDEMUL_INT128_STRUCT and -mhard-mul identical to default
  at -O2. Verbatim -O2: l.sfeq r17, r19; l.bf .L4; l.ori r11, r0, 1; l.movhi
  r11, hi(0); .L4: l.jr r9. Controls at -O2: gcc-13 13.3.0 x86-64 one loop jne
  plus sete %al; clang-18 18.1.3 x86-64 zero branches plus sete %al; sh-elf-gcc
  13.2.0 -m2a/-m4 one loop latch plus tst r2, r2; rts; movt r0; msp430-elf-gcc
  9.3.1.11 one loop JNE only; avr-gcc 7.3.0 two branches (loop plus breq).
  Evidence file findings/FND-293825/evidence/or1k-scalar-is-zero.txt records
  commands, versions, counts and verbatim bodies; the twelve .s files named
  there are stored beside it.
evidence_receipts:
  - claim: "p521_scalar_is_zero (scalar_impl.h:486-494) ORs all nine limbs into acc at L491, folds acc32 at L492 and returns acc32 == 0 at L493 with no volatile mask; secret-scalar callers include p521_scalar_negate L524, p521_scalar_set_b66_seckey L230, ecmult_gen_impl.h:157 and eckey_impl.h:108, 125, 132."
    pin_index: 0
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned headers at commit 5576d1da."
  - claim: "or1k-elf-gcc 13.2.0 emits body totals 2/2/1/2 branches at -O1/-O2/-O3/-Os with exactly one secret l.sfeq+l.bf equality site at L493 taken iff acc32 == 0; -mcmov 1/1/0/1 with l.cmov; forced 9x58 and -mhard-mul identical to default at -O2."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Compile-only assembly (-S) of unmodified headers through a one-wrapper probe with a declarative-only libc header shim; no execution, simulation or dynamic branch count."
    evidence_path: "findings/FND-293825/evidence/or1k-scalar-is-zero.txt"
  - claim: "Controls at -O2: gcc-13 13.3.0 x86-64 one loop jne plus sete %al; clang-18 18.1.3 x86-64 zero branches plus sete %al; sh-elf-gcc 13.2.0 -m2a/-m4 one loop latch plus tst r2, r2; rts; movt r0; msp430-elf-gcc 9.3.1.11 one loop JNE only; avr-gcc 7.3.0 branches at the return (already FND-291435)."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Same compile-only method; no control program was executed."
  - claim: "p521/README.md:65-71 claims constant-time secret paths for the scalar arithmetic, and p521_scalar_is_zero is evaluated on secret scalars in p521_scalar_negate, p521_scalar_set_b66_seckey, p521_ecmult_gen_blind and the eckey tweak helpers."
    pin_index: 4
    method: "source"
    result: "supports"
    limitations: "Caller inventory from grep of the pinned p521/src tree; README.md is listed in the pin manifest."
finder_confidence: 0.9
prior_art: "Checked merged and open records with MCP search on p521_scalar_is_zero, acc32 fold and or1k-elf-gcc 13.2.0; a grep of drafts/FND-*.md; gh PR search for scalar_is_zero or1k; and duplicate_check on the drafted title (duplicate: false). FND-291435 (merged, avr-gcc 7.3.0) is the avr claim for this function; its control table already lists or1k-elf-gcc 13.2.0 as 2/2/1/2 branches, and its first follow-up asks for the or1k-elf-gcc 13.2.0 lowering. This record is that dedicated or1k-elf-gcc 13.2.0 finding with the secret-caller inventory, the -mcmov mechanism control, the forced 9x58 and -mhard-mul builds and the semantic fold check, and does not repeat the avr claim. FND-150889 (merged) covers avr-gcc 14.3.0 and clang 21.1 on AVR; FND-147798 (merged) covers clang 19.1.7 SPARC V8; FND-173011 and FND-173549 (in review) cover different helpers on or1k-elf-gcc 14.2.0. GRV-082855, GRV-074069 and GRV-149503 are merged nulls on the acc32 fold that conclude branchless lowering from x86, x86_64 and ARM builds and state that no C-level guarantee exists; none compiled or1k-elf-gcc 13.2.0. No record I found files the or1k-elf-gcc 13.2.0 lowering of p521_scalar_is_zero as a finding."
pins:
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/scalar_impl.h"
    blob: "8278df4baf268279963cdadd4825db7f699ccb2d"
    lines: "486-494"
    symbol: "p521_scalar_is_zero"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/scalar_impl.h#L486-L494"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/scalar_impl.h"
    blob: "8278df4baf268279963cdadd4825db7f699ccb2d"
    lines: "523-535"
    symbol: "p521_scalar_negate volatile vnonzero"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/scalar_impl.h#L523-L535"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/scalar_impl.h"
    blob: "8278df4baf268279963cdadd4825db7f699ccb2d"
    lines: "226-233"
    symbol: "p521_scalar_set_b66_seckey"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/scalar_impl.h#L226-L233"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/ecmult_gen_impl.h"
    blob: "4aff7f1cfacda0895129a00726ce293943824a68"
    lines: "154-163"
    symbol: "p521_ecmult_gen_blind scalar blind b fallback"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/ecmult_gen_impl.h#L154-L163"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/eckey_impl.h"
    blob: "ffa2d7c46d333bc5c2ac4d9864092369fae28f3c"
    lines: "106-128"
    symbol: "p521_eckey_privkey_tweak_add and p521_eckey_privkey_tweak_mul"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/eckey_impl.h#L106-L128"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/README.md"
    blob: "7a31248104e815790ffd60f8a6753c8530e94a42"
    lines: "65-71"
    symbol: "Constant-time secret paths"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/README.md#L65-L71"
links:
  - type: "about"
    target: "IMP-ext-libsecp521r1"
  - type: "about"
    target: "COD-ext-libsecp521r1-scalar-group-ecmult"
  - type: "cites"
    target: "FND-150889"
    note: "Merged avr-gcc 14.3.0 and clang 21.1 finding on the same function; this record is the or1k-elf-gcc 13.2.0 lowering (FND-291435, merged after the link index was built, is cited in prose for the avr-gcc 7.3.0 control row)."
  - type: "cites"
    target: "GRV-082855"
    note: "Merged null on the acc32 fold that concludes branchless lowering from x86/x86_64/ARM builds; this record is the 32-bit OpenRISC build where the return becomes l.sfeq plus l.bf."
  - type: "cites"
    target: "FND-147798"
    note: "Merged clang 19.1.7 SPARC V8 finding on the same acc32 == 0 site; this record is the or1k-elf-gcc 13.2.0 lowering."
follow_ups:
  - title: "Does or1k-elf-gcc 13.2.0 lower p521_scalar_is_one and p521_scalar_is_even to secret branches?"
    question: "With or1k-elf-gcc 13.2.0 on 32-bit OpenRISC at -O1, -O2, -O3 and -Os (VERIFY off), do the equality returns in p521_scalar_is_one (p521/src/scalar_impl.h:496-503) and p521_scalar_is_even (L505-508) lower to a secret l.sfeq+l.bf branch, how many branches in each standalone function at each level, and does -mcmov replace them with l.cmov?"
    why: "Both helpers share the folded-equality return that branches in p521_scalar_is_zero on this compiler in this record; the merged avr-gcc 7.3.0 and or1k-elf-gcc 14.2.0 records do not cover the or1k-elf-gcc 13.2.0 lowering of is_one or is_even."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-scalar-group-ecmult"]
    severity_guess: low
  - title: "Does or1k-elf-gcc 13.2.0 lower 21x25 p521_fe_impl_is_zero and normalizes_to_zero equality terms to secret branches?"
    question: "With or1k-elf-gcc 13.2.0 on 32-bit OpenRISC at -O1, -O2, -O3 and -Os (VERIFY off, default 21x25 field backend), do p521_fe_impl_is_zero (p521/src/field_21x25_impl.h:146-151) and p521_fe_impl_normalizes_to_zero (L111-130) lower their final equality returns to secret l.sfeq+l.bf branches, how many branches in each standalone function at each level, and does -mcmov change them?"
    why: "The existing or1k-elf-gcc 13.2.0 records for is_zero and normalizes_to_zero cover only the forced 9x58 backend (FND-290713 and FND-289426), and FND-173011 is or1k-elf-gcc 14.2.0; the default 21x25 lowering on 13.2.0 is unrecorded while the sibling 21x25 normalize, set_bytes_limit and table_get sites are filed."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-scalar-group-ecmult"]
    severity_guess: low
---

## What the text says

p521/README.md, lines 65-71, lists the scalar arithmetic among the constant-time
secret paths. p521_scalar_is_zero (p521/src/scalar_impl.h, lines 486-494)
accumulates all nine limbs with a bitwise OR, folds the 64-bit accumulator to
32 bits, and returns acc32 == 0.

## The issue

This finding concerns libsecp521r1, not SHRINCS itself. On 32-bit OpenRISC with
or1k-elf-gcc 13.2.0 the return acc32 == 0 at scalar_impl.h:493 is lowered to
l.sfeq plus l.bf: the branch is taken exactly when the folded OR of the secret
limbs is zero, and it skips the l.movhi that zeroes the return value. The
returned 0 or 1 is therefore selected by a branch on secret data. With -mcmov
the same source compiles to l.sfeq plus l.cmov with no branch.

## Does it matter

The branch reveals whether the secret scalar is zero. Secret-scalar callers
include p521_scalar_negate (line 524, volatile vnonzero), the seckey validity
check p521_scalar_set_b66_seckey (line 230), the nonzero scalar-blind fallback
in p521_ecmult_gen_blind (ecmult_gen_impl.h:157, the result feeds
p521_scalar_cmov), and the eckey tweak helpers (eckey_impl.h:108, 125, 132). The
returned value and all memory addresses are unchanged. The branch outcome is
observable in instruction traces or timing.

## What would fix it

Compare and return without a branch, for example by compiling that target with
-mcmov or by folding the equality into an arithmetic mask before a volatile
barrier.

## Words I introduce

None.

---

## Detailed technical analysis

### 1. Pinned source and build inputs

At PIN-EXT-ext-libsecp521r1 (rbitcoin-org/libsecp521r1 commit
5576d1da62415864b2046e0e208ad63f89d95258) git hash-object matched the manifest:
p521/src/scalar_impl.h 8278df4baf268279963cdadd4825db7f699ccb2d,
p521/src/field_21x25_impl.h 0ba766e7357c1d18aebd5e841677ca7de5f9924e,
p521/src/ecmult_gen_impl.h 4aff7f1cfacda0895129a00726ce293943824a68,
p521/src/eckey_impl.h ffa2d7c46d333bc5c2ac4d9864092369fae28f3c,
p521/README.md 7a31248104e815790ffd60f8a6753c8530e94a42,
p521/src/scalar.h 164c97e260fc3186ec65b413963686a74d06971b,
p521/src/field_impl.h 9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46,
src/util.h 3a8797debe09271ebc3a9519e16d6a8fba2d48c3,
p521/src/ctime_tests.c ae2df246c225fc0d39776ca1858ed25c598b32b4.

Toolchains: or1k-elf-gcc (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0; controls
gcc-13 (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0, clang-18 18.1.3,
sh-elf-gcc 13.2.0, avr-gcc 7.3.0 and msp430-elf-gcc 9.3.1.11.

The translation unit probe.c includes unmodified scalar.h and scalar_impl.h and
calls p521_scalar_is_zero from a noinline function w1635_siz. VERIFY and
EXHAUSTIVE_TEST_ORDER are not defined. The or1k package has no libc headers, so
the compiler was given a declarative-only freestanding header shim. Compile-only
-S; nothing was linked or executed.

### 2. Observed lowering

or1k-elf-gcc 13.2.0 default build, -O2:

| site | instructions at -O2 | branches |
|---|---|---|
| L493 (acc32 == 0) | `l.sfeq r17, r19`; `l.bf .L4`; `l.ori r11, r0, 1`; `l.movhi r11, hi(0)` | 1 (secret equality) |
| L491 loop | `l.sfne r25, r3`; `l.bf .L2` | 1 (public pointer loop latch) |

The l.ori is in the branch delay slot and runs on both paths; the branch is
taken when the equality holds, which skips the l.movhi that zeroes the return
value. So the function returns 1 when acc32 is zero and 0 otherwise, and the
branch direction is a function of the secret limbs. The loop latch compares the
public pointer against the public end pointer and is not part of the claim.

Counts by level, default build: 2 at -O1, 2 at -O2, 1 at -O3 (loop unrolled),
2 at -Os, with exactly one secret equality site at every level. -mcmov gives
1/1/0/1 with zero secret sites and `l.cmov r11, r11, r0` for the return.
-DUSE_FORCE_WIDEMUL_INT128_STRUCT (9x58) and -mhard-mul produce byte-identical
assembly to the default at -O2: the helper uses only uint64_t and uint32_t, so
the field backend width does not affect it.

### 3. Matched controls at -O2

- gcc-13 13.3.0 x86-64: one loop jne; then movq/shrq/orl and sete %al.
- clang-18 18.1.3 x86-64: zero branches; por chain and sete %al.
- sh-elf-gcc 13.2.0 -m2a and -m4: one loop latch; tst r2, r2; rts; movt r0 in
  the delay slot, which sets the return without a branch on the comparison.
- msp430-elf-gcc 9.3.1.11: one loop CMP.W/JNE latch; ADD/BIC/RPT RRUX fold.
- avr-gcc 7.3.0 atmega328p: call __lshrdi3 plus a secret breq at the return,
  already reported as FND-291435.

### 4. Scope and limits

Static assembly inspection only: no OpenRISC, AVR, SH, MSP430 or x86 program
was executed or simulated and no dynamic branch count or timing was measured.
The claim is limited to or1k-elf-gcc 13.2.0, 32-bit OpenRISC, release headers
without VERIFY or EXHAUSTIVE_TEST_ORDER, the cited lines and -O1..-Os, with
-mcmov, -DUSE_FORCE_WIDEMUL_INT128_STRUCT and -mhard-mul as stated controls.

### 5. Evidence files

findings/FND-293825/evidence/or1k-scalar-is-zero.txt holds commands, versions,
hashes, counts and verbatim bodies; the twelve .s files siz_or1k_def_O1.s,
siz_or1k_def_O2.s, siz_or1k_def_O3.s, siz_or1k_def_Os.s, siz_or1k_mcmov_O2.s,
siz_or1k_s958_O2.s, siz_or1k_hardmul_O2.s, siz_gcc13_O2.s, siz_clang18_O2.s,
siz_sh2a_O2.s, siz_avr_O2.s and siz_msp430_O2.s sit beside it.
