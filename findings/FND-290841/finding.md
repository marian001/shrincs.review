---
id: "FND-290841"
type: "finding"
title: "sh-elf-gcc 13.2.0 branches on the 9x58 p521_fe_impl_is_zero limb-OR test"
summary: "In libsecp521r1 at 5576d1da, sh-elf-gcc 13.2.0 -m2a/-m4 on the 9x58 backend lowers p521_fe_impl_is_zero (field_9x58_impl.h:202-205) to 1 secret branch at -O1/-O2/-O3/-Os: bf/bf.s on tst of the OR; 21x25 1 public dt latch (tst+movt branchless); avr/or1k 1; gcc-13/clang-18 0."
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
task: "TASK-105152"
lease: "LSE-334522"
finding_type: "impl-bug"
claimed_severity: "low"
severity_argument: >-
  Fits the low row of policy/severity.yaml: a concrete constant-time deviation
  with no path to a wrong result. p521/README.md:65-71 lists the 9x58 (uint128)
  and 21x25 (uint64) Mersenne fields among the constant-time secret paths, and
  the pin carries constant_time_claim: true. p521_fe_impl_is_zero is reached
  through the inline p521_fe_is_zero wrapper (p521/src/field_impl.h:144-149) and
  is also used inside the 9x58 and 21x25 variable-time is_square_var helpers
  (p521/src/field_9x58_impl.h:431, p521/src/field_21x25_impl.h:394); pinned
  callers found in the tree pass parsed public keys, points and y coordinates
  (p521/src/p521_impl.h:266 pubkey load, p521/src/modules/musig/*, silentpayments/*),
  so the leak is reachable only on a secret-input caller. On SH-2A (-m2a) and
  SH-4 (-m4) with sh-elf-gcc 13.2.0 in the 9x58 build the equality of the
  nine-limb OR reduction to zero is lowered to tst + bf/bf.s at every
  optimisation level, so branch outcome reveals whether the first OR group of
  the secret limbs is zero; field values are unchanged, so the property is
  intact and the impact is a reduced security margin; the 21x25 build lowers
  the same test branchlessly (tst + movt) with only the public loop latch.
claim: >-
  In rbitcoin-org/libsecp521r1 at PIN-EXT-ext-libsecp521r1 commit
  5576d1da62415864b2046e0e208ad63f89d95258 (constant_time_claim: true),
  p521/src/field.h:56 aliases p521_fe_is_zero to p521_fe_impl_is_zero in
  non-VERIFY builds, and p521_fe_is_zero (p521/src/field_impl.h:144-149) only
  VERIFY_CHECKs a->normalized and forwards. The 9x58 body
  (p521/src/field_9x58_impl.h:202-205) is
  return (t[0] | t[1] | t[2] | t[3] | t[4] | t[5] | t[6] | t[7] | t[8]) == 0
  with no C conditional; the 21x25 body (p521/src/field_21x25_impl.h:146-151)
  accumulates a 32-bit OR over 21 limbs and returns acc == 0. Compiled with
  sh-elf-gcc (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0 for SH-2A (-m2a) and
  SH-4 (-m4) with -DUSE_FORCE_WIDEMUL_INT128_STRUCT at -O1, -O2, -O3 and -Os
  (compile-only -S, VERIFY off, EXHAUSTIVE_TEST_ORDER off), a one-wrapper probe
  calling p521_fe_impl_is_zero has 1 conditional branch at every level in both
  -m2a and -m4: the 18 limb words are loaded with mov.l @(0..68,r4) and ORed
  into r2 and r3, then tst r2, r2 sets T and bf.s .L2 (SH-2A; bf .L2 on SH-4)
  branches when r2 is non-zero; the remaining OR is tested with tst r3, r3 and
  returned via movt r0, so the branch outcome reveals whether the first OR
  group of the secret limbs is zero. The default 21x25 build has 1 branch at
  every level, the public dt r1 / bf.s .L2 loop latch, with the zero test
  branchless via tst r2, r2; rts; movt r0. Controls with the same probe at -O2:
  or1k-elf-gcc 13.2.0 9x58 1 l.bf (l.sfeq on the OR; 21x25 2), avr-gcc 7.3.0
  atmega328p/atmega2560 9x58 1 breq via __cmpdi2_s8 (21x25 2), gcc-13 13.3.0
  x86-64 0 (orq chain + sete), clang-18 18.1.3 x86-64 0 (por chain + sete).
targets:
  - "IMP-ext-libsecp521r1"
  - "COD-ext-libsecp521r1-field-safegcd"
assumptions:
  - "Target is SH-2A (-m2a) or SH-4 (-m4) compiled with sh-elf-gcc 13.2.0 at -O1, -O2, -O3 and -Os, VERIFY off, EXHAUSTIVE_TEST_ORDER not defined, with -DUSE_FORCE_WIDEMUL_INT128_STRUCT (9x58 field). SECP256K1_INT128_NATIVE is not defined for this target."
  - "All source inspection is read-only at commit 5576d1da62415864b2046e0e208ad63f89d95258; the compiler was invoked compile-only (-S) on unmodified headers, and no upstream test, script or binary was linked or executed."
  - "An observer able to measure timing, instruction count or power during p521_fe_is_zero sees whether the first OR-group branch is taken, and therefore whether the secret normalized field element is zero; field values are unchanged, so this is a reduced security margin. Pinned callers found pass parsed public keys/points, so the leak is reachable only on a secret-input caller."
evidence: >-
  Compile-only assembly audit of unmodified rbitcoin-org/libsecp521r1 at commit
  5576d1da62415864b2046e0e208ad63f89d95258. git blob hashes matched the pinned
  manifest: p521/src/field_9x58_impl.h 9add48b40288726187fb58d64249f0a3587b246b,
  p521/src/field_21x25_impl.h 0ba766e7357c1d18aebd5e841677ca7de5f9924e,
  p521/src/field_impl.h 9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46, p521/src/field.h
  efe0d041af7df28dacd3845e060377612aa9033d, src/util.h
  3a8797debe09271ebc3a9519e16d6a8fba2d48c3, p521/README.md
  7a31248104e815790ffd60f8a6753c8530e94a42, p521/src/curves/secp521r1.h
  76a696973965b6a16b1ebf3c4aab824aba6760aa, p521/src/p521_impl.h
  96863a2cd061c76388cd4fe181b1edc6cbefa648. One-wrapper probe includes
  unmodified field.h and field_impl.h with VERIFY off: w1582_probe_isz.c wraps
  p521_fe_impl_is_zero(a). sh-elf-gcc 13.2.0 -m2a and -m4,
  -DUSE_FORCE_WIDEMUL_INT128_STRUCT -S: 1 conditional branch (bf.s/bf) at -O1,
  -O2, -O3 and -Os, secret (tst on r2, the first OR group of the nine limbs);
  default 21x25 1 branch (public dt loop latch, zero test via tst+movt
  branchless). Controls at -O2: or1k-elf-gcc 13.2.0 9x58 1 l.bf (21x25 2),
  avr-gcc 7.3.0 9x58 1 breq (21x25 2), gcc-13 0, clang-18 0. Evidence file
  findings/FND-290841/evidence/sh-elf-ishzero.txt records commands, versions,
  the count table and verbatim -m2a, -m4, 21x25 and control excerpts.
evidence_receipts:
  - claim: "field_9x58_impl.h:202-205 returns (t[0] | t[1] | ... | t[8]) == 0 with no C conditional; field_21x25_impl.h:146-151 ORs 21 32-bit limbs and returns acc == 0; field.h:56 aliases p521_fe_is_zero to p521_fe_impl_is_zero and field_impl.h:144-149 only VERIFY_CHECKs normalized."
    pin_index: 0
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned headers at commit 5576d1da."
  - claim: "sh-elf-gcc 13.2.0 -m2a/-m4 9x58 emits 1 secret branch (tst r2,r2 + bf.s/bf) in p521_fe_impl_is_zero at -O1/-O2/-O3/-Os; default 21x25 1 public dt loop latch with branchless tst+movt zero test."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Compile-only assembly (-S) of unmodified headers through a one-wrapper probe; no execution, simulation or dynamic branch count."
    evidence_path: "findings/FND-290841/evidence/sh-elf-ishzero.txt"
  - claim: "Controls with the same probe at -O2: or1k-elf-gcc 13.2.0 9x58 1 l.bf (21x25 2), avr-gcc 7.3.0 atmega328p/atmega2560 9x58 1 breq (21x25 2), gcc-13 13.3.0 0, clang-18 18.1.3 0."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Same compile-only probe; controls are different compilers and targets."
    evidence_path: "findings/FND-290841/evidence/sh-elf-ishzero.txt"
  - claim: "p521_fe_is_zero is called in the 9x58 is_square_var helper at field_9x58_impl.h:431 and in secp521r1_pubkey_load at p521_impl.h:266."
    pin_index: 5
    method: "source"
    result: "supports"
    limitations: "Static read of the pinned tree; not an exhaustive whole-tree call graph."
  - claim: "p521/README.md:65-71 lists the 9x58 and 21x25 Mersenne fields among the constant-time secret paths."
    pin_index: 4
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned README."
finder_confidence: 0.93
prior_art: "Checked merged records with MCP search on p521_fe_impl_is_zero sh-elf, 9x58 is_zero constant time and p521_fe_impl_is_zero branch, gh PR search for is_zero/sh-elf/avr/or1k, the drafts of this lane, and duplicate_check on the drafted title (duplicate: false; nearest FND-273981 0.53). GRV-077408, GRV-076361, GRV-171493, GRV-075549, GRV-088732 and GRV-078106 (merged) answer at source level that p521_fe_impl_is_zero enforces normalized under VERIFY and ORs all limbs without short-circuit branches; none compiled it, and reading the C cannot show a compiler will not branch on the equality. FND-273981 (merged, sh-elf-gcc 13.2.0) covers p521_fe_impl_normalizes_to_zero, a different helper; FND-173011 (merged, or1k-elf-gcc 14.2.0) covers normalize and normalizes_to_zero; FND-282902 (open PR) covers msp430-elf-gcc 9.3.1.11 p521_fe_is_zero with five branches; FND-290713 (this lane, open PR) covers or1k-elf-gcc 13.2.0 p521_fe_is_zero. No merged record reports p521_fe_impl_is_zero on sh-elf-gcc 13.2.0."
pins:
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_9x58_impl.h"
    blob: "9add48b40288726187fb58d64249f0a3587b246b"
    lines: "202-205"
    symbol: "p521_fe_impl_is_zero (9x58)"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_9x58_impl.h#L202-L205"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_21x25_impl.h"
    blob: "0ba766e7357c1d18aebd5e841677ca7de5f9924e"
    lines: "146-151"
    symbol: "p521_fe_impl_is_zero (21x25)"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_21x25_impl.h#L146-L151"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_impl.h"
    blob: "9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46"
    lines: "144-149"
    symbol: "p521_fe_impl_is_zero declaration and p521_fe_is_zero wrapper"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_impl.h#L144-L149"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "src/util.h"
    blob: "3a8797debe09271ebc3a9519e16d6a8fba2d48c3"
    lines: "315-318"
    symbol: "USE_FORCE_WIDEMUL_INT128_STRUCT selection"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/src/util.h#L315-L318"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/README.md"
    blob: "7a31248104e815790ffd60f8a6753c8530e94a42"
    lines: "65-71"
    symbol: "Constant-time secret paths"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/README.md#L65-L71"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_9x58_impl.h"
    blob: "9add48b40288726187fb58d64249f0a3587b246b"
    lines: "426-433"
    symbol: "p521_fe_impl_is_square_var caller of p521_fe_is_zero"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_9x58_impl.h#L426-L433"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/p521_impl.h"
    blob: "96863a2cd061c76388cd4fe181b1edc6cbefa648"
    lines: "259-270"
    symbol: "secp521r1_pubkey_load caller of p521_fe_is_zero"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/p521_impl.h#L259-L270"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field.h"
    blob: "efe0d041af7df28dacd3845e060377612aa9033d"
    lines: "56"
    symbol: "non-VERIFY alias p521_fe_is_zero p521_fe_impl_is_zero"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field.h#L56"
links:
  - type: "about"
    target: "IMP-ext-libsecp521r1"
  - type: "about"
    target: "COD-ext-libsecp521r1-field-safegcd"
  - type: "cites"
    target: "GRV-077408"
    note: "Merged source-level answer that p521_fe_is_zero enforces normalized in VERIFY and reduces all limbs with branchless bitwise OR; it did not compile the function, and sh-elf-gcc 13.2.0 lowers the 9x58 equality to tst + bf/bf.s."
  - type: "cites"
    target: "GRV-076361"
    note: "Merged null result that p521_fe_is_zero is branchless source-level across 9x58 and 21x25; this record reports the sh-elf-gcc 13.2.0 lowering."
  - type: "cites"
    target: "FND-273981"
    note: "sh-elf-gcc 13.2.0 lowers the 9x58 p521_fe_impl_normalizes_to_zero equality terms to secret branches; different helper on the same compiler and target."
  - type: "cites"
    target: "FND-173011"
    note: "or1k-elf-gcc 14.2.0 lowers p521_fe_impl_normalize and normalizes_to_zero to secret l.sfeq+l.bf branches; different compiler version, target and helpers."
follow_ups:
  - title: "Does sh-elf-gcc 13.2.0 emit secret branches in the 9x58 p521_fe_impl_set_bytes_limit overflow test?"
    question: "With sh-elf-gcc 13.2.0 for SH-2A (-m2a) at -O1, -O2, -O3 and -Os (-DUSE_FORCE_WIDEMUL_INT128_STRUCT, VERIFY off), does the overflow expression (int)((w[8] >> 9) != 0) | ((int)(all == P521_FE_M) & (int)(r->n[8] == P521_FE_TOPM)) in p521_fe_impl_set_bytes_limit (p521/src/field_9x58_impl.h:262-275) lower to cmp/eq or cmp/eq plus bt/bf branches, and how many in the 9x58 and 21x25 builds?"
    why: "A one-wrapper probe of p521_fe_is_zero in this lane shows sh-elf-gcc 13.2.0 lowers a 64-bit equality to tst + bf/bf.s; p521_fe_impl_set_bytes_limit has two equality terms (all == P521_FE_M and r->n[8] == P521_FE_TOPM) plus (w[8] >> 9) != 0, and the sh-elf 13.2.0 count for this helper is not reported."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
  - title: "Does sh-elf-gcc 13.2.0 branch the 9x58 p521_fe_impl_is_square_var zero test?"
    question: "With sh-elf-gcc 13.2.0 -m2a at -O2 (-DUSE_FORCE_WIDEMUL_INT128_STRUCT, VERIFY off), does the inlined p521_fe_is_zero call inside p521_fe_impl_is_square_var (p521/src/field_9x58_impl.h:426-433) compile to a tst plus bf.s branch on the secret OR group, and how many branches appear in the is_square_var body?"
    why: "This record compiles p521_fe_impl_is_zero through a wrapper; whether the same tst + bf.s branch survives when inlined into p521_fe_impl_is_square_var at its call site is not reported."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
---

# sh-elf-gcc 13.2.0 branches on the 9x58 p521_fe_impl_is_zero limb-OR test

## What the text says

`p521_fe_impl_is_zero` (`p521/src/field_9x58_impl.h` L202-205) returns `(t[0] | ... | t[8]) == 0`; the 21x25 body (`p521/src/field_21x25_impl.h` L146-151) ORs 21 limbs into `acc`. Non-VERIFY `p521_fe_is_zero` aliases the impl (`p521/src/field.h` L56); the VERIFY wrapper (`p521/src/field_impl.h` L144-149) checks `normalized` and forwards. `p521/README.md` L65-71 lists both fields among the constant-time secret paths.

## The issue

sh-elf-gcc 13.2.0 with -m2a or -m4 on the 9x58 build at -O1, -O2, -O3 and -Os lowers the probe to one conditional branch: the 18 limb words are ORed into `r2` and `r3`, then `tst r2, r2` sets T and `bf.s .L2` (SH-2A) or `bf .L2` (SH-4) branches when `r2` is non-zero; the remaining OR is tested with `tst r3, r3` and returned via `movt r0`. The default 21x25 build has only the public `dt`/`bf.s` loop latch, with the zero test `tst`+`movt` branchless. or1k-elf-gcc 13.2.0 and avr-gcc 7.3.0 also branch; gcc-13 and clang-18 x86-64 use `sete` with no branch.

## Does it matter

`p521_fe_is_zero` runs in the 9x58 and 21x25 `is_square_var` helpers (`field_9x58_impl.h` L431, `field_21x25_impl.h` L394) and in `secp521r1_pubkey_load` (`p521_impl.h` L266). Pinned callers found pass public keys and point coordinates, so the leak is reachable on a secret-input caller; field values are unchanged.

## What would fix it

Write the zero test as a 32-bit OR with a mask comparison that sh-elf-gcc lowers to `tst`+`movt` or `cmp/eq`, or use an inline branchless select for the equality.

## Words I introduce

None.

---

## Detailed technical analysis

### 1. Pinned source and build inputs

At PIN-EXT-ext-libsecp521r1 (rbitcoin-org/libsecp521r1 commit 5576d1da62415864b2046e0e208ad63f89d95258) `git hash-object` matched the manifest: `p521/src/field_9x58_impl.h` 9add48b40288726187fb58d64249f0a3587b246b, `p521/src/field_21x25_impl.h` 0ba766e7357c1d18aebd5e841677ca7de5f9924e, `p521/src/field_impl.h` 9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46, `p521/src/field.h` efe0d041af7df28dacd3845e060377612aa9033d, `src/util.h` 3a8797debe09271ebc3a9519e16d6a8fba2d48c3, `p521/README.md` 7a31248104e815790ffd60f8a6753c8530e94a42, `p521/src/curves/secp521r1.h` 76a696973965b6a16b1ebf3c4aab824aba6760aa, `p521/src/p521_impl.h` 96863a2cd061c76388cd4fe181b1edc6cbefa648.

Toolchain: `sh-elf-gcc (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0`. Controls: `or1k-elf-gcc (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0`, `avr-gcc (GCC) 7.3.0`, `gcc-13 (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0`, `Ubuntu clang version 18.1.3 (1ubuntu1)`.

`sh-elf-gcc -dM -E` on the probe TU shows `SECP256K1_WIDEMUL_INT64 1` by default and `SECP256K1_WIDEMUL_INT128 1` + `SECP256K1_INT128_STRUCT 1` with `-DUSE_FORCE_WIDEMUL_INT128_STRUCT`. Translation unit `w1582_probe_isz.c` includes unmodified `field.h` and `field_impl.h` and wraps `p521_fe_impl_is_zero(a)`; VERIFY and EXHAUSTIVE_TEST_ORDER are not defined. Compile-only `-S`, nothing linked or executed.

### 2. Observed lowering

sh-elf-gcc 13.2.0, `-m2a -DUSE_FORCE_WIDEMUL_INT128_STRUCT -O2`. The function loads the 18 32-bit words with `mov.l @(0..68,r4)`, ORs them through `r1/r2/r3` (`or r1, r3; ... or r2, r1; ...`), then `tst r2, r2; bf.s .L2; or r1, r3; tst r3, r3; .L2: rts; movt r0` — one `bf.s` at every level, none a loop latch (the 9x58 body is straight-line). `-m4` has the same single `bf .L2` after `tst r2, r2`.

| variant | -O1 | -O2 | -O3 | -Os |
|---|---|---|---|---|
| sh-elf-gcc 13.2.0 -m2a 9x58 | 1 | 1 | 1 | 1 |
| sh-elf-gcc 13.2.0 -m4 9x58 | 1 | 1 | 1 | 1 |
| sh-elf-gcc 13.2.0 -m2a/-m4 default (21x25) | 1 | 1 | 1 | 1 |

The 21x25 body's single branch is the `dt r1; bf.s .L2` loop latch; the zero test is `tst r2, r2; rts; movt r0`, branchless.

### 3. Matched controls

At `-O2` with the same probe: or1k-elf-gcc 13.2.0 9x58 1 `l.bf` (`l.sfeq r17, r19` on the OR of the limbs; 21x25 2: pointer latch + secret `l.sfeq`); avr-gcc 7.3.0 atmega328p/atmega2560 9x58 1 (`breq .L2` after `call __cmpdi2_s8`; 21x25 2: latch + secret `breq`); gcc-13 13.3.0 x86-64 0 (`orq` chain + `sete`); clang-18 18.1.3 x86-64 0 (`por` chain + `sete`).

### 4. Scope and limits

Static assembly inspection only: no sh, or1k, AVR or x86 program was executed or simulated, and no dynamic branch count or timing measurement was made. The claim is limited to sh-elf-gcc 13.2.0 on SH-2A (-m2a) and SH-4 (-m4), the release path without VERIFY or EXHAUSTIVE_TEST_ORDER, the 9x58 build, the cited lines and `-O1..-Os`.

### 5. Evidence files

`findings/FND-290841/evidence/` holds `sh-elf-ishzero.txt` with commands, versions, the count table and the verbatim `-m2a`, `-m4`, `21x25` and control excerpts.
