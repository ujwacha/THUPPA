; ModuleID = '/home/light/MajorProject/TrapezoidAlgorithm/PairProcessorComponent/PairProcessorComponent/hls/.autopilot/db/a.g.ld.5.gdce.bc'
source_filename = "llvm-link"
target datalayout = "e-m:e-i64:64-i128:128-i256:256-i512:512-i1024:1024-i2048:2048-i4096:4096-n8:16:32:64-S128-v16:16-v24:32-v32:32-v48:64-v96:128-v192:256-v256:256-v512:512-v1024:1024"
target triple = "fpga64-xilinx-none"

%"class.hls::stream<ap_uint<16>>" = type { %"struct.ap_uint<16>" }
%"struct.ap_uint<16>" = type { %"struct.ap_int_base<16, false>" }
%"struct.ap_int_base<16, false>" = type { %"struct.ssdm_int<16, false>" }
%"struct.ssdm_int<16, false>" = type { i16 }
%"class.hls::stream<RequestIn>" = type { %struct.RequestIn }
%struct.RequestIn = type { %"struct.ap_uint<1>", %"struct.ap_uint<1>", %"struct.ap_uint<1>", %"struct.ap_uint<16>", %"struct.ap_uint<7>" }
%"struct.ap_uint<1>" = type { %"struct.ap_int_base<1, false>" }
%"struct.ap_int_base<1, false>" = type { %"struct.ssdm_int<1, false>" }
%"struct.ssdm_int<1, false>" = type { i1 }
%"struct.ap_uint<7>" = type { %"struct.ap_int_base<7, false>" }
%"struct.ap_int_base<7, false>" = type { %"struct.ssdm_int<7, false>" }
%"struct.ssdm_int<7, false>" = type { i7 }
%"class.hls::stream<ap_uint<32>>" = type { %"struct.ap_uint<32>" }
%"struct.ap_uint<32>" = type { %"struct.ap_int_base<32, false>" }
%"struct.ap_int_base<32, false>" = type { %"struct.ssdm_int<32, false>" }
%"struct.ssdm_int<32, false>" = type { i32 }

; Function Attrs: inaccessiblememonly nounwind willreturn
declare void @llvm.sideeffect() #0

