// kernel def: __global__ void vecAdd(float* A, float* B, float* C);

// launching kernel: vecAdd<<<#blocks, #threads>>>(parameters); - make sure threads is in 32 muiltiple for warp optimization, 
// # blocks should be enough for data to run once otherwise itll loop over


#include <stdio.h>

__global__ void hello() {
    printf("Hello from " + threadIdx.x + " @ block " + blockIdx.x + " \n"); // threadIdx.x -> thread id, blockIdx.x -> block id
}

int main() {
    hello<<<1, 32>>>(); // 32 threads, 1 block - 32 prints all from the same block
    return 0;
}

