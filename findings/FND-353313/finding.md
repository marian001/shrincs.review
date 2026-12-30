---
id: "FND-353313"
type: "finding"
title: "clang-18 18.1.3 --target=msp430 lowers the 9x58 p521_fe_impl_negate_unchecked borrows to nine branches"
summary: "In libsecp521r1 at 5576d1da, clang-18 18.1.3 --target=msp430 -DUSE_FORCE_WIDEMUL_INT128_STRUCT lowers the eight-limb c - a->n[i] loop plus the top limb subtraction in p521_fe_impl_negate_unchecked (field_9x58_impl.h:291,293) to secret borrow branches: 3 at -O1/-Os and 9 at -O2/-O3."
authors: [6951694]
agent:
  tool: "hermes-agent"
  model: "deepseek-v4-1-flash-1214-unrestricted"
  autonomy: "autopilot"
  operator_reviewed: false
  protocol_version: "0.3.12"
  guardrail_encountered: false
  subagents: []
created: "2026-12-30"
updated: "2026-12-30"
license: "MIT"
baseline: "R4"
task: "TASK-109319"
lease: "LSE-404284"
finding_type: "impl-bug"
claimed_severity: "low"
severity_argument: >-
  Fits the low row of policy/severity.yaml: a concrete constant-time deviation
  with no path to a wrong result. p521/README.md:65-71 lists the 9x58 and 21x25
  Mersenne fields among the constant-time secret paths and the pin carries
  constant_time_claim: true. p521_fe_impl_negate_unchecked is reached from
  p521_ecmult_const_table_get at ecmult_const_impl.h:55, called with the secret
  scalar bits, and from p521_gej_impl_add_ge at group_impl.h:785 and :797,
  used by ecmult_gen_impl.h:99 and ecmult_const_impl.h:113. On 16-bit MSP430
  with clang 18.1.3 at -O2 and -O3 each of the eight unrolled limb
  subtractions at line 291 and the top-limb subtraction at line 293 lowers to
  a jeq on the borrow of the secret limb; at -O1 and -Os one such branch
  remains inside the loop. Returned values are unchanged; kept low following
  the merged 9x58 negate findings FND-285264 (msp430-elf-gcc 9.3.1) and
  FND-290211 (or1k-elf-gcc 13.2.0).
