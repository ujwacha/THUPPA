// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XMEM_TO_STREAM_KERNEL_H
#define XMEM_TO_STREAM_KERNEL_H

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
#include "xmem_to_stream_kernel_hw.h"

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
} XMem_to_stream_kernel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XMem_to_stream_kernel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XMem_to_stream_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XMem_to_stream_kernel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XMem_to_stream_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XMem_to_stream_kernel_ReadReg(BaseAddress, RegOffset) \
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
int XMem_to_stream_kernel_Initialize(XMem_to_stream_kernel *InstancePtr, UINTPTR BaseAddress);
XMem_to_stream_kernel_Config* XMem_to_stream_kernel_LookupConfig(UINTPTR BaseAddress);
#else
int XMem_to_stream_kernel_Initialize(XMem_to_stream_kernel *InstancePtr, u16 DeviceId);
XMem_to_stream_kernel_Config* XMem_to_stream_kernel_LookupConfig(u16 DeviceId);
#endif
int XMem_to_stream_kernel_CfgInitialize(XMem_to_stream_kernel *InstancePtr, XMem_to_stream_kernel_Config *ConfigPtr);
#else
int XMem_to_stream_kernel_Initialize(XMem_to_stream_kernel *InstancePtr, const char* InstanceName);
int XMem_to_stream_kernel_Release(XMem_to_stream_kernel *InstancePtr);
#endif

void XMem_to_stream_kernel_Start(XMem_to_stream_kernel *InstancePtr);
u32 XMem_to_stream_kernel_IsDone(XMem_to_stream_kernel *InstancePtr);
u32 XMem_to_stream_kernel_IsIdle(XMem_to_stream_kernel *InstancePtr);
u32 XMem_to_stream_kernel_IsReady(XMem_to_stream_kernel *InstancePtr);
void XMem_to_stream_kernel_Continue(XMem_to_stream_kernel *InstancePtr);
void XMem_to_stream_kernel_EnableAutoRestart(XMem_to_stream_kernel *InstancePtr);
void XMem_to_stream_kernel_DisableAutoRestart(XMem_to_stream_kernel *InstancePtr);

void XMem_to_stream_kernel_Set_mm(XMem_to_stream_kernel *InstancePtr, u64 Data);
u64 XMem_to_stream_kernel_Get_mm(XMem_to_stream_kernel *InstancePtr);

void XMem_to_stream_kernel_InterruptGlobalEnable(XMem_to_stream_kernel *InstancePtr);
void XMem_to_stream_kernel_InterruptGlobalDisable(XMem_to_stream_kernel *InstancePtr);
void XMem_to_stream_kernel_InterruptEnable(XMem_to_stream_kernel *InstancePtr, u32 Mask);
void XMem_to_stream_kernel_InterruptDisable(XMem_to_stream_kernel *InstancePtr, u32 Mask);
void XMem_to_stream_kernel_InterruptClear(XMem_to_stream_kernel *InstancePtr, u32 Mask);
u32 XMem_to_stream_kernel_InterruptGetEnabled(XMem_to_stream_kernel *InstancePtr);
u32 XMem_to_stream_kernel_InterruptGetStatus(XMem_to_stream_kernel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
