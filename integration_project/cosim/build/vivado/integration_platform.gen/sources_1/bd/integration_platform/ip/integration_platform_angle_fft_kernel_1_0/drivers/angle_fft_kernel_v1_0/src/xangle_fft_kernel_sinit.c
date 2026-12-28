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
#include "xangle_fft_kernel.h"

extern XAngle_fft_kernel_Config XAngle_fft_kernel_ConfigTable[];

#ifdef SDT
XAngle_fft_kernel_Config *XAngle_fft_kernel_LookupConfig(UINTPTR BaseAddress) {
	XAngle_fft_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XAngle_fft_kernel_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XAngle_fft_kernel_ConfigTable[Index].Control_BaseAddress == BaseAddress) {
			ConfigPtr = &XAngle_fft_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XAngle_fft_kernel_Initialize(XAngle_fft_kernel *InstancePtr, UINTPTR BaseAddress) {
	XAngle_fft_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XAngle_fft_kernel_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XAngle_fft_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XAngle_fft_kernel_Config *XAngle_fft_kernel_LookupConfig(u16 DeviceId) {
	XAngle_fft_kernel_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XANGLE_FFT_KERNEL_NUM_INSTANCES; Index++) {
		if (XAngle_fft_kernel_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XAngle_fft_kernel_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XAngle_fft_kernel_Initialize(XAngle_fft_kernel *InstancePtr, u16 DeviceId) {
	XAngle_fft_kernel_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XAngle_fft_kernel_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XAngle_fft_kernel_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

