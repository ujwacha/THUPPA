#include "hls_signal_handler.h"
#include <algorithm>
#include <cassert>
#include <fstream>
#include <iostream>
#include <list>
#include <map>
#include <vector>
#include "ap_fixed.h"
#include "ap_int.h"
#include "hls_directio.h"
#include "hls_stream.h"
using namespace std;

namespace hls::sim
{
  template<size_t n>
  struct Byte {
    unsigned char a[n];

    Byte()
    {
      for (size_t i = 0; i < n; ++i) {
        a[i] = 0;
      }
    }

    template<typename T>
    Byte<n>& operator= (const T &val)
    {
      std::memcpy(a, &val, n);
      return *this;
    }
  };

  struct SimException : public std::exception {
    const std::string msg;
    const size_t line;
    SimException(const std::string &msg, const size_t line)
      : msg(msg), line(line)
    {
    }
  };

  void errExit(const size_t line, const std::string &msg)
  {
    std::string s;
    s += "ERROR";
//  s += '(';
//  s += __FILE__;
//  s += ":";
//  s += std::to_string(line);
//  s += ')';
    s += ": ";
    s += msg;
    s += "\n";
    fputs(s.c_str(), stderr);
    exit(1);
  }
}


namespace hls::sim
{
  struct Buffer {
    char *first;
    Buffer(char *addr) : first(addr)
    {
    }
  };

  struct DBuffer : public Buffer {
    static const size_t total = 1<<10;
    size_t ufree;

    DBuffer(size_t usize) : Buffer(nullptr), ufree(total)
    {
      first = new char[usize*ufree];
    }

    ~DBuffer()
    {
      delete[] first;
    }
  };

  struct CStream {
    char *front;
    char *back;
    size_t num;
    size_t usize;
    std::list<Buffer*> bufs;
    bool dynamic;

    CStream() : front(nullptr), back(nullptr),
                num(0), usize(0), dynamic(true)
    {
    }

    ~CStream()
    {
      for (Buffer *p : bufs) {
        delete p;
      }
    }

    template<typename T>
    T* data()
    {
      return (T*)front;
    }

    template<typename T>
    void transfer(hls::stream<T> *param)
    {
      while (!empty()) {
        param->write(*(T*)nextRead());
      }
    }

    bool empty();
    char* nextRead();
    char* nextWrite();
  };

  bool CStream::empty()
  {
    return num == 0;
  }

  char* CStream::nextRead()
  {
    assert(num > 0);
    char *res = front;
    front += usize;
    if (dynamic) {
      if (++static_cast<DBuffer*>(bufs.front())->ufree == DBuffer::total) {
        if (bufs.size() > 1) {
          bufs.pop_front();
          front = bufs.front()->first;
        } else {
          front = back = bufs.front()->first;
        }
      }
    }
    --num;
    return res;
  }

  char* CStream::nextWrite()
  {
    if (dynamic) {
      if (static_cast<DBuffer*>(bufs.back())->ufree == 0) {
        bufs.push_back(new DBuffer(usize));
        back = bufs.back()->first;
      }
      --static_cast<DBuffer*>(bufs.back())->ufree;
    }
    char *res = back;
    back += usize;
    ++num;
    return res;
  }

  std::list<CStream> streams;
  std::map<char*, CStream*> prebuilt;

  CStream* createStream(size_t usize)
  {
    streams.emplace_front();
    CStream &s = streams.front();
    {
      s.dynamic = true;
      s.bufs.push_back(new DBuffer(usize));
      s.front = s.bufs.back()->first;
      s.back = s.front;
      s.num = 0;
      s.usize = usize;
    }
    return &s;
  }

  template<typename T>
  CStream* createStream(hls::stream<T> *param)
  {
    CStream *s = createStream(sizeof(T));
    {
      s->dynamic = true;
      while (!param->empty()) {
        T data = param->read();
        memcpy(s->nextWrite(), (char*)&data, sizeof(T));
      }
      prebuilt[s->front] = s;
    }
    return s;
  }

  template<typename T>
  CStream* createStream(T *param, size_t usize)
  {
    streams.emplace_front();
    CStream &s = streams.front();
    {
      s.dynamic = false;
      s.bufs.push_back(new Buffer((char*)param));
      s.front = s.back = s.bufs.back()->first;
      s.usize = usize;
      s.num = ~0UL;
    }
    prebuilt[s.front] = &s;
    return &s;
  }

