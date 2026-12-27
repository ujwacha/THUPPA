// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XPAIR_PROCESSOR_KERNEL_H
#define XPAIR_PROCESSOR_KERNEL_H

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
#include "xpair_processor_kernel_hw.h"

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
} XPair_processor_kernel_Config;
#endif

typedef struct {
    u64 Control_BaseAddress;
    u32 IsReady;
} XPair_processor_kernel;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XPair_processor_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XPair_processor_kernel_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XPair_processor_kernel_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XPair_processor_kernel_ReadReg(BaseAddress, RegOffset) \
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
int XPair_processor_kernel_Initialize(XPair_processor_kernel *InstancePtr, UINTPTR BaseAddress);
XPair_processor_kernel_Config* XPair_processor_kernel_LookupConfig(UINTPTR BaseAddress);
#else
int XPair_processor_kernel_Initialize(XPair_processor_kernel *InstancePtr, u16 DeviceId);
XPair_processor_kernel_Config* XPair_processor_kernel_LookupConfig(u16 DeviceId);
#endif
int XPair_processor_kernel_CfgInitialize(XPair_processor_kernel *InstancePtr, XPair_processor_kernel_Config *ConfigPtr);
#else
int XPair_processor_kernel_Initialize(XPair_processor_kernel *InstancePtr, const char* InstanceName);
int XPair_processor_kernel_Release(XPair_processor_kernel *InstancePtr);
#endif

void XPair_processor_kernel_Start(XPair_processor_kernel *InstancePtr);
u32 XPair_processor_kernel_IsDone(XPair_processor_kernel *InstancePtr);
u32 XPair_processor_kernel_IsIdle(XPair_processor_kernel *InstancePtr);
u32 XPair_processor_kernel_IsReady(XPair_processor_kernel *InstancePtr);
void XPair_processor_kernel_Continue(XPair_processor_kernel *InstancePtr);
void XPair_processor_kernel_EnableAutoRestart(XPair_processor_kernel *InstancePtr);
void XPair_processor_kernel_DisableAutoRestart(XPair_processor_kernel *InstancePtr);

void XPair_processor_kernel_Set_mm(XPair_processor_kernel *InstancePtr, u64 Data);
u64 XPair_processor_kernel_Get_mm(XPair_processor_kernel *InstancePtr);

void XPair_processor_kernel_InterruptGlobalEnable(XPair_processor_kernel *InstancePtr);
void XPair_processor_kernel_InterruptGlobalDisable(XPair_processor_kernel *InstancePtr);
void XPair_processor_kernel_InterruptEnable(XPair_processor_kernel *InstancePtr, u32 Mask);
void XPair_processor_kernel_InterruptDisable(XPair_processor_kernel *InstancePtr, u32 Mask);
void XPair_processor_kernel_InterruptClear(XPair_processor_kernel *InstancePtr, u32 Mask);
u32 XPair_processor_kernel_InterruptGetEnabled(XPair_processor_kernel *InstancePtr);
u32 XPair_processor_kernel_InterruptGetStatus(XPair_processor_kernel *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
