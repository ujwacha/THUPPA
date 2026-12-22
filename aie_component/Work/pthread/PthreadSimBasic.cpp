// File: PthreadSimBasic.cpp
#include "adf/x86sim/x86simDummyStreamHelper.hpp"
#include "adf/x86sim/x86simSignalHandler.h"
namespace x86sim 
{
    void *createBasicSimulatorInstance();
    SignalHandler __handler__;
}

// Instantiate the simulator
static void *sim = x86sim::createBasicSimulatorInstance();
