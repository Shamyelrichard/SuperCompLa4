#include<stdio.h>
#include"cuda_runtime.h"
#include"device_launch_parameters.h"

__global__ void mykernel(void) {
    printf("Hello world from thread %d from block %d \n", threadIdx.x, blockIdx.x);
}

int main() {
    mykernel<<<1,1>>>();
    cudaDeviceSynchronize();
    printf("Hello mr kernel \n");
    return 0;
}