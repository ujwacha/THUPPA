// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XSINK_KERNEL_H
#define XSINK_KERNEL_H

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
#include "xsink_kernel_hw.h"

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
} XSink_kernel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XSink_kernel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XSink_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XSink_kernel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XSink_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XSink_kernel_ReadReg(BaseAddress, RegOffset) \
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
int XSink_kernel_Initialize(XSink_kernel *InstancePtr, UINTPTR BaseAddress);
XSink_kernel_Config* XSink_kernel_LookupConfig(UINTPTR BaseAddress);
#else
int XSink_kernel_Initialize(XSink_kernel *InstancePtr, u16 DeviceId);
XSink_kernel_Config* XSink_kernel_LookupConfig(u16 DeviceId);
#endif
int XSink_kernel_CfgInitialize(XSink_kernel *InstancePtr, XSink_kernel_Config *ConfigPtr);
#else
int XSink_kernel_Initialize(XSink_kernel *InstancePtr, const char* InstanceName);
int XSink_kernel_Release(XSink_kernel *InstancePtr);
#endif

void XSink_kernel_Start(XSink_kernel *InstancePtr);
u32 XSink_kernel_IsDone(XSink_kernel *InstancePtr);
u32 XSink_kernel_IsIdle(XSink_kernel *InstancePtr);
u32 XSink_kernel_IsReady(XSink_kernel *InstancePtr);
void XSink_kernel_Continue(XSink_kernel *InstancePtr);
void XSink_kernel_EnableAutoRestart(XSink_kernel *InstancePtr);
void XSink_kernel_DisableAutoRestart(XSink_kernel *InstancePtr);


void XSink_kernel_InterruptGlobalEnable(XSink_kernel *InstancePtr);
void XSink_kernel_InterruptGlobalDisable(XSink_kernel *InstancePtr);
void XSink_kernel_InterruptEnable(XSink_kernel *InstancePtr, u32 Mask);
void XSink_kernel_InterruptDisable(XSink_kernel *InstancePtr, u32 Mask);
void XSink_kernel_InterruptClear(XSink_kernel *InstancePtr, u32 Mask);
u32 XSink_kernel_InterruptGetEnabled(XSink_kernel *InstancePtr);
u32 XSink_kernel_InterruptGetStatus(XSink_kernel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
