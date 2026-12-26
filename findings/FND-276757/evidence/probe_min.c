#include <stdint.h>
__attribute__((noinline)) uint64_t w1435_subb_min(uint64_t a, uint64_t b, uint64_t bin, uint64_t *bout) {
    uint64_t lo = (a & 0xffffffffULL) - (b & 0xffffffffULL) - bin;
    uint64_t hi = (a >> 32) - (b >> 32) - (lo >> 63);
    *bout = hi >> 63;
    return (lo & 0xffffffffULL) | (hi << 32);
}
