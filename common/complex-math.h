#ifndef COMPLEX_MATH_H
#define COMPLEX_MATH_H

#include <ap_axi_sdata.h>

/* AI Engine cint16 (adf/window/complexint.h, PL-kernel flavour):
 * two 16-bit halves, 4 bytes, no padding. */
struct cint16 {
  int16_t real;
  int16_t imag;

  cint16() = default;
  constexpr cint16(short r, short i) : real(r), imag(i) {}

  cint16(ap_uint<32> bits) {
    real = (short)bits.range(15, 0);  // low 16 = I
    imag = (short)bits.range(31, 16); // high 16 = Q
  }

  operator ap_uint<32>() const {
    ap_uint<32> bits = 0;
    bits.range(15, 0) = (ap_uint<16>)(ap_int<16>)real;
    bits.range(31, 16) = (ap_uint<16>)(ap_int<16>)imag;
    return bits;
  }
};

inline cint16 operator*(cint16 a, cint16 b) {
  cint16 r;
  r.real = (a.real * b.real - a.imag * b.imag) >> 15;
  r.imag = (a.real * b.imag + a.imag * b.real) >> 15;
  return r;
};

#endif /* COMPLEX_MATH_H */
