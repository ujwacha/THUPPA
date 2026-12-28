// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XANGLE_FFT_KERNEL_H
#define XANGLE_FFT_KERNEL_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xangle_fft_kernel_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Control_BaseAddress;
} XAngle_fft_kernel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XAngle_fft_kernel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XAngle_fft_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XAngle_fft_kernel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XAngle_fft_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XAngle_fft_kernel_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XAngle_fft_kernel_Initialize(XAngle_fft_kernel *InstancePtr, UINTPTR BaseAddress);
XAngle_fft_kernel_Config* XAngle_fft_kernel_LookupConfig(UINTPTR BaseAddress);
#else
int XAngle_fft_kernel_Initialize(XAngle_fft_kernel *InstancePtr, u16 DeviceId);
XAngle_fft_kernel_Config* XAngle_fft_kernel_LookupConfig(u16 DeviceId);
#endif
int XAngle_fft_kernel_CfgInitialize(XAngle_fft_kernel *InstancePtr, XAngle_fft_kernel_Config *ConfigPtr);
#else
int XAngle_fft_kernel_Initialize(XAngle_fft_kernel *InstancePtr, const char* InstanceName);
int XAngle_fft_kernel_Release(XAngle_fft_kernel *InstancePtr);
#endif

void XAngle_fft_kernel_Start(XAngle_fft_kernel *InstancePtr);
u32 XAngle_fft_kernel_IsDone(XAngle_fft_kernel *InstancePtr);
u32 XAngle_fft_kernel_IsIdle(XAngle_fft_kernel *InstancePtr);
u32 XAngle_fft_kernel_IsReady(XAngle_fft_kernel *InstancePtr);
void XAngle_fft_kernel_Continue(XAngle_fft_kernel *InstancePtr);
void XAngle_fft_kernel_EnableAutoRestart(XAngle_fft_kernel *InstancePtr);
void XAngle_fft_kernel_DisableAutoRestart(XAngle_fft_kernel *InstancePtr);

void XAngle_fft_kernel_Set_mm(XAngle_fft_kernel *InstancePtr, u64 Data);
u64 XAngle_fft_kernel_Get_mm(XAngle_fft_kernel *InstancePtr);

void XAngle_fft_kernel_InterruptGlobalEnable(XAngle_fft_kernel *InstancePtr);
void XAngle_fft_kernel_InterruptGlobalDisable(XAngle_fft_kernel *InstancePtr);
void XAngle_fft_kernel_InterruptEnable(XAngle_fft_kernel *InstancePtr, u32 Mask);
void XAngle_fft_kernel_InterruptDisable(XAngle_fft_kernel *InstancePtr, u32 Mask);
void XAngle_fft_kernel_InterruptClear(XAngle_fft_kernel *InstancePtr, u32 Mask);
u32 XAngle_fft_kernel_InterruptGetEnabled(XAngle_fft_kernel *InstancePtr);
u32 XAngle_fft_kernel_InterruptGetStatus(XAngle_fft_kernel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
