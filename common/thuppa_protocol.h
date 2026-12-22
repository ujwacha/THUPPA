#ifndef THUPPA_PROTOCOL_H
#define THUPPA_PROTOCOL_H

#include <stdint.h>

/* -------------------------------------------------------------------------
 * Shared hardware/software constants for the THUPPA VEK280 integration.
 *
 * This header is intentionally plain C++ (no HLS or XRT dependencies) so the
 * same DDR layouts and stream encodings are used by:
 *   - thuppa_source (DDR -> AXIS producer)
 *   - thuppa_sink   (AXIS -> DDR capture)
 *   - AngleFFTComponent (request word unpacking)
 *   - host/thuppa_host.cpp (XRT application)
 * ---------------------------------------------------------------------- */
namespace thuppa {

constexpr uint32_t kRangeFftLen      = 2048u;
constexpr uint32_t kRangeBins        = 2048u;
constexpr uint32_t kRxChannels       = 128u;
constexpr uint32_t kCint16PerBeat    = 4u;
constexpr uint32_t kBeatsPerSegment  = kRangeFftLen / kCint16PerBeat; // 512
constexpr uint32_t kWordsPerSegment  = kRxChannels * kRangeFftLen;    // 262144
constexpr uint32_t kAngleFftLen      = 128u;
constexpr uint32_t kBeatsPerAngle    = kAngleFftLen / kCint16PerBeat; // 32
constexpr uint32_t kAngleBufferLen   = kRangeBins * kAngleFftLen;     // 262144
constexpr uint32_t kMaskWordsPerDir  = kRangeBins * 4u;               // 8192

// -------------------------------------------------------------------------
// valid_in work-item encoding (16-bit stream):
//   bit 15      : 0 = UP, 1 = DOWN
//   bits [10:0] : range-bin / angle-FFT index
//   0xFFFF      : end marker (forwarded to both UP and DOWN controllers)
// -------------------------------------------------------------------------
constexpr uint16_t kValidEnd = 0xFFFFu;

inline uint16_t valid_up(uint32_t bin) {
  return static_cast<uint16_t>(bin & 0x7FFu);
}

inline uint16_t valid_down(uint32_t bin) {
  return static_cast<uint16_t>(0x8000u | (bin & 0x7FFu));
}

// -------------------------------------------------------------------------
// request_in packed 32-bit work-word (one RequestIn per word):
//   bit 0        : down (0 = UP, 1 = DOWN)
//   bit 1        : end (1 = stop communicator, no response)
//   bit 2        : mask_or_values (1 = 4-word mask, 0 = 5 cint16 values)
//   bits [18:3]  : index (range bin, 16 bits)
//   bits [25:19] : position (centre angle sample, 0..127)
//   bits [31:26] : zero
// -------------------------------------------------------------------------
constexpr uint32_t kReqDownBit       = 0u;
constexpr uint32_t kReqEndBit        = 1u;
constexpr uint32_t kReqMaskOrValBit  = 2u;
constexpr uint32_t kReqIndexShift    = 3u;
constexpr uint32_t kReqIndexMask     = 0xFFFFu;
constexpr uint32_t kReqPositionShift = 19u;
constexpr uint32_t kReqPositionMask  = 0x7Fu;

inline uint32_t pack_request(bool down, bool end, bool mask_or_values,
                             uint32_t index, uint32_t position) {
  uint32_t word = 0u;
  if (down)
    word |= (1u << kReqDownBit);
  if (end)
    word |= (1u << kReqEndBit);
  if (mask_or_values)
    word |= (1u << kReqMaskOrValBit);
  word |= ((index & kReqIndexMask) << kReqIndexShift);
  word |= ((position & kReqPositionMask) << kReqPositionShift);
  return word;
}

// -------------------------------------------------------------------------
// thuppa_source DDR buffer layout (32-bit words):
//   [0 .. 3*kWordsPerSegment)            raw UP, CW, DOWN cint16 words
//   [kSrcValidOffset .. +4096)           valid_in work words (low 16 bits)
//   [kSrcRequestOffset .. +4096)         packed request words
// -------------------------------------------------------------------------
constexpr uint32_t kSrcRawUpOffset   = 0u;
constexpr uint32_t kSrcRawCwOffset   = kWordsPerSegment;
constexpr uint32_t kSrcRawDownOffset = 2u * kWordsPerSegment;
constexpr uint32_t kSrcValidOffset   = 3u * kWordsPerSegment;
constexpr uint32_t kMaxValidEntries  = 4096u;
constexpr uint32_t kSrcRequestOffset = kSrcValidOffset + kMaxValidEntries;
constexpr uint32_t kMaxRequestWords  = 4096u;
constexpr uint32_t kSourceWords      = kSrcRequestOffset + kMaxRequestWords;

// -------------------------------------------------------------------------
// thuppa_sink DDR buffer layout (32-bit words):
//   [0 .. 4*kWordsPerSegment)            range debug captures:
//                                        UP(primary), CW(primary), CW(dup),
//                                        DOWN(primary)
//   [kSinkResponseOffset .. +20480)      AngleFFT response_out words
// -------------------------------------------------------------------------
constexpr uint32_t kSinkRangeUpOffset   = 0u;
constexpr uint32_t kSinkRangeCw0Offset  = kWordsPerSegment;
constexpr uint32_t kSinkRangeCw1Offset  = 2u * kWordsPerSegment;
constexpr uint32_t kSinkRangeDownOffset = 3u * kWordsPerSegment;
constexpr uint32_t kSinkResponseOffset  = 4u * kWordsPerSegment;
constexpr uint32_t kMaxResponseWords    = 5u * kMaxRequestWords;
constexpr uint32_t kSinkWords           = kSinkResponseOffset + kMaxResponseWords;

// -------------------------------------------------------------------------
// AngleFFTComponent mm writeback layout (32-bit words):
//   buffer_up   : kAngleBufferLen   (cint16 packed real low / imag high)
//   buffer_down : kAngleBufferLen
//   mask_up     : kRangeBins * 4    (4 x 32-bit words per range bin)
//   mask_down   : kRangeBins * 4
// -------------------------------------------------------------------------
constexpr uint32_t kAngleWbBufferUpOffset   = 0u;
constexpr uint32_t kAngleWbBufferDownOffset = kAngleBufferLen;
constexpr uint32_t kAngleWbMaskUpOffset     =
    2u * kAngleBufferLen;
constexpr uint32_t kAngleWbMaskDownOffset   =
    2u * kAngleBufferLen + kMaskWordsPerDir;
constexpr uint32_t kAngleWritebackWords     =
    2u * kAngleBufferLen + 2u * kMaskWordsPerDir; // 540672

inline uint32_t pack_cint16(int16_t re, int16_t im) {
  return (static_cast<uint32_t>(static_cast<uint16_t>(im)) << 16) |
         static_cast<uint32_t>(static_cast<uint16_t>(re));
}

} // namespace thuppa

#endif /* THUPPA_PROTOCOL_H */
