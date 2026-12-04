#define N 4096
#define M 1024 // threads per block

#include "functions.cpp"
#include <iostream>
#include "cuda_runtime.h"
#include "device_launch_parameters.h"

__global__ void add(float* a, float* b, float* c) {
    int index = threadIdx.x + blockIdx.x * blockDim.x;
    c[index] = a[index] + b[index];
}

int main() {
    float* a; float* b; float* c;
    int size = N * sizeof(float);

    //Allocate space
    cudaMallocManaged((void**)&a, size);
    cudaMallocManaged((void**)&b, size);
    cudaMallocManaged((void**)&c, size);

    random_floats(a, N);
    random_floats(b, N);

    add<<<N / M, M>>> (a, b, c);
    cudaDeviceSynchronize();

    std::cout << check_results(a, b, c, N) << "  :3\n";

    cudaFree(a);
    cudaFree(b);
    cudaFree(c);

    return 0;
}