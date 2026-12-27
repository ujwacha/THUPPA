// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xpair_processor_kernel.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XPair_processor_kernel_CfgInitialize(XPair_processor_kernel *InstancePtr, XPair_processor_kernel_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Control_BaseAddress = ConfigPtr->Control_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XPair_processor_kernel_Start(XPair_processor_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x01);
}

u32 XPair_processor_kernel_IsDone(XPair_processor_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 1) & 0x1;
}

u32 XPair_processor_kernel_IsIdle(XPair_processor_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL);
    return (Data >> 2) & 0x1;
}

u32 XPair_processor_kernel_IsReady(XPair_processor_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL);
    // check ap_start to see if the pcore is ready for next input
    return !(Data & 0x1);
}

void XPair_processor_kernel_Continue(XPair_processor_kernel *InstancePtr) {
    u32 Data;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL) & 0x80;
    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL, Data | 0x10);
}

void XPair_processor_kernel_EnableAutoRestart(XPair_processor_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL, 0x80);
}

void XPair_processor_kernel_DisableAutoRestart(XPair_processor_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_AP_CTRL, 0);
}

void XPair_processor_kernel_Set_mm(XPair_processor_kernel *InstancePtr, u64 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_MM_DATA, (u32)(Data));
    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_MM_DATA + 4, (u32)(Data >> 32));
}

u64 XPair_processor_kernel_Get_mm(XPair_processor_kernel *InstancePtr) {
    u64 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_MM_DATA);
    Data += (u64)XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_MM_DATA + 4) << 32;
    return Data;
}

void XPair_processor_kernel_InterruptGlobalEnable(XPair_processor_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_GIE, 1);
}

void XPair_processor_kernel_InterruptGlobalDisable(XPair_processor_kernel *InstancePtr) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_GIE, 0);
}

void XPair_processor_kernel_InterruptEnable(XPair_processor_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_IER);
    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_IER, Register | Mask);
}

void XPair_processor_kernel_InterruptDisable(XPair_processor_kernel *InstancePtr, u32 Mask) {
    u32 Register;

    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Register =  XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_IER);
    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_IER, Register & (~Mask));
}

void XPair_processor_kernel_InterruptClear(XPair_processor_kernel *InstancePtr, u32 Mask) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XPair_processor_kernel_WriteReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_ISR, Mask);
}

u32 XPair_processor_kernel_InterruptGetEnabled(XPair_processor_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_IER);
}

u32 XPair_processor_kernel_InterruptGetStatus(XPair_processor_kernel *InstancePtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    return XPair_processor_kernel_ReadReg(InstancePtr->Control_BaseAddress, XPAIR_PROCESSOR_KERNEL_CONTROL_ADDR_ISR);
}

