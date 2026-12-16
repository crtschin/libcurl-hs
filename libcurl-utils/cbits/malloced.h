#include <malloc.h>
#include <stddef.h>

static inline size_t malloced(void) {
  struct mallinfo2 m = mallinfo2();
  return m.uordblks + m.hblkhd;
}
