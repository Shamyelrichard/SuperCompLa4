#include<stdio.h>
#include"cuda_runtime.h"
#include"device_launch_parameters.h"

__global__ void add(float *a, float* b, float* c) {
    *c = *b + *a;
}

int main() {
    float *a, *b, *c;
    int size = sizeof(float);

    cudaMallocManaged((void**)&a, size);
    cudaMallocManaged((void**)&b, size);
    cudaMallocManaged((void**)&c, size);

    *a = 2; *b = 6;
    add <<<1, 1>>> (a, b, c);
    cudaDeviceSynchronize();

    printf("c = %f \n", *c);

    cudaFree(a);
    cudaFree(b);
    cudaFree(c);
    return 0;
}