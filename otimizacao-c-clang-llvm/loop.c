#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

uint64_t sum_values(uint32_t limit)
{
    uint64_t sum = 0;

    for (uint32_t i = 0; i < limit; ++i) {
        uint32_t base = (i ^ (i >> 3)) & 255u;
        uint32_t duplicate = (i ^ (i >> 3)) & 255u;
        uint32_t adjusted = (base + 10u) - 10u;
        sum += adjusted + (duplicate - base);
    }

    return sum;
}

int main(int argc, char *argv[])
{
    uint32_t limit = argc > 1 ? (uint32_t)strtoul(argv[1], NULL, 10) : 1000000;

    printf("Sum: %" PRIu64 "\n", sum_values(limit));
    return 0;
}