; Function Attrs: inaccessiblemem_or_argmemonly noinline willreturn
define void @apatb_pair_processor_kernel_ir(%"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull align 4 dereferenceable(4) %in_u32_00, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull align 4 dereferenceable(4) %in_u32_01, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull align 4 dereferenceable(4) %in_u32_02, %"class.hls::stream<ap_uint<16>>"* noalias nocapture nonnull align 2 dereferenceable(2) %out_u16, %"class.hls::stream<RequestIn>"* noalias nocapture nonnull align 2 dereferenceable(8) %request_out, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull align 4 dereferenceable(4) %response_in, %"struct.ap_uint<32>"* noalias nocapture nonnull "maxi" %mm) local_unnamed_addr #1 {
entry:
  %in_u32_00_copy = alloca i32, align 512
  call void @llvm.sideeffect() #9 [ "stream_interface"(i32* %in_u32_00_copy, i32 0) ]
  %in_u32_01_copy = alloca i32, align 512
  call void @llvm.sideeffect() #9 [ "stream_interface"(i32* %in_u32_01_copy, i32 0) ]
  %in_u32_02_copy = alloca i32, align 512
  call void @llvm.sideeffect() #9 [ "stream_interface"(i32* %in_u32_02_copy, i32 0) ]
  %out_u16_copy = alloca i16, align 512
  call void @llvm.sideeffect() #10 [ "stream_interface"(i16* %out_u16_copy, i32 0) ]
  %request_out_copy = alloca %"class.hls::stream<RequestIn>", align 512
  call void @llvm.sideeffect() #11 [ "stream_interface"(%"class.hls::stream<RequestIn>"* %request_out_copy, i32 0) ]
  %response_in_copy = alloca i32, align 512
  call void @llvm.sideeffect() #9 [ "stream_interface"(i32* %response_in_copy, i32 0) ]
  %0 = bitcast %"struct.ap_uint<32>"* %mm to [32 x %"struct.ap_uint<32>"]*
  %mm_copy = alloca [32 x i32], align 512
  call fastcc void @copy_in(%"class.hls::stream<ap_uint<32>>"* nonnull %in_u32_00, i32* nonnull align 512 %in_u32_00_copy, %"class.hls::stream<ap_uint<32>>"* nonnull %in_u32_01, i32* nonnull align 512 %in_u32_01_copy, %"class.hls::stream<ap_uint<32>>"* nonnull %in_u32_02, i32* nonnull align 512 %in_u32_02_copy, %"class.hls::stream<ap_uint<16>>"* nonnull %out_u16, i16* nonnull align 512 %out_u16_copy, %"class.hls::stream<RequestIn>"* nonnull %request_out, %"class.hls::stream<RequestIn>"* nonnull align 512 %request_out_copy, %"class.hls::stream<ap_uint<32>>"* nonnull %response_in, i32* nonnull align 512 %response_in_copy, [32 x %"struct.ap_uint<32>"]* nonnull %0, [32 x i32]* nonnull align 512 %mm_copy)
  call void @apatb_pair_processor_kernel_hw(i32* %in_u32_00_copy, i32* %in_u32_01_copy, i32* %in_u32_02_copy, i16* %out_u16_copy, %"class.hls::stream<RequestIn>"* %request_out_copy, i32* %response_in_copy, [32 x i32]* %mm_copy)
  call void @copy_back(%"class.hls::stream<ap_uint<32>>"* %in_u32_00, i32* %in_u32_00_copy, %"class.hls::stream<ap_uint<32>>"* %in_u32_01, i32* %in_u32_01_copy, %"class.hls::stream<ap_uint<32>>"* %in_u32_02, i32* %in_u32_02_copy, %"class.hls::stream<ap_uint<16>>"* %out_u16, i16* %out_u16_copy, %"class.hls::stream<RequestIn>"* %request_out, %"class.hls::stream<RequestIn>"* %request_out_copy, %"class.hls::stream<ap_uint<32>>"* %response_in, i32* %response_in_copy, [32 x %"struct.ap_uint<32>"]* %0, [32 x i32]* %mm_copy)
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_in(%"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="0", i32* noalias nocapture align 512 "unpacked"="1.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="2", i32* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="4", i32* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_uint<16>>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<RequestIn>"* noalias "unpacked"="8", %"class.hls::stream<RequestIn>"* noalias align 512 "unpacked"="9", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="10", i32* noalias nocapture align 512 "unpacked"="11.0", [32 x %"struct.ap_uint<32>"]* noalias readonly "unpacked"="12", [32 x i32]* noalias nocapture align 512 "unpacked"="13.0") unnamed_addr #2 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>.128"(i32* align 512 %1, %"class.hls::stream<ap_uint<32>>"* %0)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>.128"(i32* align 512 %3, %"class.hls::stream<ap_uint<32>>"* %2)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>.128"(i32* align 512 %5, %"class.hls::stream<ap_uint<32>>"* %4)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<16>>"(i16* align 512 %7, %"class.hls::stream<ap_uint<16>>"* %6)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* align 512 %9, %"class.hls::stream<RequestIn>"* %8)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>.128"(i32* align 512 %11, %"class.hls::stream<ap_uint<32>>"* %10)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_uint<32>"([32 x i32]* align 512 %13, [32 x %"struct.ap_uint<32>"]* %12)
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<16>>"(i16* noalias nocapture align 512 "unpacked"="0.0" %dst, %"class.hls::stream<ap_uint<16>>"* noalias "unpacked"="1" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_uint<16>>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<16>>"(i16* align 512 %dst, %"class.hls::stream<ap_uint<16>>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<16>>"(i16* noalias nocapture align 512 "unpacked"="0.0", %"class.hls::stream<ap_uint<16>>"* noalias nocapture "unpacked"="1") unnamed_addr #4 {
entry:
  %2 = alloca %"class.hls::stream<ap_uint<16>>"
  %3 = alloca i16
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<ap_uint<16>>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_2(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<ap_uint<16>>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<ap_uint<16>>"* %1 to i8*
  call void @fpga_fifo_pop_2(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<ap_uint<16>>", %"class.hls::stream<ap_uint<16>>"* %2
  %.evi = extractvalue %"class.hls::stream<ap_uint<16>>" %8, 0, 0, 0, 0
  store i16 %.evi, i16* %3
  %9 = bitcast i16* %3 to i8*
  %10 = bitcast i16* %0 to i8*
  call void @fpga_fifo_push_2(i8* %9, i8* %10)
  br label %empty, !llvm.loop !6

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* noalias align 512 %dst, %"class.hls::stream<RequestIn>"* noalias %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"class.hls::stream<RequestIn>"* %dst, null
  %1 = icmp eq %"class.hls::stream<RequestIn>"* %src, null
  %2 = or i1 %0, %1
  br i1 %2, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* nonnull align 512 %dst, %"class.hls::stream<RequestIn>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* noalias nocapture align 512, %"class.hls::stream<RequestIn>"* noalias nocapture) unnamed_addr #4 {
entry:
  %2 = alloca %"class.hls::stream<RequestIn>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %3 = bitcast %"class.hls::stream<RequestIn>"* %1 to i8*
  %4 = call i1 @fpga_fifo_not_empty_8(i8* %3)
  br i1 %4, label %push, label %ret

push:                                             ; preds = %empty
  %5 = bitcast %"class.hls::stream<RequestIn>"* %2 to i8*
  %6 = bitcast %"class.hls::stream<RequestIn>"* %1 to i8*
  call void @fpga_fifo_pop_8(i8* %5, i8* %6)
  %7 = load volatile %"class.hls::stream<RequestIn>", %"class.hls::stream<RequestIn>"* %2
  %8 = bitcast %"class.hls::stream<RequestIn>"* %2 to i8*
  %9 = bitcast %"class.hls::stream<RequestIn>"* %0 to i8*
  call void @fpga_fifo_push_8(i8* %8, i8* %9)
  br label %empty, !llvm.loop !8

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32struct.ap_uint<32>"([32 x i32]* noalias nocapture align 512 "unpacked"="0.0" %dst, [32 x %"struct.ap_uint<32>"]* noalias readonly "unpacked"="1" %src) unnamed_addr #5 {
entry:
  %0 = icmp eq [32 x %"struct.ap_uint<32>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32struct.ap_uint<32>"([32 x i32]* %dst, [32 x %"struct.ap_uint<32>"]* nonnull %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32struct.ap_uint<32>"([32 x i32]* nocapture "unpacked"="0.0" %dst, [32 x %"struct.ap_uint<32>"]* readonly "unpacked"="1" %src, i64 "unpacked"="2" %num) local_unnamed_addr #6 {
entry:
  %0 = icmp eq [32 x %"struct.ap_uint<32>"]* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [32 x %"struct.ap_uint<32>"], [32 x %"struct.ap_uint<32>"]* %src, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %dst.addr.0.0.06 = getelementptr [32 x i32], [32 x i32]* %dst, i64 0, i64 %for.loop.idx2
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_out(%"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="0", i32* noalias nocapture align 512 "unpacked"="1.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="2", i32* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="4", i32* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_uint<16>>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<RequestIn>"* noalias "unpacked"="8", %"class.hls::stream<RequestIn>"* noalias align 512 "unpacked"="9", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="10", i32* noalias nocapture align 512 "unpacked"="11.0", [32 x %"struct.ap_uint<32>"]* noalias "unpacked"="12", [32 x i32]* noalias nocapture readonly align 512 "unpacked"="13.0") unnamed_addr #7 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %0, i32* align 512 %1)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %2, i32* align 512 %3)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %4, i32* align 512 %5)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<16>>.152"(%"class.hls::stream<ap_uint<16>>"* %6, i16* align 512 %7)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* %8, %"class.hls::stream<RequestIn>"* align 512 %9)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %10, i32* align 512 %11)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_uint<32>.118"([32 x %"struct.ap_uint<32>"]* %12, [32 x i32]* align 512 %13)
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define internal fastcc void @"onebyonecpy_hls.p0a32struct.ap_uint<32>.118"([32 x %"struct.ap_uint<32>"]* noalias "unpacked"="0" %dst, [32 x i32]* noalias nocapture readonly align 512 "unpacked"="1.0" %src) unnamed_addr #5 {
entry:
  %0 = icmp eq [32 x %"struct.ap_uint<32>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call void @"arraycpy_hls.p0a32struct.ap_uint<32>.121"([32 x %"struct.ap_uint<32>"]* nonnull %dst, [32 x i32]* %src, i64 32)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline norecurse willreturn
define void @"arraycpy_hls.p0a32struct.ap_uint<32>.121"([32 x %"struct.ap_uint<32>"]* "unpacked"="0" %dst, [32 x i32]* nocapture readonly "unpacked"="1.0" %src, i64 "unpacked"="2" %num) local_unnamed_addr #6 {
entry:
  %0 = icmp eq [32 x %"struct.ap_uint<32>"]* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  %for.loop.cond1 = icmp sgt i64 %num, 0
  br i1 %for.loop.cond1, label %for.loop.lr.ph, label %copy.split

for.loop.lr.ph:                                   ; preds = %copy
  br label %for.loop

for.loop:                                         ; preds = %for.loop, %for.loop.lr.ph
  %for.loop.idx2 = phi i64 [ 0, %for.loop.lr.ph ], [ %for.loop.idx.next, %for.loop ]
  %src.addr.0.0.05 = getelementptr [32 x i32], [32 x i32]* %src, i64 0, i64 %for.loop.idx2
  %dst.addr.0.0.06 = getelementptr [32 x %"struct.ap_uint<32>"], [32 x %"struct.ap_uint<32>"]* %dst, i64 0, i64 %for.loop.idx2, i32 0, i32 0, i32 0
  %1 = load i32, i32* %src.addr.0.0.05, align 4
  store i32 %1, i32* %dst.addr.0.0.06, align 4
  %for.loop.idx.next = add nuw nsw i64 %for.loop.idx2, 1
  %exitcond = icmp ne i64 %for.loop.idx.next, %num
  br i1 %exitcond, label %for.loop, label %copy.split

copy.split:                                       ; preds = %for.loop, %copy
  br label %ret

ret:                                              ; preds = %copy.split, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>.128"(i32* noalias nocapture align 512 "unpacked"="0.0" %dst, %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="1" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_uint<32>>"* %src, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<32>>.131"(i32* align 512 %dst, %"class.hls::stream<ap_uint<32>>"* nonnull %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<32>>.131"(i32* noalias nocapture align 512 "unpacked"="0.0", %"class.hls::stream<ap_uint<32>>"* noalias nocapture "unpacked"="1") unnamed_addr #4 {
entry:
  %2 = alloca %"class.hls::stream<ap_uint<32>>"
  %3 = alloca i32
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast %"class.hls::stream<ap_uint<32>>"* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast %"class.hls::stream<ap_uint<32>>"* %2 to i8*
  %7 = bitcast %"class.hls::stream<ap_uint<32>>"* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile %"class.hls::stream<ap_uint<32>>", %"class.hls::stream<ap_uint<32>>"* %2
  %.evi = extractvalue %"class.hls::stream<ap_uint<32>>" %8, 0, 0, 0, 0
  store i32 %.evi, i32* %3
  %9 = bitcast i32* %3 to i8*
  %10 = bitcast i32* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !9

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="0" %dst, i32* noalias nocapture align 512 "unpacked"="1.0" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_uint<32>>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<32>>.138"(%"class.hls::stream<ap_uint<32>>"* nonnull %dst, i32* align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<32>>.138"(%"class.hls::stream<ap_uint<32>>"* noalias nocapture "unpacked"="0", i32* noalias nocapture align 512 "unpacked"="1.0") unnamed_addr #4 {
entry:
  %2 = alloca i32
  %3 = alloca %"class.hls::stream<ap_uint<32>>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i32* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_4(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i32* %2 to i8*
  %7 = bitcast i32* %1 to i8*
  call void @fpga_fifo_pop_4(i8* %6, i8* %7)
  %8 = load volatile i32, i32* %2
  %.ivi = insertvalue %"class.hls::stream<ap_uint<32>>" undef, i32 %8, 0, 0, 0, 0
  store %"class.hls::stream<ap_uint<32>>" %.ivi, %"class.hls::stream<ap_uint<32>>"* %3
  %9 = bitcast %"class.hls::stream<ap_uint<32>>"* %3 to i8*
  %10 = bitcast %"class.hls::stream<ap_uint<32>>"* %0 to i8*
  call void @fpga_fifo_push_4(i8* %9, i8* %10)
  br label %empty, !llvm.loop !10

ret:                                              ; preds = %empty
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<16>>.152"(%"class.hls::stream<ap_uint<16>>"* noalias "unpacked"="0" %dst, i16* noalias nocapture align 512 "unpacked"="1.0" %src) unnamed_addr #3 {
entry:
  %0 = icmp eq %"class.hls::stream<ap_uint<16>>"* %dst, null
  br i1 %0, label %ret, label %copy

copy:                                             ; preds = %entry
  call fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<16>>.155"(%"class.hls::stream<ap_uint<16>>"* nonnull %dst, i16* align 512 %src)
  br label %ret

ret:                                              ; preds = %copy, %entry
  ret void
}

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @"streamcpy_hls.p0class.hls::stream<ap_uint<16>>.155"(%"class.hls::stream<ap_uint<16>>"* noalias nocapture "unpacked"="0", i16* noalias nocapture align 512 "unpacked"="1.0") unnamed_addr #4 {
entry:
  %2 = alloca i16
  %3 = alloca %"class.hls::stream<ap_uint<16>>"
  br label %empty

empty:                                            ; preds = %push, %entry
  %4 = bitcast i16* %1 to i8*
  %5 = call i1 @fpga_fifo_not_empty_2(i8* %4)
  br i1 %5, label %push, label %ret

push:                                             ; preds = %empty
  %6 = bitcast i16* %2 to i8*
  %7 = bitcast i16* %1 to i8*
  call void @fpga_fifo_pop_2(i8* %6, i8* %7)
  %8 = load volatile i16, i16* %2
  %.ivi = insertvalue %"class.hls::stream<ap_uint<16>>" undef, i16 %8, 0, 0, 0, 0
  store %"class.hls::stream<ap_uint<16>>" %.ivi, %"class.hls::stream<ap_uint<16>>"* %3
  %9 = bitcast %"class.hls::stream<ap_uint<16>>"* %3 to i8*
  %10 = bitcast %"class.hls::stream<ap_uint<16>>"* %0 to i8*
  call void @fpga_fifo_push_2(i8* %9, i8* %10)
  br label %empty, !llvm.loop !11

ret:                                              ; preds = %empty
  ret void
}

declare i8* @malloc(i64)

declare void @free(i8*)

declare void @apatb_pair_processor_kernel_hw(i32* %in_u32_00, i32* %in_u32_01, i32* %in_u32_02, i16* %out_u16, %"class.hls::stream<RequestIn>"* %request_out, i32* %response_in, [32 x i32]* %mm)

; Function Attrs: argmemonly noinline willreturn
define internal fastcc void @copy_back(%"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="0", i32* noalias nocapture align 512 "unpacked"="1.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="2", i32* noalias nocapture align 512 "unpacked"="3.0", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="4", i32* noalias nocapture align 512 "unpacked"="5.0", %"class.hls::stream<ap_uint<16>>"* noalias "unpacked"="6", i16* noalias nocapture align 512 "unpacked"="7.0", %"class.hls::stream<RequestIn>"* noalias "unpacked"="8", %"class.hls::stream<RequestIn>"* noalias align 512 "unpacked"="9", %"class.hls::stream<ap_uint<32>>"* noalias "unpacked"="10", i32* noalias nocapture align 512 "unpacked"="11.0", [32 x %"struct.ap_uint<32>"]* noalias "unpacked"="12", [32 x i32]* noalias nocapture readonly align 512 "unpacked"="13.0") unnamed_addr #7 {
entry:
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %0, i32* align 512 %1)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %2, i32* align 512 %3)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %4, i32* align 512 %5)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<16>>.152"(%"class.hls::stream<ap_uint<16>>"* %6, i16* align 512 %7)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<RequestIn>"(%"class.hls::stream<RequestIn>"* %8, %"class.hls::stream<RequestIn>"* align 512 %9)
  call fastcc void @"onebyonecpy_hls.p0class.hls::stream<ap_uint<32>>"(%"class.hls::stream<ap_uint<32>>"* %10, i32* align 512 %11)
  call fastcc void @"onebyonecpy_hls.p0a32struct.ap_uint<32>.118"([32 x %"struct.ap_uint<32>"]* %12, [32 x i32]* align 512 %13)
  ret void
}

declare void @pair_processor_kernel_hw_stub(%"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull, %"class.hls::stream<ap_uint<16>>"* noalias nocapture nonnull, %"class.hls::stream<RequestIn>"* noalias nocapture nonnull, %"class.hls::stream<ap_uint<32>>"* noalias nocapture nonnull, %"struct.ap_uint<32>"* noalias nocapture nonnull)

define void @pair_processor_kernel_hw_stub_wrapper(i32* %in_u32_00, i32* %in_u32_01, i32* %in_u32_02, i16* %out_u16, %"class.hls::stream<RequestIn>"* %request_out, i32* %response_in, [32 x i32]* %mm) #8 {
entry:
  %0 = call i8* @malloc(i64 4)
  %1 = bitcast i8* %0 to %"class.hls::stream<ap_uint<32>>"*
  %2 = call i8* @malloc(i64 4)
  %3 = bitcast i8* %2 to %"class.hls::stream<ap_uint<32>>"*
  %4 = call i8* @malloc(i64 4)
  %5 = bitcast i8* %4 to %"class.hls::stream<ap_uint<32>>"*
  %6 = call i8* @malloc(i64 2)
  %7 = bitcast i8* %6 to %"class.hls::stream<ap_uint<16>>"*
  %8 = call i8* @malloc(i64 4)
  %9 = bitcast i8* %8 to %"class.hls::stream<ap_uint<32>>"*
  %10 = call i8* @malloc(i64 128)
  %11 = bitcast i8* %10 to [32 x %"struct.ap_uint<32>"]*
  call void @copy_out(%"class.hls::stream<ap_uint<32>>"* %1, i32* %in_u32_00, %"class.hls::stream<ap_uint<32>>"* %3, i32* %in_u32_01, %"class.hls::stream<ap_uint<32>>"* %5, i32* %in_u32_02, %"class.hls::stream<ap_uint<16>>"* %7, i16* %out_u16, %"class.hls::stream<RequestIn>"* null, %"class.hls::stream<RequestIn>"* %request_out, %"class.hls::stream<ap_uint<32>>"* %9, i32* %response_in, [32 x %"struct.ap_uint<32>"]* %11, [32 x i32]* %mm)
  %12 = bitcast [32 x %"struct.ap_uint<32>"]* %11 to %"struct.ap_uint<32>"*
  call void @pair_processor_kernel_hw_stub(%"class.hls::stream<ap_uint<32>>"* %1, %"class.hls::stream<ap_uint<32>>"* %3, %"class.hls::stream<ap_uint<32>>"* %5, %"class.hls::stream<ap_uint<16>>"* %7, %"class.hls::stream<RequestIn>"* %request_out, %"class.hls::stream<ap_uint<32>>"* %9, %"struct.ap_uint<32>"* %12)
  call void @copy_in(%"class.hls::stream<ap_uint<32>>"* %1, i32* %in_u32_00, %"class.hls::stream<ap_uint<32>>"* %3, i32* %in_u32_01, %"class.hls::stream<ap_uint<32>>"* %5, i32* %in_u32_02, %"class.hls::stream<ap_uint<16>>"* %7, i16* %out_u16, %"class.hls::stream<RequestIn>"* null, %"class.hls::stream<RequestIn>"* %request_out, %"class.hls::stream<ap_uint<32>>"* %9, i32* %response_in, [32 x %"struct.ap_uint<32>"]* %11, [32 x i32]* %mm)
  call void @free(i8* %0)
  call void @free(i8* %2)
  call void @free(i8* %4)
  call void @free(i8* %6)
  call void @free(i8* %8)
  call void @free(i8* %10)
  ret void
}

declare i1 @fpga_fifo_not_empty_4(i8*)

declare i1 @fpga_fifo_not_empty_2(i8*)

declare i1 @fpga_fifo_not_empty_8(i8*)

declare void @fpga_fifo_pop_4(i8*, i8*)

declare void @fpga_fifo_pop_2(i8*, i8*)

declare void @fpga_fifo_pop_8(i8*, i8*)

declare void @fpga_fifo_push_4(i8*, i8*)

declare void @fpga_fifo_push_2(i8*, i8*)

declare void @fpga_fifo_push_8(i8*, i8*)

attributes #0 = { inaccessiblememonly nounwind willreturn }
attributes #1 = { inaccessiblemem_or_argmemonly noinline willreturn "fpga.wrapper.func"="wrapper" }
attributes #2 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyin" }
attributes #3 = { argmemonly noinline willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #4 = { argmemonly noinline willreturn "fpga.wrapper.func"="streamcpy_hls" }
attributes #5 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="onebyonecpy_hls" }
attributes #6 = { argmemonly noinline norecurse willreturn "fpga.wrapper.func"="arraycpy_hls" }
attributes #7 = { argmemonly noinline willreturn "fpga.wrapper.func"="copyout" }
attributes #8 = { "fpga.wrapper.func"="stub" }
attributes #9 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="32" "xlx.source"="user" }
attributes #10 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="16" "xlx.source"="user" }
attributes #11 = { inaccessiblememonly nounwind willreturn "xlx.port.bitwidth"="64" "xlx.source"="user" }

!llvm.dbg.cu = !{}
!llvm.ident = !{!0, !0, !0, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1, !1}
!llvm.module.flags = !{!2, !3, !4}
!blackbox_cfg = !{!5}

!0 = !{!"AMD/Xilinx clang version 16.0.6"}
!1 = !{!"clang version 7.0.0 "}
!2 = !{i32 2, !"Dwarf Version", i32 4}
!3 = !{i32 2, !"Debug Info Version", i32 3}
!4 = !{i32 1, !"wchar_size", i32 4}
!5 = !{}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.rotate.disable"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
