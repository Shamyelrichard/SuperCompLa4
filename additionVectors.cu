#define N 1024

#include "functions.cpp"
#include "cuda_runtime.h"
#include "device_launch_parameters.h"
#include <iostream>
#include <cstdlib>

__global__ void add(float *a, float *b, float *c) {
    c[threadIdx.x] = a[threadIdx.x] + b[threadIdx.x];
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