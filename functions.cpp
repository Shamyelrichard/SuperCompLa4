#include <cstdlib>

// generating random floats from -1 to 1 [-1, 1]
void random_floats(float* a, size_t n) {
    for (int i = 0; i < n; ++i) {
        a[i] = 2 * std::rand() / RAND_MAX - 1;
    }
}

bool check_results(float*a, float* b, float* c, size_t n) {
    for (int i = 0; i < n; ++i) {
        if (a[i] + b[i] != c[i]) return false;
    }
    return true;
}