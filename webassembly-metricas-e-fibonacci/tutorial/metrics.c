#include <stdint.h>

double average(const int32_t* values, int length)
{
    int64_t sum = 0;
    for (int i = 0; i < length; ++i) {
        sum += values[i];
    }
    return (double)sum / length;
}

int32_t max_value(const int32_t* values, int length)
{
    int32_t maximum = values[0];
    for (int i = 1; i < length; ++i) {
        if (values[i] > maximum) {
            maximum = values[i];
        }
    }
    return maximum;
}

int32_t min_value(const int32_t* values, int length)
{
    int32_t minimum = values[0];
    for (int i = 1; i < length; ++i) {
        if (values[i] < minimum) {
            minimum = values[i];
        }
    }
    return minimum;
}

int count_greater_than(const int32_t* values, int length, int32_t threshold)
{
    int count = 0;
    for (int i = 0; i < length; ++i) {
        if (values[i] > threshold) {
            ++count;
        }
    }
    return count;
}

double value_range(const int32_t* values, int length)
{
    return (double)max_value(values, length) - min_value(values, length);
}
