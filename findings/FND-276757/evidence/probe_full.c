#include "util.h"
#include "field_impl.h"
#include "scalar_impl.h"

#define NI __attribute__((noinline))

NI void w1435_subb(uint64_t *d, uint64_t *b, uint64_t a, uint64_t bb, uint64_t bin) { p521_u64_subb(d, b, a, bb, bin); }
NI void w1435_addc(uint64_t *s, uint64_t *c, uint64_t a, uint64_t b, uint64_t cin) { p521_u64_addc(s, c, a, b, cin); }
NI void w1435_add3(uint64_t *s, uint64_t *c, uint64_t a, uint64_t b, uint64_t cc) { p521_u64_add3(s, c, a, b, cc); }
NI int w1435_is_zero(const p521_scalar *a) { return p521_scalar_is_zero(a); }
NI int w1435_is_one(const p521_scalar *a) { return p521_scalar_is_one(a); }
NI int w1435_is_even(const p521_scalar *a) { return p521_scalar_is_even(a); }
NI int w1435_is_high(const p521_scalar *a) { return p521_scalar_is_high(a); }
NI int w1435_eq(const p521_scalar *a, const p521_scalar *b) { return p521_scalar_eq(a, b); }
NI int w1435_cond_negate(p521_scalar *r, int flag) { return p521_scalar_cond_negate(r, flag); }
NI void w1435_negate(p521_scalar *r, const p521_scalar *a) { p521_scalar_negate(r, a); }
NI void w1435_cmov(p521_scalar *r, const p521_scalar *a, int flag) { p521_scalar_cmov(r, a, flag); }
NI void w1435_set_b66(p521_scalar *r, const unsigned char *bin, int *ov) { p521_scalar_set_b66(r, bin, ov); }
NI int w1435_set_b66_sk(p521_scalar *r, const unsigned char *bin) { return p521_scalar_set_b66_seckey(r, bin); }
NI void w1435_sc_add(p521_scalar *r, const p521_scalar *a, const p521_scalar *b) { p521_scalar_add(r, a, b); }
NI int w1435_fe_equal(const p521_fe *a, const p521_fe *b) { return p521_fe_equal(a, b); }
NI void w1435_fe_cmov(p521_fe *r, const p521_fe *a, int flag) { p521_fe_impl_cmov(r, a, flag); }
