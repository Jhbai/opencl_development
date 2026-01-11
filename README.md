# OpenCL
OpenCL 中間語言通常是 SPIR-V (Standard Portable Intermediate Representation)

OpenCL與CUDA不一樣的地方：沒有編譯 Device 的程式碼，LDFLAGS = -lOpenCL 只是讓 Machine Code 擁有一本「通訊錄」(OpenCL Loader)，讓他知道去哪裡找驅動程式。

真正的硬體編譯動作，是發生在你執行程式的那一瞬間，也就是所謂的 Runtime Compilation (JIT)
