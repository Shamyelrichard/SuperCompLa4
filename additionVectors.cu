#define N 1024
#include "cuda_runtime.h"
#include "device_launch_parameters.h"
#include <iostream>
#include <cstdlib>

__global__ void add(float *a, float *b, float *c) {
    c[threadIdx.x] = a[threadIdx.x] + b[threadIdx.x];
}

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


int main(void) {
    float *a, *b, *c;
    int size = N * sizeof(float);

    // Allocate space
    cudaMallocManaged((void**)&a, size);
    cudaMallocManaged((void**)&b, size);
    cudaMallocManaged((void**)&c, size);

    random_floats(a, N);
    random_floats(b, N);

    add<<<1, N>>> (a, b, c);
    cudaDeviceSynchronize();
    std::cout << check_results(a, b, c, N) << "  :3\n";

    cudaFree(a);
    cudaFree(b);
    cudaFree(c);

    return 0;
}