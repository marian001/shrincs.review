---
id: "FND-286477"
type: "finding"
title: "msp430-elf-gcc 9.3.1 lowers 9x58 p521_fe_storage_cmov flag mask to ten branches"
summary: "In libsecp521r1 at 5576d1da, msp430-elf-gcc 9.3.1.11 on 16-bit MSP430 with -DUSE_FORCE_WIDEMUL_INT128_STRUCT compiles p521_fe_storage_cmov (field_9x58_impl.h:359-370) mask0/mask1 into 10 CMP.W JNE/JLO branches at -O1..-Os; the 21x25 default and other targets emit only the word-loop back-edge."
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
task: "TASK-103326"
lease: "LSE-329998"
finding_type: "impl-bug"
claimed_severity: "low"
severity_argument: >-
  Fits the low row of policy/severity.yaml (severity-4): a concrete codegen
  deviation from the constant-time claim of rbitcoin-org/libsecp521r1
  (p521/README.md:65-71, PIN-EXT-ext-libsecp521r1 constant_time_claim: true) on a
  supported build option (-DUSE_FORCE_WIDEMUL_INT128_STRUCT, src/util.h:315-318)
  and a 16-bit target: p521_fe_storage_cmov contains no C branch
  (field_9x58_impl.h:359-370) and is called per table entry with the secret
  comb index from p521_ecmult_gen, yet msp430-elf-gcc 9.3.1.11 compiles the
  64-bit mask0/mask1 construction from the volatile vflag into ten CMP.W
  JNE/JLO conditional branches before the word blend. The option is not the
  default on msp430 (the default 21x25 backend is branchless apart from its
  fixed loop edge) and the results are identical, so this is a reduced security
  margin, not a correctness bug.
