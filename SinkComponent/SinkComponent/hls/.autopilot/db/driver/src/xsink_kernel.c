// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xsink_kernel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XSink_kernel_CfgInitialize(XSink_kernel *InstancePtr, XSink_kernel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XSink_kernel_Start(XSink_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XSink_kernel_IsDone(XSink_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XSink_kernel_IsIdle(XSink_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XSink_kernel_IsReady(XSink_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XSink_kernel_Continue(XSink_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XSink_kernel_EnableAutoRestart(XSink_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XSink_kernel_DisableAutoRestart(XSink_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_AP_CTRL, 0);
}

void XSink_kernel_InterruptGlobalEnable(XSink_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_GIE, 1);
}

void XSink_kernel_InterruptGlobalDisable(XSink_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_GIE, 0);
}

void XSink_kernel_InterruptEnable(XSink_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_IER);
    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_IER, Register | Mask);
}

void XSink_kernel_InterruptDisable(XSink_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_IER);
    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_IER, Register & (~Mask));
}

void XSink_kernel_InterruptClear(XSink_kernel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XSink_kernel_WriteReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_ISR, Mask);
}

u32 XSink_kernel_InterruptGetEnabled(XSink_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_IER);
}

u32 XSink_kernel_InterruptGetStatus(XSink_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XSink_kernel_ReadReg(InstancePtr->Control_BaseAddress, XSINK_KERNEL_CONTROL_ADDR_ISR);
}