  CStream* findStream(char *buf)
  {
    return prebuilt.at(buf);
  }
}
class AESL_RUNTIME_BC {
  public:
    AESL_RUNTIME_BC(const char* name) {
      file_token.open( name);
      if (!file_token.good()) {
        cout << "Failed to open tv file " << name << endl;
        exit (1);
      }
      file_token >> mName;//[[[runtime]]]
    }
    ~AESL_RUNTIME_BC() {
      file_token.close();
    }
    int read_size () {
      int size = 0;
      file_token >> mName;//[[transaction]]
      file_token >> mName;//transaction number
      file_token >> mName;//pop_size
      size = atoi(mName.c_str());
      file_token >> mName;//[[/transaction]]
      return size;
    }
  public:
    fstream file_token;
    string mName;
};
unsigned int ap_apatb_in_u32_00_cap_bc;
static AESL_RUNTIME_BC __xlx_in_u32_00_V_size_Reader("../tv/stream_size/stream_size_in_in_u32_00.dat");
unsigned int ap_apatb_in_u32_01_cap_bc;
static AESL_RUNTIME_BC __xlx_in_u32_01_V_size_Reader("../tv/stream_size/stream_size_in_in_u32_01.dat");
unsigned int ap_apatb_in_u32_02_cap_bc;
static AESL_RUNTIME_BC __xlx_in_u32_02_V_size_Reader("../tv/stream_size/stream_size_in_in_u32_02.dat");
unsigned int ap_apatb_out_u16_cap_bc;
static AESL_RUNTIME_BC __xlx_out_u16_V_size_Reader("../tv/stream_size/stream_size_out_out_u16.dat");
unsigned int ap_apatb_request_out_cap_bc;
static AESL_RUNTIME_BC __xlx_request_out_V_size_Reader("../tv/stream_size/stream_size_out_request_out.dat");
unsigned int ap_apatb_response_in_cap_bc;
static AESL_RUNTIME_BC __xlx_response_in_V_size_Reader("../tv/stream_size/stream_size_in_response_in.dat");
using hls::sim::Byte;
struct __cosim_s8__ { char data[8]; };
extern "C" void pair_processor_kernel(Byte<4>*, int*, int*, int*, short*, __cosim_s8__*, int*, long long);
extern "C" void apatb_pair_processor_kernel_hw(volatile void * __xlx_apatb_param_in_u32_00, volatile void * __xlx_apatb_param_in_u32_01, volatile void * __xlx_apatb_param_in_u32_02, volatile void * __xlx_apatb_param_out_u16, volatile void * __xlx_apatb_param_request_out, volatile void * __xlx_apatb_param_response_in, volatile void * __xlx_apatb_param_mm) {
using hls::sim::createStream;
  // Collect __xlx_mm__tmp_vec
std::vector<Byte<4>> __xlx_mm__tmp_vec;
for (size_t i = 0; i < 32; ++i){
__xlx_mm__tmp_vec.push_back(((Byte<4>*)__xlx_apatb_param_mm)[i]);
}
  int __xlx_size_param_mm = 32;
  int __xlx_offset_param_mm = 0;
  int __xlx_offset_byte_param_mm = 0*4;
auto* sin_u32_00 = createStream((hls::stream<int>*)__xlx_apatb_param_in_u32_00);
auto* sin_u32_01 = createStream((hls::stream<int>*)__xlx_apatb_param_in_u32_01);
auto* sin_u32_02 = createStream((hls::stream<int>*)__xlx_apatb_param_in_u32_02);
  //Create input buffer for out_u16
  ap_apatb_out_u16_cap_bc = __xlx_out_u16_V_size_Reader.read_size();
  short* __xlx_out_u16_input_buffer= new short[ap_apatb_out_u16_cap_bc];
auto* sout_u16 = createStream((hls::stream<short>*)__xlx_apatb_param_out_u16);
  //Create input buffer for request_out
  ap_apatb_request_out_cap_bc = __xlx_request_out_V_size_Reader.read_size();
  __cosim_s8__* __xlx_request_out_input_buffer= new __cosim_s8__[ap_apatb_request_out_cap_bc];
auto* srequest_out = createStream((hls::stream<__cosim_s8__>*)__xlx_apatb_param_request_out);
auto* sresponse_in = createStream((hls::stream<int>*)__xlx_apatb_param_response_in);
  // DUT call
  pair_processor_kernel(__xlx_mm__tmp_vec.data(), sin_u32_00->data<int>(), sin_u32_01->data<int>(), sin_u32_02->data<int>(), sout_u16->data<short>(), srequest_out->data<__cosim_s8__>(), sresponse_in->data<int>(), __xlx_offset_byte_param_mm);
// print __xlx_apatb_param_mm
for (size_t i = 0; i < __xlx_size_param_mm; ++i) {
((Byte<4>*)__xlx_apatb_param_mm)[i] = __xlx_mm__tmp_vec[__xlx_offset_param_mm+i];
}
sin_u32_00->transfer((hls::stream<int>*)__xlx_apatb_param_in_u32_00);
sin_u32_01->transfer((hls::stream<int>*)__xlx_apatb_param_in_u32_01);
sin_u32_02->transfer((hls::stream<int>*)__xlx_apatb_param_in_u32_02);
sout_u16->transfer((hls::stream<short>*)__xlx_apatb_param_out_u16);
srequest_out->transfer((hls::stream<__cosim_s8__>*)__xlx_apatb_param_request_out);
sresponse_in->transfer((hls::stream<int>*)__xlx_apatb_param_response_in);
}
