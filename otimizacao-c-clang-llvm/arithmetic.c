#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

uint32_t calculate(uint32_t a, uint32_t b)
{
    uint32_t sum = a + b;
    uint32_t duplicate = a + b; /* Repeat the same addition. */
    uint32_t restored = (sum - b) + b; /* Cancel opposite operations. */
    uint32_t difference = restored - duplicate;
    return duplicate + a + difference;
}

int main(int argc, char *argv[])
{
    uint32_t a = argc > 1 ? (uint32_t)strtoul(argv[1], NULL, 10) : 10;
    uint32_t b = argc > 2 ? (uint32_t)strtoul(argv[2], NULL, 10) : 4;

    printf("Result: %" PRIu32 "\n", calculate(a, b));
    return 0;
}
