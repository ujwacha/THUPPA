# Cross-compile the THUPPA XRT host app with the PetaLinux 2026.1 SDK.
#
#   unset LD_LIBRARY_PATH
#   source /opt/petalinux/2026.1/environment-setup-cortexa72-cortexa53-amd-linux
#   make -C host

ifndef SDKTARGETSYSROOT
$(error SDKTARGETSYSROOT is not set; source the PetaLinux SDK environment first)
endif

CXX ?= aarch64-amd-linux-g++
XRT_INCDIR := $(SDKTARGETSYSROOT)/usr/include
XRT_LIBDIR := $(SDKTARGETSYSROOT)/usr/lib
TARGET := thuppa_host

CXXFLAGS ?= -O2 -g
CPPFLAGS += -I$(XRT_INCDIR) -I$(XRT_INCDIR)/xrt -I../common
LDLIBS += -L$(XRT_LIBDIR) -lxrt_coreutil -lxrt_core -lpthread -ldl

all: $(TARGET)

$(TARGET): thuppa_host.cpp ../common/thuppa_protocol.h
	$(CXX) $(CXXFLAGS) $(CPPFLAGS) $(LDFLAGS) thuppa_host.cpp $(LDLIBS) -o $@

clean:
	rm -f $(TARGET)

.PHONY: all clean
