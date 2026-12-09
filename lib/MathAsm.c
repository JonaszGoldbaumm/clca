#include <immintrin.h>
#include <stdint.h>
#include <stdbool.h>

#if defined(_MSC_VER)
#define EXPORT __declspec(dllexport)
#else
#define EXPORT __attribute__((visibility("default")))
#endif

EXPORT bool get_rdrand(uint64_t *val){
    return _rdrand64_step(val) == 1;
}
EXPORT bool get_rdseed(uint64_t *val){
    return _rdseed64_step(val) == 1;
}