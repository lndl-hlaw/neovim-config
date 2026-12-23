// Forced-included (-include) only by clangd for .cu/.cuh files.
// clangd 18 ships clang 18, which targets CUDA <= 12.x; CUDA 13 removed some
// runtime symbols that clang's <<<...>>> lowering still refers to.
#pragma once
#ifdef __CUDA__
#include <cuda_runtime_api.h>
extern "C" {
unsigned __cudaPushCallConfiguration(dim3 gridDim, dim3 blockDim, size_t sharedMem = 0, void *stream = 0);
cudaError_t cudaConfigureCall(dim3 gridDim, dim3 blockDim, size_t sharedMem = 0, cudaStream_t stream = 0);
}
#endif
