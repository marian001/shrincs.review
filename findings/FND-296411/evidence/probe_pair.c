#include "field.h"
#include "field_impl.h"
#include "scalar.h"
#include "scalar_impl.h"
__attribute__((noinline)) void f_sb66(p521_scalar *r, const unsigned char *bin, int *ov) { p521_scalar_set_b66(r, bin, ov); }
__attribute__((noinline)) int f_seck(p521_scalar *r, const unsigned char *bin) { return p521_scalar_set_b66_seckey(r, bin); }
