#pragma once
#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

// Writes the exclusive end index of each batch into ends (count slots).
size_t plan_batches(const int64_t *weights, size_t count, int64_t capacity,
                    size_t *ends);

#ifdef __cplusplus
}
#endif
