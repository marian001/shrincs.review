#include <stdint.h>
__attribute__((noinline)) uint64_t w1435_hi_sub_borrow(uint64_t hi, uint64_t lo) { return hi - (lo >> 63); }
