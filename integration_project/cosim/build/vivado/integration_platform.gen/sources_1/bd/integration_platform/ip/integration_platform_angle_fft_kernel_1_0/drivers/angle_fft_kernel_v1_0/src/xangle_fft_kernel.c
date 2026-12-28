// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xangle_fft_kernel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XAngle_fft_kernel_CfgInitialize(XAngle_fft_kernel *InstancePtr, XAngle_fft_kernel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XAngle_fft_kernel_Start(XAngle_fft_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XAngle_fft_kernel_IsDone(XAngle_fft_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XAngle_fft_kernel_IsIdle(XAngle_fft_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XAngle_fft_kernel_IsReady(XAngle_fft_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XAngle_fft_kernel_Continue(XAngle_fft_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XAngle_fft_kernel_EnableAutoRestart(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XAngle_fft_kernel_DisableAutoRestart(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_AP_CTRL, 0);
}

void XAngle_fft_kernel_Set_mm(XAngle_fft_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_MM_DATA, (u32)(Data));
    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_MM_DATA + 4, (u32)(Data >> 32));
}

u64 XAngle_fft_kernel_Get_mm(XAngle_fft_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_MM_DATA);
    Data += (u64)XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_MM_DATA + 4) << 32;
    return Data;
}

void XAngle_fft_kernel_InterruptGlobalEnable(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_GIE, 1);
}

void XAngle_fft_kernel_InterruptGlobalDisable(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_GIE, 0);
}

void XAngle_fft_kernel_InterruptEnable(XAngle_fft_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_IER);
    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_IER, Register | Mask);
}

void XAngle_fft_kernel_InterruptDisable(XAngle_fft_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_IER);
    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_IER, Register & (~Mask));
}

void XAngle_fft_kernel_InterruptClear(XAngle_fft_kernel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XAngle_fft_kernel_WriteReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_ISR, Mask);
}

u32 XAngle_fft_kernel_InterruptGetEnabled(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_IER);
}

u32 XAngle_fft_kernel_InterruptGetStatus(XAngle_fft_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XAngle_fft_kernel_ReadReg(InstancePtr->Control_BaseAddress, XANGLE_FFT_KERNEL_CONTROL_ADDR_ISR);
}

