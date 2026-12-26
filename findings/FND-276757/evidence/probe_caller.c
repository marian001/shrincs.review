#include "util.h"
#include "field_impl.h"
#include "scalar_impl.h"
__attribute__((noinline)) void w1435_caller_add(p521_scalar *r, const p521_scalar *a, const p521_scalar *b) { p521_scalar_add(r, a, b); }
__attribute__((noinline)) void w1435_caller_neg(p521_scalar *r, const p521_scalar *a) { p521_scalar_negate(r, a); }
__attribute__((noinline)) int w1435_caller_gte(const p521_scalar *a) { return p521_sc_gte_n(a->d); }
