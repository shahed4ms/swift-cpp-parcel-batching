#include "ParcelCore.h"

size_t plan_batches(const int64_t *weights, size_t count, int64_t capacity,
                    size_t *ends) {
    size_t batches = 0;
    int64_t remaining = capacity;
    for (size_t index = 0; index < count; ++index) {
        if (weights[index] > remaining) {
            ends[batches++] = index;
            remaining = capacity;
        }
        remaining -= weights[index];
    }
    if (count > 0) {
        ends[batches++] = count;
    }
    return batches;
}
