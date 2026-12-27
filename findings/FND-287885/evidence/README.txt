FND-287885 evidence — or1k-elf-gcc 13.2.0 lowers p521_scalar_cmov volatile flag mask to two secret branches

Source: rbitcoin-org/libsecp521r1 at commit 5576d1da62415864b2046e0e208ad63f89d95258
(PIN-EXT-ext-libsecp521r1). git hash-object:
  p521/src/scalar_impl.h 8278df4baf268279963cdadd4825db7f699ccb2d
  p521/src/scalar.h      164c97e260fc3186ec65b413963686a74d06971b
  src/util.h             3a8797debe09271ebc3a9519e16d6a8fba2d48c3
  p521/README.md         7a31248104e815790ffd60f8a6753c8530e94a42

Toolchains:
  or1k-elf-gcc (GCC 13.2.0-6ubuntu1 Debian 1.0.6) 13.2.0
  sh-elf-gcc (GCC 13.2.0-3ubuntu1 Debian 8ubuntu1) 13.2.0
  avr-gcc (GCC) 7.3.0
  msp430-elf-gcc (Mitto Systems Limited - msp430-gcc 9.3.1.11) 9.3.1
  gcc-13 (Ubuntu 13.3.0-6ubuntu2~24.04.2) 13.3.0
  Ubuntu clang version 18.1.3 (1ubuntu1)

Translation unit w1542_scal.c:
  #include "util.h"
  #include "scalar_impl.h"
  int wscmov(p521_scalar *r, const p521_scalar *a, int f) { p521_scalar_cmov(r, a, f); return 0; }

Commands (compile-only, -S, no VERIFY, no EXHAUSTIVE_TEST_ORDER):
  or1k-elf-gcc -O{1,2,3,s} -S -DUSE_FORCE_WIDEMUL_INT128_STRUCT \
    -I <p521/src> -I <src> -isystem <or1k stdint/string/stdlib shim> w1542_scal.c
  or1k-elf-gcc -O2 -S (no -D; default 21x25) ...
  sh-elf-gcc -m2a -O2 -S -DUSE_FORCE_WIDEMUL_INT128_STRUCT ...
  sh-elf-gcc -m4  -O2 -S -DUSE_FORCE_WIDEMUL_INT128_STRUCT ...
  avr-gcc -mmcu=atmega328p -O2 -S -DUSE_FORCE_WIDEMUL_INT128_STRUCT ...
  msp430-elf-gcc -mmcu=msp430g2553 -O2 -S -DUSE_FORCE_WIDEMUL_INT128_STRUCT ...
  gcc-13 -O2 -S ... (x86-64)
  clang-18 -O2 -S ... (x86_64)

wscmov conditional branches (l.bf/l.bnf for or1k; br/bf for others):
  or1k 9x58  -O1 3 (2 flag + 1 loop latch)
  or1k 9x58  -O2 3 (2 flag + 1 loop latch)
  or1k 9x58  -O3 2 (2 flag, loop unrolled)
  or1k 9x58  -Os 3 (2 flag + 1 loop latch)
  or1k default (21x25) -O2 3 (2 flag + 1 loop latch)
  msp430 -O2 11 (5 JNE + 5 JLO on flag + 1 JNE latch; matches FND-285566)
  avr -O2 1 breq (loop latch)
  sh-elf -m2a -O2 1 bf.s (loop latch, dt r7)
  sh-elf -m4  -O2 1 bf/s (loop latch, dt r7)
  gcc-13 -O2 1 jne (loop latch)
  clang-18 -O2 0

Files: w1542_scal.c, w1542_probe.c (multi-wrapper probe used for the field functions),
w1542_or1k_s9x58_O1.s, w1542_or1k_s9x58_O2.s, w1542_or1k_s9x58_O3.s, w1542_or1k_s9x58_Os.s,
w1542_or1k_def_O2.s, w1542_msp430_O2.s, w1542_avr_O2.s, w1542_sh2a_O2.s, w1542_sh4_O2.s,
w1542_gcc13_O2.s, w1542_clang18_O2.s, and shim-or1k/ (the bare-metal stdint.h, limits.h, stdio.h, stdlib.h, string.h shim headers passed with -isystem).
Static assembly inspection only; no upstream code was executed or simulated.