claim: >-
  In rbitcoin-org/libsecp521r1 at commit 5576d1da62415864b2046e0e208ad63f89d95258
  (PIN-EXT-ext-libsecp521r1, constant_time_claim: true), p521_fe_storage_cmov
  (p521/src/field_9x58_impl.h:359-370) loads flag into volatile int vflag and
  forms uint64_t mask0 = (uint64_t)vflag + ~((uint64_t)0) (i.e. vflag - 1) and
  mask1 = ~mask0 before a fixed 9-word blend over the storage array. Under
  SECP256K1_WIDEMUL_INT128 + SECP256K1_INT128_STRUCT (src/util.h:315-318,
  -DUSE_FORCE_WIDEMUL_INT128_STRUCT) the 9x58 backend is selected;
  msp430-elf-gcc 9.3.1.11 for 16-bit MSP430 (-mmcu=msp430g2553, and
  -mmcu=msp430f5529 -mlarge; VERIFY off, so the VERIFY_CHECK(flag == 0 ||
  flag == 1) at line 363 is compiled out, src/util.h:171) lowers a one-wrapper
  probe calling p521_fe_storage_cmov to ten conditional branches before the
  word blend at -O1, -O2, -O3 and -Os, plus the word-loop back-edge at
  -O1/-O2/-Os (11 total; 10 at -O3 where the loop is unrolled). The first is
  CMP.W #0, R10 { JNE .L2 after the volatile reload of flag, taken iff
  vflag != 0; the other nine are CMP.W #0, R15 { JNE on the sign word and
  CMP.W ... { JLO/JNE borrow carries of the 64-bit subtraction, each paired
  with MOV.B #0/1 to materialise a carry bit because msp430 has no conditional
  move. At -O2 the ten are 5 JNE and 5 JLO. With the same compiler and the 21x25
  default backend (SECP256K1_WIDEMUL_INT64, field_21x25_impl.h:312-323, uint32_t
  masks) the probe has one branch, the fixed 17-word loop back-edge, at -O1,
  -O2 and -Os and 0 at -O3; gcc-13 13.3.0 and clang-18 18.1.3 x86-64 emit 1/1/0/1
  and 1/0/0/1 at -O1..-Os. The only production call path is
  p521_ge_storage_cmov (p521/src/group_impl.h:858-861), which calls
  p521_fe_storage_cmov for r->x and r->y with the same flag, from the
  COMB_POINTS loop in p521_ecmult_gen (p521/src/ecmult_gen_impl.h:86-87) with
  flag = (index == abs), where abs is derived from the secret scalar comb digits.
targets:
  - "IMP-ext-libsecp521r1"
  - "COD-ext-libsecp521r1-field-safegcd"
assumptions:
  - "The library is compiled with -DUSE_FORCE_WIDEMUL_INT128_STRUCT (exposed at src/util.h:315-318), selecting the 9x58 backend, for 16-bit MSP430 with msp430-elf-gcc 9.3.1.11 (-mmcu=msp430g2553 or -mmcu=msp430f5529 -mlarge) at -O1, -O2, -O3 or -Os, VERIFY off."
  - "All source inspection is read-only at commit 5576d1da62415864b2046e0e208ad63f89d95258; the compiler was invoked compile-only (-S) on unmodified headers and no upstream test, script or binary was executed."
  - "An observer able to measure timing, instruction count or power during a p521_fe_storage_cmov call on those builds sees the branch outcomes; the flag is (index == abs) with abs from the secret scalar comb digits at the p521_ecmult_gen call site, so the effect is a reduced security margin."
evidence: >-
  Compile-only assembly audit of unmodified rbitcoin-org/libsecp521r1 at commit
  5576d1da62415864b2046e0e208ad63f89d95258. git hash-object matched the pinned
  blobs p521/src/field_9x58_impl.h 9add48b40288726187fb58d64249f0a3587b246b,
  p521/src/field_21x25_impl.h 0ba766e7357c1d18aebd5e841677ca7de5f9924e,
  p521/src/field_impl.h 9f6f1c1bad342f4ead756bc1c4dcf19c797b9d46,
  p521/src/field.h efe0d041af7df28dacd3845e060377612aa9033d, src/util.h
  3a8797debe09271ebc3a9519e16d6a8fba2d48c3, p521/README.md
  7a31248104e815790ffd60f8a6753c8530e94a42, p521/src/group_impl.h
  e4879a33d4acb762f2fd5531d3a1b34d925a21b7 and p521/src/ecmult_gen_impl.h
  4aff7f1cfacda0895129a00726ce293943824a68. One-wrapper probe wstor.c includes
  unmodified util.h and field_impl.h with VERIFY off: void wstor(p521_fe_storage
  *r, const p521_fe_storage *a, int flag) { p521_fe_storage_cmov(r, a, flag); }.
  Compiled with msp430-elf-gcc (Mitto Systems Limited - msp430-gcc 9.3.1.11)
  9.3.1 -mmcu=msp430g2553 (and -mmcu=msp430f5529 -mlarge) -S -o - at -O1..-Os:
  the probe has 11/11/10/11 conditional branches with the force macro (10 mask
  branches plus the word-loop back-edge; -O3 unrolls the loop) and 1/1/0/1
  without it (the 21x25 fixed 17-word loop edge). -E -dM confirms
  SECP256K1_WIDEMUL_INT128 1 + SECP256K1_INT128_STRUCT 1 with the macro and
  only SECP256K1_WIDEMUL_INT64 1 without it. -O0 has 0 branches in all builds.
  Sample -O2 9x58: MOV.W R14, 14(R1); MOV.W 14(R1), R10; MOV.W R10, R15;
  RRA.W R15 x15; MOV.W R10, R14; ADD.W #-1, R14; MOV.W R14, 10(R1); MOV.B #1,
  R9; CMP.W #0, R10 { JNE .L2; MOV.B #0, R9; ... MOV.B #1, R8; CMP.W #0, R15
  { JNE .L3; ... CMP.W R14, @R1 { JLO .L4; ... CMP.W R4, R14 { JLO .L11; then
  .L12 word loop: AND.W 10(R1), R11 ... BIS.W R6, R11 ... CMP.W 4(R1), R12 {
  JNE .L12. Controls with the same probe at -O1..-Os: 1 conditional branch in
  the 21x25 msp430 build at -O1, -O2, -Os (loop back-edge) and 0 at -O3;
  gcc-13 13.3.0 x86-64 1/1/0/1, clang-18 18.1.3 x86-64 1/0/0/1. Call path at
  the pin: p521/src/group_impl.h:858-861 p521_ge_storage_cmov calls
  p521_fe_storage_cmov for r->x and r->y with the same flag; its production
  caller is p521/src/ecmult_gen_impl.h:87 inside the COMB_POINTS loop, with
  flag = (index == abs) and abs = (bits ^ ((uint32_t)0 - sign)) & (COMB_POINTS
  - 1) at L82 from the secret scalar comb digits recoded at L70-80. Evidence
  file findings/FND-286477/evidence/msp430-stor-cmov.txt records counts and samples.
evidence_receipts:
  - claim: "p521_fe_storage_cmov is the volatile-vflag mask blend mask0 = (uint64_t)vflag + ~((uint64_t)0), mask1 = ~mask0 and a fixed 9-word loop on the 9x58 backend; it is defined directly as the impl function with no separate wrapper, and the VERIFY_CHECK at line 363 is compiled out when VERIFY is off."
    pin_index: 0
    method: "source"
    result: "supports"
    limitations: "Read-only inspection of the pinned headers at commit 5576d1da."
  - claim: "msp430-elf-gcc 9.3.1.11 with -DUSE_FORCE_WIDEMUL_INT128_STRUCT emits 10 conditional branches for the mask arithmetic of p521_fe_storage_cmov (11 with the word-loop back-edge at -O1/-O2/-Os, 10 at -O3), while the 21x25 default and the x86-64 builds emit only a fixed loop edge or none."
    pin_index: 0
    method: "runner"
    result: "supports"
    limitations: "Compile-only assembly (-S) of unmodified headers through a one-wrapper probe on g2553 and f5529 -mlarge; no execution, simulation or dynamic branch count."
    evidence_path: "findings/FND-286477/evidence/msp430-stor-cmov.txt"
  - claim: "p521_fe_storage_cmov is reached only through p521_ge_storage_cmov (group_impl.h:858-861), called at ecmult_gen_impl.h:87 with flag = (index == abs) inside the COMB_POINTS loop, with abs derived from the secret scalar comb digits at L82."
    pin_index: 6
    method: "source"
    result: "supports"
    limitations: "Source call-site inventory at the pin; no taint or dynamic trace was run."
finder_confidence: 0.88
prior_art: "Checked merged records with MCP search and duplicate_check on the drafted title and both follow-up titles (duplicate: false). GRV-091117, GRV-090441, GRV-077761, GRV-115520 and GRV-081954 answer the source-level constant-time and aliasing questions for p521_fe_storage_cmov on both backends; none compiled the 9x58 backend. GRV-073800 and GRV-145951 are source-level branchless answers. GRV-143215 and GRV-090079 answer the branch question for GCC 14.2.0 x86-64 and GCC 13.3 x86-64/aarch64 and Apple clang 21 arm64 only; GRV-097569 compiled 21x25 across 107 builds on 19 targets (0 flag branches). None reports msp430-elf-gcc 9.3.1.11 lowering p521_fe_storage_cmov. FND-275867 (in-review) covers msp430-elf-gcc 9.3.1.11 9x58 p521_fe_impl_normalize and normalizes_to_zero; FND-284163 covers 9x58 p521_fe_impl_normalize_weak and p521_gej_neg; FND-278871 covers p521_u64_addc/add3; FND-276724 covers p521_u64_subb; FND-226025 covers p521_fe_mul_inner/p521_fe_sqr_inner; FND-260453 covers modinv32; FND-273981 covers sh-elf-gcc 13.2.0 on 9x58 normalizes_to_zero. Open PR FND-286274 (p521_fe_impl_cmov, same mask idiom) is not on upstream/main."
pins:
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_9x58_impl.h"
    blob: "9add48b40288726187fb58d64249f0a3587b246b"
    lines: "359-370"
    symbol: "p521_fe_storage_cmov"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_9x58_impl.h#L359-L370"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field_21x25_impl.h"
    blob: "0ba766e7357c1d18aebd5e841677ca7de5f9924e"
    lines: "312-323"
    symbol: "p521_fe_storage_cmov"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field_21x25_impl.h#L312-L323"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/field.h"
    blob: "efe0d041af7df28dacd3845e060377612aa9033d"
    lines: "62-123"
    symbol: "p521_fe_* aliases and prototypes"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/field.h#L62-L123"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "src/util.h"
    blob: "3a8797debe09271ebc3a9519e16d6a8fba2d48c3"
    lines: "315-344"
    symbol: "USE_FORCE_WIDEMUL_INT128_STRUCT and WIDEMUL_INT64 fallback selection"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/src/util.h#L315-L344"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/README.md"
    blob: "7a31248104e815790ffd60f8a6753c8530e94a42"
    lines: "65-71"
    symbol: "Constant-time secret paths"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/README.md#L65-L71"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/group_impl.h"
    blob: "e4879a33d4acb762f2fd5531d3a1b34d925a21b7"
    lines: "858-861"
    symbol: "p521_ge_storage_cmov"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/group_impl.h#L858-L861"
  - pin: "PIN-EXT-ext-libsecp521r1"
    path: "p521/src/ecmult_gen_impl.h"
    blob: "4aff7f1cfacda0895129a00726ce293943824a68"
    lines: "70-92"
    symbol: "p521_ecmult_gen comb recoding and storage table scan"
    permalink: "https://github.com/rbitcoin-org/libsecp521r1/blob/5576d1da62415864b2046e0e208ad63f89d95258/p521/src/ecmult_gen_impl.h#L70-L92"
links:
  - type: "about"
    target: "IMP-ext-libsecp521r1"
  - type: "about"
    target: "COD-ext-libsecp521r1-field-safegcd"
  - type: "cites"
    target: "GRV-091117"
    note: "Source-level constant-time answer for both backends; cited lines only, no compilation."
  - type: "cites"
    target: "GRV-090441"
    note: "Source-level constant-time and aliasing answer for both backends."
  - type: "cites"
    target: "GRV-077761"
    note: "Source-level 21x25 answer claiming zero branches under Valgrind; no 9x58 compilation."
  - type: "cites"
    target: "GRV-115520"
    note: "Re-verification of source-level constant-time structure in both backends."
  - type: "cites"
    target: "GRV-081954"
    note: "Recorded the storage table lookups scan every entry and are alias-safe."
  - type: "cites"
    target: "GRV-073800"
    note: "Source-level branchless answer for all 17/9 words; no codegen."
  - type: "cites"
    target: "GRV-090079"
    note: "Covered GCC 13.3 x86-64/aarch64 and Apple clang 21 arm64 with only loop back-edges."
  - type: "cites"
    target: "GRV-143215"
    note: "Answered the -O2 question for GCC 14.2.0 x86-64 only."
  - type: "cites"
    target: "GRV-097569"
    note: "Compiled the 21x25 backend across 107 builds on 19 targets (0 flag branches); the 9x58 backend was not measured."
  - type: "cites"
    target: "FND-275867"
    note: "Same compiler, target and 9x58 backend on normalize and normalizes_to_zero; different functions."
  - type: "cites"
    target: "FND-273981"
    note: "sh-elf-gcc 13.2.0 on 9x58 normalizes_to_zero; different compiler and function."
follow_ups:
  - title: "Does clang-18 targeting msp430 lower the 9x58 p521_fe_storage_cmov mask to branches?"
    question: >-
      p521/src/field_9x58_impl.h:359-370 forms mask0 = (uint64_t)vflag +
      ~((uint64_t)0) and mask1 = ~mask0 from a volatile int vflag before a fixed
      9-word blend. With clang 18 (--target=msp430,
      -DUSE_FORCE_WIDEMUL_INT128_STRUCT) at -O1..-Os, does a wrapper calling
      p521_fe_storage_cmov compile the mask arithmetic to conditional branches,
      and how does the count compare with the 10 CMP.W JNE/JLO branches
      msp430-elf-gcc 9.3.1.11 emits?
    why: >-
      This record measures msp430-elf-gcc 9.3.1.11 only; clang's MSP430 backend
      is a different compiler family and already shows different lowering in
      FND-163830, FND-170289 and FND-171169 for other helpers.
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
  - title: "Does p521_ge_storage_cmov fold the flag mask into one or two computations on msp430 9x58?"
    question: >-
      p521/src/group_impl.h:858-861 p521_ge_storage_cmov calls
      p521_fe_storage_cmov twice for r->x and r->y with the same flag, and
      p521/src/ecmult_gen_impl.h:87 calls it inside the COMB_POINTS loop. At
      -O2 and -O3 with msp430-elf-gcc 9.3.1.11 and the 9x58 backend, does the
      inlined p521_ge_storage_cmov compute the volatile-flag mask once or twice,
      and how many conditional branches does the COMB_POINTS loop body carry in
      p521_ecmult_gen?
    why: >-
      This record measures one out-of-line p521_fe_storage_cmov call; it does
      not count the mask branches when the two calls are inlined into
      p521_ecmult_gen.
    targets: ["IMP-ext-libsecp521r1", "COD-ext-libsecp521r1-field-safegcd"]
    severity_guess: low
---

# msp430-elf-gcc 9.3.1 lowers 9x58 p521_fe_storage_cmov flag mask to ten branches

## What the text says

The README (`p521/README.md` L65-71) states constant-time secret paths for both Mersenne fields; the baseline carries `constant_time_claim: true`. `p521/src/field_9x58_impl.h` L359-370 defines `p521_fe_storage_cmov` as a volatile-flag mask blend (`mask0 = (uint64_t)vflag + ~((uint64_t)0)`, `mask1 = ~mask0`, then `(r->n[i] & mask0) | (a->n[i] & mask1)` for nine words) with no C branch on `flag`; the `VERIFY_CHECK` at L363 compiles out without VERIFY.

## The issue

`msp430-elf-gcc` 9.3.1.11 on the 9x58 backend compiles the 64-bit mask preparation into ten conditional branches before the word blend at -O1..-Os: `CMP.W #0, R10 { JNE .L2` on the volatile-reloaded flag (taken iff `vflag != 0`), `CMP.W #0, R15 { JNE .L3` on its sign word, and `JNE`/`JLO` borrow branches of the subtraction, each paired with `MOV.B #0/1` for the carry. The word blend is branchless; only the fixed loop edge remains.

## Does it matter

It deviates from the constant-time claim on this build option and target; results are identical. The 21x25 default on the same compiler is branchless except its fixed loop edge, and gcc-13 and clang-18 emit at most that edge. The only production caller is `p521_ge_storage_cmov` (`group_impl.h` L858-861), invoked inside the `p521_ecmult_gen` table loop (`ecmult_gen_impl.h` L87) with `index == abs` from the secret scalar comb digits (L82).

## What would fix it

Build the masks in explicit 16-bit words with `SUBC`/`BIT` as the 21x25 mask does, or document the forced 9x58 build as not constant-time here; add a disassembly check.

## Words I introduce

None.

---

## Detailed technical analysis

### Answer

The 9x58 `p521_fe_storage_cmov` is not branchless when compiled for 16-bit MSP430 by `msp430-elf-gcc` 9.3.1.11 with `-DUSE_FORCE_WIDEMUL_INT128_STRUCT`: the `uint64_t` mask construction from the volatile `int vflag` lowers to ten `CMP.W ... { JNE/JLO` branches at -O1..-Os (11 with the word-loop back-edge at -O1/-O2/-Os; 10 at -O3 where the loop unrolls). The 21x25 default build on the same compiler has only its fixed 17-word loop edge (none at -O3), and the x86-64 controls likewise.

- `-O2` sample (msp430g2553, 9x58): `MOV.W R14, 14(R1); MOV.W 14(R1), R10; MOV.W R10, R15; RRA.W R15` x15 `; MOV.W R10, R14; ADD.W #-1, R14; MOV.W R14, 10(R1); MOV.B #1, R9; CMP.W #0, R10 { JNE .L2; MOV.B #0, R9; ... MOV.B #1, R8; CMP.W #0, R15 { JNE .L3; ... CMP.W R14, @R1 { JLO .L4; ... CMP.W R4, R14 { JLO .L11;` then the branchless `.L12` word loop (`AND.W 10(R1), R11; ... BIS.W R6, R11; ... CMP.W 4(R1), R12 { JNE .L12`).
- Counts at -O1/-O2/-O3/-Os (`-mmcu=msp430g2553`): 11/11/10/11 for the 9x58 build, 1/1/0/1 for the 21x25 default; `-mmcu=msp430f5529 -mlarge` gives the same 11/11/10/11 and 1/1/0/1. `-E -dM` defines `SECP256K1_WIDEMUL_INT128 1` and `SECP256K1_INT128_STRUCT 1` with the force macro and only `SECP256K1_WIDEMUL_INT64 1` without it.
- Controls at -O1..-Os with the same probe: gcc-13 13.3.0 (x86-64) 1/1/0/1; clang-18 18.1.3 (x86-64) 1/0/0/1. Their single branch is the fixed word-loop back-edge.

### Reach

The only production call path is `p521/src/group_impl.h` L858-861: `p521_ge_storage_cmov` calls `p521_fe_storage_cmov` for `r->x` and `r->y` with the same `flag`. `p521_ge_storage_cmov` is called at `p521/src/ecmult_gen_impl.h` L87 inside the `for (index = 0; index < COMB_POINTS; ++index)` loop with `flag = (index == abs)`, where `abs = (bits ^ ((uint32_t)0 - sign)) & (COMB_POINTS - 1)` at L82 and the comb digits are recoded at L70-80 from the secret scalar. `p521/src/tests.c` L174 and L177 call it with literal 0 and 1. `p521_fe_storage_cmov` is defined directly in `field_9x58_impl.h` (declared at `field.h` L119) with no separate wrapper; the `VERIFY_CHECK(flag == 0 || flag == 1)` at L363 is a no-op without VERIFY (`src/util.h` L171).

### Prior records and difference

GRV-091117, GRV-090441, GRV-077761, GRV-115520, GRV-081954, GRV-073800 and GRV-145951 answer the constant-time and aliasing questions from source; GRV-143215, GRV-090079 and GRV-143330 cover x86-64/arm64 codegen; GRV-097569 compiled only the 21x25 backend. None compiled the 9x58 `p521_fe_storage_cmov` with a 16-bit compiler. FND-275867, FND-284163, FND-273981, FND-278871, FND-276724, FND-226025 and FND-260453 report the same compiler/target family on other 9x58 helpers; this record adds `p521_fe_storage_cmov`.

### Method

Compiled one one-wrapper translation unit (`wstor.c`) that includes unmodified `util.h` and `field_impl.h` with VERIFY off, with `-S -o -` at -O1, -O2, -O3 and -Os, once with `-DUSE_FORCE_WIDEMUL_INT128_STRUCT` and once without any force macro. Confirmed the macro set with `-E -dM`, counted conditional branch mnemonics in the wrapper body and read the branch operands. `git hash-object` matched every pinned blob listed above. Nothing upstream was compiled into an executable or run.