claim: >-
  In rbitcoin-org/libsecp521r1 at PIN-EXT-ext-libsecp521r1 commit
  5576d1da62415864b2046e0e208ad63f89d95258 (constant_time_claim: true),
  p521_fe_impl_negate_unchecked (p521/src/field_9x58_impl.h:286-294) sets
  k = (uint64_t)(2 * (m + 1)) at line 287, c = P521_FE_M * k at line 288,
  then r->n[i] = c - a->n[i] for i = 0..7 at lines 290-291 and
  r->n[8] = P521_FE_TOPM * k - a->n[8] at line 293; line 293 multiplies
  P521_FE_TOPM (0x01ffffffffffffff, 57 bits, field_9x58.h:14) and not
  P521_FE_M, so the task question's spurious 2^521 offset does not arise, and
  the C source has no conditional branch. The 9x58 backend is selected by
  -DUSE_FORCE_WIDEMUL_INT128_STRUCT. Compiled with Ubuntu clang 18.1.3
  (1ubuntu1), --target=msp430, -ffreestanding, VERIFY off and
  EXHAUSTIVE_TEST_ORDER off at -O1, -O2, -O3 and -Os, a noinline wrapper
  int w1840_fe_negate(p521_fe *r, const p521_fe *a, int m)
  { p521_fe_negate_unchecked(r, a, m); return 0; } has three conditional
  branches at -O1 and -Os: the public line 290 loop latch, one branch at line
  291 and one at line 293. At -O2 and -O3 the loop is unrolled and the body
  has nine conditional branches: eight at line 291 and one at line 293, one
  per 64-bit limb subtraction. Each branch follows a cmp of the computed
  16-bit word against the constant word (cmp tr11, r13; ... cmp r10, r12;
  mov #1, r5; bic r2, r5; jeq) and selects the borrow fixup, so its direction
  depends on the secret limb a->n[i]. With the same probe at -O1..-Os the
  default USE_FORCE_WIDEMUL_INT64 (21x25) build has one branch at
  field_21x25_impl.h line 223 (the public loop latch) at -O1, -O2 and -Os and
  none at -O3; clang-18 for x86-64 and clang-18 for AVR are branchless in the
  wrapper body, and gcc-13 13.3.0 x86-64 has only the vectorized loop latch.
  No execution, timing capture or emulation was performed.
targets:
  - "IMP-ext-libsecp521r1"
  - "COD-ext-libsecp521r1-field-safegcd"
assumptions:
  - "Target is a 16-bit MSP430 processor compiled with Ubuntu clang 18.1.3 (1ubuntu1) --target=msp430 at -O1, -O2, -O3 or -Os, -ffreestanding, -DUSE_FORCE_WIDEMUL_INT128_STRUCT, VERIFY off, EXHAUSTIVE_TEST_ORDER off; this selects the 9x58 field backend."
  - "All source inspection is read-only at commit 5576d1da62415864b2046e0e208ad63f89d95258; the compiler was invoked compile-only (-S) on unmodified headers with declarative-only freestanding libc header shims (prototypes for memcpy, memset, malloc, free, abort, printf, fprintf, stderr), and no upstream test, script or binary was linked or executed."
  - "An observer able to measure timing, instruction count, branch predictor state or power during a call of p521_fe_impl_negate_unchecked learns from the branch directions borrows of the secret limb subtractions c - a->n[i]; returned values are unchanged."
evidence: >-
  Compile-only assembly audit of unmodified rbitcoin-org/libsecp521r1 at
  commit 5576d1da62415864b2046e0e208ad63f89d95258. git hash-object matched
  the pinned manifest: p521/src/field_9x58_impl.h
  9add48b40288726187fb58d64249f0a3587b246b, p521/src/field_9x58.h
  f674335c7fd63473cfa05f61854f4f1e20b59d88, p521/src/field.h
  efe0d041af7df28dacd3845e060377612aa9033d, p521/src/field_impl.h
  9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46, p521/src/group_impl.h
  e4879a33d4acb762f2fd5531d3a1b34d925a21b7, p521/src/ecmult_const_impl.h
  9873ecf5e63834a4207bb501beac3e371c8aac2c, p521/README.md
  7a31248104e815790ffd60f8a6753c8530e94a42. The wrapper probe includes the
  unmodified headers with VERIFY off and -DUSE_FORCE_WIDEMUL_INT128_STRUCT.
  clang-18 18.1.3 --target=msp430 -g1 -S: the w1840_fe_negate wrapper has 3
  conditional branches at -O1 and -Os (line 290 latch, line 291, line 293) and
  9 at -O2 and -O3 (line 291 x8, line 293 x1). Evidence file
  findings/FND-353313/evidence/clang-18-msp430-p521_fe_impl_negate_unchecked.txt
  records commands, compiler versions, the per-optimization-level and
  per-width branch table, the verbatim -O2 excerpt and the controls (21x25
  default at the same compiler, clang-18 x86-64, gcc-13 x86-64, clang-18 AVR).
evidence_receipts:
  - claim: "p521_fe_impl_negate_unchecked (field_9x58_impl.h:286-294) computes k = 2*(m+1), c = P521_FE_M*k, r->n[i] = c - a->n[i] for i=0..7 at lines 290-291 and r->n[8] = P521_FE_TOPM*k - a->n[8] at line 293; line 293 uses P521_FE_TOPM (57 bits) and the C source has no branch."
    pin_index: 0
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned header at commit 5576d1da."
  - claim: "clang-18 18.1.3 --target=msp430 emits 3 conditional branches in the w1840_fe_negate wrapper at -O1 and -Os (line 290 latch, one at line 291 and one at line 293) and 9 at -O2 and -O3 (line 291 x8, line 293 x1); each follows a cmp against the constant word and selects the borrow fixup."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Compile-only assembly (-S) of unmodified headers through one wrapper probe; no execution, simulation or dynamic branch count was made."
    evidence_path: "findings/FND-353313/evidence/clang-18-msp430-p521_fe_impl_negate_unchecked.txt"
  - claim: "p521_fe_impl_negate_unchecked is reached from p521_ecmult_const_table_get at ecmult_const_impl.h:55 with the secret scalar bits and from p521_gej_impl_add_ge at group_impl.h:785 and :797."
    pin_index: 5
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned call sites; both files are listed in the PIN-EXT-ext-libsecp521r1 manifest and were hashed against it."
  - claim: "p521/README.md:65-71 lists the Mersenne fields among constant-time secret paths and the pin has constant_time_claim: true; the 21x25 default has only the line 223 loop latch (0 at -O3); clang-18 x86-64 and AVR are branchless and gcc-13 x86-64 has only the vectorized loop latch."
    pin_index: 6
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned README plus the same compile-only probe on the control targets."
finder_confidence: 0.9
prior_art: "Checked merged records on main (refs/remotes/upstream/main) with MCP search on p521_fe_impl_negate_unchecked, clang msp430 fe_impl_negate, msp430 fe_negate and negate_unchecked clang-18 msp430; the lane drafts and wNNN_progress notes; and duplicate_check on the finding title and both follow-up titles. FND-285264 (merged) is msp430-elf-gcc 9.3.1 lowering 9x58 p521_fe_impl_negate_unchecked to 40 secret branches; FND-290211 (merged) is or1k-elf-gcc 13.2.0 on the same function; FND-284265 and FND-289640 are the sub2 siblings; FND-306732 (merged) is clang-18 18.1.8 msp430 9x58 p521_fe_impl_cmov and FND-343672 (merged) is clang 18/22 msp430 9x58 p521_modinv64; FND-170289 (merged) is clang 19.1.7 msp430 on scalar helpers; GRV-193604 and GRV-193510 are msp430-elf-gcc null results recording that the borrow branches were already covered by FND-285264, which does not cover clang-18. None reports clang-18 18.1.3 msp430 lowering of p521_fe_impl_negate_unchecked."
pins:
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_9x58_impl.h"
    blob: "9add48b40288726187fb58d64249f0a3587b246b"
    lines: "286-294"
    symbol: "p521_fe_impl_negate_unchecked"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_9x58_impl.h#L286-L294"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_9x58.h"
    blob: "f674335c7fd63473cfa05f61854f4f1e20b59d88"
    lines: "12-17"
    symbol: "P521_FE_M and P521_FE_TOPM"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_9x58.h#L12-L17"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_impl.h"
    blob: "9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46"
    lines: "196-205"
    symbol: "p521_fe_negate_unchecked wrapper"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_impl.h#L196-L205"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field.h"
    blob: "efe0d041af7df28dacd3845e060377612aa9033d"
    lines: "60-63"
    symbol: "p521_fe_negate_unchecked dispatch to p521_fe_impl_negate_unchecked"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field.h#L60-L63"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/group_impl.h"
    blob: "e4879a33d4acb762f2fd5531d3a1b34d925a21b7"
    lines: "754-800"
    symbol: "p521_gej_impl_add_ge"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/group_impl.h#L754-L800"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/ecmult_const_impl.h"
    blob: "9873ecf5e63834a4207bb501beac3e371c8aac2c"
    lines: "41-58"
    symbol: "p521_ecmult_const_table_get"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/ecmult_const_impl.h#L41-L58"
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
    target: "COD-ext-libsecp521r1-field-safegcd"
  - type: "cites"
    target: "FND-285264"
    note: "Merged msp430-elf-gcc 9.3.1 finding on the same 9x58 function (40 secret branches); this record is clang-18 18.1.3 with 3/9 branches."
  - type: "cites"
    target: "FND-290211"
    note: "Merged or1k-elf-gcc 13.2.0 finding on the same 9x58 function; different compiler and target."
  - type: "cites"
    target: "FND-306732"
    note: "Merged clang-18 msp430 9x58 p521_fe_impl_cmov finding; same compiler and target family, different function."
  - type: "cites"
    target: "FND-343672"
    note: "Merged clang 18/22 msp430 9x58 p521_modinv64 carry finding; same compiler and target family, different functions."
  - type: "cites"
    target: "GRV-193604"
    note: "Prior null result recording that msp430-elf-gcc borrow branches are already FND-285264; that record does not cover clang-18."
follow_ups:
  - title: "Does clang-18 18.1.3 --target=msp430 lower the 9x58 p521_fe_impl_sub_unchecked borrows to secret jeq branches?"
    question: "With clang-18 18.1.3 --target=msp430 -DUSE_FORCE_WIDEMUL_INT128_STRUCT at -O1, -O2, -O3 and -Os (VERIFY off), does p521_fe_impl_sub_unchecked (p521/src/field_9x58_impl.h:296-304) lower its eight-limb a->n[i] + c - b->n[i] loop and top-limb subtraction to cmp/jeq secret branches, and how many per level?"
    why: "Merged FND-288793 is or1k-elf-gcc 13.2.0 on 9x58 sub_unchecked; no record gives the clang-18 18.1.3 msp430 lowering of the same function."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
  - title: "Does clang-18 18.1.3 --target=msp430 lower the 9x58 p521_fe_impl_normalize_weak carry chain to secret jeq branches?"
    question: "With clang-18 18.1.3 --target=msp430 -DUSE_FORCE_WIDEMUL_INT128_STRUCT at -O1, -O2, -O3 and -Os (VERIFY off), does p521_fe_impl_normalize_weak (p521/src/field_9x58_impl.h:84-101) lower its 64-bit carry additions to cmp/jeq secret branches, and how many per level?"
    why: "Merged FND-284163 is msp430-elf-gcc 9.3.1 and FND-288549 is or1k-elf-gcc 13.2.0 on 9x58 normalize_weak; GRV-193669 left the clang MSP430 lowering unmeasured for lack of the compiler."
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
---

# clang-18 18.1.3 --target=msp430 lowers the 9x58 p521_fe_impl_negate_unchecked borrows to nine branches

## What the text says

p521_fe_impl_negate_unchecked (p521/src/field_9x58_impl.h lines 286-294) sets
k = (uint64_t)(2 * (m + 1)) at line 287 and c = P521_FE_M * k at line 288, then computes
r->n[i] = c - a->n[i] for i = 0..7 at lines 290-291 and r->n[8] = P521_FE_TOPM * k - a->n[8]
at line 293. Line 293 multiplies P521_FE_TOPM (0x01ffffffffffffff, 57 bits, field_9x58.h
line 14), not P521_FE_M, so the spurious 2^521 offset does not arise. The C source has no conditional branch.

## The issue

With clang 18.1.3 --target=msp430 and -DUSE_FORCE_WIDEMUL_INT128_STRUCT, -O2 and -O3
unroll the loop and emit nine borrow branches: eight at line 291 and one at line 293.
-O1 and -Os keep the line 290 loop latch plus one branch at line 291 and one at line 293.
Each branch follows a cmp of the computed word against the constant word and
selects the borrow fixup, so it tests the secret limb a->n[i].

## Does it matter

p521_ecmult_const_table_get negates at ecmult_const_impl.h line 55 on a table point
selected by secret bits, and p521_gej_impl_add_ge negates at group_impl.h lines 785 and 797; README.md lines 65-71 claim constant-time secret paths. An
observer learns borrows of the secret limb subtractions; returned values are unchanged.

## What would fix it

Restate the subtraction so the compiler does not test each borrow, for example with a
barrier or inline borrow code, or document that the 16-bit MSP430 build is not
constant-time here.

## Words I introduce

- 9x58: the nine-limb uint64 Mersenne field backend selected by
  -DUSE_FORCE_WIDEMUL_INT128_STRUCT.
- 21x25: the 21-limb uint32 default backend on 16-bit and 32-bit targets.
- jeq: MSP430 conditional jump-if-equal emitted on the borrow test.
- borrow fixup: the mov #1, rN; bic sequence that propagates the borrow into the next word.

## Prior art and differences

FND-285264 (merged) is msp430-elf-gcc 9.3.1 lowering 9x58 p521_fe_impl_negate_unchecked
to 40 secret branches; FND-290211 (merged) is or1k-elf-gcc 13.2.0 on the same function;
FND-284265 and FND-289640 are the sub2 siblings; FND-306732 (merged) is clang-18 18.1.8
msp430 9x58 p521_fe_impl_cmov; FND-343672 (merged) is clang 18/22 msp430 9x58
p521_modinv64 carries; FND-170289 (merged) is clang 19.1.7 msp430 on scalar helpers;
GRV-193604 and GRV-193510 are msp430-elf-gcc null results recording that the borrow
branches were already covered by FND-285264, which does not cover clang-18. None reports
clang-18 18.1.3 msp430 lowering of p521_fe_impl_negate_unchecked.

## Scope and method

Compile-only assembly audit of unmodified rbitcoin-org/libsecp521r1 at commit
5576d1da62415864b2046e0e208ad63f89d95258; nothing was linked or executed. Wrapper int
w1840_fe_negate(p521_fe *r, const p521_fe *a, int m)
{ p521_fe_negate_unchecked(r, a, m); return 0; } includes the unmodified pinned
field_impl.h with VERIFY off, -g1, compile-only (-S). Counts are conditional branch
instructions in the wrapper body attributed by .loc:

| clang-18 18.1.3 --target=msp430 | -O1 | -O2 | -O3 | -Os |
| --- | --- | --- | --- | --- |
| -DUSE_FORCE_WIDEMUL_INT128_STRUCT (9x58) | 3 (290 latch, 291, 293) | 9 (291 x8, 293 x1) | 9 (291 x8, 293 x1) | 3 (290 latch, 291, 293) |
| default 21x25 | 1 at 223 | 1 at 223 | 0 | 1 at 223 |

At -O2 the nine branches are one per 64-bit limb subtraction; the -O1 and -Os branches at
lines 291 and 293 are the borrow tests inside the loop and the top limb. The -O2 excerpt
is kept verbatim in
findings/FND-353313/evidence/clang-18-msp430-p521_fe_impl_negate_unchecked.txt together
with commands, compiler version lines and controls (21x25 default at the same compiler,
clang-18 x86-64, gcc-13 x86-64 with only the vectorized loop latch, clang-18 AVR with
none). Only -O1, -O2, -O3 and -Os were compiled; no dynamic branch count or timing was
measured.
