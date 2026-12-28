// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xmem_to_stream_kernel.h"

extern XMem_to_stream_kernel_Config XMem_to_stream_kernel_ConfigTable[];

#ifdef SDT
XMem_to_stream_kernel_Config *XMem_to_stream_kernel_LookupConfig(UINTPTR BaseAddress) {
	XMem_to_stream_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XMem_to_stream_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XMem_to_stream_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XMem_to_stream_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XMem_to_stream_kernel_Initialize(XMem_to_stream_kernel *InstancePtr, UINTPTR BaseAddress) {
	XMem_to_stream_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XMem_to_stream_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XMem_to_stream_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XMem_to_stream_kernel_Config *XMem_to_stream_kernel_LookupConfig(u16 DeviceId) {
	XMem_to_stream_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XMEM_TO_STREAM_KERNEL_NUM_INSTANCES; Index++) {
		if (XMem_to_stream_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XMem_to_stream_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XMem_to_stream_kernel_Initialize(XMem_to_stream_kernel *InstancePtr, u16 DeviceId) {
	XMem_to_stream_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XMem_to_stream_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XMem_to_stream_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

