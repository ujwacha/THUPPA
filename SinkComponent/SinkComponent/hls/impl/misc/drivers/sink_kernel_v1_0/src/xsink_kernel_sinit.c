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
#include "xsink_kernel.h"

extern XSink_kernel_Config XSink_kernel_ConfigTable[];

#ifdef SDT
XSink_kernel_Config *XSink_kernel_LookupConfig(UINTPTR BaseAddress) {
	XSink_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XSink_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XSink_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XSink_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XSink_kernel_Initialize(XSink_kernel *InstancePtr, UINTPTR BaseAddress) {
	XSink_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XSink_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XSink_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XSink_kernel_Config *XSink_kernel_LookupConfig(u16 DeviceId) {
	XSink_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XSINK_KERNEL_NUM_INSTANCES; Index++) {
		if (XSink_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XSink_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XSink_kernel_Initialize(XSink_kernel *InstancePtr, u16 DeviceId) {
	XSink_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XSink_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XSink_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

