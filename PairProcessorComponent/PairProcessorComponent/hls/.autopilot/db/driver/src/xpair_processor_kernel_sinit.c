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
#include "xpair_processor_kernel.h"

extern XPair_processor_kernel_Config XPair_processor_kernel_ConfigTable[];

#ifdef SDT
XPair_processor_kernel_Config *XPair_processor_kernel_LookupConfig(UINTPTR BaseAddress) {
	XPair_processor_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XPair_processor_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XPair_processor_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XPair_processor_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XPair_processor_kernel_Initialize(XPair_processor_kernel *InstancePtr, UINTPTR BaseAddress) {
	XPair_processor_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XPair_processor_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XPair_processor_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XPair_processor_kernel_Config *XPair_processor_kernel_LookupConfig(u16 DeviceId) {
	XPair_processor_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XPAIR_PROCESSOR_KERNEL_NUM_INSTANCES; Index++) {
		if (XPair_processor_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XPair_processor_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XPair_processor_kernel_Initialize(XPair_processor_kernel *InstancePtr, u16 DeviceId) {
	XPair_processor_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XPair_processor_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XPair_processor_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

