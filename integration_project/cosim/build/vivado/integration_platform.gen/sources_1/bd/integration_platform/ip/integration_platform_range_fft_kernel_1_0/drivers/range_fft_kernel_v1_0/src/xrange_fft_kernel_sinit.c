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
#include "xrange_fft_kernel.h"

extern XRange_fft_kernel_Config XRange_fft_kernel_ConfigTable[];

#ifdef SDT
XRange_fft_kernel_Config *XRange_fft_kernel_LookupConfig(UINTPTR BaseAddress) {
	XRange_fft_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XRange_fft_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XRange_fft_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XRange_fft_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XRange_fft_kernel_Initialize(XRange_fft_kernel *InstancePtr, UINTPTR BaseAddress) {
	XRange_fft_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XRange_fft_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XRange_fft_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XRange_fft_kernel_Config *XRange_fft_kernel_LookupConfig(u16 DeviceId) {
	XRange_fft_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XRANGE_FFT_KERNEL_NUM_INSTANCES; Index++) {
		if (XRange_fft_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XRange_fft_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XRange_fft_kernel_Initialize(XRange_fft_kernel *InstancePtr, u16 DeviceId) {
	XRange_fft_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XRange_fft_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XRange_fft_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

