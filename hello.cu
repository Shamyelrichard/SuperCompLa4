#include <stdio.h>
#include "cuda_runtime.h"
#include "device_launch_parameters.h"

__global__ void mykernel(void) { }

int main() {
    mykernel<<<1,1>>>();
    printf("Hello World from Host");
    return 0;
} 