; ModuleID = 'wrap_graph.cpp.ll'
source_filename = "wrap_graph.cpp"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%"class.std::ios_base::Init" = type { i8 }
%class.my_graph = type { %"class.adf::graph", %"class.adf::output_plio", %"class.adf::input_plio", %"class.adf::output_plio", %"class.adf::input_plio", %"class.adf::output_plio", %"class.adf::input_plio" }
%"class.adf::graph" = type { ptr, %"class.std::shared_ptr" }
%"class.std::shared_ptr" = type { %"class.std::__shared_ptr" }
%"class.std::__shared_ptr" = type { ptr, %"class.std::__shared_count" }
%"class.std::__shared_count" = type { ptr }
%"class.adf::output_plio" = type { %"class.adf::PLIO", %"class.adf::vector" }
%"class.adf::PLIO" = type { %"class.adf::IoAttr" }
%"class.adf::IoAttr" = type { ptr, %"class.std::shared_ptr.0" }
%"class.std::shared_ptr.0" = type { %"class.std::__shared_ptr.1" }
%"class.std::__shared_ptr.1" = type { ptr, %"class.std::__shared_count" }
%"class.adf::vector" = type { %"class.std::vector" }
%"class.std::vector" = type { %"struct.std::_Vector_base" }
%"struct.std::_Vector_base" = type { %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl" }
%"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl" = type { ptr, ptr, ptr }
%"class.adf::input_plio" = type { %"class.adf::PLIO", %"class.adf::vector.3" }
%"class.adf::vector.3" = type { %"class.std::vector.4" }
%"class.std::vector.4" = type { %"struct.std::_Vector_base.5" }
%"struct.std::_Vector_base.5" = type { %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl" }
%"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl" = type { ptr, ptr, ptr }
%struct.cint32 = type { i32, i32 }
%struct.cint16 = type { i16, i16 }
%"class.std::__cxx11::basic_string" = type { %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", i64, %union.anon }
%"struct.std::__cxx11::basic_string<char>::_Alloc_hider" = type { ptr }
%union.anon = type { i64, [8 x i8] }
%"class.std::allocator.9" = type { i8 }
%"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph" = type { %"class.adf::graph", %"struct.std::array", %"struct.std::array.15", %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph" }
%"struct.std::array" = type { [1 x %"class.adf::port"] }
%"class.adf::port" = type { %"class.std::shared_ptr.12" }
%"class.std::shared_ptr.12" = type { %"class.std::__shared_ptr.13" }
%"class.std::__shared_ptr.13" = type { ptr, %"class.std::__shared_count" }
%"struct.std::array.15" = type { [1 x %"class.adf::port.16"] }
%"class.adf::port.16" = type { %"class.std::shared_ptr.12" }
%"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph" = type { %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", [4 x %"class.adf::parameter"] }
%"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph" = type { %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", %"struct.std::array", %"struct.std::array.15" }
%"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph" = type { %"class.adf::graph", [4 x %"class.adf::kernel"], [4 x i32], [4 x i32], [4 x %"class.adf::parameter"], [4 x %"class.adf::parameter"], [4 x %"class.adf::parameter"], [4 x %"class.adf::parameter"], [4 x %"class.adf::parameter"], %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter", %"class.adf::parameter" }
%"class.adf::kernel" = type { %"class.adf::vector", %"class.adf::vector.3", %"class.adf::vector.17", %"class.adf::vector.23", %"class.std::shared_ptr.29" }
%"class.adf::vector.17" = type { %"class.std::vector.18" }
%"class.std::vector.18" = type { %"struct.std::_Vector_base.19" }
%"struct.std::_Vector_base.19" = type { %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl" }
%"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl" = type { ptr, ptr, ptr }
%"class.adf::vector.23" = type { %"class.std::vector.24" }
%"class.std::vector.24" = type { %"struct.std::_Vector_base.25" }
%"struct.std::_Vector_base.25" = type { %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl" }
%"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl" = type { ptr, ptr, ptr }
%"class.std::shared_ptr.29" = type { %"class.std::__shared_ptr.30" }
%"class.std::__shared_ptr.30" = type { ptr, %"class.std::__shared_count" }
%"class.adf::parameter" = type { %"class.std::shared_ptr.32" }
%"class.std::shared_ptr.32" = type { %"class.std::__shared_ptr.33" }
%"class.std::__shared_ptr.33" = type { ptr, %"class.std::__shared_count" }
%"class.adf::connect" = type { %"class.std::shared_ptr.35" }
%"class.std::shared_ptr.35" = type { %"class.std::__shared_ptr.36" }
%"class.std::__shared_ptr.36" = type { ptr, %"class.std::__shared_count" }
%"struct.adf::api_impl::ConnectTemplateParameter" = type { i32, i32, i32 }
%"struct.std::__false_type" = type { i8 }
%"struct.std::forward_iterator_tag" = type { i8 }
%"struct.std::random_access_iterator_tag" = type { i8 }
%"class.std::_Sp_counted_base" = type { ptr, i32, i32 }
%"class.std::vector.38" = type { %"struct.std::_Vector_base.39" }
%"struct.std::_Vector_base.39" = type { %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl" }
%"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl" = type { ptr, ptr, ptr }
%"class.std::initializer_list" = type { ptr, i64 }
%"class.std::allocator.40" = type { i8 }
%"struct.adf::constraint" = type { %"class.std::shared_ptr.43" }
%"class.std::shared_ptr.43" = type { %"class.std::__shared_ptr.44" }
%"class.std::__shared_ptr.44" = type { ptr, %"class.std::__shared_count" }
%"struct.adf::constraint.46" = type { %"class.std::shared_ptr.43" }
%"struct.adf::constraint.47" = type { %"class.std::shared_ptr.43" }
%"class.std::vector.48" = type { %"struct.std::_Vector_base.49" }
%"struct.std::_Vector_base.49" = type { %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl" }
%"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl" = type { ptr, ptr, ptr }
%"class.std::initializer_list.53" = type { ptr, i64 }
%"class.std::allocator.50" = type { i8 }
%"struct.adf::constraint.54" = type { %"class.std::shared_ptr.43" }
%"struct.adf::location_constraint" = type { %"class.std::shared_ptr.55" }
%"class.std::shared_ptr.55" = type { %"class.std::__shared_ptr.56" }
%"class.std::__shared_ptr.56" = type { ptr, %"class.std::__shared_count" }
%"class.adf::port.58" = type { %"class.std::shared_ptr.12" }
%"class.std::type_info" = type { ptr, ptr }
%"class.std::vector.59" = type { %"struct.std::_Vector_base.60" }
%"struct.std::_Vector_base.60" = type { %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl" }
%"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl" = type { ptr, ptr, ptr }
%"struct.adf::api_impl::port_info" = type { i32, i32, i32, i32, i32, i32, i32, %"class.std::vector.38", i8, i32 }
%"struct.adf::api_impl::MapBufferPortDims" = type { i8 }
%"class.adf::api_impl::variant" = type { i32, i8, %"class.std::vector.64" }
%"class.std::vector.64" = type { %"struct.std::_Vector_base.65" }
%"struct.std::_Vector_base.65" = type { %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl" }
%"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl" = type { ptr, ptr, ptr }

$_ZN8my_graphC2Ev = comdat any

$_ZN8my_graphD2Ev = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_ = comdat any

$_ZN3adf11output_plioD2Ev = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev = comdat any

$_ZN3adf10input_plioD2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEC2Ev = comdat any

$_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm = comdat any

$_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE = comdat any

$_ZN3adf7connectINS_5blankES1_ED2Ev = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm = comdat any

$_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev = comdat any

$_ZN3adf5graphD2Ev = comdat any

$_ZN8my_graphD0Ev = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcRKS3_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_ = comdat any

$_ZNSt11char_traitsIcE6lengthEPKc = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev = comdat any

$_ZNSt14pointer_traitsIPcE10pointer_toERc = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPKcEEvT_S8_St12__false_type = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag = comdat any

$_ZN9__gnu_cxx17__is_null_pointerIKcEEbPT_ = comdat any

$_ZSt8distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEPc = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_capacityEm = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_ = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv = comdat any

$__clang_call_terminate = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_set_lengthEm = comdat any

$_ZSt10__distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag = comdat any

$_ZSt19__iterator_categoryIPKcENSt15iterator_traitsIT_E17iterator_categoryERKS3_ = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8max_sizeEv = comdat any

$_ZNSt16allocator_traitsISaIcEE8allocateERS0_m = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv = comdat any

$_ZNSt16allocator_traitsISaIcEE8max_sizeERKS0_ = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv = comdat any

$_ZNK9__gnu_cxx13new_allocatorIcE8max_sizeEv = comdat any

$_ZN9__gnu_cxx13new_allocatorIcE8allocateEmPKv = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_S_copyEPcPKcm = comdat any

$_ZNSt11char_traitsIcE6assignERcRKc = comdat any

$_ZNSt11char_traitsIcE4copyEPcPKcm = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_is_localEv = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_destroyEm = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv = comdat any

$_ZNSt14pointer_traitsIPKcE10pointer_toERS0_ = comdat any

$_ZNSt16allocator_traitsISaIcEE10deallocateERS0_Pcm = comdat any

$_ZN9__gnu_cxx13new_allocatorIcE10deallocateEPcm = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_lengthEm = comdat any

$_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc = comdat any

$_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_ = comdat any

$_ZN3adf6vectorINS_4portINS_9direction2inEEEED2Ev = comdat any

$_ZN3adf4PLIOD2Ev = comdat any

$_ZN3adf11output_plioD0Ev = comdat any

$_ZN3adf4PLIO4typeEv = comdat any

$_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEES4_EvT_S6_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEEEvT_S6_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction2inEEEEEvT_S8_ = comdat any

$_ZSt8_DestroyIN3adf4portINS0_9direction2inEEEEvPT_ = comdat any

$_ZN3adf4portINS_9direction2inEED2Ev = comdat any

$_ZNSt10shared_ptrIN3adf8PortImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE13_M_deallocateEPS4_m = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction2inEEEEE10deallocateERS5_PS4_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEE10deallocateEPS5_m = comdat any

$_ZNSaIN3adf4portINS_9direction2inEEEED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEED2Ev = comdat any

$_ZNSt10shared_ptrIN3adf10IoAttrImplEED2Ev = comdat any

$_ZN3adf6IoAttrD2Ev = comdat any

$_ZN3adf6IoAttrD0Ev = comdat any

$_ZNSt12__shared_ptrIN3adf10IoAttrImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZN3adf6vectorINS_4portINS_9direction3outEEEED2Ev = comdat any

$_ZN3adf10input_plioD0Ev = comdat any

$_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEES4_EvT_S6_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEEEvT_S6_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction3outEEEEEvT_S8_ = comdat any

$_ZSt8_DestroyIN3adf4portINS0_9direction3outEEEEvPT_ = comdat any

$_ZN3adf4portINS_9direction3outEED2Ev = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE13_M_deallocateEPS4_m = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction3outEEEEE10deallocateERS5_PS4_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEE10deallocateEPS5_m = comdat any

$_ZNSaIN3adf4portINS_9direction3outEEEED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEED2Ev = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEC2Ev = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEC2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev = comdat any

$_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction2inEEES7_ = comdat any

$_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEES7_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev = comdat any

$_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED0Ev = comdat any

$_ZN3adf4portINS_9direction2inEEC2Ev = comdat any

$_ZNSt10shared_ptrIN3adf8PortImplEEC2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev = comdat any

$_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EEC2Ev = comdat any

$_ZN3adf4portINS_9direction3outEEC2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev = comdat any

$_ZN3adf9parameterD2Ev = comdat any

$_ZN3adf9parameter5arrayIA4096_6cint32EES0_RT_ = comdat any

$_ZTW13fft_4096_tmp2 = comdat any

$_ZN3adf9parameter5arrayIA2048_6cint32EES0_RT_ = comdat any

$_ZTW13fft_2048_tmp2 = comdat any

$_ZN3adf9parameter5arrayIA1024_6cint32EES0_RT_ = comdat any

$_ZTW13fft_1024_tmp2 = comdat any

$_ZN3adf9parameter5arrayIA512_6cint32EES0_RT_ = comdat any

$_ZTW12fft_512_tmp2 = comdat any

$_ZN3adf9parameter5arrayIA256_6cint32EES0_RT_ = comdat any

$_ZTW12fft_256_tmp2 = comdat any

$_ZN3adf9parameter5arrayIA128_6cint32EES0_RT_ = comdat any

$_ZTW12fft_128_tmp2 = comdat any

$_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev = comdat any

$_ZNSaIjEC2Ev = comdat any

$_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_ = comdat any

$_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev = comdat any

$_ZNSt6vectorIjSaIjEED2Ev = comdat any

$_ZNSaIjED2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev = comdat any

$_ZN3adf6kernelD2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_ = comdat any

$_ZN3adf9parameter5arrayIA512_K6cint16EES0_RT_ = comdat any

$_ZN3adf9parameter5arrayIA256_K6cint16EES0_RT_ = comdat any

$_ZTW13fft_4096_tmp1 = comdat any

$_ZTW13fft_2048_tmp1 = comdat any

$_ZTW13fft_1024_tmp1 = comdat any

$_ZTW12fft_512_tmp1 = comdat any

$_ZTW12fft_256_tmp1 = comdat any

$_ZTW12fft_128_tmp1 = comdat any

$_ZN3adf10constraintIfED2Ev = comdat any

$_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev = comdat any

$_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev = comdat any

$_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ESt16initializer_listIS5_ERKS6_ = comdat any

$_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEED2Ev = comdat any

$_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev = comdat any

$_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev = comdat any

$_ZN3adf19location_constraintD2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev = comdat any

$_ZNSt10shared_ptrIN3adf10KernelImplEED2Ev = comdat any

$_ZN3adf6vectorINS_9parameterEED2Ev = comdat any

$_ZN3adf6vectorINS_4portINS_9direction5inoutEEEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf10KernelImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZNSt6vectorIN3adf9parameterESaIS1_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf9parameterES1_EvT_S3_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf9parameterEEvT_S3_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf9parameterEEEvT_S5_ = comdat any

$_ZSt8_DestroyIN3adf9parameterEEvPT_ = comdat any

$_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE13_M_deallocateEPS1_m = comdat any

$_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIN3adf9parameterEEE10deallocateERS2_PS1_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEE10deallocateEPS2_m = comdat any

$_ZNSaIN3adf9parameterEED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEED2Ev = comdat any

$_ZNSt6vectorIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEES4_EvT_S6_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEEEvT_S6_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction5inoutEEEEEvT_S8_ = comdat any

$_ZSt8_DestroyIN3adf4portINS0_9direction5inoutEEEEvPT_ = comdat any

$_ZN3adf4portINS_9direction5inoutEED2Ev = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE13_M_deallocateEPS4_m = comdat any

$_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction5inoutEEEEE10deallocateERS5_PS4_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEE10deallocateEPS5_m = comdat any

$_ZNSaIN3adf4portINS_9direction5inoutEEEED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEED2Ev = comdat any

$_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S9_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_ = comdat any

$_ZNKSt9type_info4nameEv = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv = comdat any

$_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_ = comdat any

$_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16SA_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i = comdat any

$_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint16NS5_3outESG_EEEEEE8addPortsERNS_6kernelE = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_ = comdat any

$_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv = comdat any

$_ZN3adf8api_impl9port_infoD2Ev = comdat any

$_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE = comdat any

$_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv = comdat any

$_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv = comdat any

$_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv = comdat any

$_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv = comdat any

$_ZN3adf8api_impl11FuncArgIterILi0ENS0_8FuncTypeIFvvEEEE8addPortsERNS_6kernelE = comdat any

$_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv = comdat any

$_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv = comdat any

$_ZN9__gnu_cxx14__alloc_traitsISaIcEcE17_S_select_on_copyERKS1_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcOS3_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_ = comdat any

$_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6lengthEv = comdat any

$_ZNSt16allocator_traitsISaIcEE37select_on_container_copy_constructionERKS0_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPcEEvT_S7_St12__false_type = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag = comdat any

$_ZN9__gnu_cxx17__is_null_pointerIcEEbPT_ = comdat any

$_ZSt8distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_ = comdat any

$_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcS5_S5_ = comdat any

$_ZSt10__distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_St26random_access_iterator_tag = comdat any

$_ZSt19__iterator_categoryIPcENSt15iterator_traitsIT_E17iterator_categoryERKS2_ = comdat any

$_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EEC2Ev = comdat any

$_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EED2Ev = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EEC2Ev = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implC2Ev = comdat any

$_ZNSaIN3adf8api_impl7variantEEC2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEEC2Ev = comdat any

$_ZSt8_DestroyIPN3adf8api_impl7variantES2_EvT_S4_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EED2Ev = comdat any

$_ZSt8_DestroyIPN3adf8api_impl7variantEEvT_S4_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf8api_impl7variantEEEvT_S6_ = comdat any

$_ZSt8_DestroyIN3adf8api_impl7variantEEvPT_ = comdat any

$_ZN3adf8api_impl7variantD2Ev = comdat any

$_ZNSt6vectorIhSaIhEED2Ev = comdat any

$_ZSt8_DestroyIPhhEvT_S1_RSaIT0_E = comdat any

$_ZNSt12_Vector_baseIhSaIhEE19_M_get_Tp_allocatorEv = comdat any

$_ZNSt12_Vector_baseIhSaIhEED2Ev = comdat any

$_ZSt8_DestroyIPhEvT_S1_ = comdat any

$_ZNSt12_Destroy_auxILb1EE9__destroyIPhEEvT_S3_ = comdat any

$_ZNSt12_Vector_baseIhSaIhEE13_M_deallocateEPhm = comdat any

$_ZNSt12_Vector_baseIhSaIhEE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIhEE10deallocateERS0_Phm = comdat any

$_ZN9__gnu_cxx13new_allocatorIhE10deallocateEPhm = comdat any

$_ZNSaIhED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIhED2Ev = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE13_M_deallocateEPS2_m = comdat any

$_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIN3adf8api_impl7variantEEE10deallocateERS3_PS2_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEE10deallocateEPS3_m = comdat any

$_ZNSaIN3adf8api_impl7variantEED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEED2Ev = comdat any

$_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv = comdat any

$_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i = comdat any

$_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_IS4_NS5_3outESG_EEEEEE8addPortsERNS_6kernelE = comdat any

$_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE = comdat any

$_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv = comdat any

$_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv = comdat any

$_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv = comdat any

$_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi1E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj4ELj4ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv = comdat any

$_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i = comdat any

$_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S8_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_ = comdat any

$_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv = comdat any

$_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S9_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i = comdat any

$_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint32NS5_3outESG_EEEEEE8addPortsERNS_6kernelE = comdat any

$_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv = comdat any

$_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv = comdat any

$_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv = comdat any

$_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf14ConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ERKS6_ = comdat any

$_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_range_initializeIPKS5_EEvT_SB_St20forward_iterator_tag = comdat any

$_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE5beginEv = comdat any

$_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3endEv = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implC2ERKS6_ = comdat any

$_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS5_ = comdat any

$_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS7_ = comdat any

$_ZSt8distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_ = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE11_M_allocateEm = comdat any

$_ZSt22__uninitialized_copy_aIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_S5_ET0_T_SA_S9_RSaIT1_E = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_get_Tp_allocatorEv = comdat any

$_ZSt10__distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_St26random_access_iterator_tag = comdat any

$_ZSt19__iterator_categoryIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E17iterator_categoryERKS9_ = comdat any

$_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE8allocateERS6_m = comdat any

$_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8allocateEmPKv = comdat any

$_ZNK9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8max_sizeEv = comdat any

$_ZSt18uninitialized_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_ET0_T_SA_S9_ = comdat any

$_ZNSt20__uninitialized_copyILb0EE13__uninit_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS7_EET0_T_SC_SB_ = comdat any

$_ZSt10_ConstructINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEJRKS5_EEvPT_DpOT0_ = comdat any

$_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvT_S7_ = comdat any

$_ZNSt12_Destroy_auxILb0EE9__destroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEvT_S9_ = comdat any

$_ZSt8_DestroyINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvPT_ = comdat any

$_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4sizeEv = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE13_M_deallocateEPS5_m = comdat any

$_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE10deallocateERS6_PS5_m = comdat any

$_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10deallocateEPS6_m = comdat any

$_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev = comdat any

$_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES5_EvT_S7_RSaIT0_E = comdat any

$_ZNSt10shared_ptrIN3adf22LocationConstraintImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf22LocationConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZN9__gnu_cxx13new_allocatorIjEC2Ev = comdat any

$_ZNSt12_Vector_baseIjSaIjEEC2ERKS0_ = comdat any

$_ZNSt6vectorIjSaIjEE19_M_range_initializeIPKjEEvT_S5_St20forward_iterator_tag = comdat any

$_ZNKSt16initializer_listIjE5beginEv = comdat any

$_ZNKSt16initializer_listIjE3endEv = comdat any

$_ZNSt12_Vector_baseIjSaIjEED2Ev = comdat any

$_ZNSt12_Vector_baseIjSaIjEE12_Vector_implC2ERKS0_ = comdat any

$_ZNSaIjEC2ERKS_ = comdat any

$_ZN9__gnu_cxx13new_allocatorIjEC2ERKS1_ = comdat any

$_ZSt8distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_ = comdat any

$_ZNSt12_Vector_baseIjSaIjEE11_M_allocateEm = comdat any

$_ZSt22__uninitialized_copy_aIPKjPjjET0_T_S4_S3_RSaIT1_E = comdat any

$_ZNSt12_Vector_baseIjSaIjEE19_M_get_Tp_allocatorEv = comdat any

$_ZSt10__distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag = comdat any

$_ZSt19__iterator_categoryIPKjENSt15iterator_traitsIT_E17iterator_categoryERKS3_ = comdat any

$_ZNSt16allocator_traitsISaIjEE8allocateERS0_m = comdat any

$_ZN9__gnu_cxx13new_allocatorIjE8allocateEmPKv = comdat any

$_ZNK9__gnu_cxx13new_allocatorIjE8max_sizeEv = comdat any

$_ZSt18uninitialized_copyIPKjPjET0_T_S4_S3_ = comdat any

$_ZNSt20__uninitialized_copyILb1EE13__uninit_copyIPKjPjEET0_T_S6_S5_ = comdat any

$_ZSt4copyIPKjPjET0_T_S4_S3_ = comdat any

$_ZSt14__copy_move_a2ILb0EPKjPjET1_T0_S4_S3_ = comdat any

$_ZSt12__miter_baseIPKjET_S2_ = comdat any

$_ZSt13__copy_move_aILb0EPKjPjET1_T0_S4_S3_ = comdat any

$_ZSt12__niter_baseIPKjET_S2_ = comdat any

$_ZSt12__niter_baseIPjET_S1_ = comdat any

$_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_ = comdat any

$_ZNKSt16initializer_listIjE4sizeEv = comdat any

$_ZNSt12_Vector_baseIjSaIjEE13_M_deallocateEPjm = comdat any

$_ZNSt12_Vector_baseIjSaIjEE12_Vector_implD2Ev = comdat any

$_ZNSt16allocator_traitsISaIjEE10deallocateERS0_Pjm = comdat any

$_ZN9__gnu_cxx13new_allocatorIjE10deallocateEPjm = comdat any

$_ZN9__gnu_cxx13new_allocatorIjED2Ev = comdat any

$_ZSt8_DestroyIPjjEvT_S1_RSaIT0_E = comdat any

$_ZSt8_DestroyIPjEvT_S1_ = comdat any

$_ZNSt12_Destroy_auxILb1EE9__destroyIPjEEvT_S3_ = comdat any

$_ZNSt10shared_ptrIN3adf13ParameterImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf13ParameterImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev = comdat any

$_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv = comdat any

$_ZNKSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EE4sizeEv = comdat any

$_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EEixEm = comdat any

$_ZNSt14__array_traitsIN3adf4portINS0_9direction2inEEELm1EE6_S_refERA1_KS4_m = comdat any

$_ZNSt14__array_traitsIN3adf4portINS0_9direction3outEEELm1EE6_S_refERA1_KS4_m = comdat any

$_ZNKSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EE4sizeEv = comdat any

$_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EEixEm = comdat any

$_ZNSt10shared_ptrIN3adf9GraphImplEED2Ev = comdat any

$_ZNSt12__shared_ptrIN3adf9GraphImplELN9__gnu_cxx12_Lock_policyE2EED2Ev = comdat any

$_ZTV8my_graph = comdat any

$_ZTI8my_graph = comdat any

$_ZTS8my_graph = comdat any

$_ZTVN3adf11output_plioE = comdat any

$_ZTIN3adf11output_plioE = comdat any

$_ZTSN3adf11output_plioE = comdat any

$_ZTIN3adf4PLIOE = comdat any

$_ZTSN3adf4PLIOE = comdat any

$_ZTIN3adf6IoAttrE = comdat any

$_ZTSN3adf6IoAttrE = comdat any

$_ZTVN3adf6IoAttrE = comdat any

$_ZTVN3adf10input_plioE = comdat any

$_ZTIN3adf10input_plioE = comdat any

$_ZTSN3adf10input_plioE = comdat any

$_ZTVN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = comdat any

$_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZTVN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC1EvE12kHeaderBytes = comdat any

$_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC1EvE12kHeaderBytes = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E15TP_END_RANK_RAW = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E10kIntConfig = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E11TP_END_RANK = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E18kRawRanksPerKernel = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E19TP_RANKS_PER_KERNEL = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E13TP_START_RANK = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E18kRawRanksPerKernel = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E15kRanksPerKernel = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13kRawStartRank = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E18kRawRanksPerKernel = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E15kRanksPerKernel = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13kRawStartRank = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi1E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj4ELj4ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

$_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE = comdat any

@_ZStL8__ioinit = internal global %"class.std::ios_base::Init" zeroinitializer, align 1
@__dso_handle = external hidden global i8
@mygraph = hidden global %class.my_graph zeroinitializer, align 8
@_ZTV8my_graph = linkonce_odr hidden unnamed_addr constant { [97 x ptr] } { [97 x ptr] [ptr null, ptr @_ZTI8my_graph, ptr @_ZN8my_graphD2Ev, ptr @_ZN8my_graphD0Ev, ptr @_ZN3adf5graph4initEv, ptr @_ZN3adf5graph3runEv, ptr @_ZN3adf5graph3runEi, ptr @_ZN3adf5graph4waitEv, ptr @_ZN3adf5graph4waitEj, ptr @_ZN3adf5graph6resumeEv, ptr @_ZN3adf5graph3endEv, ptr @_ZN3adf5graph3endEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m] }, comdat, align 8
@.str = private unnamed_addr constant [22 x i8] c"data/temp_output0.txt\00", align 1
@.str.2 = private unnamed_addr constant [21 x i8] c"data/temp_input0.txt\00", align 1
@.str.3 = private unnamed_addr constant [22 x i8] c"data/temp_output1.txt\00", align 1
@.str.4 = private unnamed_addr constant [21 x i8] c"data/temp_input1.txt\00", align 1
@.str.5 = private unnamed_addr constant [22 x i8] c"data/temp_output2.txt\00", align 1
@.str.6 = private unnamed_addr constant [21 x i8] c"data/temp_input2.txt\00", align 1
@_ZTI8my_graph = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTS8my_graph, ptr @_ZTIN3adf5graphE }, comdat, align 8
@_ZTVN10__cxxabiv120__si_class_type_infoE = external global [0 x ptr]
@_ZTS8my_graph = linkonce_odr hidden constant [10 x i8] c"8my_graph\00", comdat, align 1
@_ZTIN3adf5graphE = external constant ptr
@.str.7 = private unnamed_addr constant [42 x i8] c"basic_string::_M_construct null not valid\00", align 1
@.str.8 = private unnamed_addr constant [24 x i8] c"basic_string::_M_create\00", align 1
@_ZTVN3adf11output_plioE = linkonce_odr hidden unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTIN3adf11output_plioE, ptr @_ZN3adf11output_plioD2Ev, ptr @_ZN3adf11output_plioD0Ev, ptr @_ZN3adf4PLIO4typeEv] }, comdat, align 8
@_ZTIN3adf11output_plioE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN3adf11output_plioE, ptr @_ZTIN3adf4PLIOE }, comdat, align 8
@_ZTSN3adf11output_plioE = linkonce_odr hidden constant [20 x i8] c"N3adf11output_plioE\00", comdat, align 1
@_ZTIN3adf4PLIOE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN3adf4PLIOE, ptr @_ZTIN3adf6IoAttrE }, comdat, align 8
@_ZTSN3adf4PLIOE = linkonce_odr hidden constant [12 x i8] c"N3adf4PLIOE\00", comdat, align 1
@_ZTIN3adf6IoAttrE = linkonce_odr hidden constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSN3adf6IoAttrE }, comdat, align 8
@_ZTVN10__cxxabiv117__class_type_infoE = external global [0 x ptr]
@_ZTSN3adf6IoAttrE = linkonce_odr hidden constant [14 x i8] c"N3adf6IoAttrE\00", comdat, align 1
@_ZZL18__gthread_active_pvE20__gthread_active_ptr = internal constant ptr @__pthread_key_create, align 8
@_ZTVN3adf6IoAttrE = linkonce_odr hidden unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTIN3adf6IoAttrE, ptr @_ZN3adf6IoAttrD2Ev, ptr @_ZN3adf6IoAttrD0Ev, ptr @__cxa_pure_virtual] }, comdat, align 8
@_ZTVN3adf10input_plioE = linkonce_odr hidden unnamed_addr constant { [5 x ptr] } { [5 x ptr] [ptr null, ptr @_ZTIN3adf10input_plioE, ptr @_ZN3adf10input_plioD2Ev, ptr @_ZN3adf10input_plioD0Ev, ptr @_ZN3adf4PLIO4typeEv] }, comdat, align 8
@_ZTIN3adf10input_plioE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN3adf10input_plioE, ptr @_ZTIN3adf4PLIOE }, comdat, align 8
@_ZTSN3adf10input_plioE = linkonce_odr hidden constant [19 x i8] c"N3adf10input_plioE\00", comdat, align 1
@_ZTVN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = linkonce_odr hidden unnamed_addr constant { [97 x ptr] } { [97 x ptr] [ptr null, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE, ptr @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev, ptr @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED0Ev, ptr @_ZN3adf5graph4initEv, ptr @_ZN3adf5graph3runEv, ptr @_ZN3adf5graph3runEi, ptr @_ZN3adf5graph4waitEv, ptr @_ZN3adf5graph4waitEj, ptr @_ZN3adf5graph6resumeEv, ptr @_ZN3adf5graph3endEv, ptr @_ZN3adf5graph3endEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m] }, comdat, align 8
@_ZTIN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE, ptr @_ZTIN3adf5graphE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE = linkonce_odr hidden constant [128 x i8] c"N2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE\00", comdat, align 1
@_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden unnamed_addr constant { [97 x ptr] } { [97 x ptr] [ptr null, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev, ptr @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev, ptr @_ZN3adf5graph4initEv, ptr @_ZN3adf5graph3runEv, ptr @_ZN3adf5graph3runEi, ptr @_ZN3adf5graph4waitEv, ptr @_ZN3adf5graph4waitEj, ptr @_ZN3adf5graph6resumeEv, ptr @_ZN3adf5graph3endEv, ptr @_ZN3adf5graph3endEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m] }, comdat, align 8
@fft_4096_tmp2 = external thread_local global [4096 x %struct.cint32], align 32
@fft_2048_tmp2 = internal thread_local global [2048 x %struct.cint32] zeroinitializer, align 32
@fft_1024_tmp2 = external thread_local global [1024 x %struct.cint32], align 32
@fft_512_tmp2 = external thread_local global [512 x %struct.cint32], align 32
@fft_256_tmp2 = external thread_local global [256 x %struct.cint32], align 32
@fft_128_tmp2 = external thread_local global [128 x %struct.cint32], align 32
@_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant [129 x i8] c"N2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant [134 x i8] c"N2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZTIN3adf5graphE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden constant [125 x i8] c"N2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE\00", comdat, align 1
@_ZTVN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden unnamed_addr constant { [97 x ptr] } { [97 x ptr] [ptr null, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev, ptr @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev, ptr @_ZN3adf5graph4initEv, ptr @_ZN3adf5graph3runEv, ptr @_ZN3adf5graph3runEi, ptr @_ZN3adf5graph4waitEv, ptr @_ZN3adf5graph4waitEj, ptr @_ZN3adf5graph6resumeEv, ptr @_ZN3adf5graph3endEv, ptr @_ZN3adf5graph3endEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m] }, comdat, align 8
@_ZZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC1EvE12kHeaderBytes = linkonce_odr hidden constant i32 0, comdat, align 4
@_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE = linkonce_odr hidden unnamed_addr constant { [97 x ptr] } { [97 x ptr] [ptr null, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, ptr @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev, ptr @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev, ptr @_ZN3adf5graph4initEv, ptr @_ZN3adf5graph3runEv, ptr @_ZN3adf5graph3runEi, ptr @_ZN3adf5graph4waitEv, ptr @_ZN3adf5graph4waitEj, ptr @_ZN3adf5graph6resumeEv, ptr @_ZN3adf5graph3endEv, ptr @_ZN3adf5graph3endEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym, ptr @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m, ptr @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16, ptr @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16, ptr @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m] }, comdat, align 8
@_ZZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC1EvE12kHeaderBytes = linkonce_odr hidden constant i32 0, comdat, align 4
@fft_lut_tw1024_cint16_half = internal global [512 x %struct.cint16] zeroinitializer, align 32
@fft_lut_tw512_cint16 = internal global [512 x %struct.cint16] zeroinitializer, align 32
@fft_lut_tw256_cint16 = internal global [256 x %struct.cint16] zeroinitializer, align 32
@fft_4096_tmp1 = external thread_local global [4096 x %struct.cint32], align 32
@fft_2048_tmp1 = internal thread_local global [2048 x %struct.cint32] zeroinitializer, align 32
@fft_1024_tmp1 = external thread_local global [1024 x %struct.cint32], align 32
@fft_512_tmp1 = external thread_local global [512 x %struct.cint32], align 32
@fft_256_tmp1 = external thread_local global [256 x %struct.cint32], align 32
@fft_128_tmp1 = external thread_local global [128 x %struct.cint32], align 32
@.str.9 = private unnamed_addr constant [21 x i8] c"fft_ifft_dit_1ch.cpp\00", align 1
@.str.10 = private unnamed_addr constant [21 x i8] c"fft_ifft_dit_1ch.hpp\00", align 1
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E15TP_END_RANK_RAW = linkonce_odr hidden constant i32 11, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E10kIntConfig = linkonce_odr hidden constant i32 1, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E11TP_END_RANK = linkonce_odr hidden constant i32 12, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E18kRawRanksPerKernel = linkonce_odr hidden constant i32 2, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E19TP_RANKS_PER_KERNEL = linkonce_odr hidden constant i32 2, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_E13TP_START_RANK = linkonce_odr hidden constant i32 10, comdat, align 4
@_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [124 x i8] c"N2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [125 x i8] c"N2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@.str.11 = private unnamed_addr constant [26 x i8] c"fft_ifft_dit_1ch::fftMain\00", align 1
@.str.12 = private unnamed_addr constant [70 x i8] c"/home/utsav/amd/2026.1/tps/xf_dsp/L1/include/aie/fft_ifft_dit_1ch.hpp\00", align 1
@_ZN3adf8api_impl19RegisterKernelClass9s_pKernelE = external global ptr, align 8
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E18kRawRanksPerKernel = linkonce_odr hidden constant i32 2, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E15kRanksPerKernel = linkonce_odr hidden constant i32 2, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13kRawStartRank = linkonce_odr hidden constant i32 8, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = linkonce_odr hidden constant i32 8, comdat, align 4
@_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [123 x i8] c"N2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [124 x i8] c"N2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E18kRawRanksPerKernel = linkonce_odr hidden constant i32 4, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E15kRanksPerKernel = linkonce_odr hidden constant i32 4, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13kRawStartRank = linkonce_odr hidden constant i32 4, comdat, align 4
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = linkonce_odr hidden constant i32 4, comdat, align 4
@_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [122 x i8] c"N2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [123 x i8] c"N2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi1E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj4ELj4ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_E13TP_START_RANK = linkonce_odr hidden constant i32 0, comdat, align 4
@_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv120__si_class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE, ptr @_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [122 x i8] c"N2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZTIN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant { ptr, ptr } { ptr getelementptr inbounds (ptr, ptr @_ZTVN10__cxxabiv117__class_type_infoE, i64 2), ptr @_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE }, comdat, align 8
@_ZTSN2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE = linkonce_odr hidden constant [123 x i8] c"N2xf3dsp3aie3fft7dit_1ch25fft_ifft_dit_1ch_legalityI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj4ELj1ELj0EEE\00", comdat, align 1
@_ZTVN3adf5graphE = external unnamed_addr constant { [97 x ptr] }, align 8
@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @_GLOBAL__sub_I_wrap_graph.cpp, ptr null }]

; Function Attrs: noinline uwtable
define internal void @__cxx_global_var_init() #0 section ".text.startup" {
  call void @_ZNSt8ios_base4InitC1Ev(ptr noundef nonnull align 1 dereferenceable(1) @_ZStL8__ioinit)
  %1 = call i32 @__cxa_atexit(ptr @_ZNSt8ios_base4InitD1Ev, ptr @_ZStL8__ioinit, ptr @__dso_handle) #3
  ret void
}

declare void @_ZNSt8ios_base4InitC1Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #1

; Function Attrs: nounwind
declare void @_ZNSt8ios_base4InitD1Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

; Function Attrs: nounwind
declare i32 @__cxa_atexit(ptr, ptr, ptr) #3

; Function Attrs: noinline uwtable
define internal void @__cxx_global_var_init.1() #0 section ".text.startup" {
  call void @_ZN8my_graphC2Ev(ptr noundef nonnull align 8 dereferenceable(312) @mygraph)
  %1 = call i32 @__cxa_atexit(ptr @_ZN8my_graphD2Ev, ptr @mygraph, ptr @__dso_handle) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN8my_graphC2Ev(ptr noundef nonnull align 8 dereferenceable(312) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.adf::output_plio", align 8
  %6 = alloca %"class.std::__cxx11::basic_string", align 8
  %7 = alloca %"class.std::allocator.9", align 1
  %8 = alloca %"class.adf::input_plio", align 8
  %9 = alloca %"class.std::__cxx11::basic_string", align 8
  %10 = alloca %"class.std::allocator.9", align 1
  %11 = alloca %"class.adf::output_plio", align 8
  %12 = alloca %"class.std::__cxx11::basic_string", align 8
  %13 = alloca %"class.std::allocator.9", align 1
  %14 = alloca %"class.adf::input_plio", align 8
  %15 = alloca %"class.std::__cxx11::basic_string", align 8
  %16 = alloca %"class.std::allocator.9", align 1
  %17 = alloca %"class.adf::output_plio", align 8
  %18 = alloca %"class.std::__cxx11::basic_string", align 8
  %19 = alloca %"class.std::allocator.9", align 1
  %20 = alloca %"class.adf::input_plio", align 8
  %21 = alloca %"class.std::__cxx11::basic_string", align 8
  %22 = alloca %"class.std::allocator.9", align 1
  %23 = alloca %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", align 8
  %24 = alloca %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", align 8
  %25 = alloca %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", align 8
  %26 = alloca %"class.adf::connect", align 8
  %27 = alloca %"class.adf::connect", align 8
  %28 = alloca %"class.adf::connect", align 8
  %29 = alloca %"class.adf::connect", align 8
  %30 = alloca %"class.adf::connect", align 8
  %31 = alloca %"class.adf::connect", align 8
  store ptr %0, ptr %2, align 8
  %32 = load ptr, ptr %2, align 8
  call void @_ZN3adf5graphC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %32)
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTV8my_graph, i32 0, i32 0, i32 2), ptr %32, align 8
  %33 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 1
  invoke void @_ZN3adf11output_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %33)
          to label %34 unwind label %120

34:                                               ; preds = %1
  %35 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 2
  invoke void @_ZN3adf10input_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %35)
          to label %36 unwind label %124

36:                                               ; preds = %34
  %37 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 3
  invoke void @_ZN3adf11output_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %37)
          to label %38 unwind label %128

38:                                               ; preds = %36
  %39 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 4
  invoke void @_ZN3adf10input_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %39)
          to label %40 unwind label %132

40:                                               ; preds = %38
  %41 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 5
  invoke void @_ZN3adf11output_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %41)
          to label %42 unwind label %136

42:                                               ; preds = %40
  %43 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 6
  invoke void @_ZN3adf10input_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48) %43)
          to label %44 unwind label %140

44:                                               ; preds = %42
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %6, ptr noundef @.str, ptr noundef nonnull align 1 dereferenceable(1) %7)
          to label %45 unwind label %144

45:                                               ; preds = %44
  invoke void @_ZN3adf11output_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::output_plio") align 8 %5, i32 noundef 2, ptr noundef %6, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %46 unwind label %148

46:                                               ; preds = %45
  %47 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 1
  %48 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf11output_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %47, ptr noundef nonnull align 8 dereferenceable(48) %5)
          to label %49 unwind label %152

49:                                               ; preds = %46
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %5) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %6) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %10) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %9, ptr noundef @.str.2, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %50 unwind label %158

50:                                               ; preds = %49
  invoke void @_ZN3adf10input_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::input_plio") align 8 %8, i32 noundef 2, ptr noundef %9, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %51 unwind label %162

51:                                               ; preds = %50
  %52 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 2
  %53 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf10input_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %52, ptr noundef nonnull align 8 dereferenceable(48) %8)
          to label %54 unwind label %166

54:                                               ; preds = %51
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %8) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %9) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %10) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %13) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %12, ptr noundef @.str.3, ptr noundef nonnull align 1 dereferenceable(1) %13)
          to label %55 unwind label %172

55:                                               ; preds = %54
  invoke void @_ZN3adf11output_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::output_plio") align 8 %11, i32 noundef 2, ptr noundef %12, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %56 unwind label %176

56:                                               ; preds = %55
  %57 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 3
  %58 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf11output_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %57, ptr noundef nonnull align 8 dereferenceable(48) %11)
          to label %59 unwind label %180

59:                                               ; preds = %56
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %11) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %13) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %15, ptr noundef @.str.4, ptr noundef nonnull align 1 dereferenceable(1) %16)
          to label %60 unwind label %186

60:                                               ; preds = %59
  invoke void @_ZN3adf10input_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::input_plio") align 8 %14, i32 noundef 2, ptr noundef %15, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %61 unwind label %190

61:                                               ; preds = %60
  %62 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 4
  %63 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf10input_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %62, ptr noundef nonnull align 8 dereferenceable(48) %14)
          to label %64 unwind label %194

64:                                               ; preds = %61
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %14) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %15) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %19) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %18, ptr noundef @.str.5, ptr noundef nonnull align 1 dereferenceable(1) %19)
          to label %65 unwind label %200

65:                                               ; preds = %64
  invoke void @_ZN3adf11output_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::output_plio") align 8 %17, i32 noundef 2, ptr noundef %18, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %66 unwind label %204

66:                                               ; preds = %65
  %67 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 5
  %68 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf11output_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %67, ptr noundef nonnull align 8 dereferenceable(48) %17)
          to label %69 unwind label %208

69:                                               ; preds = %66
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %17) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %18) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %19) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %22) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %21, ptr noundef @.str.6, ptr noundef nonnull align 1 dereferenceable(1) %22)
          to label %70 unwind label %214

70:                                               ; preds = %69
  invoke void @_ZN3adf10input_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::input_plio") align 8 %20, i32 noundef 2, ptr noundef %21, double noundef 0.000000e+00, i1 noundef zeroext false)
          to label %71 unwind label %218

71:                                               ; preds = %70
  %72 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 6
  %73 = invoke noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf10input_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48) %72, ptr noundef nonnull align 8 dereferenceable(48) %20)
          to label %74 unwind label %222

74:                                               ; preds = %71
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %20) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %21) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %22) #3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEC2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %23)
          to label %75 unwind label %228

75:                                               ; preds = %74
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEC2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %24)
          to label %76 unwind label %232

76:                                               ; preds = %75
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEC2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %25)
          to label %77 unwind label %236

77:                                               ; preds = %76
  %78 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 2
  %79 = getelementptr inbounds nuw %"class.adf::input_plio", ptr %78, i32 0, i32 1
  %80 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %79, i64 noundef 0)
          to label %81 unwind label %240

81:                                               ; preds = %77
  %82 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %23, i32 0, i32 1
  %83 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %82, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %26, ptr noundef nonnull align 8 dereferenceable(16) %80, ptr noundef nonnull align 8 dereferenceable(16) %83)
          to label %84 unwind label %240

84:                                               ; preds = %81
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %26) #3
  %85 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %23, i32 0, i32 2
  %86 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %85, i64 noundef 0) #3
  %87 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 1
  %88 = getelementptr inbounds nuw %"class.adf::output_plio", ptr %87, i32 0, i32 1
  %89 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %88, i64 noundef 0)
          to label %90 unwind label %240

90:                                               ; preds = %84
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %27, ptr noundef nonnull align 8 dereferenceable(16) %86, ptr noundef nonnull align 8 dereferenceable(16) %89)
          to label %91 unwind label %240

91:                                               ; preds = %90
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %27) #3
  %92 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 4
  %93 = getelementptr inbounds nuw %"class.adf::input_plio", ptr %92, i32 0, i32 1
  %94 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %93, i64 noundef 0)
          to label %95 unwind label %240

95:                                               ; preds = %91
  %96 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %24, i32 0, i32 1
  %97 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %96, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %28, ptr noundef nonnull align 8 dereferenceable(16) %94, ptr noundef nonnull align 8 dereferenceable(16) %97)
          to label %98 unwind label %240

98:                                               ; preds = %95
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %28) #3
  %99 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %24, i32 0, i32 2
  %100 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %99, i64 noundef 0) #3
  %101 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 3
  %102 = getelementptr inbounds nuw %"class.adf::output_plio", ptr %101, i32 0, i32 1
  %103 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %102, i64 noundef 0)
          to label %104 unwind label %240

104:                                              ; preds = %98
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %29, ptr noundef nonnull align 8 dereferenceable(16) %100, ptr noundef nonnull align 8 dereferenceable(16) %103)
          to label %105 unwind label %240

105:                                              ; preds = %104
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %29) #3
  %106 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 6
  %107 = getelementptr inbounds nuw %"class.adf::input_plio", ptr %106, i32 0, i32 1
  %108 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %107, i64 noundef 0)
          to label %109 unwind label %240

109:                                              ; preds = %105
  %110 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %25, i32 0, i32 1
  %111 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %110, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %30, ptr noundef nonnull align 8 dereferenceable(16) %108, ptr noundef nonnull align 8 dereferenceable(16) %111)
          to label %112 unwind label %240

112:                                              ; preds = %109
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %30) #3
  %113 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %25, i32 0, i32 2
  %114 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %113, i64 noundef 0) #3
  %115 = getelementptr inbounds nuw %class.my_graph, ptr %32, i32 0, i32 5
  %116 = getelementptr inbounds nuw %"class.adf::output_plio", ptr %115, i32 0, i32 1
  %117 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %116, i64 noundef 0)
          to label %118 unwind label %240

118:                                              ; preds = %112
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %31, ptr noundef nonnull align 8 dereferenceable(16) %114, ptr noundef nonnull align 8 dereferenceable(16) %117)
          to label %119 unwind label %240

119:                                              ; preds = %118
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %31) #3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %25) #3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %24) #3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %23) #3
  ret void

120:                                              ; preds = %1
  %121 = landingpad { ptr, i32 }
          cleanup
  %122 = extractvalue { ptr, i32 } %121, 0
  store ptr %122, ptr %3, align 8
  %123 = extractvalue { ptr, i32 } %121, 1
  store i32 %123, ptr %4, align 4
  br label %252

124:                                              ; preds = %34
  %125 = landingpad { ptr, i32 }
          cleanup
  %126 = extractvalue { ptr, i32 } %125, 0
  store ptr %126, ptr %3, align 8
  %127 = extractvalue { ptr, i32 } %125, 1
  store i32 %127, ptr %4, align 4
  br label %251

128:                                              ; preds = %36
  %129 = landingpad { ptr, i32 }
          cleanup
  %130 = extractvalue { ptr, i32 } %129, 0
  store ptr %130, ptr %3, align 8
  %131 = extractvalue { ptr, i32 } %129, 1
  store i32 %131, ptr %4, align 4
  br label %250

132:                                              ; preds = %38
  %133 = landingpad { ptr, i32 }
          cleanup
  %134 = extractvalue { ptr, i32 } %133, 0
  store ptr %134, ptr %3, align 8
  %135 = extractvalue { ptr, i32 } %133, 1
  store i32 %135, ptr %4, align 4
  br label %249

136:                                              ; preds = %40
  %137 = landingpad { ptr, i32 }
          cleanup
  %138 = extractvalue { ptr, i32 } %137, 0
  store ptr %138, ptr %3, align 8
  %139 = extractvalue { ptr, i32 } %137, 1
  store i32 %139, ptr %4, align 4
  br label %248

140:                                              ; preds = %42
  %141 = landingpad { ptr, i32 }
          cleanup
  %142 = extractvalue { ptr, i32 } %141, 0
  store ptr %142, ptr %3, align 8
  %143 = extractvalue { ptr, i32 } %141, 1
  store i32 %143, ptr %4, align 4
  br label %247

144:                                              ; preds = %44
  %145 = landingpad { ptr, i32 }
          cleanup
  %146 = extractvalue { ptr, i32 } %145, 0
  store ptr %146, ptr %3, align 8
  %147 = extractvalue { ptr, i32 } %145, 1
  store i32 %147, ptr %4, align 4
  br label %157

148:                                              ; preds = %45
  %149 = landingpad { ptr, i32 }
          cleanup
  %150 = extractvalue { ptr, i32 } %149, 0
  store ptr %150, ptr %3, align 8
  %151 = extractvalue { ptr, i32 } %149, 1
  store i32 %151, ptr %4, align 4
  br label %156

152:                                              ; preds = %46
  %153 = landingpad { ptr, i32 }
          cleanup
  %154 = extractvalue { ptr, i32 } %153, 0
  store ptr %154, ptr %3, align 8
  %155 = extractvalue { ptr, i32 } %153, 1
  store i32 %155, ptr %4, align 4
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %5) #3
  br label %156

156:                                              ; preds = %152, %148
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %6) #3
  br label %157

157:                                              ; preds = %156, %144
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  br label %246

158:                                              ; preds = %49
  %159 = landingpad { ptr, i32 }
          cleanup
  %160 = extractvalue { ptr, i32 } %159, 0
  store ptr %160, ptr %3, align 8
  %161 = extractvalue { ptr, i32 } %159, 1
  store i32 %161, ptr %4, align 4
  br label %171

162:                                              ; preds = %50
  %163 = landingpad { ptr, i32 }
          cleanup
  %164 = extractvalue { ptr, i32 } %163, 0
  store ptr %164, ptr %3, align 8
  %165 = extractvalue { ptr, i32 } %163, 1
  store i32 %165, ptr %4, align 4
  br label %170

166:                                              ; preds = %51
  %167 = landingpad { ptr, i32 }
          cleanup
  %168 = extractvalue { ptr, i32 } %167, 0
  store ptr %168, ptr %3, align 8
  %169 = extractvalue { ptr, i32 } %167, 1
  store i32 %169, ptr %4, align 4
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %8) #3
  br label %170

170:                                              ; preds = %166, %162
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %9) #3
  br label %171

171:                                              ; preds = %170, %158
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %10) #3
  br label %246

172:                                              ; preds = %54
  %173 = landingpad { ptr, i32 }
          cleanup
  %174 = extractvalue { ptr, i32 } %173, 0
  store ptr %174, ptr %3, align 8
  %175 = extractvalue { ptr, i32 } %173, 1
  store i32 %175, ptr %4, align 4
  br label %185

176:                                              ; preds = %55
  %177 = landingpad { ptr, i32 }
          cleanup
  %178 = extractvalue { ptr, i32 } %177, 0
  store ptr %178, ptr %3, align 8
  %179 = extractvalue { ptr, i32 } %177, 1
  store i32 %179, ptr %4, align 4
  br label %184

180:                                              ; preds = %56
  %181 = landingpad { ptr, i32 }
          cleanup
  %182 = extractvalue { ptr, i32 } %181, 0
  store ptr %182, ptr %3, align 8
  %183 = extractvalue { ptr, i32 } %181, 1
  store i32 %183, ptr %4, align 4
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %11) #3
  br label %184

184:                                              ; preds = %180, %176
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  br label %185

185:                                              ; preds = %184, %172
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %13) #3
  br label %246

186:                                              ; preds = %59
  %187 = landingpad { ptr, i32 }
          cleanup
  %188 = extractvalue { ptr, i32 } %187, 0
  store ptr %188, ptr %3, align 8
  %189 = extractvalue { ptr, i32 } %187, 1
  store i32 %189, ptr %4, align 4
  br label %199

190:                                              ; preds = %60
  %191 = landingpad { ptr, i32 }
          cleanup
  %192 = extractvalue { ptr, i32 } %191, 0
  store ptr %192, ptr %3, align 8
  %193 = extractvalue { ptr, i32 } %191, 1
  store i32 %193, ptr %4, align 4
  br label %198

194:                                              ; preds = %61
  %195 = landingpad { ptr, i32 }
          cleanup
  %196 = extractvalue { ptr, i32 } %195, 0
  store ptr %196, ptr %3, align 8
  %197 = extractvalue { ptr, i32 } %195, 1
  store i32 %197, ptr %4, align 4
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %14) #3
  br label %198

198:                                              ; preds = %194, %190
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %15) #3
  br label %199

199:                                              ; preds = %198, %186
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  br label %246

200:                                              ; preds = %64
  %201 = landingpad { ptr, i32 }
          cleanup
  %202 = extractvalue { ptr, i32 } %201, 0
  store ptr %202, ptr %3, align 8
  %203 = extractvalue { ptr, i32 } %201, 1
  store i32 %203, ptr %4, align 4
  br label %213

204:                                              ; preds = %65
  %205 = landingpad { ptr, i32 }
          cleanup
  %206 = extractvalue { ptr, i32 } %205, 0
  store ptr %206, ptr %3, align 8
  %207 = extractvalue { ptr, i32 } %205, 1
  store i32 %207, ptr %4, align 4
  br label %212

208:                                              ; preds = %66
  %209 = landingpad { ptr, i32 }
          cleanup
  %210 = extractvalue { ptr, i32 } %209, 0
  store ptr %210, ptr %3, align 8
  %211 = extractvalue { ptr, i32 } %209, 1
  store i32 %211, ptr %4, align 4
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %17) #3
  br label %212

212:                                              ; preds = %208, %204
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %18) #3
  br label %213

213:                                              ; preds = %212, %200
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %19) #3
  br label %246

214:                                              ; preds = %69
  %215 = landingpad { ptr, i32 }
          cleanup
  %216 = extractvalue { ptr, i32 } %215, 0
  store ptr %216, ptr %3, align 8
  %217 = extractvalue { ptr, i32 } %215, 1
  store i32 %217, ptr %4, align 4
  br label %227

218:                                              ; preds = %70
  %219 = landingpad { ptr, i32 }
          cleanup
  %220 = extractvalue { ptr, i32 } %219, 0
  store ptr %220, ptr %3, align 8
  %221 = extractvalue { ptr, i32 } %219, 1
  store i32 %221, ptr %4, align 4
  br label %226

222:                                              ; preds = %71
  %223 = landingpad { ptr, i32 }
          cleanup
  %224 = extractvalue { ptr, i32 } %223, 0
  store ptr %224, ptr %3, align 8
  %225 = extractvalue { ptr, i32 } %223, 1
  store i32 %225, ptr %4, align 4
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %20) #3
  br label %226

226:                                              ; preds = %222, %218
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %21) #3
  br label %227

227:                                              ; preds = %226, %214
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %22) #3
  br label %246

228:                                              ; preds = %74
  %229 = landingpad { ptr, i32 }
          cleanup
  %230 = extractvalue { ptr, i32 } %229, 0
  store ptr %230, ptr %3, align 8
  %231 = extractvalue { ptr, i32 } %229, 1
  store i32 %231, ptr %4, align 4
  br label %246

232:                                              ; preds = %75
  %233 = landingpad { ptr, i32 }
          cleanup
  %234 = extractvalue { ptr, i32 } %233, 0
  store ptr %234, ptr %3, align 8
  %235 = extractvalue { ptr, i32 } %233, 1
  store i32 %235, ptr %4, align 4
  br label %245

236:                                              ; preds = %76
  %237 = landingpad { ptr, i32 }
          cleanup
  %238 = extractvalue { ptr, i32 } %237, 0
  store ptr %238, ptr %3, align 8
  %239 = extractvalue { ptr, i32 } %237, 1
  store i32 %239, ptr %4, align 4
  br label %244

240:                                              ; preds = %118, %112, %109, %105, %104, %98, %95, %91, %90, %84, %81, %77
  %241 = landingpad { ptr, i32 }
          cleanup
  %242 = extractvalue { ptr, i32 } %241, 0
  store ptr %242, ptr %3, align 8
  %243 = extractvalue { ptr, i32 } %241, 1
  store i32 %243, ptr %4, align 4
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %25) #3
  br label %244

244:                                              ; preds = %240, %236
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %24) #3
  br label %245

245:                                              ; preds = %244, %232
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %23) #3
  br label %246

246:                                              ; preds = %245, %228, %227, %213, %199, %185, %171, %157
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %43) #3
  br label %247

247:                                              ; preds = %246, %140
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %41) #3
  br label %248

248:                                              ; preds = %247, %136
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %39) #3
  br label %249

249:                                              ; preds = %248, %132
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %37) #3
  br label %250

250:                                              ; preds = %249, %128
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %35) #3
  br label %251

251:                                              ; preds = %250, %124
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %33) #3
  br label %252

252:                                              ; preds = %251, %120
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %32) #3
  br label %253

253:                                              ; preds = %252
  %254 = load ptr, ptr %3, align 8
  %255 = load i32, ptr %4, align 4
  %256 = insertvalue { ptr, i32 } poison, ptr %254, 0
  %257 = insertvalue { ptr, i32 } %256, i32 %255, 1
  resume { ptr, i32 } %257
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN8my_graphD2Ev(ptr noundef nonnull align 8 dereferenceable(312) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTV8my_graph, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 6
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %4) #3
  %5 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 5
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %5) #3
  %6 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 4
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %6) #3
  %7 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 3
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %7) #3
  %8 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 2
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %8) #3
  %9 = getelementptr inbounds nuw %class.my_graph, ptr %3, i32 0, i32 1
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %9) #3
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline norecurse optnone uwtable
define hidden noundef i32 @main() #6 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  %2 = call noundef i32 @_ZN3adf5graph4initEv(ptr noundef nonnull align 8 dereferenceable(24) @mygraph)
  %3 = call noundef i32 @_ZN3adf5graph3runEi(ptr noundef nonnull align 8 dereferenceable(24) @mygraph, i32 noundef 4)
  %4 = call noundef i32 @_ZN3adf5graph3endEv(ptr noundef nonnull align 8 dereferenceable(24) @mygraph)
  ret i32 0
}

declare noundef i32 @_ZN3adf5graph4initEv(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph3runEi(ptr noundef nonnull align 8 dereferenceable(24), i32 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph3endEv(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare void @_ZN3adf5graphC2Ev(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare void @_ZN3adf11output_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48)) unnamed_addr #1

declare i32 @__gxx_personality_v0(...)

declare void @_ZN3adf10input_plioC1Ev(ptr noundef nonnull align 8 dereferenceable(48)) unnamed_addr #1

declare void @_ZN3adf11output_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::output_plio") align 8, i32 noundef, ptr noundef, double noundef, i1 noundef zeroext) #1

; Function Attrs: nounwind
declare void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %9, i32 0, i32 0
  %11 = call noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %9)
  %12 = load ptr, ptr %6, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcRKS3_(ptr noundef nonnull align 8 dereferenceable(8) %10, ptr noundef %11, ptr noundef nonnull align 1 dereferenceable(1) %12)
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %22

16:                                               ; preds = %3
  %17 = load ptr, ptr %5, align 8
  %18 = load ptr, ptr %5, align 8
  %19 = invoke noundef i64 @_ZNSt11char_traitsIcE6lengthEPKc(ptr noundef %18)
          to label %20 unwind label %28

20:                                               ; preds = %16
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 %19
  br label %25

22:                                               ; preds = %3
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds nuw i8, ptr %23, i64 -1
  br label %25

25:                                               ; preds = %22, %20
  %26 = phi ptr [ %21, %20 ], [ %24, %22 ]
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_(ptr noundef nonnull align 8 dereferenceable(32) %9, ptr noundef %13, ptr noundef %26)
          to label %27 unwind label %28

27:                                               ; preds = %25
  ret void

28:                                               ; preds = %25, %16
  %29 = landingpad { ptr, i32 }
          cleanup
  %30 = extractvalue { ptr, i32 } %29, 0
  store ptr %30, ptr %7, align 8
  %31 = extractvalue { ptr, i32 } %29, 1
  store i32 %31, ptr %8, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %10) #3
  br label %32

32:                                               ; preds = %28
  %33 = load ptr, ptr %7, align 8
  %34 = load i32, ptr %8, align 4
  %35 = insertvalue { ptr, i32 } poison, ptr %33, 0
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1
  resume { ptr, i32 } %36
}

declare noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf11output_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48), ptr noundef nonnull align 8 dereferenceable(48)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 24) ({ [5 x ptr] }, ptr @_ZTVN3adf11output_plioE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.adf::output_plio", ptr %3, i32 0, i32 1
  call void @_ZN3adf6vectorINS_4portINS_9direction2inEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4) #3
  call void @_ZN3adf4PLIOD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %4 unwind label %6

4:                                                ; preds = %1
  %5 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 0
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #3
  ret void

6:                                                ; preds = %1
  %7 = landingpad { ptr, i32 }
          catch ptr null
  %8 = extractvalue { ptr, i32 } %7, 0
  call void @__clang_call_terminate(ptr %8) #16
  unreachable
}

; Function Attrs: nounwind
declare void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

declare void @_ZN3adf10input_plio6createENS_9plio_typeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEdb(ptr dead_on_unwind writable sret(%"class.adf::input_plio") align 8, i32 noundef, ptr noundef, double noundef, i1 noundef zeroext) #1

declare noundef nonnull align 8 dereferenceable(48) ptr @_ZN3adf10input_plioaSERKS0_(ptr noundef nonnull align 8 dereferenceable(48), ptr noundef nonnull align 8 dereferenceable(48)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 24) ({ [5 x ptr] }, ptr @_ZTVN3adf10input_plioE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.adf::input_plio", ptr %3, i32 0, i32 1
  call void @_ZN3adf6vectorINS_4portINS_9direction3outEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4) #3
  call void @_ZN3adf4PLIOD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEC2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.adf::connect", align 8
  %6 = alloca %"class.adf::connect", align 8
  store ptr %0, ptr %2, align 8
  %7 = load ptr, ptr %2, align 8
  call void @_ZN3adf5graphC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %7)
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE, i32 0, i32 0, i32 2), ptr %7, align 8
  %8 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 1
  invoke void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %8)
          to label %9 unwind label %26

9:                                                ; preds = %1
  %10 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 2
  invoke void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10)
          to label %11 unwind label %30

11:                                               ; preds = %9
  %12 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %12)
          to label %13 unwind label %34

13:                                               ; preds = %11
  %14 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 1
  %15 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %14, i64 noundef 0) #3
  %16 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 3
  %17 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %16, i32 0, i32 1
  %18 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %17, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction2inEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %15, ptr noundef nonnull align 8 dereferenceable(16) %18)
          to label %19 unwind label %38

19:                                               ; preds = %13
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %20 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 3
  %21 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %20, i32 0, i32 2
  %22 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %21, i64 noundef 0) #3
  %23 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %7, i32 0, i32 2
  %24 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %23, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %6, ptr noundef nonnull align 8 dereferenceable(16) %22, ptr noundef nonnull align 8 dereferenceable(16) %24)
          to label %25 unwind label %38

25:                                               ; preds = %19
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  ret void

26:                                               ; preds = %1
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %3, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %4, align 4
  br label %44

30:                                               ; preds = %9
  %31 = landingpad { ptr, i32 }
          cleanup
  %32 = extractvalue { ptr, i32 } %31, 0
  store ptr %32, ptr %3, align 8
  %33 = extractvalue { ptr, i32 } %31, 1
  store i32 %33, ptr %4, align 4
  br label %43

34:                                               ; preds = %11
  %35 = landingpad { ptr, i32 }
          cleanup
  %36 = extractvalue { ptr, i32 } %35, 0
  store ptr %36, ptr %3, align 8
  %37 = extractvalue { ptr, i32 } %35, 1
  store i32 %37, ptr %4, align 4
  br label %42

38:                                               ; preds = %19, %13
  %39 = landingpad { ptr, i32 }
          cleanup
  %40 = extractvalue { ptr, i32 } %39, 0
  store ptr %40, ptr %3, align 8
  %41 = extractvalue { ptr, i32 } %39, 1
  store i32 %41, ptr %4, align 4
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %12) #3
  br label %42

42:                                               ; preds = %38, %34
  call void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  br label %43

43:                                               ; preds = %42, %30
  call void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %8) #3
  br label %44

44:                                               ; preds = %43, %26
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %7) #3
  br label %45

45:                                               ; preds = %44
  %46 = load ptr, ptr %3, align 8
  %47 = load i32, ptr %4, align 4
  %48 = insertvalue { ptr, i32 } poison, ptr %46, 0
  %49 = insertvalue { ptr, i32 } %48, i32 %47, 1
  resume { ptr, i32 } %49
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = call noundef i64 @_ZNKSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %5) #3
  call void @_ZN3adf8api_impl17checkVectorAccessEmm(i64 noundef %6, i64 noundef %7)
  %8 = load i64, ptr %4, align 8
  %9 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EEixEm(ptr noundef nonnull align 8 dereferenceable(24) %5, i64 noundef %8) #3
  ret ptr %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::array", ptr %5, i32 0, i32 0
  %7 = load i64, ptr %4, align 8
  %8 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt14__array_traitsIN3adf4portINS0_9direction2inEEELm1EE6_S_refERA1_KS4_m(ptr noundef nonnull align 8 dereferenceable(16) %6, i64 noundef %7) #3
  ret ptr %8
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(16) %2) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 4
  %8 = alloca { i64, i32 }, align 8
  %9 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 8
  %10 = alloca { i64, i32 }, align 8
  %11 = alloca { i64, i32 }, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  %16 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %"class.adf::port.16", ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds nuw %"class.adf::port", ptr %19, i32 0, i32 0
  %21 = call { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
  store { i64, i32 } %21, ptr %8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 8 %8, i64 12, i1 false)
  %22 = call { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
  store { i64, i32 } %22, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %9, ptr align 8 %10, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %11, ptr align 4 %7, i64 12, i1 false)
  %23 = getelementptr inbounds nuw { i64, i32 }, ptr %11, i32 0, i32 0
  %24 = load i64, ptr %23, align 4
  %25 = getelementptr inbounds nuw { i64, i32 }, ptr %11, i32 0, i32 1
  %26 = load i32, ptr %25, align 4
  invoke void @_ZN3adf8api_impl12connectPortsERSt10shared_ptrINS_11ConnectImplEERS1_INS_8PortImplEES7_NS0_24ConnectTemplateParameterES8_(ptr noundef nonnull align 8 dereferenceable(16) %16, ptr noundef nonnull align 8 dereferenceable(16) %18, ptr noundef nonnull align 8 dereferenceable(16) %20, i64 %24, i32 %26, ptr noundef byval(%"struct.adf::api_impl::ConnectTemplateParameter") align 8 %9)
          to label %27 unwind label %28

27:                                               ; preds = %3
  ret void

28:                                               ; preds = %3
  %29 = landingpad { ptr, i32 }
          cleanup
  %30 = extractvalue { ptr, i32 } %29, 0
  store ptr %30, ptr %12, align 8
  %31 = extractvalue { ptr, i32 } %29, 1
  store i32 %31, ptr %13, align 4
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  br label %32

32:                                               ; preds = %28
  %33 = load ptr, ptr %12, align 8
  %34 = load i32, ptr %13, align 4
  %35 = insertvalue { ptr, i32 } poison, ptr %33, 0
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1
  resume { ptr, i32 } %36
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::connect", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::array.15", ptr %5, i32 0, i32 0
  %7 = load i64, ptr %4, align 8
  %8 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt14__array_traitsIN3adf4portINS0_9direction3outEEELm1EE6_S_refERA1_KS4_m(ptr noundef nonnull align 8 dereferenceable(16) %6, i64 noundef %7) #3
  ret ptr %8
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = call noundef i64 @_ZNKSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %5) #3
  call void @_ZN3adf8api_impl17checkVectorAccessEmm(i64 noundef %6, i64 noundef %7)
  %8 = load i64, ptr %4, align 8
  %9 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EEixEm(ptr noundef nonnull align 8 dereferenceable(24) %5, i64 noundef %8) #3
  ret ptr %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EEE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %3, i32 0, i32 3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %4) #3
  %5 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %3, i32 0, i32 2
  call void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %6 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_graph", ptr %3, i32 0, i32 1
  call void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN3adf5graphE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.adf::graph", ptr %3, i32 0, i32 1
  call void @_ZNSt10shared_ptrIN3adf9GraphImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN8my_graphD0Ev(ptr noundef nonnull align 8 dereferenceable(312) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN8my_graphD2Ev(ptr noundef nonnull align 8 dereferenceable(312) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 312) #17
  ret void
}

declare noundef i32 @_ZN3adf5graph3runEv(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4waitEv(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4waitEj(ptr noundef nonnull align 8 dereferenceable(24), i32 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6resumeEv(ptr noundef nonnull align 8 dereferenceable(24)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph3endEj(ptr noundef nonnull align 8 dereferenceable(24), i32 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEa(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i8 noundef signext) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKam(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEh(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i8 noundef zeroext) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKhm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEs(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i16 noundef signext) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKsm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEt(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i16 noundef zeroext) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKtm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEi(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i32 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKim(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEj(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i32 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKjm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEx(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKxm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEy(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKym(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEf(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), float noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPKfm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i32) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cint32(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), i64) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cint32m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE8bfloat16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK8bfloat16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7float16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7float16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE7bfloat8(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK7bfloat8m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6float8(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6float8m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIaEEPKam(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIhEEPKhm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIsEEPKsm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferItEEPKtm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIiEEPKim(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIjEEPKjm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIxEEPKxm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIyEEPKym(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferIfEEPKfm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI6cint16EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI6cint32EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI6cfloatEEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI9cbfloat16EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI8bfloat16EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI7float16EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI7bfloat8EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_13shared_bufferI6float8EEPKS2_m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 1, ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERa(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPam(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERh(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPhm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERs(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(2)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPsm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERt(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(2)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPtm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERi(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(4)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPim(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERj(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(4)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPjm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERx(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPxm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERy(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(8)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPym(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEERf(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(4)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEPfm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(4)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cint32(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(8)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cint32m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER8bfloat16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(2)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP8bfloat16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7float16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(2)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7float16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER7bfloat8(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP7bfloat8m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6float8(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6float8m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE6cfloat(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), <2 x float>) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK6cfloatm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER6cfloat(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 4 dereferenceable(8)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP6cfloatm(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEE9cbfloat16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph6updateERNS_4portINS_9direction2inEEEPK9cbfloat16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEER9cbfloat16(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 2 dereferenceable(4)) unnamed_addr #1

declare noundef i32 @_ZN3adf5graph4readERNS_4portINS_9direction5inoutEEEP9cbfloat16m(ptr noundef nonnull align 8 dereferenceable(24), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef, i64 noundef) unnamed_addr #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 2
  %5 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 0
  %6 = call noundef ptr @_ZNSt14pointer_traitsIPcE10pointer_toERc(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  ret ptr %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcRKS3_(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %6, align 8
  call void @_ZNSaIcEC2ERKS_(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef nonnull align 1 dereferenceable(1) %8) #3
  %9 = getelementptr inbounds nuw %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", ptr %7, i32 0, i32 0
  %10 = load ptr, ptr %5, align 8
  store ptr %10, ptr %9, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"struct.std::__false_type", align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPKcEEvT_S8_St12__false_type(ptr noundef nonnull align 8 dereferenceable(32) %8, ptr noundef %9, ptr noundef %10)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZNSt11char_traitsIcE6lengthEPKc(ptr noundef %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  store ptr %5, ptr %2, align 8
  br label %6

6:                                                ; preds = %16, %1
  %7 = load ptr, ptr %2, align 8
  %8 = load i8, ptr %7, align 1
  %9 = call i1 @llvm.is.constant.i8(i8 %8)
  br i1 %9, label %10, label %14

10:                                               ; preds = %6
  %11 = load ptr, ptr %2, align 8
  %12 = load i8, ptr %11, align 1
  %13 = icmp ne i8 %12, 0
  br label %14

14:                                               ; preds = %10, %6
  %15 = phi i1 [ false, %6 ], [ %13, %10 ]
  br i1 %15, label %16, label %19

16:                                               ; preds = %14
  %17 = load ptr, ptr %2, align 8
  %18 = getelementptr inbounds nuw i8, ptr %17, i32 1
  store ptr %18, ptr %2, align 8
  br label %6, !llvm.loop !5

19:                                               ; preds = %14
  %20 = load ptr, ptr %2, align 8
  %21 = load i8, ptr %20, align 1
  %22 = call noundef i1 @llvm.is.constant.i8(i8 %21)
  br i1 %22, label %23, label %26

23:                                               ; preds = %19
  %24 = load ptr, ptr %4, align 8
  %25 = call noundef i64 @_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc(ptr noundef %24)
  store i64 %25, ptr %3, align 8
  br label %29

26:                                               ; preds = %19
  %27 = load ptr, ptr %4, align 8
  %28 = call i64 @strlen(ptr noundef %27) #3
  store i64 %28, ptr %3, align 8
  br label %29

29:                                               ; preds = %26, %23
  %30 = load i64, ptr %3, align 8
  ret i64 %30
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIcED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNSt14pointer_traitsIPcE10pointer_toERc(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: nounwind
declare void @_ZNSaIcEC2ERKS_(ptr noundef nonnull align 1 dereferenceable(1), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPKcEEvT_S8_St12__false_type(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca %"struct.std::__false_type", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %"struct.std::forward_iterator_tag", align 1
  %9 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load ptr, ptr %7, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(32) %10, ptr noundef %11, ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPKcEEvT_S8_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca %"struct.std::forward_iterator_tag", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %11 = load ptr, ptr %5, align 8
  %12 = load ptr, ptr %6, align 8
  %13 = call noundef zeroext i1 @_ZN9__gnu_cxx17__is_null_pointerIKcEEbPT_(ptr noundef %12)
  br i1 %13, label %14, label %19

14:                                               ; preds = %3
  %15 = load ptr, ptr %6, align 8
  %16 = load ptr, ptr %7, align 8
  %17 = icmp ne ptr %15, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %14
  call void @_ZSt19__throw_logic_errorPKc(ptr noundef @.str.7) #18
  unreachable

19:                                               ; preds = %14, %3
  %20 = load ptr, ptr %6, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = call noundef i64 @_ZSt8distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_(ptr noundef %20, ptr noundef %21)
  store i64 %22, ptr %8, align 8
  %23 = load i64, ptr %8, align 8
  %24 = icmp ugt i64 %23, 15
  br i1 %24, label %25, label %28

25:                                               ; preds = %19
  %26 = call noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(8) %8, i64 noundef 0)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEPc(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef %26)
  %27 = load i64, ptr %8, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_capacityEm(ptr noundef nonnull align 8 dereferenceable(32) %11, i64 noundef %27)
  br label %28

28:                                               ; preds = %25, %19
  %29 = invoke noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %11)
          to label %30 unwind label %33

30:                                               ; preds = %28
  %31 = load ptr, ptr %6, align 8
  %32 = load ptr, ptr %7, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_(ptr noundef %29, ptr noundef %31, ptr noundef %32) #3
  br label %46

33:                                               ; preds = %28
  %34 = landingpad { ptr, i32 }
          catch ptr null
  %35 = extractvalue { ptr, i32 } %34, 0
  store ptr %35, ptr %9, align 8
  %36 = extractvalue { ptr, i32 } %34, 1
  store i32 %36, ptr %10, align 4
  br label %37

37:                                               ; preds = %33
  %38 = load ptr, ptr %9, align 8
  %39 = call ptr @__cxa_begin_catch(ptr %38) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(ptr noundef nonnull align 8 dereferenceable(32) %11)
          to label %40 unwind label %41

40:                                               ; preds = %37
  invoke void @__cxa_rethrow() #18
          to label %56 unwind label %41

41:                                               ; preds = %40, %37
  %42 = landingpad { ptr, i32 }
          cleanup
  %43 = extractvalue { ptr, i32 } %42, 0
  store ptr %43, ptr %9, align 8
  %44 = extractvalue { ptr, i32 } %42, 1
  store i32 %44, ptr %10, align 4
  invoke void @__cxa_end_catch()
          to label %45 unwind label %53

45:                                               ; preds = %41
  br label %48

46:                                               ; preds = %30
  %47 = load i64, ptr %8, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_set_lengthEm(ptr noundef nonnull align 8 dereferenceable(32) %11, i64 noundef %47)
  ret void

48:                                               ; preds = %45
  %49 = load ptr, ptr %9, align 8
  %50 = load i32, ptr %10, align 4
  %51 = insertvalue { ptr, i32 } poison, ptr %49, 0
  %52 = insertvalue { ptr, i32 } %51, i32 %50, 1
  resume { ptr, i32 } %52

53:                                               ; preds = %41
  %54 = landingpad { ptr, i32 }
          catch ptr null
  %55 = extractvalue { ptr, i32 } %54, 0
  call void @__clang_call_terminate(ptr %55) #16
  unreachable

56:                                               ; preds = %40
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef zeroext i1 @_ZN9__gnu_cxx17__is_null_pointerIKcEEbPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  ret i1 %4
}

; Function Attrs: noreturn
declare void @_ZSt19__throw_logic_errorPKc(ptr noundef) #7

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZSt8distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"struct.std::random_access_iterator_tag", align 1
  %6 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = load ptr, ptr %4, align 8
  call void @_ZSt19__iterator_categoryIPKcENSt15iterator_traitsIT_E17iterator_categoryERKS3_(ptr noundef nonnull align 8 dereferenceable(8) %3)
  %9 = call noundef i64 @_ZSt10__distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag(ptr noundef %7, ptr noundef %8)
  ret i64 %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEPc(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  %7 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %5, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", ptr %7, i32 0, i32 0
  store ptr %6, ptr %8, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 8 dereferenceable(8) %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %8, align 8
  %10 = call noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8max_sizeEv(ptr noundef nonnull align 8 dereferenceable(32) %7) #3
  %11 = icmp ugt i64 %9, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %3
  call void @_ZSt20__throw_length_errorPKc(ptr noundef @.str.8) #18
  unreachable

13:                                               ; preds = %3
  %14 = load ptr, ptr %5, align 8
  %15 = load i64, ptr %14, align 8
  %16 = load i64, ptr %6, align 8
  %17 = icmp ugt i64 %15, %16
  br i1 %17, label %18, label %36

18:                                               ; preds = %13
  %19 = load ptr, ptr %5, align 8
  %20 = load i64, ptr %19, align 8
  %21 = load i64, ptr %6, align 8
  %22 = mul i64 2, %21
  %23 = icmp ult i64 %20, %22
  br i1 %23, label %24, label %36

24:                                               ; preds = %18
  %25 = load i64, ptr %6, align 8
  %26 = mul i64 2, %25
  %27 = load ptr, ptr %5, align 8
  store i64 %26, ptr %27, align 8
  %28 = load ptr, ptr %5, align 8
  %29 = load i64, ptr %28, align 8
  %30 = call noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8max_sizeEv(ptr noundef nonnull align 8 dereferenceable(32) %7) #3
  %31 = icmp ugt i64 %29, %30
  br i1 %31, label %32, label %35

32:                                               ; preds = %24
  %33 = call noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8max_sizeEv(ptr noundef nonnull align 8 dereferenceable(32) %7) #3
  %34 = load ptr, ptr %5, align 8
  store i64 %33, ptr %34, align 8
  br label %35

35:                                               ; preds = %32, %24
  br label %36

36:                                               ; preds = %35, %18, %13
  %37 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %7)
  %38 = load ptr, ptr %5, align 8
  %39 = load i64, ptr %38, align 8
  %40 = add i64 %39, 1
  %41 = call noundef ptr @_ZNSt16allocator_traitsISaIcEE8allocateERS0_m(ptr noundef nonnull align 1 dereferenceable(1) %37, i64 noundef %40)
  ret ptr %41
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_capacityEm(ptr noundef nonnull align 8 dereferenceable(32) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %5, i32 0, i32 2
  store i64 %6, ptr %7, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcPKcS7_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = ptrtoint ptr %9 to i64
  %12 = ptrtoint ptr %10 to i64
  %13 = sub i64 %11, %12
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_S_copyEPcPKcm(ptr noundef %7, ptr noundef %8, i64 noundef %13)
          to label %14 unwind label %15

14:                                               ; preds = %3
  ret void

15:                                               ; preds = %3
  %16 = landingpad { ptr, i32 }
          catch ptr null
  %17 = extractvalue { ptr, i32 } %16, 0
  call void @__clang_call_terminate(ptr %17) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  ret ptr %6
}

declare ptr @__cxa_begin_catch(ptr)

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call noundef zeroext i1 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_is_localEv(ptr noundef nonnull align 8 dereferenceable(32) %3)
  br i1 %4, label %8, label %5

5:                                                ; preds = %1
  %6 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 2
  %7 = load i64, ptr %6, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_destroyEm(ptr noundef nonnull align 8 dereferenceable(32) %3, i64 noundef %7) #3
  br label %8

8:                                                ; preds = %5, %1
  ret void
}

declare void @__cxa_rethrow()

declare void @__cxa_end_catch()

; Function Attrs: noinline noreturn nounwind uwtable
define linkonce_odr hidden void @__clang_call_terminate(ptr noundef %0) #8 comdat {
  %2 = call ptr @__cxa_begin_catch(ptr %0) #3
  call void @_ZSt9terminatev() #16
  unreachable
}

declare void @_ZSt9terminatev()

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_set_lengthEm(ptr noundef nonnull align 8 dereferenceable(32) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i8, align 1
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %6 = load ptr, ptr %3, align 8
  %7 = load i64, ptr %4, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_lengthEm(ptr noundef nonnull align 8 dereferenceable(32) %6, i64 noundef %7)
  %8 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %6)
  %9 = load i64, ptr %4, align 8
  %10 = getelementptr inbounds nuw i8, ptr %8, i64 %9
  store i8 0, ptr %5, align 1
  call void @_ZNSt11char_traitsIcE6assignERcRKc(ptr noundef nonnull align 1 dereferenceable(1) %10, ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZSt10__distanceIPKcENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag(ptr noundef %0, ptr noundef %1) #5 comdat {
  %3 = alloca %"struct.std::random_access_iterator_tag", align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = ptrtoint ptr %6 to i64
  %9 = ptrtoint ptr %7 to i64
  %10 = sub i64 %8, %9
  ret i64 %10
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZSt19__iterator_categoryIPKcENSt15iterator_traitsIT_E17iterator_categoryERKS3_(ptr noundef nonnull align 8 dereferenceable(8) %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8max_sizeEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = invoke noundef nonnull align 1 dereferenceable(1) ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %5 unwind label %9

5:                                                ; preds = %1
  %6 = call noundef i64 @_ZNSt16allocator_traitsISaIcEE8max_sizeERKS0_(ptr noundef nonnull align 1 dereferenceable(1) %4) #3
  %7 = sub i64 %6, 1
  %8 = udiv i64 %7, 2
  ret i64 %8

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          catch ptr null
  %11 = extractvalue { ptr, i32 } %10, 0
  call void @__clang_call_terminate(ptr %11) #16
  unreachable
}

; Function Attrs: noreturn
declare void @_ZSt20__throw_length_errorPKc(ptr noundef) #7

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt16allocator_traitsISaIcEE8allocateERS0_m(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = call noundef ptr @_ZN9__gnu_cxx13new_allocatorIcE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %5, i64 noundef %6, ptr noundef null)
  ret ptr %7
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNSt16allocator_traitsISaIcEE8max_sizeERKS0_(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call noundef i64 @_ZNK9__gnu_cxx13new_allocatorIcE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret i64 %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef nonnull align 1 dereferenceable(1) ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNK9__gnu_cxx13new_allocatorIcE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret i64 -1
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZN9__gnu_cxx13new_allocatorIcE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i64, ptr %5, align 8
  %9 = call noundef i64 @_ZNK9__gnu_cxx13new_allocatorIcE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  %10 = icmp ugt i64 %8, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @_ZSt17__throw_bad_allocv() #18
  unreachable

12:                                               ; preds = %3
  %13 = load i64, ptr %5, align 8
  %14 = mul i64 %13, 1
  %15 = call noalias noundef nonnull ptr @_Znwm(i64 noundef %14) #19
  ret ptr %15
}

; Function Attrs: noreturn
declare void @_ZSt17__throw_bad_allocv() #7

; Function Attrs: nobuiltin allocsize(0)
declare noundef nonnull ptr @_Znwm(i64 noundef) #9

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_S_copyEPcPKcm(ptr noundef %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load i64, ptr %6, align 8
  %8 = icmp eq i64 %7, 1
  br i1 %8, label %9, label %12

9:                                                ; preds = %3
  %10 = load ptr, ptr %4, align 8
  %11 = load ptr, ptr %5, align 8
  call void @_ZNSt11char_traitsIcE6assignERcRKc(ptr noundef nonnull align 1 dereferenceable(1) %10, ptr noundef nonnull align 1 dereferenceable(1) %11) #3
  br label %17

12:                                               ; preds = %3
  %13 = load ptr, ptr %4, align 8
  %14 = load ptr, ptr %5, align 8
  %15 = load i64, ptr %6, align 8
  %16 = call noundef ptr @_ZNSt11char_traitsIcE4copyEPcPKcm(ptr noundef %13, ptr noundef %14, i64 noundef %15)
  br label %17

17:                                               ; preds = %12, %9
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt11char_traitsIcE6assignERcRKc(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  %6 = load i8, ptr %5, align 1
  %7 = load ptr, ptr %3, align 8
  store i8 %6, ptr %7, align 1
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNSt11char_traitsIcE4copyEPcPKcm(ptr noundef %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store i64 %2, ptr %7, align 8
  %8 = load i64, ptr %7, align 8
  %9 = icmp eq i64 %8, 0
  br i1 %9, label %10, label %12

10:                                               ; preds = %3
  %11 = load ptr, ptr %5, align 8
  store ptr %11, ptr %4, align 8
  br label %16

12:                                               ; preds = %3
  %13 = load ptr, ptr %5, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = load i64, ptr %7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %13, ptr align 1 %14, i64 %15, i1 false)
  store ptr %13, ptr %4, align 8
  br label %16

16:                                               ; preds = %12, %10
  %17 = load ptr, ptr %4, align 8
  ret ptr %17
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias nocapture writeonly, ptr noalias nocapture readonly, i64, i1 immarg) #10

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef zeroext i1 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_is_localEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %3)
  %5 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %3)
  %6 = icmp eq ptr %4, %5
  ret i1 %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_destroyEm(ptr noundef nonnull align 8 dereferenceable(32) %0, i64 noundef %1) #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %5)
  %7 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %5)
  %8 = load i64, ptr %4, align 8
  %9 = add i64 %8, 1
  invoke void @_ZNSt16allocator_traitsISaIcEE10deallocateERS0_Pcm(ptr noundef nonnull align 1 dereferenceable(1) %6, ptr noundef %7, i64 noundef %9)
          to label %10 unwind label %11

10:                                               ; preds = %2
  ret void

11:                                               ; preds = %2
  %12 = landingpad { ptr, i32 }
          catch ptr null
  %13 = extractvalue { ptr, i32 } %12, 0
  call void @__clang_call_terminate(ptr %13) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 2
  %5 = getelementptr inbounds [16 x i8], ptr %4, i64 0, i64 0
  %6 = call noundef ptr @_ZNSt14pointer_traitsIPKcE10pointer_toERS0_(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  ret ptr %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNSt14pointer_traitsIPKcE10pointer_toERS0_(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt16allocator_traitsISaIcEE10deallocateERS0_Pcm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIcE10deallocateEPcm(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIcE10deallocateEPcm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPv(ptr noundef) #11

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_lengthEm(ptr noundef nonnull align 8 dereferenceable(32) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %5, i32 0, i32 1
  store i64 %6, ptr %7, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZN9__gnu_cxx11char_traitsIcE6lengthEPKc(ptr noundef %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i8, align 1
  store ptr %0, ptr %2, align 8
  store i64 0, ptr %3, align 8
  br label %5

5:                                                ; preds = %11, %1
  %6 = load ptr, ptr %2, align 8
  %7 = load i64, ptr %3, align 8
  %8 = getelementptr inbounds nuw i8, ptr %6, i64 %7
  store i8 0, ptr %4, align 1
  %9 = call noundef zeroext i1 @_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_(ptr noundef nonnull align 1 dereferenceable(1) %8, ptr noundef nonnull align 1 dereferenceable(1) %4)
  %10 = xor i1 %9, true
  br i1 %10, label %11, label %14

11:                                               ; preds = %5
  %12 = load i64, ptr %3, align 8
  %13 = add i64 %12, 1
  store i64 %13, ptr %3, align 8
  br label %5, !llvm.loop !7

14:                                               ; preds = %5
  %15 = load i64, ptr %3, align 8
  ret i64 %15
}

; Function Attrs: nounwind
declare i64 @strlen(ptr noundef) #2

; Function Attrs: convergent nocallback nofree nosync nounwind willreturn memory(none)
declare i1 @llvm.is.constant.i8(i8) #12

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef zeroext i1 @_ZN9__gnu_cxx11char_traitsIcE2eqERKcS3_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i8, ptr %5, align 1
  %7 = sext i8 %6 to i32
  %8 = load ptr, ptr %4, align 8
  %9 = load i8, ptr %8, align 1
  %10 = sext i8 %9 to i32
  %11 = icmp eq i32 %7, %10
  ret i1 %11
}

; Function Attrs: nounwind
declare void @_ZNSaIcED2Ev(ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6vectorINS_4portINS_9direction2inEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf4PLIOD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf6IoAttrD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf11output_plioD0Ev(ptr noundef nonnull align 8 dereferenceable(48) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf11output_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 48) #17
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef i32 @_ZN3adf4PLIO4typeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret i32 1
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEES4_EvT_S6_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEES4_EvT_S6_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEEEvT_S6_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 16
  invoke void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction2inEEEEvT_S6_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction2inEEEEEvT_S8_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction2inEEEEEvT_S8_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyIN3adf4portINS0_9direction2inEEEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.adf::port", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !8

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIN3adf4portINS0_9direction2inEEEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf4portINS_9direction2inEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf4portINS_9direction2inEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::port", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.13", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_count", ptr %3, i32 0, i32 0
  %5 = load ptr, ptr %4, align 8
  %6 = icmp ne ptr %5, null
  br i1 %6, label %7, label %10

7:                                                ; preds = %1
  %8 = getelementptr inbounds nuw %"class.std::__shared_count", ptr %3, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  call void @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  br label %10

10:                                               ; preds = %7, %1
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt16_Sp_counted_baseILN9__gnu_cxx12_Lock_policyE2EE10_M_releaseEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::_Sp_counted_base", ptr %3, i32 0, i32 1
  %5 = invoke noundef i32 @_ZN9__gnu_cxxL27__exchange_and_add_dispatchEPii(ptr noundef %4, i32 noundef -1)
          to label %6 unwind label %22

6:                                                ; preds = %1
  %7 = icmp eq i32 %5, 1
  br i1 %7, label %8, label %21

8:                                                ; preds = %6
  %9 = load ptr, ptr %3, align 8
  %10 = getelementptr inbounds ptr, ptr %9, i64 2
  %11 = load ptr, ptr %10, align 8
  call void %11(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  %12 = getelementptr inbounds nuw %"class.std::_Sp_counted_base", ptr %3, i32 0, i32 2
  %13 = invoke noundef i32 @_ZN9__gnu_cxxL27__exchange_and_add_dispatchEPii(ptr noundef %12, i32 noundef -1)
          to label %14 unwind label %22

14:                                               ; preds = %8
  %15 = icmp eq i32 %13, 1
  br i1 %15, label %16, label %20

16:                                               ; preds = %14
  %17 = load ptr, ptr %3, align 8
  %18 = getelementptr inbounds ptr, ptr %17, i64 3
  %19 = load ptr, ptr %18, align 8
  call void %19(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  br label %20

20:                                               ; preds = %16, %14
  br label %21

21:                                               ; preds = %20, %6
  ret void

22:                                               ; preds = %8, %1
  %23 = landingpad { ptr, i32 }
          catch ptr null
  %24 = extractvalue { ptr, i32 } %23, 0
  call void @__clang_call_terminate(ptr %24) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define internal noundef i32 @_ZN9__gnu_cxxL27__exchange_and_add_dispatchEPii(ptr noundef %0, i32 noundef %1) #4 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store i32 %1, ptr %5, align 4
  %6 = call noundef i32 @_ZL18__gthread_active_pv()
  %7 = icmp ne i32 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %2
  %9 = load ptr, ptr %4, align 8
  %10 = load i32, ptr %5, align 4
  %11 = call noundef i32 @_ZN9__gnu_cxxL18__exchange_and_addEPVii(ptr noundef %9, i32 noundef %10)
  store i32 %11, ptr %3, align 4
  br label %16

12:                                               ; preds = %2
  %13 = load ptr, ptr %4, align 8
  %14 = load i32, ptr %5, align 4
  %15 = call noundef i32 @_ZN9__gnu_cxxL25__exchange_and_add_singleEPii(ptr noundef %13, i32 noundef %14)
  store i32 %15, ptr %3, align 4
  br label %16

16:                                               ; preds = %12, %8
  %17 = load i32, ptr %3, align 4
  ret i32 %17
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define internal noundef i32 @_ZL18__gthread_active_pv() #5 {
  %1 = icmp ne ptr @__pthread_key_create, null
  %2 = zext i1 %1 to i32
  ret i32 %2
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define internal noundef i32 @_ZN9__gnu_cxxL18__exchange_and_addEPVii(ptr noundef %0, i32 noundef %1) #5 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %7 = load ptr, ptr %3, align 8
  %8 = load i32, ptr %4, align 4
  store i32 %8, ptr %5, align 4
  %9 = load i32, ptr %5, align 4
  %10 = atomicrmw volatile add ptr %7, i32 %9 acq_rel, align 4
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %6, align 4
  ret i32 %11
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define internal noundef i32 @_ZN9__gnu_cxxL25__exchange_and_add_singleEPii(ptr noundef %0, i32 noundef %1) #5 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = load i32, ptr %6, align 4
  store i32 %7, ptr %5, align 4
  %8 = load i32, ptr %4, align 4
  %9 = load ptr, ptr %3, align 8
  %10 = load i32, ptr %9, align 4
  %11 = add nsw i32 %10, %8
  store i32 %11, ptr %9, align 4
  %12 = load i32, ptr %5, align 4
  ret i32 %12
}

; Function Attrs: nounwind
declare extern_weak noundef i32 @__pthread_key_create(ptr noundef, ptr noundef) #2

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction2inEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction2inEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf4portINS_9direction2inEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction2inEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf4portINS_9direction2inEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction2inEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf10IoAttrImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf10IoAttrImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6IoAttrD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 24) ({ [5 x ptr] }, ptr @_ZTVN3adf6IoAttrE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.adf::IoAttr", ptr %3, i32 0, i32 1
  call void @_ZNSt10shared_ptrIN3adf10IoAttrImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6IoAttrD0Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @llvm.trap() #16
  unreachable
}

declare void @__cxa_pure_virtual() unnamed_addr

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf10IoAttrImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.1", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: cold noreturn nounwind memory(inaccessiblemem: write)
declare void @llvm.trap() #13

; Function Attrs: nobuiltin nounwind
declare void @_ZdlPvm(ptr noundef, i64 noundef) #11

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6vectorINS_4portINS_9direction3outEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10input_plioD0Ev(ptr noundef nonnull align 8 dereferenceable(48) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf10input_plioD2Ev(ptr noundef nonnull align 8 dereferenceable(48) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 48) #17
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEES4_EvT_S6_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEES4_EvT_S6_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEEEvT_S6_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 16
  invoke void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction3outEEEEvT_S6_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction3outEEEEEvT_S8_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction3outEEEEEvT_S8_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyIN3adf4portINS0_9direction3outEEEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.adf::port.16", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !9

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIN3adf4portINS0_9direction3outEEEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf4portINS_9direction3outEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf4portINS_9direction3outEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::port.16", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction3outEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction3outEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf4portINS_9direction3outEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction3outEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf4portINS_9direction3outEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction3outEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds nuw %"struct.std::array", ptr %5, i32 0, i32 0
  %7 = getelementptr inbounds [1 x %"class.adf::port"], ptr %6, i32 0, i32 0
  %8 = getelementptr inbounds %"class.adf::port", ptr %7, i64 1
  br label %9

9:                                                ; preds = %11, %1
  %10 = phi ptr [ %7, %1 ], [ %12, %11 ]
  invoke void @_ZN3adf4portINS_9direction2inEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10)
          to label %11 unwind label %15

11:                                               ; preds = %9
  %12 = getelementptr inbounds %"class.adf::port", ptr %10, i64 1
  %13 = icmp eq ptr %12, %8
  br i1 %13, label %14, label %9

14:                                               ; preds = %11
  ret void

15:                                               ; preds = %9
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  %19 = icmp eq ptr %7, %10
  br i1 %19, label %24, label %20

20:                                               ; preds = %20, %15
  %21 = phi ptr [ %10, %15 ], [ %22, %20 ]
  %22 = getelementptr inbounds %"class.adf::port", ptr %21, i64 -1
  call void @_ZN3adf4portINS_9direction2inEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %22) #3
  %23 = icmp eq ptr %22, %7
  br i1 %23, label %24, label %20

24:                                               ; preds = %20, %15
  br label %25

25:                                               ; preds = %24
  %26 = load ptr, ptr %3, align 8
  %27 = load i32, ptr %4, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds nuw %"struct.std::array.15", ptr %5, i32 0, i32 0
  %7 = getelementptr inbounds [1 x %"class.adf::port.16"], ptr %6, i32 0, i32 0
  %8 = getelementptr inbounds %"class.adf::port.16", ptr %7, i64 1
  br label %9

9:                                                ; preds = %11, %1
  %10 = phi ptr [ %7, %1 ], [ %12, %11 ]
  invoke void @_ZN3adf4portINS_9direction3outEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10)
          to label %11 unwind label %15

11:                                               ; preds = %9
  %12 = getelementptr inbounds %"class.adf::port.16", ptr %10, i64 1
  %13 = icmp eq ptr %12, %8
  br i1 %13, label %14, label %9

14:                                               ; preds = %11
  ret void

15:                                               ; preds = %9
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  %19 = icmp eq ptr %7, %10
  br i1 %19, label %24, label %20

20:                                               ; preds = %20, %15
  %21 = phi ptr [ %10, %15 ], [ %22, %20 ]
  %22 = getelementptr inbounds %"class.adf::port.16", ptr %21, i64 -1
  call void @_ZN3adf4portINS_9direction3outEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %22) #3
  %23 = icmp eq ptr %22, %7
  br i1 %23, label %24, label %20

24:                                               ; preds = %20, %15
  br label %25

25:                                               ; preds = %24
  %26 = load ptr, ptr %3, align 8
  %27 = load i32, ptr %4, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.adf::parameter", align 8
  %6 = alloca %"class.adf::parameter", align 8
  %7 = alloca %"class.adf::parameter", align 8
  %8 = alloca %"class.adf::parameter", align 8
  %9 = alloca %"class.adf::parameter", align 8
  %10 = alloca %"class.adf::parameter", align 8
  %11 = alloca i32, align 4
  %12 = alloca %"class.adf::connect", align 8
  store ptr %0, ptr %2, align 8
  %13 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(952) %13)
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %13, align 8
  %14 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 1
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %14)
          to label %15 unwind label %88

15:                                               ; preds = %1
  %16 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 2
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %16)
          to label %17 unwind label %92

17:                                               ; preds = %15
  %18 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 3
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %18)
          to label %19 unwind label %96

19:                                               ; preds = %17
  %20 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 4
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %20)
          to label %21 unwind label %100

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 5
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %22)
          to label %23 unwind label %104

23:                                               ; preds = %21
  %24 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 6
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %24)
          to label %25 unwind label %108

25:                                               ; preds = %23
  %26 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 7
  %27 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %26, i32 0, i32 0
  %28 = getelementptr inbounds %"class.adf::parameter", ptr %27, i64 4
  br label %29

29:                                               ; preds = %31, %25
  %30 = phi ptr [ %27, %25 ], [ %32, %31 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %30)
          to label %31 unwind label %112

31:                                               ; preds = %29
  %32 = getelementptr inbounds %"class.adf::parameter", ptr %30, i64 1
  %33 = icmp eq ptr %32, %28
  br i1 %33, label %34, label %29

34:                                               ; preds = %31
  %35 = call ptr @_ZTW13fft_4096_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA4096_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %5, ptr noundef nonnull align 4 dereferenceable(32768) %35)
          to label %36 unwind label %122

36:                                               ; preds = %34
  %37 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 1
  %38 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %37, ptr noundef nonnull align 8 dereferenceable(16) %5)
          to label %39 unwind label %126

39:                                               ; preds = %36
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %40 = call ptr @_ZTW13fft_2048_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA2048_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %6, ptr noundef nonnull align 4 dereferenceable(16384) %40)
          to label %41 unwind label %122

41:                                               ; preds = %39
  %42 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 2
  %43 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %42, ptr noundef nonnull align 8 dereferenceable(16) %6)
          to label %44 unwind label %130

44:                                               ; preds = %41
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  %45 = call ptr @_ZTW13fft_1024_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA1024_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %7, ptr noundef nonnull align 4 dereferenceable(8192) %45)
          to label %46 unwind label %122

46:                                               ; preds = %44
  %47 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 3
  %48 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %47, ptr noundef nonnull align 8 dereferenceable(16) %7)
          to label %49 unwind label %134

49:                                               ; preds = %46
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %7) #3
  %50 = call ptr @_ZTW12fft_512_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA512_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %8, ptr noundef nonnull align 4 dereferenceable(4096) %50)
          to label %51 unwind label %122

51:                                               ; preds = %49
  %52 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 4
  %53 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %52, ptr noundef nonnull align 8 dereferenceable(16) %8)
          to label %54 unwind label %138

54:                                               ; preds = %51
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %8) #3
  %55 = call ptr @_ZTW12fft_256_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA256_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %9, ptr noundef nonnull align 4 dereferenceable(2048) %55)
          to label %56 unwind label %122

56:                                               ; preds = %54
  %57 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 5
  %58 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %57, ptr noundef nonnull align 8 dereferenceable(16) %9)
          to label %59 unwind label %142

59:                                               ; preds = %56
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  %60 = call ptr @_ZTW12fft_128_tmp2()
  invoke void @_ZN3adf9parameter5arrayIA128_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %10, ptr noundef nonnull align 4 dereferenceable(1024) %60)
          to label %61 unwind label %122

61:                                               ; preds = %59
  %62 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 6
  %63 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %62, ptr noundef nonnull align 8 dereferenceable(16) %10)
          to label %64 unwind label %146

64:                                               ; preds = %61
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  store i32 0, ptr %11, align 4
  br label %65

65:                                               ; preds = %151, %64
  %66 = load i32, ptr %11, align 4
  %67 = icmp ult i32 %66, 4
  br i1 %67, label %68, label %154

68:                                               ; preds = %65
  %69 = load i32, ptr %11, align 4
  %70 = icmp eq i32 %69, 0
  br i1 %70, label %71, label %150

71:                                               ; preds = %68
  %72 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 2
  %73 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 7
  %74 = load i32, ptr %11, align 4
  %75 = sext i32 %74 to i64
  %76 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %73, i64 0, i64 %75
  %77 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %76, ptr noundef nonnull align 8 dereferenceable(16) %72)
          to label %78 unwind label %122

78:                                               ; preds = %71
  %79 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %13, i32 0, i32 7
  %80 = load i32, ptr %11, align 4
  %81 = sext i32 %80 to i64
  %82 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %79, i64 0, i64 %81
  %83 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %13, i32 0, i32 1
  %84 = load i32, ptr %11, align 4
  %85 = sext i32 %84 to i64
  %86 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %83, i64 0, i64 %85
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %12, ptr noundef nonnull align 8 dereferenceable(16) %82, ptr noundef nonnull align 8 dereferenceable(112) %86)
          to label %87 unwind label %122

87:                                               ; preds = %78
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %12) #3
  br label %150

88:                                               ; preds = %1
  %89 = landingpad { ptr, i32 }
          cleanup
  %90 = extractvalue { ptr, i32 } %89, 0
  store ptr %90, ptr %3, align 8
  %91 = extractvalue { ptr, i32 } %89, 1
  store i32 %91, ptr %4, align 4
  br label %169

92:                                               ; preds = %15
  %93 = landingpad { ptr, i32 }
          cleanup
  %94 = extractvalue { ptr, i32 } %93, 0
  store ptr %94, ptr %3, align 8
  %95 = extractvalue { ptr, i32 } %93, 1
  store i32 %95, ptr %4, align 4
  br label %168

96:                                               ; preds = %17
  %97 = landingpad { ptr, i32 }
          cleanup
  %98 = extractvalue { ptr, i32 } %97, 0
  store ptr %98, ptr %3, align 8
  %99 = extractvalue { ptr, i32 } %97, 1
  store i32 %99, ptr %4, align 4
  br label %167

100:                                              ; preds = %19
  %101 = landingpad { ptr, i32 }
          cleanup
  %102 = extractvalue { ptr, i32 } %101, 0
  store ptr %102, ptr %3, align 8
  %103 = extractvalue { ptr, i32 } %101, 1
  store i32 %103, ptr %4, align 4
  br label %166

104:                                              ; preds = %21
  %105 = landingpad { ptr, i32 }
          cleanup
  %106 = extractvalue { ptr, i32 } %105, 0
  store ptr %106, ptr %3, align 8
  %107 = extractvalue { ptr, i32 } %105, 1
  store i32 %107, ptr %4, align 4
  br label %165

108:                                              ; preds = %23
  %109 = landingpad { ptr, i32 }
          cleanup
  %110 = extractvalue { ptr, i32 } %109, 0
  store ptr %110, ptr %3, align 8
  %111 = extractvalue { ptr, i32 } %109, 1
  store i32 %111, ptr %4, align 4
  br label %164

112:                                              ; preds = %29
  %113 = landingpad { ptr, i32 }
          cleanup
  %114 = extractvalue { ptr, i32 } %113, 0
  store ptr %114, ptr %3, align 8
  %115 = extractvalue { ptr, i32 } %113, 1
  store i32 %115, ptr %4, align 4
  %116 = icmp eq ptr %27, %30
  br i1 %116, label %121, label %117

117:                                              ; preds = %117, %112
  %118 = phi ptr [ %30, %112 ], [ %119, %117 ]
  %119 = getelementptr inbounds %"class.adf::parameter", ptr %118, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %119) #3
  %120 = icmp eq ptr %119, %27
  br i1 %120, label %121, label %117

121:                                              ; preds = %117, %112
  br label %163

122:                                              ; preds = %78, %71, %59, %54, %49, %44, %39, %34
  %123 = landingpad { ptr, i32 }
          cleanup
  %124 = extractvalue { ptr, i32 } %123, 0
  store ptr %124, ptr %3, align 8
  %125 = extractvalue { ptr, i32 } %123, 1
  store i32 %125, ptr %4, align 4
  br label %155

126:                                              ; preds = %36
  %127 = landingpad { ptr, i32 }
          cleanup
  %128 = extractvalue { ptr, i32 } %127, 0
  store ptr %128, ptr %3, align 8
  %129 = extractvalue { ptr, i32 } %127, 1
  store i32 %129, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  br label %155

130:                                              ; preds = %41
  %131 = landingpad { ptr, i32 }
          cleanup
  %132 = extractvalue { ptr, i32 } %131, 0
  store ptr %132, ptr %3, align 8
  %133 = extractvalue { ptr, i32 } %131, 1
  store i32 %133, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  br label %155

134:                                              ; preds = %46
  %135 = landingpad { ptr, i32 }
          cleanup
  %136 = extractvalue { ptr, i32 } %135, 0
  store ptr %136, ptr %3, align 8
  %137 = extractvalue { ptr, i32 } %135, 1
  store i32 %137, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %7) #3
  br label %155

138:                                              ; preds = %51
  %139 = landingpad { ptr, i32 }
          cleanup
  %140 = extractvalue { ptr, i32 } %139, 0
  store ptr %140, ptr %3, align 8
  %141 = extractvalue { ptr, i32 } %139, 1
  store i32 %141, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %8) #3
  br label %155

142:                                              ; preds = %56
  %143 = landingpad { ptr, i32 }
          cleanup
  %144 = extractvalue { ptr, i32 } %143, 0
  store ptr %144, ptr %3, align 8
  %145 = extractvalue { ptr, i32 } %143, 1
  store i32 %145, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  br label %155

146:                                              ; preds = %61
  %147 = landingpad { ptr, i32 }
          cleanup
  %148 = extractvalue { ptr, i32 } %147, 0
  store ptr %148, ptr %3, align 8
  %149 = extractvalue { ptr, i32 } %147, 1
  store i32 %149, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  br label %155

150:                                              ; preds = %87, %68
  br label %151

151:                                              ; preds = %150
  %152 = load i32, ptr %11, align 4
  %153 = add nsw i32 %152, 1
  store i32 %153, ptr %11, align 4
  br label %65, !llvm.loop !10

154:                                              ; preds = %65
  ret void

155:                                              ; preds = %146, %142, %138, %134, %130, %126, %122
  %156 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %26, i32 0, i32 0
  %157 = getelementptr inbounds %"class.adf::parameter", ptr %156, i64 4
  br label %158

158:                                              ; preds = %158, %155
  %159 = phi ptr [ %157, %155 ], [ %160, %158 ]
  %160 = getelementptr inbounds %"class.adf::parameter", ptr %159, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %160) #3
  %161 = icmp eq ptr %160, %156
  br i1 %161, label %162, label %158

162:                                              ; preds = %158
  br label %163

163:                                              ; preds = %162, %121
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %24) #3
  br label %164

164:                                              ; preds = %163, %108
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %22) #3
  br label %165

165:                                              ; preds = %164, %104
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %20) #3
  br label %166

166:                                              ; preds = %165, %100
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %18) #3
  br label %167

167:                                              ; preds = %166, %96
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %16) #3
  br label %168

168:                                              ; preds = %167, %92
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %14) #3
  br label %169

169:                                              ; preds = %168, %88
  call void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(952) %13) #3
  br label %170

170:                                              ; preds = %169
  %171 = load ptr, ptr %3, align 8
  %172 = load i32, ptr %4, align 4
  %173 = insertvalue { ptr, i32 } poison, ptr %171, 0
  %174 = insertvalue { ptr, i32 } %173, i32 %172, 1
  resume { ptr, i32 } %174
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction2inEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(16) %2) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 4
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  %10 = alloca { i64, i32 }, align 8
  %11 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 8
  %12 = alloca { i64, i32 }, align 8
  %13 = alloca { i64, i32 }, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  %16 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %"class.adf::port", ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds nuw %"class.adf::port", ptr %19, i32 0, i32 0
  %21 = invoke { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
          to label %22 unwind label %30

22:                                               ; preds = %3
  store { i64, i32 } %21, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 8 %10, i64 12, i1 false)
  %23 = invoke { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
          to label %24 unwind label %30

24:                                               ; preds = %22
  store { i64, i32 } %23, ptr %12, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %11, ptr align 8 %12, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %13, ptr align 4 %7, i64 12, i1 false)
  %25 = getelementptr inbounds nuw { i64, i32 }, ptr %13, i32 0, i32 0
  %26 = load i64, ptr %25, align 4
  %27 = getelementptr inbounds nuw { i64, i32 }, ptr %13, i32 0, i32 1
  %28 = load i32, ptr %27, align 4
  invoke void @_ZN3adf8api_impl12connectPortsERSt10shared_ptrINS_11ConnectImplEERS1_INS_8PortImplEES7_NS0_24ConnectTemplateParameterES8_(ptr noundef nonnull align 8 dereferenceable(16) %16, ptr noundef nonnull align 8 dereferenceable(16) %18, ptr noundef nonnull align 8 dereferenceable(16) %20, i64 %26, i32 %28, ptr noundef byval(%"struct.adf::api_impl::ConnectTemplateParameter") align 8 %11)
          to label %29 unwind label %30

29:                                               ; preds = %24
  ret void

30:                                               ; preds = %24, %22, %3
  %31 = landingpad { ptr, i32 }
          cleanup
  %32 = extractvalue { ptr, i32 } %31, 0
  store ptr %32, ptr %8, align 8
  %33 = extractvalue { ptr, i32 } %31, 1
  store i32 %33, ptr %9, align 4
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  br label %34

34:                                               ; preds = %30
  %35 = load ptr, ptr %8, align 8
  %36 = load i32, ptr %9, align 4
  %37 = insertvalue { ptr, i32 } poison, ptr %35, 0
  %38 = insertvalue { ptr, i32 } %37, i32 %36, 1
  resume { ptr, i32 } %38
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(16) %2) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 4
  %8 = alloca { i64, i32 }, align 8
  %9 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 8
  %10 = alloca { i64, i32 }, align 8
  %11 = alloca { i64, i32 }, align 4
  %12 = alloca ptr, align 8
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  %16 = getelementptr inbounds nuw %"class.adf::connect", ptr %14, i32 0, i32 0
  %17 = load ptr, ptr %5, align 8
  %18 = getelementptr inbounds nuw %"class.adf::port.16", ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %6, align 8
  %20 = getelementptr inbounds nuw %"class.adf::port.16", ptr %19, i32 0, i32 0
  %21 = call { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
  store { i64, i32 } %21, ptr %8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %7, ptr align 8 %8, i64 12, i1 false)
  %22 = call { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv()
  store { i64, i32 } %22, ptr %10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %9, ptr align 8 %10, i64 12, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %11, ptr align 4 %7, i64 12, i1 false)
  %23 = getelementptr inbounds nuw { i64, i32 }, ptr %11, i32 0, i32 0
  %24 = load i64, ptr %23, align 4
  %25 = getelementptr inbounds nuw { i64, i32 }, ptr %11, i32 0, i32 1
  %26 = load i32, ptr %25, align 4
  invoke void @_ZN3adf8api_impl12connectPortsERSt10shared_ptrINS_11ConnectImplEERS1_INS_8PortImplEES7_NS0_24ConnectTemplateParameterES8_(ptr noundef nonnull align 8 dereferenceable(16) %16, ptr noundef nonnull align 8 dereferenceable(16) %18, ptr noundef nonnull align 8 dereferenceable(16) %20, i64 %24, i32 %26, ptr noundef byval(%"struct.adf::api_impl::ConnectTemplateParameter") align 8 %9)
          to label %27 unwind label %28

27:                                               ; preds = %3
  ret void

28:                                               ; preds = %3
  %29 = landingpad { ptr, i32 }
          cleanup
  %30 = extractvalue { ptr, i32 } %29, 0
  store ptr %30, ptr %12, align 8
  %31 = extractvalue { ptr, i32 } %29, 1
  store i32 %31, ptr %13, align 4
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  br label %32

32:                                               ; preds = %28
  %33 = load ptr, ptr %12, align 8
  %34 = load i32, ptr %13, align 4
  %35 = insertvalue { ptr, i32 } poison, ptr %33, 0
  %36 = insertvalue { ptr, i32 } %35, i32 %34, 1
  resume { ptr, i32 } %36
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 7
  %5 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %4, i32 0, i32 0
  %6 = getelementptr inbounds %"class.adf::parameter", ptr %5, i64 4
  br label %7

7:                                                ; preds = %7, %1
  %8 = phi ptr [ %6, %1 ], [ %9, %7 ]
  %9 = getelementptr inbounds %"class.adf::parameter", ptr %8, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  %10 = icmp eq ptr %9, %5
  br i1 %10, label %11, label %7

11:                                               ; preds = %7
  %12 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 6
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %12) #3
  %13 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 5
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %13) #3
  %14 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %14) #3
  %15 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 3
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  %16 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 2
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %16) #3
  %17 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_mono_graph", ptr %3, i32 0, i32 1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %17) #3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(952) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::array.15", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds [1 x %"class.adf::port.16"], ptr %4, i32 0, i32 0
  %6 = getelementptr inbounds %"class.adf::port.16", ptr %5, i64 1
  br label %7

7:                                                ; preds = %7, %1
  %8 = phi ptr [ %6, %1 ], [ %9, %7 ]
  %9 = getelementptr inbounds %"class.adf::port.16", ptr %8, i64 -1
  call void @_ZN3adf4portINS_9direction3outEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  %10 = icmp eq ptr %9, %5
  br i1 %10, label %11, label %7

11:                                               ; preds = %7
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::array", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds [1 x %"class.adf::port"], ptr %4, i32 0, i32 0
  %6 = getelementptr inbounds %"class.adf::port", ptr %5, i64 1
  br label %7

7:                                                ; preds = %7, %1
  %8 = phi ptr [ %6, %1 ], [ %9, %7 ]
  %9 = getelementptr inbounds %"class.adf::port", ptr %8, i64 -1
  call void @_ZN3adf4portINS_9direction2inEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  %10 = icmp eq ptr %9, %5
  br i1 %10, label %11, label %7

11:                                               ; preds = %7
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED0Ev(ptr noundef nonnull align 8 dereferenceable(1168) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch22fft_ifft_dit_1ch_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_Lj0ELj0EED2Ev(ptr noundef nonnull align 8 dereferenceable(1168) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 1168) #17
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf4portINS_9direction2inEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds nuw %"class.adf::port", ptr %5, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf8PortImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  %7 = getelementptr inbounds nuw %"class.adf::port", ptr %5, i32 0, i32 0
  invoke void @_ZN3adf8api_impl10createPortERSt10shared_ptrINS_8PortImplEENS_14port_directionE(ptr noundef nonnull align 8 dereferenceable(16) %7, i32 noundef 0)
          to label %8 unwind label %9

8:                                                ; preds = %1
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %3, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %4, align 4
  call void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %3, align 8
  %15 = load i32, ptr %4, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf8PortImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

declare void @_ZN3adf8api_impl10createPortERSt10shared_ptrINS_8PortImplEENS_14port_directionE(ptr noundef nonnull align 8 dereferenceable(16), i32 noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf8PortImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.13", ptr %3, i32 0, i32 0
  store ptr null, ptr %4, align 8
  %5 = getelementptr inbounds nuw %"class.std::__shared_ptr.13", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(8) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_count", ptr %3, i32 0, i32 0
  store ptr null, ptr %4, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf4portINS_9direction3outEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %5 = load ptr, ptr %2, align 8
  %6 = getelementptr inbounds nuw %"class.adf::port.16", ptr %5, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf8PortImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  %7 = getelementptr inbounds nuw %"class.adf::port.16", ptr %5, i32 0, i32 0
  invoke void @_ZN3adf8api_impl10createPortERSt10shared_ptrINS_8PortImplEENS_14port_directionE(ptr noundef nonnull align 8 dereferenceable(16) %7, i32 noundef 1)
          to label %8 unwind label %9

8:                                                ; preds = %1
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %3, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %4, align 4
  call void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %3, align 8
  %15 = load i32, ptr %4, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(952) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.adf::connect", align 8
  %6 = alloca %"class.std::vector.38", align 8
  %7 = alloca %"class.std::initializer_list", align 8
  %8 = alloca [1 x i32], align 4
  %9 = alloca %"class.std::allocator.40", align 1
  %10 = alloca %"struct.adf::constraint", align 8
  %11 = alloca %"class.adf::connect", align 8
  %12 = alloca %"class.std::vector.38", align 8
  %13 = alloca %"class.std::initializer_list", align 8
  %14 = alloca [1 x i32], align 4
  %15 = alloca %"class.std::allocator.40", align 1
  %16 = alloca %"struct.adf::constraint", align 8
  store ptr %0, ptr %2, align 8
  %17 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(920) %17)
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %17, align 8
  %18 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %17, i32 0, i32 1
  invoke void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %18)
          to label %19 unwind label %68

19:                                               ; preds = %1
  %20 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %17, i32 0, i32 2
  invoke void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %20)
          to label %21 unwind label %72

21:                                               ; preds = %19
  %22 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %17, i32 0, i32 1
  %23 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %22, i64 noundef 0) #3
  %24 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %17, i32 0, i32 1
  %25 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %24, i64 0, i64 0
  %26 = getelementptr inbounds nuw %"class.adf::kernel", ptr %25, i32 0, i32 0
  %27 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %26, i64 noundef 0)
          to label %28 unwind label %76

28:                                               ; preds = %21
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction2inEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %5, ptr noundef nonnull align 8 dereferenceable(16) %23, ptr noundef nonnull align 8 dereferenceable(16) %27)
          to label %29 unwind label %76

29:                                               ; preds = %28
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  store i32 2048, ptr %8, align 4
  %30 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %7, i32 0, i32 0
  store ptr %8, ptr %30, align 8
  %31 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %7, i32 0, i32 1
  store i64 1, ptr %31, align 8
  call void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %9) #3
  %32 = getelementptr inbounds nuw { ptr, i64 }, ptr %7, i32 0, i32 0
  %33 = load ptr, ptr %32, align 8
  %34 = getelementptr inbounds nuw { ptr, i64 }, ptr %7, i32 0, i32 1
  %35 = load i64, ptr %34, align 8
  invoke void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr %33, i64 %35, ptr noundef nonnull align 1 dereferenceable(1) %9)
          to label %36 unwind label %80

36:                                               ; preds = %29
  %37 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %17, i32 0, i32 1
  %38 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %37, i64 0, i64 0
  %39 = getelementptr inbounds nuw %"class.adf::kernel", ptr %38, i32 0, i32 0
  %40 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %39, i64 noundef 0)
          to label %41 unwind label %84

41:                                               ; preds = %36
  invoke void @_ZN3adf10dimensionsERNS_4portINS_9direction2inEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8 %10, ptr noundef nonnull align 8 dereferenceable(16) %40)
          to label %42 unwind label %84

42:                                               ; preds = %41
  %43 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorIjSaIjEEEaSES3_(ptr noundef nonnull align 8 dereferenceable(16) %10, ptr noundef %6)
          to label %44 unwind label %88

44:                                               ; preds = %42
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %6) #3
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %9) #3
  %45 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %17, i32 0, i32 1
  %46 = getelementptr inbounds nuw [4 x %"class.adf::kernel"], ptr %45, i64 0, i64 3
  %47 = getelementptr inbounds nuw %"class.adf::kernel", ptr %46, i32 0, i32 1
  %48 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %47, i64 noundef 0)
          to label %49 unwind label %76

49:                                               ; preds = %44
  %50 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %17, i32 0, i32 2
  %51 = call noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EEixEm(ptr noundef nonnull align 8 dereferenceable(16) %50, i64 noundef 0) #3
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEES7_(ptr noundef nonnull align 8 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %48, ptr noundef nonnull align 8 dereferenceable(16) %51)
          to label %52 unwind label %76

52:                                               ; preds = %49
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %11) #3
  store i32 2048, ptr %14, align 4
  %53 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %13, i32 0, i32 0
  store ptr %14, ptr %53, align 8
  %54 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %13, i32 0, i32 1
  store i64 1, ptr %54, align 8
  call void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %15) #3
  %55 = getelementptr inbounds nuw { ptr, i64 }, ptr %13, i32 0, i32 0
  %56 = load ptr, ptr %55, align 8
  %57 = getelementptr inbounds nuw { ptr, i64 }, ptr %13, i32 0, i32 1
  %58 = load i64, ptr %57, align 8
  invoke void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %12, ptr %56, i64 %58, ptr noundef nonnull align 1 dereferenceable(1) %15)
          to label %59 unwind label %94

59:                                               ; preds = %52
  %60 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %17, i32 0, i32 1
  %61 = getelementptr inbounds nuw [4 x %"class.adf::kernel"], ptr %60, i64 0, i64 3
  %62 = getelementptr inbounds nuw %"class.adf::kernel", ptr %61, i32 0, i32 1
  %63 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %62, i64 noundef 0)
          to label %64 unwind label %98

64:                                               ; preds = %59
  invoke void @_ZN3adf10dimensionsERNS_4portINS_9direction3outEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8 %16, ptr noundef nonnull align 8 dereferenceable(16) %63)
          to label %65 unwind label %98

65:                                               ; preds = %64
  %66 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorIjSaIjEEEaSES3_(ptr noundef nonnull align 8 dereferenceable(16) %16, ptr noundef %12)
          to label %67 unwind label %102

67:                                               ; preds = %65
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %16) #3
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %12) #3
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %15) #3
  ret void

68:                                               ; preds = %1
  %69 = landingpad { ptr, i32 }
          cleanup
  %70 = extractvalue { ptr, i32 } %69, 0
  store ptr %70, ptr %3, align 8
  %71 = extractvalue { ptr, i32 } %69, 1
  store i32 %71, ptr %4, align 4
  br label %110

72:                                               ; preds = %19
  %73 = landingpad { ptr, i32 }
          cleanup
  %74 = extractvalue { ptr, i32 } %73, 0
  store ptr %74, ptr %3, align 8
  %75 = extractvalue { ptr, i32 } %73, 1
  store i32 %75, ptr %4, align 4
  br label %109

76:                                               ; preds = %49, %44, %28, %21
  %77 = landingpad { ptr, i32 }
          cleanup
  %78 = extractvalue { ptr, i32 } %77, 0
  store ptr %78, ptr %3, align 8
  %79 = extractvalue { ptr, i32 } %77, 1
  store i32 %79, ptr %4, align 4
  br label %108

80:                                               ; preds = %29
  %81 = landingpad { ptr, i32 }
          cleanup
  %82 = extractvalue { ptr, i32 } %81, 0
  store ptr %82, ptr %3, align 8
  %83 = extractvalue { ptr, i32 } %81, 1
  store i32 %83, ptr %4, align 4
  br label %93

84:                                               ; preds = %41, %36
  %85 = landingpad { ptr, i32 }
          cleanup
  %86 = extractvalue { ptr, i32 } %85, 0
  store ptr %86, ptr %3, align 8
  %87 = extractvalue { ptr, i32 } %85, 1
  store i32 %87, ptr %4, align 4
  br label %92

88:                                               ; preds = %42
  %89 = landingpad { ptr, i32 }
          cleanup
  %90 = extractvalue { ptr, i32 } %89, 0
  store ptr %90, ptr %3, align 8
  %91 = extractvalue { ptr, i32 } %89, 1
  store i32 %91, ptr %4, align 4
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  br label %92

92:                                               ; preds = %88, %84
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %6) #3
  br label %93

93:                                               ; preds = %92, %80
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %9) #3
  br label %108

94:                                               ; preds = %52
  %95 = landingpad { ptr, i32 }
          cleanup
  %96 = extractvalue { ptr, i32 } %95, 0
  store ptr %96, ptr %3, align 8
  %97 = extractvalue { ptr, i32 } %95, 1
  store i32 %97, ptr %4, align 4
  br label %107

98:                                               ; preds = %64, %59
  %99 = landingpad { ptr, i32 }
          cleanup
  %100 = extractvalue { ptr, i32 } %99, 0
  store ptr %100, ptr %3, align 8
  %101 = extractvalue { ptr, i32 } %99, 1
  store i32 %101, ptr %4, align 4
  br label %106

102:                                              ; preds = %65
  %103 = landingpad { ptr, i32 }
          cleanup
  %104 = extractvalue { ptr, i32 } %103, 0
  store ptr %104, ptr %3, align 8
  %105 = extractvalue { ptr, i32 } %103, 1
  store i32 %105, ptr %4, align 4
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %16) #3
  br label %106

106:                                              ; preds = %102, %98
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %12) #3
  br label %107

107:                                              ; preds = %106, %94
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %15) #3
  br label %108

108:                                              ; preds = %107, %93, %76
  call void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %20) #3
  br label %109

109:                                              ; preds = %108, %72
  call void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %18) #3
  br label %110

110:                                              ; preds = %109, %68
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(920) %17) #3
  br label %111

111:                                              ; preds = %110
  %112 = load ptr, ptr %3, align 8
  %113 = load i32, ptr %4, align 4
  %114 = insertvalue { ptr, i32 } poison, ptr %112, 0
  %115 = insertvalue { ptr, i32 } %114, i32 %113, 1
  resume { ptr, i32 } %115
}

declare void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16)) unnamed_addr #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::parameter", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf13ParameterImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA4096_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(32768) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_4096_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_4096_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_4096_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_4096_tmp2)
  ret ptr %4
}

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(16)) #1

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA2048_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(16384) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_2048_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_2048_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_2048_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_2048_tmp2)
  ret ptr %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA1024_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(8192) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_1024_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_1024_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_1024_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_1024_tmp2)
  ret ptr %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA512_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(4096) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_512_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_512_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_512_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_512_tmp2)
  ret ptr %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA256_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(2048) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_256_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_256_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_256_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_256_tmp2)
  ret ptr %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA128_6cint32EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 4 dereferenceable(1024) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_128_tmp2() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_128_tmp2, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_128_tmp2()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_128_tmp2)
  ret ptr %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %0, ptr noundef nonnull align 8 dereferenceable(16) %1, ptr noundef nonnull align 8 dereferenceable(112) %2) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = getelementptr inbounds nuw %"class.adf::connect", ptr %9, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  %11 = getelementptr inbounds nuw %"class.adf::connect", ptr %9, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = getelementptr inbounds nuw %"class.adf::parameter", ptr %12, i32 0, i32 0
  %14 = load ptr, ptr %6, align 8
  %15 = getelementptr inbounds nuw %"class.adf::kernel", ptr %14, i32 0, i32 4
  invoke void @_ZN3adf8api_impl24connectParameterToKernelERSt10shared_ptrINS_11ConnectImplEERS1_INS_13ParameterImplEERS1_INS_10KernelImplEE(ptr noundef nonnull align 8 dereferenceable(16) %11, ptr noundef nonnull align 8 dereferenceable(16) %13, ptr noundef nonnull align 8 dereferenceable(16) %15)
          to label %16 unwind label %17

16:                                               ; preds = %3
  ret void

17:                                               ; preds = %3
  %18 = landingpad { ptr, i32 }
          cleanup
  %19 = extractvalue { ptr, i32 } %18, 0
  store ptr %19, ptr %7, align 8
  %20 = extractvalue { ptr, i32 } %18, 1
  store i32 %20, ptr %8, align 4
  call void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %10) #3
  br label %21

21:                                               ; preds = %17
  %22 = load ptr, ptr %7, align 8
  %23 = load i32, ptr %8, align 4
  %24 = insertvalue { ptr, i32 } poison, ptr %22, 0
  %25 = insertvalue { ptr, i32 } %24, i32 %23, 1
  resume { ptr, i32 } %25
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev(ptr noundef nonnull align 8 dereferenceable(1112) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_mono_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(1112) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 1112) #17
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EC2Ev(ptr noundef nonnull align 8 dereferenceable(920) %0) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca %"class.adf::connect", align 8
  %8 = alloca %"class.std::vector.38", align 8
  %9 = alloca %"class.std::initializer_list", align 8
  %10 = alloca [1 x i32], align 4
  %11 = alloca %"class.std::allocator.40", align 1
  %12 = alloca %"struct.adf::constraint", align 8
  %13 = alloca %"class.std::vector.38", align 8
  %14 = alloca %"class.std::initializer_list", align 8
  %15 = alloca [1 x i32], align 4
  %16 = alloca %"class.std::allocator.40", align 1
  %17 = alloca %"struct.adf::constraint", align 8
  %18 = alloca i32, align 4
  %19 = alloca i32, align 4
  %20 = alloca %"class.adf::parameter", align 8
  %21 = alloca %"class.adf::connect", align 8
  %22 = alloca %"class.adf::parameter", align 8
  %23 = alloca %"class.adf::connect", align 8
  %24 = alloca %"class.adf::parameter", align 8
  %25 = alloca %"class.adf::connect", align 8
  %26 = alloca %"class.adf::parameter", align 8
  %27 = alloca %"class.adf::parameter", align 8
  %28 = alloca %"class.adf::parameter", align 8
  %29 = alloca %"class.adf::parameter", align 8
  %30 = alloca %"class.adf::parameter", align 8
  %31 = alloca %"class.adf::parameter", align 8
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  %34 = alloca i8, align 1
  %35 = alloca %"class.adf::connect", align 8
  %36 = alloca i32, align 4
  %37 = alloca %"struct.adf::constraint.46", align 8
  %38 = alloca %"class.std::__cxx11::basic_string", align 8
  %39 = alloca %"class.std::allocator.9", align 1
  %40 = alloca %"struct.adf::constraint.47", align 8
  %41 = alloca %"class.std::vector.48", align 8
  %42 = alloca %"class.std::initializer_list.53", align 8
  %43 = alloca [1 x %"class.std::__cxx11::basic_string"], align 8
  %44 = alloca ptr, align 8
  %45 = alloca %"class.std::allocator.9", align 1
  %46 = alloca i1, align 1
  %47 = alloca %"class.std::allocator.50", align 1
  %48 = alloca %"struct.adf::constraint.54", align 8
  %49 = alloca i32, align 4
  %50 = alloca %"struct.adf::location_constraint", align 8
  %51 = alloca %"struct.adf::location_constraint", align 8
  store ptr %0, ptr %2, align 8
  %52 = load ptr, ptr %2, align 8
  call void @_ZN3adf5graphC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %52)
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %52, align 8
  %53 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %54 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %53, i32 0, i32 0
  %55 = getelementptr inbounds %"class.adf::kernel", ptr %54, i64 4
  br label %56

56:                                               ; preds = %58, %1
  %57 = phi ptr [ %54, %1 ], [ %59, %58 ]
  invoke void @_ZN3adf6kernelC1Ev(ptr noundef nonnull align 8 dereferenceable(112) %57)
          to label %58 unwind label %183

58:                                               ; preds = %56
  %59 = getelementptr inbounds %"class.adf::kernel", ptr %57, i64 1
  %60 = icmp eq ptr %59, %55
  br i1 %60, label %61, label %56

61:                                               ; preds = %58
  %62 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 4
  %63 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %62, i32 0, i32 0
  %64 = getelementptr inbounds %"class.adf::parameter", ptr %63, i64 4
  br label %65

65:                                               ; preds = %67, %61
  %66 = phi ptr [ %63, %61 ], [ %68, %67 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %66)
          to label %67 unwind label %193

67:                                               ; preds = %65
  %68 = getelementptr inbounds %"class.adf::parameter", ptr %66, i64 1
  %69 = icmp eq ptr %68, %64
  br i1 %69, label %70, label %65

70:                                               ; preds = %67
  %71 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 5
  %72 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %71, i32 0, i32 0
  %73 = getelementptr inbounds %"class.adf::parameter", ptr %72, i64 4
  br label %74

74:                                               ; preds = %76, %70
  %75 = phi ptr [ %72, %70 ], [ %77, %76 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %75)
          to label %76 unwind label %203

76:                                               ; preds = %74
  %77 = getelementptr inbounds %"class.adf::parameter", ptr %75, i64 1
  %78 = icmp eq ptr %77, %73
  br i1 %78, label %79, label %74

79:                                               ; preds = %76
  %80 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 6
  %81 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %80, i32 0, i32 0
  %82 = getelementptr inbounds %"class.adf::parameter", ptr %81, i64 4
  br label %83

83:                                               ; preds = %85, %79
  %84 = phi ptr [ %81, %79 ], [ %86, %85 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %84)
          to label %85 unwind label %213

85:                                               ; preds = %83
  %86 = getelementptr inbounds %"class.adf::parameter", ptr %84, i64 1
  %87 = icmp eq ptr %86, %82
  br i1 %87, label %88, label %83

88:                                               ; preds = %85
  %89 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 7
  %90 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %89, i32 0, i32 0
  %91 = getelementptr inbounds %"class.adf::parameter", ptr %90, i64 4
  br label %92

92:                                               ; preds = %94, %88
  %93 = phi ptr [ %90, %88 ], [ %95, %94 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %93)
          to label %94 unwind label %223

94:                                               ; preds = %92
  %95 = getelementptr inbounds %"class.adf::parameter", ptr %93, i64 1
  %96 = icmp eq ptr %95, %91
  br i1 %96, label %97, label %92

97:                                               ; preds = %94
  %98 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 8
  %99 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %98, i32 0, i32 0
  %100 = getelementptr inbounds %"class.adf::parameter", ptr %99, i64 4
  br label %101

101:                                              ; preds = %103, %97
  %102 = phi ptr [ %99, %97 ], [ %104, %103 ]
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %102)
          to label %103 unwind label %233

103:                                              ; preds = %101
  %104 = getelementptr inbounds %"class.adf::parameter", ptr %102, i64 1
  %105 = icmp eq ptr %104, %100
  br i1 %105, label %106, label %101

106:                                              ; preds = %103
  %107 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 9
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %107)
          to label %108 unwind label %243

108:                                              ; preds = %106
  %109 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 10
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %109)
          to label %110 unwind label %247

110:                                              ; preds = %108
  %111 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 11
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %111)
          to label %112 unwind label %251

112:                                              ; preds = %110
  %113 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 12
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %113)
          to label %114 unwind label %255

114:                                              ; preds = %112
  %115 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 13
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %115)
          to label %116 unwind label %259

116:                                              ; preds = %114
  %117 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 14
  invoke void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %117)
          to label %118 unwind label %263

118:                                              ; preds = %116
  store i32 8192, ptr %5, align 4
  %119 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %120 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 2
  %121 = getelementptr inbounds [4 x i32], ptr %120, i64 0, i64 0
  %122 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 3
  %123 = getelementptr inbounds [4 x i32], ptr %122, i64 0, i64 0
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_(ptr noundef nonnull align 8 dereferenceable(448) %119, ptr noundef %121, ptr noundef %123)
          to label %124 unwind label %267

124:                                              ; preds = %118
  store i32 0, ptr %6, align 4
  br label %125

125:                                              ; preds = %180, %124
  %126 = load i32, ptr %6, align 4
  %127 = icmp ult i32 %126, 3
  br i1 %127, label %128, label %299

128:                                              ; preds = %125
  %129 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %130 = load i32, ptr %6, align 4
  %131 = sext i32 %130 to i64
  %132 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %129, i64 0, i64 %131
  %133 = getelementptr inbounds nuw %"class.adf::kernel", ptr %132, i32 0, i32 1
  %134 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %133, i64 noundef 0)
          to label %135 unwind label %267

135:                                              ; preds = %128
  %136 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %137 = load i32, ptr %6, align 4
  %138 = add nsw i32 %137, 1
  %139 = sext i32 %138 to i64
  %140 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %136, i64 0, i64 %139
  %141 = getelementptr inbounds nuw %"class.adf::kernel", ptr %140, i32 0, i32 0
  %142 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %141, i64 noundef 0)
          to label %143 unwind label %267

143:                                              ; preds = %135
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_4portINS_9direction3outEEERNS3_INS4_2inEEE(ptr noundef nonnull align 8 dereferenceable(16) %7, ptr noundef nonnull align 8 dereferenceable(16) %134, ptr noundef nonnull align 8 dereferenceable(16) %142)
          to label %144 unwind label %267

144:                                              ; preds = %143
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %7) #3
  store i32 2048, ptr %10, align 4
  %145 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %9, i32 0, i32 0
  store ptr %10, ptr %145, align 8
  %146 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %9, i32 0, i32 1
  store i64 1, ptr %146, align 8
  call void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %11) #3
  %147 = getelementptr inbounds nuw { ptr, i64 }, ptr %9, i32 0, i32 0
  %148 = load ptr, ptr %147, align 8
  %149 = getelementptr inbounds nuw { ptr, i64 }, ptr %9, i32 0, i32 1
  %150 = load i64, ptr %149, align 8
  invoke void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %8, ptr %148, i64 %150, ptr noundef nonnull align 1 dereferenceable(1) %11)
          to label %151 unwind label %271

151:                                              ; preds = %144
  %152 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %153 = load i32, ptr %6, align 4
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %152, i64 0, i64 %154
  %156 = getelementptr inbounds nuw %"class.adf::kernel", ptr %155, i32 0, i32 1
  %157 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction3outEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %156, i64 noundef 0)
          to label %158 unwind label %275

158:                                              ; preds = %151
  invoke void @_ZN3adf10dimensionsERNS_4portINS_9direction3outEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8 %12, ptr noundef nonnull align 8 dereferenceable(16) %157)
          to label %159 unwind label %275

159:                                              ; preds = %158
  %160 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorIjSaIjEEEaSES3_(ptr noundef nonnull align 8 dereferenceable(16) %12, ptr noundef %8)
          to label %161 unwind label %279

161:                                              ; preds = %159
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %12) #3
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %8) #3
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %11) #3
  store i32 2048, ptr %15, align 4
  %162 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %14, i32 0, i32 0
  store ptr %15, ptr %162, align 8
  %163 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %14, i32 0, i32 1
  store i64 1, ptr %163, align 8
  call void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  %164 = getelementptr inbounds nuw { ptr, i64 }, ptr %14, i32 0, i32 0
  %165 = load ptr, ptr %164, align 8
  %166 = getelementptr inbounds nuw { ptr, i64 }, ptr %14, i32 0, i32 1
  %167 = load i64, ptr %166, align 8
  invoke void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %13, ptr %165, i64 %167, ptr noundef nonnull align 1 dereferenceable(1) %16)
          to label %168 unwind label %285

168:                                              ; preds = %161
  %169 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %170 = load i32, ptr %6, align 4
  %171 = add nsw i32 %170, 1
  %172 = sext i32 %171 to i64
  %173 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %169, i64 0, i64 %172
  %174 = getelementptr inbounds nuw %"class.adf::kernel", ptr %173, i32 0, i32 0
  %175 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf6vectorINS_4portINS_9direction2inEEEEixEm(ptr noundef nonnull align 8 dereferenceable(24) %174, i64 noundef 0)
          to label %176 unwind label %289

176:                                              ; preds = %168
  invoke void @_ZN3adf10dimensionsERNS_4portINS_9direction2inEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8 %17, ptr noundef nonnull align 8 dereferenceable(16) %175)
          to label %177 unwind label %289

177:                                              ; preds = %176
  %178 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorIjSaIjEEEaSES3_(ptr noundef nonnull align 8 dereferenceable(16) %17, ptr noundef %13)
          to label %179 unwind label %293

179:                                              ; preds = %177
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %17) #3
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %13) #3
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  br label %180

180:                                              ; preds = %179
  %181 = load i32, ptr %6, align 4
  %182 = add nsw i32 %181, 1
  store i32 %182, ptr %6, align 4
  br label %125, !llvm.loop !11

183:                                              ; preds = %56
  %184 = landingpad { ptr, i32 }
          cleanup
  %185 = extractvalue { ptr, i32 } %184, 0
  store ptr %185, ptr %3, align 8
  %186 = extractvalue { ptr, i32 } %184, 1
  store i32 %186, ptr %4, align 4
  %187 = icmp eq ptr %54, %57
  br i1 %187, label %192, label %188

188:                                              ; preds = %188, %183
  %189 = phi ptr [ %57, %183 ], [ %190, %188 ]
  %190 = getelementptr inbounds %"class.adf::kernel", ptr %189, i64 -1
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %190) #3
  %191 = icmp eq ptr %190, %54
  br i1 %191, label %192, label %188

192:                                              ; preds = %188, %183
  br label %704

193:                                              ; preds = %65
  %194 = landingpad { ptr, i32 }
          cleanup
  %195 = extractvalue { ptr, i32 } %194, 0
  store ptr %195, ptr %3, align 8
  %196 = extractvalue { ptr, i32 } %194, 1
  store i32 %196, ptr %4, align 4
  %197 = icmp eq ptr %63, %66
  br i1 %197, label %202, label %198

198:                                              ; preds = %198, %193
  %199 = phi ptr [ %66, %193 ], [ %200, %198 ]
  %200 = getelementptr inbounds %"class.adf::parameter", ptr %199, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %200) #3
  %201 = icmp eq ptr %200, %63
  br i1 %201, label %202, label %198

202:                                              ; preds = %198, %193
  br label %696

203:                                              ; preds = %74
  %204 = landingpad { ptr, i32 }
          cleanup
  %205 = extractvalue { ptr, i32 } %204, 0
  store ptr %205, ptr %3, align 8
  %206 = extractvalue { ptr, i32 } %204, 1
  store i32 %206, ptr %4, align 4
  %207 = icmp eq ptr %72, %75
  br i1 %207, label %212, label %208

208:                                              ; preds = %208, %203
  %209 = phi ptr [ %75, %203 ], [ %210, %208 ]
  %210 = getelementptr inbounds %"class.adf::parameter", ptr %209, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %210) #3
  %211 = icmp eq ptr %210, %72
  br i1 %211, label %212, label %208

212:                                              ; preds = %208, %203
  br label %688

213:                                              ; preds = %83
  %214 = landingpad { ptr, i32 }
          cleanup
  %215 = extractvalue { ptr, i32 } %214, 0
  store ptr %215, ptr %3, align 8
  %216 = extractvalue { ptr, i32 } %214, 1
  store i32 %216, ptr %4, align 4
  %217 = icmp eq ptr %81, %84
  br i1 %217, label %222, label %218

218:                                              ; preds = %218, %213
  %219 = phi ptr [ %84, %213 ], [ %220, %218 ]
  %220 = getelementptr inbounds %"class.adf::parameter", ptr %219, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %220) #3
  %221 = icmp eq ptr %220, %81
  br i1 %221, label %222, label %218

222:                                              ; preds = %218, %213
  br label %680

223:                                              ; preds = %92
  %224 = landingpad { ptr, i32 }
          cleanup
  %225 = extractvalue { ptr, i32 } %224, 0
  store ptr %225, ptr %3, align 8
  %226 = extractvalue { ptr, i32 } %224, 1
  store i32 %226, ptr %4, align 4
  %227 = icmp eq ptr %90, %93
  br i1 %227, label %232, label %228

228:                                              ; preds = %228, %223
  %229 = phi ptr [ %93, %223 ], [ %230, %228 ]
  %230 = getelementptr inbounds %"class.adf::parameter", ptr %229, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %230) #3
  %231 = icmp eq ptr %230, %90
  br i1 %231, label %232, label %228

232:                                              ; preds = %228, %223
  br label %672

233:                                              ; preds = %101
  %234 = landingpad { ptr, i32 }
          cleanup
  %235 = extractvalue { ptr, i32 } %234, 0
  store ptr %235, ptr %3, align 8
  %236 = extractvalue { ptr, i32 } %234, 1
  store i32 %236, ptr %4, align 4
  %237 = icmp eq ptr %99, %102
  br i1 %237, label %242, label %238

238:                                              ; preds = %238, %233
  %239 = phi ptr [ %102, %233 ], [ %240, %238 ]
  %240 = getelementptr inbounds %"class.adf::parameter", ptr %239, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %240) #3
  %241 = icmp eq ptr %240, %99
  br i1 %241, label %242, label %238

242:                                              ; preds = %238, %233
  br label %664

243:                                              ; preds = %106
  %244 = landingpad { ptr, i32 }
          cleanup
  %245 = extractvalue { ptr, i32 } %244, 0
  store ptr %245, ptr %3, align 8
  %246 = extractvalue { ptr, i32 } %244, 1
  store i32 %246, ptr %4, align 4
  br label %656

247:                                              ; preds = %108
  %248 = landingpad { ptr, i32 }
          cleanup
  %249 = extractvalue { ptr, i32 } %248, 0
  store ptr %249, ptr %3, align 8
  %250 = extractvalue { ptr, i32 } %248, 1
  store i32 %250, ptr %4, align 4
  br label %655

251:                                              ; preds = %110
  %252 = landingpad { ptr, i32 }
          cleanup
  %253 = extractvalue { ptr, i32 } %252, 0
  store ptr %253, ptr %3, align 8
  %254 = extractvalue { ptr, i32 } %252, 1
  store i32 %254, ptr %4, align 4
  br label %654

255:                                              ; preds = %112
  %256 = landingpad { ptr, i32 }
          cleanup
  %257 = extractvalue { ptr, i32 } %256, 0
  store ptr %257, ptr %3, align 8
  %258 = extractvalue { ptr, i32 } %256, 1
  store i32 %258, ptr %4, align 4
  br label %653

259:                                              ; preds = %114
  %260 = landingpad { ptr, i32 }
          cleanup
  %261 = extractvalue { ptr, i32 } %260, 0
  store ptr %261, ptr %3, align 8
  %262 = extractvalue { ptr, i32 } %260, 1
  store i32 %262, ptr %4, align 4
  br label %652

263:                                              ; preds = %116
  %264 = landingpad { ptr, i32 }
          cleanup
  %265 = extractvalue { ptr, i32 } %264, 0
  store ptr %265, ptr %3, align 8
  %266 = extractvalue { ptr, i32 } %264, 1
  store i32 %266, ptr %4, align 4
  br label %651

267:                                              ; preds = %624, %525, %507, %500, %443, %438, %433, %428, %423, %418, %400, %393, %363, %356, %326, %319, %143, %135, %128, %118
  %268 = landingpad { ptr, i32 }
          cleanup
  %269 = extractvalue { ptr, i32 } %268, 0
  store ptr %269, ptr %3, align 8
  %270 = extractvalue { ptr, i32 } %268, 1
  store i32 %270, ptr %4, align 4
  br label %650

271:                                              ; preds = %144
  %272 = landingpad { ptr, i32 }
          cleanup
  %273 = extractvalue { ptr, i32 } %272, 0
  store ptr %273, ptr %3, align 8
  %274 = extractvalue { ptr, i32 } %272, 1
  store i32 %274, ptr %4, align 4
  br label %284

275:                                              ; preds = %158, %151
  %276 = landingpad { ptr, i32 }
          cleanup
  %277 = extractvalue { ptr, i32 } %276, 0
  store ptr %277, ptr %3, align 8
  %278 = extractvalue { ptr, i32 } %276, 1
  store i32 %278, ptr %4, align 4
  br label %283

279:                                              ; preds = %159
  %280 = landingpad { ptr, i32 }
          cleanup
  %281 = extractvalue { ptr, i32 } %280, 0
  store ptr %281, ptr %3, align 8
  %282 = extractvalue { ptr, i32 } %280, 1
  store i32 %282, ptr %4, align 4
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %12) #3
  br label %283

283:                                              ; preds = %279, %275
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %8) #3
  br label %284

284:                                              ; preds = %283, %271
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %11) #3
  br label %650

285:                                              ; preds = %161
  %286 = landingpad { ptr, i32 }
          cleanup
  %287 = extractvalue { ptr, i32 } %286, 0
  store ptr %287, ptr %3, align 8
  %288 = extractvalue { ptr, i32 } %286, 1
  store i32 %288, ptr %4, align 4
  br label %298

289:                                              ; preds = %176, %168
  %290 = landingpad { ptr, i32 }
          cleanup
  %291 = extractvalue { ptr, i32 } %290, 0
  store ptr %291, ptr %3, align 8
  %292 = extractvalue { ptr, i32 } %290, 1
  store i32 %292, ptr %4, align 4
  br label %297

293:                                              ; preds = %177
  %294 = landingpad { ptr, i32 }
          cleanup
  %295 = extractvalue { ptr, i32 } %294, 0
  store ptr %295, ptr %3, align 8
  %296 = extractvalue { ptr, i32 } %294, 1
  store i32 %296, ptr %4, align 4
  call void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %17) #3
  br label %297

297:                                              ; preds = %293, %289
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %13) #3
  br label %298

298:                                              ; preds = %297, %285
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %16) #3
  br label %650

299:                                              ; preds = %125
  store i32 1, ptr %18, align 4
  store i32 0, ptr %19, align 4
  br label %300

300:                                              ; preds = %415, %299
  %301 = load i32, ptr %19, align 4
  %302 = icmp ult i32 %301, 4
  br i1 %302, label %303, label %418

303:                                              ; preds = %300
  %304 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 2
  %305 = load i32, ptr %19, align 4
  %306 = sext i32 %305 to i64
  %307 = getelementptr inbounds [4 x i32], ptr %304, i64 0, i64 %306
  %308 = load i32, ptr %307, align 4
  %309 = sub nsw i32 %308, 1
  %310 = icmp sle i32 %309, 10
  br i1 %310, label %311, label %340

311:                                              ; preds = %303
  %312 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 3
  %313 = load i32, ptr %19, align 4
  %314 = sext i32 %313 to i64
  %315 = getelementptr inbounds [4 x i32], ptr %312, i64 0, i64 %314
  %316 = load i32, ptr %315, align 4
  %317 = sub nsw i32 %316, 1
  %318 = icmp sgt i32 %317, 10
  br i1 %318, label %319, label %340

319:                                              ; preds = %311
  invoke void @_ZN3adf9parameter5arrayIA512_K6cint16EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %20, ptr noundef nonnull align 2 dereferenceable(2048) @fft_lut_tw1024_cint16_half)
          to label %320 unwind label %267

320:                                              ; preds = %319
  %321 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 6
  %322 = load i32, ptr %19, align 4
  %323 = sext i32 %322 to i64
  %324 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %321, i64 0, i64 %323
  %325 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %324, ptr noundef nonnull align 8 dereferenceable(16) %20)
          to label %326 unwind label %336

326:                                              ; preds = %320
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %20) #3
  %327 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 6
  %328 = load i32, ptr %19, align 4
  %329 = sext i32 %328 to i64
  %330 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %327, i64 0, i64 %329
  %331 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %332 = load i32, ptr %19, align 4
  %333 = sext i32 %332 to i64
  %334 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %331, i64 0, i64 %333
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %21, ptr noundef nonnull align 8 dereferenceable(16) %330, ptr noundef nonnull align 8 dereferenceable(112) %334)
          to label %335 unwind label %267

335:                                              ; preds = %326
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %21) #3
  br label %340

336:                                              ; preds = %320
  %337 = landingpad { ptr, i32 }
          cleanup
  %338 = extractvalue { ptr, i32 } %337, 0
  store ptr %338, ptr %3, align 8
  %339 = extractvalue { ptr, i32 } %337, 1
  store i32 %339, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %20) #3
  br label %650

340:                                              ; preds = %335, %311, %303
  %341 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 2
  %342 = load i32, ptr %19, align 4
  %343 = sext i32 %342 to i64
  %344 = getelementptr inbounds [4 x i32], ptr %341, i64 0, i64 %343
  %345 = load i32, ptr %344, align 4
  %346 = sub nsw i32 %345, 1
  %347 = icmp sle i32 %346, 9
  br i1 %347, label %348, label %377

348:                                              ; preds = %340
  %349 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 3
  %350 = load i32, ptr %19, align 4
  %351 = sext i32 %350 to i64
  %352 = getelementptr inbounds [4 x i32], ptr %349, i64 0, i64 %351
  %353 = load i32, ptr %352, align 4
  %354 = sub nsw i32 %353, 1
  %355 = icmp sgt i32 %354, 9
  br i1 %355, label %356, label %377

356:                                              ; preds = %348
  invoke void @_ZN3adf9parameter5arrayIA512_K6cint16EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %22, ptr noundef nonnull align 2 dereferenceable(2048) @fft_lut_tw512_cint16)
          to label %357 unwind label %267

357:                                              ; preds = %356
  %358 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 7
  %359 = load i32, ptr %19, align 4
  %360 = sext i32 %359 to i64
  %361 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %358, i64 0, i64 %360
  %362 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %361, ptr noundef nonnull align 8 dereferenceable(16) %22)
          to label %363 unwind label %373

363:                                              ; preds = %357
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %22) #3
  %364 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 7
  %365 = load i32, ptr %19, align 4
  %366 = sext i32 %365 to i64
  %367 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %364, i64 0, i64 %366
  %368 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %369 = load i32, ptr %19, align 4
  %370 = sext i32 %369 to i64
  %371 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %368, i64 0, i64 %370
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %23, ptr noundef nonnull align 8 dereferenceable(16) %367, ptr noundef nonnull align 8 dereferenceable(112) %371)
          to label %372 unwind label %267

372:                                              ; preds = %363
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %23) #3
  br label %377

373:                                              ; preds = %357
  %374 = landingpad { ptr, i32 }
          cleanup
  %375 = extractvalue { ptr, i32 } %374, 0
  store ptr %375, ptr %3, align 8
  %376 = extractvalue { ptr, i32 } %374, 1
  store i32 %376, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %22) #3
  br label %650

377:                                              ; preds = %372, %348, %340
  %378 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 2
  %379 = load i32, ptr %19, align 4
  %380 = sext i32 %379 to i64
  %381 = getelementptr inbounds [4 x i32], ptr %378, i64 0, i64 %380
  %382 = load i32, ptr %381, align 4
  %383 = sub nsw i32 %382, 1
  %384 = icmp sle i32 %383, 8
  br i1 %384, label %385, label %414

385:                                              ; preds = %377
  %386 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 3
  %387 = load i32, ptr %19, align 4
  %388 = sext i32 %387 to i64
  %389 = getelementptr inbounds [4 x i32], ptr %386, i64 0, i64 %388
  %390 = load i32, ptr %389, align 4
  %391 = sub nsw i32 %390, 1
  %392 = icmp sgt i32 %391, 8
  br i1 %392, label %393, label %414

393:                                              ; preds = %385
  invoke void @_ZN3adf9parameter5arrayIA256_K6cint16EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %24, ptr noundef nonnull align 2 dereferenceable(1024) @fft_lut_tw256_cint16)
          to label %394 unwind label %267

394:                                              ; preds = %393
  %395 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 8
  %396 = load i32, ptr %19, align 4
  %397 = sext i32 %396 to i64
  %398 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %395, i64 0, i64 %397
  %399 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %398, ptr noundef nonnull align 8 dereferenceable(16) %24)
          to label %400 unwind label %410

400:                                              ; preds = %394
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %24) #3
  %401 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 8
  %402 = load i32, ptr %19, align 4
  %403 = sext i32 %402 to i64
  %404 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %401, i64 0, i64 %403
  %405 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %406 = load i32, ptr %19, align 4
  %407 = sext i32 %406 to i64
  %408 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %405, i64 0, i64 %407
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %25, ptr noundef nonnull align 8 dereferenceable(16) %404, ptr noundef nonnull align 8 dereferenceable(112) %408)
          to label %409 unwind label %267

409:                                              ; preds = %400
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %25) #3
  br label %414

410:                                              ; preds = %394
  %411 = landingpad { ptr, i32 }
          cleanup
  %412 = extractvalue { ptr, i32 } %411, 0
  store ptr %412, ptr %3, align 8
  %413 = extractvalue { ptr, i32 } %411, 1
  store i32 %413, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %24) #3
  br label %650

414:                                              ; preds = %409, %385, %377
  br label %415

415:                                              ; preds = %414
  %416 = load i32, ptr %19, align 4
  %417 = add nsw i32 %416, 1
  store i32 %417, ptr %19, align 4
  br label %300, !llvm.loop !12

418:                                              ; preds = %300
  %419 = call ptr @_ZTW13fft_4096_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA4096_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %26, ptr noundef nonnull align 4 dereferenceable(32768) %419)
          to label %420 unwind label %267

420:                                              ; preds = %418
  %421 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 9
  %422 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %421, ptr noundef nonnull align 8 dereferenceable(16) %26)
          to label %423 unwind label %470

423:                                              ; preds = %420
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %26) #3
  %424 = call ptr @_ZTW13fft_2048_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA2048_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %27, ptr noundef nonnull align 4 dereferenceable(16384) %424)
          to label %425 unwind label %267

425:                                              ; preds = %423
  %426 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 10
  %427 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %426, ptr noundef nonnull align 8 dereferenceable(16) %27)
          to label %428 unwind label %474

428:                                              ; preds = %425
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %27) #3
  %429 = call ptr @_ZTW13fft_1024_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA1024_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %28, ptr noundef nonnull align 4 dereferenceable(8192) %429)
          to label %430 unwind label %267

430:                                              ; preds = %428
  %431 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 11
  %432 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %431, ptr noundef nonnull align 8 dereferenceable(16) %28)
          to label %433 unwind label %478

433:                                              ; preds = %430
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %28) #3
  %434 = call ptr @_ZTW12fft_512_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA512_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %29, ptr noundef nonnull align 4 dereferenceable(4096) %434)
          to label %435 unwind label %267

435:                                              ; preds = %433
  %436 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 12
  %437 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %436, ptr noundef nonnull align 8 dereferenceable(16) %29)
          to label %438 unwind label %482

438:                                              ; preds = %435
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %29) #3
  %439 = call ptr @_ZTW12fft_256_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA256_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %30, ptr noundef nonnull align 4 dereferenceable(2048) %439)
          to label %440 unwind label %267

440:                                              ; preds = %438
  %441 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 13
  %442 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %441, ptr noundef nonnull align 8 dereferenceable(16) %30)
          to label %443 unwind label %486

443:                                              ; preds = %440
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %30) #3
  %444 = call ptr @_ZTW12fft_128_tmp1()
  invoke void @_ZN3adf9parameter5arrayIA128_6cint32EES0_RT_(ptr dead_on_unwind writable sret(%"class.adf::parameter") align 8 %31, ptr noundef nonnull align 4 dereferenceable(1024) %444)
          to label %445 unwind label %267

445:                                              ; preds = %443
  %446 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 14
  %447 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %446, ptr noundef nonnull align 8 dereferenceable(16) %31)
          to label %448 unwind label %490

448:                                              ; preds = %445
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %31) #3
  store i32 0, ptr %32, align 4
  br label %449

449:                                              ; preds = %518, %448
  %450 = load i32, ptr %32, align 4
  %451 = icmp ult i32 %450, 4
  br i1 %451, label %452, label %521

452:                                              ; preds = %449
  %453 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 3
  %454 = load i32, ptr %32, align 4
  %455 = sext i32 %454 to i64
  %456 = getelementptr inbounds [4 x i32], ptr %453, i64 0, i64 %455
  %457 = load i32, ptr %456, align 4
  %458 = sdiv i32 %457, 2
  %459 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 2
  %460 = load i32, ptr %32, align 4
  %461 = sext i32 %460 to i64
  %462 = getelementptr inbounds [4 x i32], ptr %459, i64 0, i64 %461
  %463 = load i32, ptr %462, align 4
  %464 = sdiv i32 %463, 2
  %465 = sub nsw i32 %458, %464
  store i32 %465, ptr %33, align 4
  store i8 0, ptr %34, align 1
  %466 = load i32, ptr %33, align 4
  %467 = srem i32 %466, 2
  %468 = icmp eq i32 %467, 0
  br i1 %468, label %469, label %494

469:                                              ; preds = %452
  store i8 1, ptr %34, align 1
  br label %494

470:                                              ; preds = %420
  %471 = landingpad { ptr, i32 }
          cleanup
  %472 = extractvalue { ptr, i32 } %471, 0
  store ptr %472, ptr %3, align 8
  %473 = extractvalue { ptr, i32 } %471, 1
  store i32 %473, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %26) #3
  br label %650

474:                                              ; preds = %425
  %475 = landingpad { ptr, i32 }
          cleanup
  %476 = extractvalue { ptr, i32 } %475, 0
  store ptr %476, ptr %3, align 8
  %477 = extractvalue { ptr, i32 } %475, 1
  store i32 %477, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %27) #3
  br label %650

478:                                              ; preds = %430
  %479 = landingpad { ptr, i32 }
          cleanup
  %480 = extractvalue { ptr, i32 } %479, 0
  store ptr %480, ptr %3, align 8
  %481 = extractvalue { ptr, i32 } %479, 1
  store i32 %481, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %28) #3
  br label %650

482:                                              ; preds = %435
  %483 = landingpad { ptr, i32 }
          cleanup
  %484 = extractvalue { ptr, i32 } %483, 0
  store ptr %484, ptr %3, align 8
  %485 = extractvalue { ptr, i32 } %483, 1
  store i32 %485, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %29) #3
  br label %650

486:                                              ; preds = %440
  %487 = landingpad { ptr, i32 }
          cleanup
  %488 = extractvalue { ptr, i32 } %487, 0
  store ptr %488, ptr %3, align 8
  %489 = extractvalue { ptr, i32 } %487, 1
  store i32 %489, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %30) #3
  br label %650

490:                                              ; preds = %445
  %491 = landingpad { ptr, i32 }
          cleanup
  %492 = extractvalue { ptr, i32 } %491, 0
  store ptr %492, ptr %3, align 8
  %493 = extractvalue { ptr, i32 } %491, 1
  store i32 %493, ptr %4, align 4
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %31) #3
  br label %650

494:                                              ; preds = %469, %452
  %495 = load i32, ptr %32, align 4
  %496 = icmp eq i32 %495, 3
  br i1 %496, label %500, label %497

497:                                              ; preds = %494
  %498 = load i8, ptr %34, align 1
  %499 = trunc i8 %498 to i1
  br i1 %499, label %500, label %517

500:                                              ; preds = %497, %494
  %501 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 10
  %502 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 4
  %503 = load i32, ptr %32, align 4
  %504 = sext i32 %503 to i64
  %505 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %502, i64 0, i64 %504
  %506 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf9parameteraSERKS0_(ptr noundef nonnull align 8 dereferenceable(16) %505, ptr noundef nonnull align 8 dereferenceable(16) %501)
          to label %507 unwind label %267

507:                                              ; preds = %500
  %508 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 4
  %509 = load i32, ptr %32, align 4
  %510 = sext i32 %509 to i64
  %511 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %508, i64 0, i64 %510
  %512 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %513 = load i32, ptr %32, align 4
  %514 = sext i32 %513 to i64
  %515 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %512, i64 0, i64 %514
  invoke void @_ZN3adf7connectINS_5blankES1_EC2ERNS_9parameterERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(16) %35, ptr noundef nonnull align 8 dereferenceable(16) %511, ptr noundef nonnull align 8 dereferenceable(112) %515)
          to label %516 unwind label %267

516:                                              ; preds = %507
  call void @_ZN3adf7connectINS_5blankES1_ED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %35) #3
  br label %517

517:                                              ; preds = %516, %497
  br label %518

518:                                              ; preds = %517
  %519 = load i32, ptr %32, align 4
  %520 = add nsw i32 %519, 1
  store i32 %520, ptr %32, align 4
  br label %449, !llvm.loop !13

521:                                              ; preds = %449
  store i32 0, ptr %36, align 4
  br label %522

522:                                              ; preds = %563, %521
  %523 = load i32, ptr %36, align 4
  %524 = icmp ult i32 %523, 4
  br i1 %524, label %525, label %620

525:                                              ; preds = %522
  %526 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %527 = load i32, ptr %36, align 4
  %528 = sext i32 %527 to i64
  %529 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %526, i64 0, i64 %528
  invoke void @_ZN3adf7runtimeINS_5ratioEfEENS_10constraintIT0_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.46") align 8 %37, ptr noundef nonnull align 8 dereferenceable(112) %529)
          to label %530 unwind label %267

530:                                              ; preds = %525
  %531 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintIfEaSEf(ptr noundef nonnull align 8 dereferenceable(16) %37, float noundef 0x3FE6666660000000)
          to label %532 unwind label %566

532:                                              ; preds = %530
  call void @_ZN3adf10constraintIfED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %37) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %39) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %38, ptr noundef @.str.9, ptr noundef nonnull align 1 dereferenceable(1) %39)
          to label %533 unwind label %570

533:                                              ; preds = %532
  %534 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %535 = load i32, ptr %36, align 4
  %536 = sext i32 %535 to i64
  %537 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %534, i64 0, i64 %536
  invoke void @_ZN3adf6sourceINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEENS_10constraintIT_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.47") align 8 %40, ptr noundef nonnull align 8 dereferenceable(112) %537)
          to label %538 unwind label %574

538:                                              ; preds = %533
  %539 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEaSES6_(ptr noundef nonnull align 8 dereferenceable(16) %40, ptr noundef %38)
          to label %540 unwind label %578

540:                                              ; preds = %538
  call void @_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %40) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %38) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %39) #3
  store i1 true, ptr %46, align 1
  store ptr %43, ptr %44, align 8
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %45) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %43, ptr noundef @.str.10, ptr noundef nonnull align 1 dereferenceable(1) %45)
          to label %541 unwind label %584

541:                                              ; preds = %540
  store i1 false, ptr %46, align 1
  %542 = getelementptr inbounds nuw %"class.std::initializer_list.53", ptr %42, i32 0, i32 0
  store ptr %43, ptr %542, align 8
  %543 = getelementptr inbounds nuw %"class.std::initializer_list.53", ptr %42, i32 0, i32 1
  store i64 1, ptr %543, align 8
  call void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %47) #3
  %544 = getelementptr inbounds nuw { ptr, i64 }, ptr %42, i32 0, i32 0
  %545 = load ptr, ptr %544, align 8
  %546 = getelementptr inbounds nuw { ptr, i64 }, ptr %42, i32 0, i32 1
  %547 = load i64, ptr %546, align 8
  invoke void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ESt16initializer_listIS5_ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %41, ptr %545, i64 %547, ptr noundef nonnull align 1 dereferenceable(1) %47)
          to label %548 unwind label %588

548:                                              ; preds = %541
  %549 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %550 = load i32, ptr %36, align 4
  %551 = sext i32 %550 to i64
  %552 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %549, i64 0, i64 %551
  invoke void @_ZN3adf7headersISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEEENS_10constraintIT_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.54") align 8 %48, ptr noundef nonnull align 8 dereferenceable(112) %552)
          to label %553 unwind label %592

553:                                              ; preds = %548
  %554 = invoke noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEEaSES9_(ptr noundef nonnull align 8 dereferenceable(16) %48, ptr noundef %41)
          to label %555 unwind label %596

555:                                              ; preds = %553
  call void @_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %48) #3
  call void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %41) #3
  call void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %47) #3
  %556 = getelementptr inbounds [1 x %"class.std::__cxx11::basic_string"], ptr %43, i32 0, i32 0
  %557 = getelementptr inbounds %"class.std::__cxx11::basic_string", ptr %556, i64 1
  br label %558

558:                                              ; preds = %558, %555
  %559 = phi ptr [ %557, %555 ], [ %560, %558 ]
  %560 = getelementptr inbounds %"class.std::__cxx11::basic_string", ptr %559, i64 -1
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %560) #3
  %561 = icmp eq ptr %560, %556
  br i1 %561, label %562, label %558

562:                                              ; preds = %558
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %45) #3
  br label %563

563:                                              ; preds = %562
  %564 = load i32, ptr %36, align 4
  %565 = add nsw i32 %564, 1
  store i32 %565, ptr %36, align 4
  br label %522, !llvm.loop !14

566:                                              ; preds = %530
  %567 = landingpad { ptr, i32 }
          cleanup
  %568 = extractvalue { ptr, i32 } %567, 0
  store ptr %568, ptr %3, align 8
  %569 = extractvalue { ptr, i32 } %567, 1
  store i32 %569, ptr %4, align 4
  call void @_ZN3adf10constraintIfED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %37) #3
  br label %650

570:                                              ; preds = %532
  %571 = landingpad { ptr, i32 }
          cleanup
  %572 = extractvalue { ptr, i32 } %571, 0
  store ptr %572, ptr %3, align 8
  %573 = extractvalue { ptr, i32 } %571, 1
  store i32 %573, ptr %4, align 4
  br label %583

574:                                              ; preds = %533
  %575 = landingpad { ptr, i32 }
          cleanup
  %576 = extractvalue { ptr, i32 } %575, 0
  store ptr %576, ptr %3, align 8
  %577 = extractvalue { ptr, i32 } %575, 1
  store i32 %577, ptr %4, align 4
  br label %582

578:                                              ; preds = %538
  %579 = landingpad { ptr, i32 }
          cleanup
  %580 = extractvalue { ptr, i32 } %579, 0
  store ptr %580, ptr %3, align 8
  %581 = extractvalue { ptr, i32 } %579, 1
  store i32 %581, ptr %4, align 4
  call void @_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %40) #3
  br label %582

582:                                              ; preds = %578, %574
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %38) #3
  br label %583

583:                                              ; preds = %582, %570
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %39) #3
  br label %650

584:                                              ; preds = %540
  %585 = landingpad { ptr, i32 }
          cleanup
  %586 = extractvalue { ptr, i32 } %585, 0
  store ptr %586, ptr %3, align 8
  %587 = extractvalue { ptr, i32 } %585, 1
  store i32 %587, ptr %4, align 4
  br label %609

588:                                              ; preds = %541
  %589 = landingpad { ptr, i32 }
          cleanup
  %590 = extractvalue { ptr, i32 } %589, 0
  store ptr %590, ptr %3, align 8
  %591 = extractvalue { ptr, i32 } %589, 1
  store i32 %591, ptr %4, align 4
  br label %601

592:                                              ; preds = %548
  %593 = landingpad { ptr, i32 }
          cleanup
  %594 = extractvalue { ptr, i32 } %593, 0
  store ptr %594, ptr %3, align 8
  %595 = extractvalue { ptr, i32 } %593, 1
  store i32 %595, ptr %4, align 4
  br label %600

596:                                              ; preds = %553
  %597 = landingpad { ptr, i32 }
          cleanup
  %598 = extractvalue { ptr, i32 } %597, 0
  store ptr %598, ptr %3, align 8
  %599 = extractvalue { ptr, i32 } %597, 1
  store i32 %599, ptr %4, align 4
  call void @_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %48) #3
  br label %600

600:                                              ; preds = %596, %592
  call void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %41) #3
  br label %601

601:                                              ; preds = %600, %588
  call void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %47) #3
  %602 = getelementptr inbounds [1 x %"class.std::__cxx11::basic_string"], ptr %43, i32 0, i32 0
  %603 = getelementptr inbounds %"class.std::__cxx11::basic_string", ptr %602, i64 1
  br label %604

604:                                              ; preds = %604, %601
  %605 = phi ptr [ %603, %601 ], [ %606, %604 ]
  %606 = getelementptr inbounds %"class.std::__cxx11::basic_string", ptr %605, i64 -1
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %606) #3
  %607 = icmp eq ptr %606, %602
  br i1 %607, label %608, label %604

608:                                              ; preds = %604
  br label %609

609:                                              ; preds = %608, %584
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %45) #3
  %610 = load i1, ptr %46, align 1
  br i1 %610, label %611, label %619

611:                                              ; preds = %609
  %612 = load ptr, ptr %44, align 8
  %613 = icmp eq ptr %43, %612
  br i1 %613, label %618, label %614

614:                                              ; preds = %614, %611
  %615 = phi ptr [ %612, %611 ], [ %616, %614 ]
  %616 = getelementptr inbounds %"class.std::__cxx11::basic_string", ptr %615, i64 -1
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %616) #3
  %617 = icmp eq ptr %616, %43
  br i1 %617, label %618, label %614

618:                                              ; preds = %614, %611
  br label %619

619:                                              ; preds = %618, %609
  br label %650

620:                                              ; preds = %522
  store i32 1, ptr %49, align 4
  br label %621

621:                                              ; preds = %637, %620
  %622 = load i32, ptr %49, align 4
  %623 = icmp ult i32 %622, 4
  br i1 %623, label %624, label %649

624:                                              ; preds = %621
  %625 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %626 = load i32, ptr %49, align 4
  %627 = sub nsw i32 %626, 1
  %628 = sext i32 %627 to i64
  %629 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %625, i64 0, i64 %628
  invoke void @_ZN3adf8locationINS_6kernelEEENS_19location_constraintERS1_(ptr dead_on_unwind writable sret(%"struct.adf::location_constraint") align 8 %50, ptr noundef nonnull align 8 dereferenceable(112) %629)
          to label %630 unwind label %267

630:                                              ; preds = %624
  %631 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %52, i32 0, i32 1
  %632 = load i32, ptr %49, align 4
  %633 = sext i32 %632 to i64
  %634 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %631, i64 0, i64 %633
  invoke void @_ZN3adf8locationINS_6kernelEEENS_19location_constraintERS1_(ptr dead_on_unwind writable sret(%"struct.adf::location_constraint") align 8 %51, ptr noundef nonnull align 8 dereferenceable(112) %634)
          to label %635 unwind label %640

635:                                              ; preds = %630
  invoke void @_ZN3adf9not_equalENS_19location_constraintES0_(ptr noundef %50, ptr noundef %51)
          to label %636 unwind label %644

636:                                              ; preds = %635
  call void @_ZN3adf19location_constraintD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %51) #3
  call void @_ZN3adf19location_constraintD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %50) #3
  br label %637

637:                                              ; preds = %636
  %638 = load i32, ptr %49, align 4
  %639 = add nsw i32 %638, 1
  store i32 %639, ptr %49, align 4
  br label %621, !llvm.loop !15

640:                                              ; preds = %630
  %641 = landingpad { ptr, i32 }
          cleanup
  %642 = extractvalue { ptr, i32 } %641, 0
  store ptr %642, ptr %3, align 8
  %643 = extractvalue { ptr, i32 } %641, 1
  store i32 %643, ptr %4, align 4
  br label %648

644:                                              ; preds = %635
  %645 = landingpad { ptr, i32 }
          cleanup
  %646 = extractvalue { ptr, i32 } %645, 0
  store ptr %646, ptr %3, align 8
  %647 = extractvalue { ptr, i32 } %645, 1
  store i32 %647, ptr %4, align 4
  call void @_ZN3adf19location_constraintD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %51) #3
  br label %648

648:                                              ; preds = %644, %640
  call void @_ZN3adf19location_constraintD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %50) #3
  br label %650

649:                                              ; preds = %621
  ret void

650:                                              ; preds = %648, %619, %583, %566, %490, %486, %482, %478, %474, %470, %410, %373, %336, %298, %284, %267
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %117) #3
  br label %651

651:                                              ; preds = %650, %263
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %115) #3
  br label %652

652:                                              ; preds = %651, %259
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %113) #3
  br label %653

653:                                              ; preds = %652, %255
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %111) #3
  br label %654

654:                                              ; preds = %653, %251
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %109) #3
  br label %655

655:                                              ; preds = %654, %247
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %107) #3
  br label %656

656:                                              ; preds = %655, %243
  %657 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %98, i32 0, i32 0
  %658 = getelementptr inbounds %"class.adf::parameter", ptr %657, i64 4
  br label %659

659:                                              ; preds = %659, %656
  %660 = phi ptr [ %658, %656 ], [ %661, %659 ]
  %661 = getelementptr inbounds %"class.adf::parameter", ptr %660, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %661) #3
  %662 = icmp eq ptr %661, %657
  br i1 %662, label %663, label %659

663:                                              ; preds = %659
  br label %664

664:                                              ; preds = %663, %242
  %665 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %89, i32 0, i32 0
  %666 = getelementptr inbounds %"class.adf::parameter", ptr %665, i64 4
  br label %667

667:                                              ; preds = %667, %664
  %668 = phi ptr [ %666, %664 ], [ %669, %667 ]
  %669 = getelementptr inbounds %"class.adf::parameter", ptr %668, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %669) #3
  %670 = icmp eq ptr %669, %665
  br i1 %670, label %671, label %667

671:                                              ; preds = %667
  br label %672

672:                                              ; preds = %671, %232
  %673 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %80, i32 0, i32 0
  %674 = getelementptr inbounds %"class.adf::parameter", ptr %673, i64 4
  br label %675

675:                                              ; preds = %675, %672
  %676 = phi ptr [ %674, %672 ], [ %677, %675 ]
  %677 = getelementptr inbounds %"class.adf::parameter", ptr %676, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %677) #3
  %678 = icmp eq ptr %677, %673
  br i1 %678, label %679, label %675

679:                                              ; preds = %675
  br label %680

680:                                              ; preds = %679, %222
  %681 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %71, i32 0, i32 0
  %682 = getelementptr inbounds %"class.adf::parameter", ptr %681, i64 4
  br label %683

683:                                              ; preds = %683, %680
  %684 = phi ptr [ %682, %680 ], [ %685, %683 ]
  %685 = getelementptr inbounds %"class.adf::parameter", ptr %684, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %685) #3
  %686 = icmp eq ptr %685, %681
  br i1 %686, label %687, label %683

687:                                              ; preds = %683
  br label %688

688:                                              ; preds = %687, %212
  %689 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %62, i32 0, i32 0
  %690 = getelementptr inbounds %"class.adf::parameter", ptr %689, i64 4
  br label %691

691:                                              ; preds = %691, %688
  %692 = phi ptr [ %690, %688 ], [ %693, %691 ]
  %693 = getelementptr inbounds %"class.adf::parameter", ptr %692, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %693) #3
  %694 = icmp eq ptr %693, %689
  br i1 %694, label %695, label %691

695:                                              ; preds = %691
  br label %696

696:                                              ; preds = %695, %202
  %697 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %53, i32 0, i32 0
  %698 = getelementptr inbounds %"class.adf::kernel", ptr %697, i64 4
  br label %699

699:                                              ; preds = %699, %696
  %700 = phi ptr [ %698, %696 ], [ %701, %699 ]
  %701 = getelementptr inbounds %"class.adf::kernel", ptr %700, i64 -1
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %701) #3
  %702 = icmp eq ptr %701, %697
  br i1 %702, label %703, label %699

703:                                              ; preds = %699
  br label %704

704:                                              ; preds = %703, %192
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %52) #3
  br label %705

705:                                              ; preds = %704
  %706 = load ptr, ptr %3, align 8
  %707 = load i32, ptr %4, align 4
  %708 = insertvalue { ptr, i32 } poison, ptr %706, 0
  %709 = insertvalue { ptr, i32 } %708, i32 %707, 1
  resume { ptr, i32 } %709
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr %1, i64 %2, ptr noundef nonnull align 1 dereferenceable(1) %3) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %5 = alloca %"class.std::initializer_list", align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %"struct.std::forward_iterator_tag", align 1
  %9 = alloca %"struct.std::random_access_iterator_tag", align 1
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 0
  store ptr %1, ptr %12, align 8
  %13 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 1
  store i64 %2, ptr %13, align 8
  store ptr %0, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = load ptr, ptr %7, align 8
  call void @_ZNSt12_Vector_baseIjSaIjEEC2ERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 1 dereferenceable(1) %15) #3
  %16 = call noundef ptr @_ZNKSt16initializer_listIjE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %17 = call noundef ptr @_ZNKSt16initializer_listIjE3endEv(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  invoke void @_ZNSt6vectorIjSaIjEE19_M_range_initializeIPKjEEvT_S5_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef %16, ptr noundef %17)
          to label %18 unwind label %19

18:                                               ; preds = %4
  ret void

19:                                               ; preds = %4
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %10, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %11, align 4
  call void @_ZNSt12_Vector_baseIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %14) #3
  br label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %10, align 8
  %25 = load i32, ptr %11, align 4
  %26 = insertvalue { ptr, i32 } poison, ptr %24, 0
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1
  resume { ptr, i32 } %27
}

declare void @_ZN3adf10dimensionsERNS_4portINS_9direction2inEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8, ptr noundef nonnull align 8 dereferenceable(16)) #1

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorIjSaIjEEEaSES3_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10constraintISt6vectorIjSaIjEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::constraint", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIjSaIjEE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPjjEvT_S1_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

declare void @_ZN3adf10dimensionsERNS_4portINS_9direction3outEEE(ptr dead_on_unwind writable sret(%"struct.adf::constraint") align 8, ptr noundef nonnull align 8 dereferenceable(16)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(952) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %3, i32 0, i32 2
  call void @_ZNSt5arrayIN3adf4portINS0_9direction3outEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  %5 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_baseports_graph", ptr %3, i32 0, i32 1
  call void @_ZNSt5arrayIN3adf4portINS0_9direction2inEEELm1EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(920) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev(ptr noundef nonnull align 8 dereferenceable(952) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch32fft_ifft_dit_1ch_baseports_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(952) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 952) #17
  ret void
}

declare void @_ZN3adf6kernelC1Ev(ptr noundef nonnull align 8 dereferenceable(112)) unnamed_addr #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::kernel", ptr %3, i32 0, i32 4
  call void @_ZNSt10shared_ptrIN3adf10KernelImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  %5 = getelementptr inbounds nuw %"class.adf::kernel", ptr %3, i32 0, i32 3
  call void @_ZN3adf6vectorINS_9parameterEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %5) #3
  %6 = getelementptr inbounds nuw %"class.adf::kernel", ptr %3, i32 0, i32 2
  call void @_ZN3adf6vectorINS_4portINS_9direction5inoutEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %6) #3
  %7 = getelementptr inbounds nuw %"class.adf::kernel", ptr %3, i32 0, i32 1
  call void @_ZN3adf6vectorINS_4portINS_9direction3outEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %7) #3
  %8 = getelementptr inbounds nuw %"class.adf::kernel", ptr %3, i32 0, i32 0
  call void @_ZN3adf6vectorINS_4portINS_9direction2inEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %8) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch18create_casc_kernelILi4E6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_E6createERA4_N3adf6kernelEPiSB_(ptr noundef nonnull align 8 dereferenceable(448) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"class.adf::kernel", align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds i32, ptr %10, i64 3
  store i32 10, ptr %11, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds i32, ptr %12, i64 3
  store i32 12, ptr %13, align 4
  call void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S9_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %7)
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %14, i64 0, i64 3
  %16 = invoke noundef nonnull align 8 dereferenceable(112) ptr @_ZN3adf6kernelaSERKS0_(ptr noundef nonnull align 8 dereferenceable(112) %15, ptr noundef nonnull align 8 dereferenceable(112) %7)
          to label %17 unwind label %21

17:                                               ; preds = %3
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  %18 = load ptr, ptr %4, align 8
  %19 = load ptr, ptr %5, align 8
  %20 = load ptr, ptr %6, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %18, ptr noundef %19, ptr noundef %20)
  ret void

21:                                               ; preds = %3
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = extractvalue { ptr, i32 } %22, 0
  store ptr %23, ptr %8, align 8
  %24 = extractvalue { ptr, i32 } %22, 1
  store i32 %24, ptr %9, align 4
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  br label %25

25:                                               ; preds = %21
  %26 = load ptr, ptr %8, align 8
  %27 = load i32, ptr %9, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA512_K6cint16EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 2 dereferenceable(2048) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf9parameter5arrayIA256_K6cint16EES0_RT_(ptr dead_on_unwind noalias writable sret(%"class.adf::parameter") align 8 %0, ptr noundef nonnull align 2 dereferenceable(1024) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  call void @_ZN3adf9parameterC1Ev(ptr noundef nonnull align 8 dereferenceable(16) %0)
  ret void
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_4096_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_4096_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_4096_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_4096_tmp1)
  ret ptr %4
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_2048_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_2048_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_2048_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_2048_tmp1)
  ret ptr %4
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW13fft_1024_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH13fft_1024_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH13fft_1024_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_1024_tmp1)
  ret ptr %4
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_512_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_512_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_512_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_512_tmp1)
  ret ptr %4
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_256_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_256_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_256_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_256_tmp1)
  ret ptr %4
}

; Function Attrs: noinline uwtable
define linkonce_odr hidden noundef ptr @_ZTW12fft_128_tmp1() #14 comdat {
  %1 = icmp ne ptr @_ZTH12fft_128_tmp1, null
  br i1 %1, label %2, label %3

2:                                                ; preds = %0
  call void @_ZTH12fft_128_tmp1()
  br label %3

3:                                                ; preds = %2, %0
  %4 = call align 32 ptr @llvm.threadlocal.address.p0(ptr align 32 @fft_128_tmp1)
  ret ptr %4
}

declare void @_ZN3adf7runtimeINS_5ratioEfEENS_10constraintIT0_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.46") align 8, ptr noundef nonnull align 8 dereferenceable(112)) #1

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintIfEaSEf(ptr noundef nonnull align 8 dereferenceable(16), float noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10constraintIfED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::constraint.46", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

declare void @_ZN3adf6sourceINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEENS_10constraintIT_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.47") align 8, ptr noundef nonnull align 8 dereferenceable(112)) #1

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEaSES6_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10constraintINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::constraint.47", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ESt16initializer_listIS5_ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr %1, i64 %2, ptr noundef nonnull align 1 dereferenceable(1) %3) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %5 = alloca %"class.std::initializer_list.53", align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %"struct.std::forward_iterator_tag", align 1
  %9 = alloca %"struct.std::random_access_iterator_tag", align 1
  %10 = alloca ptr, align 8
  %11 = alloca i32, align 4
  %12 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 0
  store ptr %1, ptr %12, align 8
  %13 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 1
  store i64 %2, ptr %13, align 8
  store ptr %0, ptr %6, align 8
  store ptr %3, ptr %7, align 8
  %14 = load ptr, ptr %6, align 8
  %15 = load ptr, ptr %7, align 8
  call void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef nonnull align 1 dereferenceable(1) %15) #3
  %16 = call noundef ptr @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %17 = call noundef ptr @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3endEv(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  invoke void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_range_initializeIPKS5_EEvT_SB_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(24) %14, ptr noundef %16, ptr noundef %17)
          to label %18 unwind label %19

18:                                               ; preds = %4
  ret void

19:                                               ; preds = %4
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %10, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %11, align 4
  call void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %14) #3
  br label %23

23:                                               ; preds = %19
  %24 = load ptr, ptr %10, align 8
  %25 = load i32, ptr %11, align 4
  %26 = insertvalue { ptr, i32 } poison, ptr %24, 0
  %27 = insertvalue { ptr, i32 } %26, i32 %25, 1
  resume { ptr, i32 } %27
}

declare void @_ZN3adf7headersISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEEENS_10constraintIT_EERNS_6kernelE(ptr dead_on_unwind writable sret(%"struct.adf::constraint.54") align 8, ptr noundef nonnull align 8 dereferenceable(112)) #1

declare noundef nonnull align 8 dereferenceable(16) ptr @_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEEaSES9_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf10constraintISt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS7_EEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::constraint.54", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES5_EvT_S7_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

declare void @_ZN3adf9not_equalENS_19location_constraintES0_(ptr noundef, ptr noundef) #1

declare void @_ZN3adf8locationINS_6kernelEEENS_19location_constraintERS1_(ptr dead_on_unwind writable sret(%"struct.adf::location_constraint") align 8, ptr noundef nonnull align 8 dereferenceable(112)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf19location_constraintD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::location_constraint", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf22LocationConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(920) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  store ptr getelementptr inbounds inrange(-16, 760) ({ [97 x ptr] }, ptr @_ZTVN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_EE, i32 0, i32 0, i32 2), ptr %3, align 8
  %4 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 14
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  %5 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 13
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %5) #3
  %6 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 12
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %6) #3
  %7 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 11
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %7) #3
  %8 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 10
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %8) #3
  %9 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 9
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %9) #3
  %10 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 8
  %11 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %10, i32 0, i32 0
  %12 = getelementptr inbounds %"class.adf::parameter", ptr %11, i64 4
  br label %13

13:                                               ; preds = %13, %1
  %14 = phi ptr [ %12, %1 ], [ %15, %13 ]
  %15 = getelementptr inbounds %"class.adf::parameter", ptr %14, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %15) #3
  %16 = icmp eq ptr %15, %11
  br i1 %16, label %17, label %13

17:                                               ; preds = %13
  %18 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 7
  %19 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %18, i32 0, i32 0
  %20 = getelementptr inbounds %"class.adf::parameter", ptr %19, i64 4
  br label %21

21:                                               ; preds = %21, %17
  %22 = phi ptr [ %20, %17 ], [ %23, %21 ]
  %23 = getelementptr inbounds %"class.adf::parameter", ptr %22, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %23) #3
  %24 = icmp eq ptr %23, %19
  br i1 %24, label %25, label %21

25:                                               ; preds = %21
  %26 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 6
  %27 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %26, i32 0, i32 0
  %28 = getelementptr inbounds %"class.adf::parameter", ptr %27, i64 4
  br label %29

29:                                               ; preds = %29, %25
  %30 = phi ptr [ %28, %25 ], [ %31, %29 ]
  %31 = getelementptr inbounds %"class.adf::parameter", ptr %30, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %31) #3
  %32 = icmp eq ptr %31, %27
  br i1 %32, label %33, label %29

33:                                               ; preds = %29
  %34 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 5
  %35 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %34, i32 0, i32 0
  %36 = getelementptr inbounds %"class.adf::parameter", ptr %35, i64 4
  br label %37

37:                                               ; preds = %37, %33
  %38 = phi ptr [ %36, %33 ], [ %39, %37 ]
  %39 = getelementptr inbounds %"class.adf::parameter", ptr %38, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %39) #3
  %40 = icmp eq ptr %39, %35
  br i1 %40, label %41, label %37

41:                                               ; preds = %37
  %42 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 4
  %43 = getelementptr inbounds [4 x %"class.adf::parameter"], ptr %42, i32 0, i32 0
  %44 = getelementptr inbounds %"class.adf::parameter", ptr %43, i64 4
  br label %45

45:                                               ; preds = %45, %41
  %46 = phi ptr [ %44, %41 ], [ %47, %45 ]
  %47 = getelementptr inbounds %"class.adf::parameter", ptr %46, i64 -1
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %47) #3
  %48 = icmp eq ptr %47, %43
  br i1 %48, label %49, label %45

49:                                               ; preds = %45
  %50 = getelementptr inbounds nuw %"class.xf::dsp::aie::fft::dit_1ch::fft_ifft_dit_1ch_base_graph", ptr %3, i32 0, i32 1
  %51 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %50, i32 0, i32 0
  %52 = getelementptr inbounds %"class.adf::kernel", ptr %51, i64 4
  br label %53

53:                                               ; preds = %53, %49
  %54 = phi ptr [ %52, %49 ], [ %55, %53 ]
  %55 = getelementptr inbounds %"class.adf::kernel", ptr %54, i64 -1
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %55) #3
  %56 = icmp eq ptr %55, %51
  br i1 %56, label %57, label %53

57:                                               ; preds = %53
  call void @_ZN3adf5graphD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED0Ev(ptr noundef nonnull align 8 dereferenceable(920) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch27fft_ifft_dit_1ch_base_graphI6cint16S5_Lj2048ELj1ELj11ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0ES5_ED2Ev(ptr noundef nonnull align 8 dereferenceable(920) %3) #3
  call void @_ZdlPvm(ptr noundef %3, i64 noundef 920) #17
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf10KernelImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf10KernelImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6vectorINS_9parameterEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt6vectorIN3adf9parameterESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf6vectorINS_4portINS_9direction5inoutEEEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt6vectorIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf10KernelImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.30", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf9parameterESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPN3adf9parameterES1_EvT_S3_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf9parameterES1_EvT_S3_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPN3adf9parameterEEvT_S3_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::parameter, std::allocator<adf::parameter>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 16
  invoke void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE13_M_deallocateEPS1_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf9parameterEEvT_S3_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf9parameterEEEvT_S5_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf9parameterEEEvT_S5_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyIN3adf9parameterEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.adf::parameter", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !16

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIN3adf9parameterEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf9parameterD2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE13_M_deallocateEPS1_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.25", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIN3adf9parameterEEE10deallocateERS2_PS1_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf9parameterESaIS1_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf9parameterEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt16allocator_traitsISaIN3adf9parameterEEE10deallocateERS2_PS1_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEE10deallocateEPS2_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEE10deallocateEPS2_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf9parameterEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf9parameterEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEES4_EvT_S6_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEES4_EvT_S6_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEEEvT_S6_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::inout>, std::allocator<adf::port<adf::direction::inout>>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 16
  invoke void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf4portINS0_9direction5inoutEEEEvT_S6_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction5inoutEEEEEvT_S8_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf4portINS2_9direction5inoutEEEEEvT_S8_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyIN3adf4portINS0_9direction5inoutEEEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.adf::port.58", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !17

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIN3adf4portINS0_9direction5inoutEEEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf4portINS_9direction5inoutEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf4portINS_9direction5inoutEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::port.58", ptr %3, i32 0, i32 0
  call void @_ZNSt10shared_ptrIN3adf8PortImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE13_M_deallocateEPS4_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.19", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction5inoutEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf4portINS0_9direction5inoutEEESaIS4_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf4portINS_9direction5inoutEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt16allocator_traitsISaIN3adf4portINS0_9direction5inoutEEEEE10deallocateERS5_PS4_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEE10deallocateEPS5_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf4portINS_9direction5inoutEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf4portINS1_9direction5inoutEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S9_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind noalias writable sret(%"class.adf::kernel") align 8 %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca i1, align 1
  %4 = alloca %"class.std::__cxx11::basic_string", align 8
  %5 = alloca %"class.std::allocator.9", align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i1 false, ptr %3, align 1
  call void @_ZN3adf6kernel6createEv(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %0)
  %8 = call noundef ptr @_ZNKSt9type_info4nameEv(ptr noundef nonnull align 8 dereferenceable(16) @_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %4, ptr noundef %8, ptr noundef nonnull align 1 dereferenceable(1) %5)
          to label %9 unwind label %15

9:                                                ; preds = %1
  invoke void @_ZN3adf8api_impl19RegisterKernelClass24setKernelForRegistrationERNS_6kernelENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(ptr noundef nonnull align 8 dereferenceable(112) %0, ptr noundef %4)
          to label %10 unwind label %19

10:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv()
          to label %11 unwind label %24

11:                                               ; preds = %10
  invoke void @_ZN3adf8api_impl19RegisterKernelClass20completeRegistrationEv()
          to label %12 unwind label %24

12:                                               ; preds = %11
  invoke void @_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_(ptr noundef nonnull align 8 dereferenceable(112) %0)
          to label %13 unwind label %24

13:                                               ; preds = %12
  store i1 true, ptr %3, align 1
  %14 = load i1, ptr %3, align 1
  br i1 %14, label %29, label %28

15:                                               ; preds = %1
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %6, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %7, align 4
  br label %23

19:                                               ; preds = %9
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %6, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %7, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  br label %23

23:                                               ; preds = %19, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  br label %30

24:                                               ; preds = %12, %11, %10
  %25 = landingpad { ptr, i32 }
          cleanup
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %6, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %7, align 4
  br label %30

28:                                               ; preds = %13
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %29

29:                                               ; preds = %28, %13
  ret void

30:                                               ; preds = %24, %23
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %6, align 8
  %33 = load i32, ptr %7, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

declare noundef nonnull align 8 dereferenceable(112) ptr @_ZN3adf6kernelaSERKS0_(ptr noundef nonnull align 8 dereferenceable(112), ptr noundef nonnull align 8 dereferenceable(112)) #1

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi3E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj10ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"class.adf::kernel", align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds i32, ptr %10, i64 2
  store i32 8, ptr %11, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds i32, ptr %12, i64 2
  store i32 10, ptr %13, align 4
  call void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %7)
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %14, i64 0, i64 2
  %16 = invoke noundef nonnull align 8 dereferenceable(112) ptr @_ZN3adf6kernelaSERKS0_(ptr noundef nonnull align 8 dereferenceable(112) %15, ptr noundef nonnull align 8 dereferenceable(112) %7)
          to label %17 unwind label %21

17:                                               ; preds = %3
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  %18 = load ptr, ptr %4, align 8
  %19 = load ptr, ptr %5, align 8
  %20 = load ptr, ptr %6, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %18, ptr noundef %19, ptr noundef %20)
  ret void

21:                                               ; preds = %3
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = extractvalue { ptr, i32 } %22, 0
  store ptr %23, ptr %8, align 8
  %24 = extractvalue { ptr, i32 } %22, 1
  store i32 %24, ptr %9, align 4
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  br label %25

25:                                               ; preds = %21
  %26 = load ptr, ptr %8, align 8
  %27 = load i32, ptr %9, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

declare void @_ZN3adf6kernel6createEv(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8) #1

declare void @_ZN3adf8api_impl19RegisterKernelClass24setKernelForRegistrationERNS_6kernelENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(ptr noundef nonnull align 8 dereferenceable(112), ptr noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt9type_info4nameEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::type_info", ptr %3, i32 0, i32 1
  %5 = load ptr, ptr %4, align 8
  %6 = getelementptr inbounds i8, ptr %5, i64 0
  %7 = load i8, ptr %6, align 1
  %8 = sext i8 %7 to i32
  %9 = icmp eq i32 %8, 42
  br i1 %9, label %10, label %14

10:                                               ; preds = %1
  %11 = getelementptr inbounds nuw %"class.std::type_info", ptr %3, i32 0, i32 1
  %12 = load ptr, ptr %11, align 8
  %13 = getelementptr inbounds i8, ptr %12, i64 1
  br label %17

14:                                               ; preds = %1
  %15 = getelementptr inbounds nuw %"class.std::type_info", ptr %3, i32 0, i32 1
  %16 = load ptr, ptr %15, align 8
  br label %17

17:                                               ; preds = %14, %10
  %18 = phi ptr [ %13, %10 ], [ %16, %14 ]
  ret ptr %18
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv() #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %1 = alloca %"class.std::__cxx11::basic_string", align 8
  %2 = alloca %"class.std::allocator.9", align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.std::__cxx11::basic_string", align 8
  %6 = alloca %"class.std::allocator.9", align 1
  %7 = alloca { i64, i64 }, align 8
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef @.str.11, ptr noundef nonnull align 1 dereferenceable(1) %2)
          to label %8 unwind label %15

8:                                                ; preds = %0
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef @.str.12, ptr noundef nonnull align 1 dereferenceable(1) %6)
          to label %9 unwind label %19

9:                                                ; preds = %8
  store { i64, i64 } { i64 ptrtoint (ptr @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS6_NSA_3outESL_EE to i64), i64 0 }, ptr %7, align 8
  %10 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 1
  %13 = load i64, ptr %12, align 8
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16SA_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %11, i64 %13, ptr noundef %1, ptr noundef %5, i32 noundef 320)
          to label %14 unwind label %23

14:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  ret void

15:                                               ; preds = %0
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  br label %28

19:                                               ; preds = %8
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %3, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %4, align 4
  br label %27

23:                                               ; preds = %9
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  br label %27

27:                                               ; preds = %23, %19
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  br label %28

28:                                               ; preds = %27, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  br label %29

29:                                               ; preds = %28
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = insertvalue { ptr, i32 } poison, ptr %30, 0
  %33 = insertvalue { ptr, i32 } %32, i32 %31, 1
  resume { ptr, i32 } %33
}

declare void @_ZN3adf8api_impl19RegisterKernelClass20completeRegistrationEv() #1

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"class.std::vector.59", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  call void @_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EEC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZN3adf8api_impl13collectParamsERSt6vectorINS0_7variantESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %6 unwind label %9

6:                                                ; preds = %1
  %7 = load ptr, ptr %2, align 8
  invoke void @_ZN3adf8api_impl24setConstructorParametersERNS_6kernelERKSt6vectorINS0_7variantESaIS4_EE(ptr noundef nonnull align 8 dereferenceable(112) %7, ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %8 unwind label %9

8:                                                ; preds = %6
  call void @_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

9:                                                ; preds = %6, %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16SA_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %0, i64 %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %6 = alloca { i64, i64 }, align 8
  %7 = alloca { i64, i64 }, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca %"class.std::__cxx11::basic_string", align 8
  %12 = alloca %"class.std::__cxx11::basic_string", align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 0
  store i64 %0, ptr %15, align 8
  %16 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 1
  store i64 %1, ptr %16, align 8
  %17 = load { i64, i64 }, ptr %6, align 8
  store { i64, i64 } %17, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %18 = load ptr, ptr @_ZN3adf8api_impl19RegisterKernelClass9s_pKernelE, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint16NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %18)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %2)
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %12, ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %19 unwind label %22

19:                                               ; preds = %5
  %20 = load i32, ptr %10, align 4
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_i(ptr noundef %11, ptr noundef %12, i32 noundef %20)
          to label %21 unwind label %26

21:                                               ; preds = %19
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  ret void

22:                                               ; preds = %5
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %13, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %14, align 4
  br label %30

26:                                               ; preds = %19
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %13, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %14, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  br label %30

30:                                               ; preds = %26, %22
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %13, align 8
  %33 = load i32, ptr %14, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

define internal void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint326cint16S6_Lj2048ELj1ELj11ELj10ELj12ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS6_NSA_3outESL_EE(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 %1, ptr noundef nonnull align 1 %2) #1 {
entry:
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint16NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::port_info", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind writable sret(%"struct.adf::api_impl::port_info") align 8 %3)
  invoke void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112) %6, ptr noundef %3)
          to label %7 unwind label %9

7:                                                ; preds = %1
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  %8 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %8)
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

declare void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_i(ptr noundef, ptr noundef, i32 noundef) #1

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef nonnull align 8 dereferenceable(32) %1) unnamed_addr #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"class.std::allocator.9", align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %8 = load ptr, ptr %3, align 8
  %9 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %8, i32 0, i32 0
  %10 = call noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_local_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %8)
  %11 = load ptr, ptr %4, align 8
  %12 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_get_allocatorEv(ptr noundef nonnull align 8 dereferenceable(32) %11)
  call void @_ZN9__gnu_cxx14__alloc_traitsISaIcEcE17_S_select_on_copyERKS1_(ptr dead_on_unwind writable sret(%"class.std::allocator.9") align 1 %5, ptr noundef nonnull align 1 dereferenceable(1) %12)
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcOS3_(ptr noundef nonnull align 8 dereferenceable(8) %9, ptr noundef %10, ptr noundef nonnull align 1 dereferenceable(1) %5)
          to label %13 unwind label %22

13:                                               ; preds = %2
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  %14 = load ptr, ptr %4, align 8
  %15 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %14)
  %16 = load ptr, ptr %4, align 8
  %17 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %16)
  %18 = load ptr, ptr %4, align 8
  %19 = call noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6lengthEv(ptr noundef nonnull align 8 dereferenceable(32) %18) #3
  %20 = getelementptr inbounds nuw i8, ptr %17, i64 %19
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_(ptr noundef nonnull align 8 dereferenceable(32) %8, ptr noundef %15, ptr noundef %20)
          to label %21 unwind label %26

21:                                               ; preds = %13
  ret void

22:                                               ; preds = %2
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %6, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %7, align 4
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  br label %30

26:                                               ; preds = %13
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %6, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %7, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderD2Ev(ptr noundef nonnull align 8 dereferenceable(8) %9) #3
  br label %30

30:                                               ; preds = %26, %22
  %31 = load ptr, ptr %6, align 8
  %32 = load i32, ptr %7, align 4
  %33 = insertvalue { ptr, i32 } poison, ptr %31, 0
  %34 = insertvalue { ptr, i32 } %33, i32 %32, 1
  resume { ptr, i32 } %34
}

declare void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112), ptr noundef) #1

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind noalias writable sret(%"struct.adf::api_impl::port_info") align 8 %0) #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 0
  store i32 0, ptr %3, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 1
  store i32 59, ptr %4, align 4
  %5 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 2
  store i32 11, ptr %5, align 8
  %6 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 3
  store i32 13, ptr %6, align 4
  %7 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 4
  store i32 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 5
  store i32 0, ptr %8, align 4
  %9 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 6
  store i32 1, ptr %9, align 8
  %10 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 7
  call void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %10)
  %11 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 8
  store i8 0, ptr %11, align 8
  %12 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 9
  store i32 0, ptr %12, align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %3, i32 0, i32 7
  call void @_ZNSt6vectorIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::port_info", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind writable sret(%"struct.adf::api_impl::port_info") align 8 %3)
  invoke void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112) %6, ptr noundef %3)
          to label %7 unwind label %9

7:                                                ; preds = %1
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  %8 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi0ENS0_8FuncTypeIFvvEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %8)
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::MapBufferPortDims", align 1
  store ptr %0, ptr %2, align 8
  call void @_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0, ptr noundef nonnull align 1 dereferenceable(1) %3)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0, ptr noundef nonnull align 1 dereferenceable(1) %1) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"class.std::initializer_list", align 8
  %6 = alloca [1 x i32], align 4
  %7 = alloca %"class.std::allocator.40", align 1
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %10 = load ptr, ptr %4, align 8
  store i32 -1, ptr %6, align 4
  %11 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %5, i32 0, i32 0
  store ptr %6, ptr %11, align 8
  %12 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %5, i32 0, i32 1
  store i64 1, ptr %12, align 8
  call void @_ZNSaIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  %13 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 0
  %14 = load ptr, ptr %13, align 8
  %15 = getelementptr inbounds nuw { ptr, i64 }, ptr %5, i32 0, i32 1
  %16 = load i64, ptr %15, align 8
  invoke void @_ZNSt6vectorIjSaIjEEC2ESt16initializer_listIjERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr %14, i64 %16, ptr noundef nonnull align 1 dereferenceable(1) %7)
          to label %17 unwind label %18

17:                                               ; preds = %2
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  ret void

18:                                               ; preds = %2
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  store ptr %20, ptr %8, align 8
  %21 = extractvalue { ptr, i32 } %19, 1
  store i32 %21, ptr %9, align 4
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  br label %22

22:                                               ; preds = %18
  %23 = load ptr, ptr %8, align 8
  %24 = load i32, ptr %9, align 4
  %25 = insertvalue { ptr, i32 } poison, ptr %23, 0
  %26 = insertvalue { ptr, i32 } %25, i32 %24, 1
  resume { ptr, i32 } %26
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind noalias writable sret(%"struct.adf::api_impl::port_info") align 8 %0) #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 0
  store i32 1, ptr %3, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 1
  store i32 59, ptr %4, align 4
  %5 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 2
  store i32 10, ptr %5, align 8
  %6 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 3
  store i32 13, ptr %6, align 4
  %7 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 4
  store i32 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 5
  store i32 0, ptr %8, align 4
  %9 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 6
  store i32 1, ptr %9, align 8
  %10 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 7
  call void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %10)
  %11 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 8
  store i8 0, ptr %11, align 8
  %12 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 9
  store i32 0, ptr %12, align 4
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi0ENS0_8FuncTypeIFvvEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::MapBufferPortDims", align 1
  store ptr %0, ptr %2, align 8
  call void @_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0, ptr noundef nonnull align 1 dereferenceable(1) %3)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx14__alloc_traitsISaIcEcE17_S_select_on_copyERKS1_(ptr dead_on_unwind noalias writable sret(%"class.std::allocator.9") align 1 %0, ptr noundef nonnull align 1 dereferenceable(1) %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  call void @_ZNSt16allocator_traitsISaIcEE37select_on_container_copy_constructionERKS0_(ptr dead_on_unwind writable sret(%"class.std::allocator.9") align 1 %0, ptr noundef nonnull align 1 dereferenceable(1) %5)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_Alloc_hiderC2EPcOS3_(ptr noundef nonnull align 8 dereferenceable(8) %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) unnamed_addr #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %6, align 8
  call void @_ZNSaIcEC2ERKS_(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef nonnull align 1 dereferenceable(1) %8) #3
  %9 = getelementptr inbounds nuw %"struct.std::__cxx11::basic_string<char>::_Alloc_hider", ptr %7, i32 0, i32 0
  %10 = load ptr, ptr %5, align 8
  store ptr %10, ptr %9, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"struct.std::__false_type", align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPcEEvT_S7_St12__false_type(ptr noundef nonnull align 8 dereferenceable(32) %8, ptr noundef %9, ptr noundef %10)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6lengthEv(ptr noundef nonnull align 8 dereferenceable(32) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %3, i32 0, i32 1
  %5 = load i64, ptr %4, align 8
  ret i64 %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt16allocator_traitsISaIcEE37select_on_container_copy_constructionERKS0_(ptr dead_on_unwind noalias writable sret(%"class.std::allocator.9") align 1 %0, ptr noundef nonnull align 1 dereferenceable(1) %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %4, align 8
  call void @_ZNSaIcEC1ERKS_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  ret void
}

; Function Attrs: nounwind
declare void @_ZNSaIcEC1ERKS_(ptr noundef nonnull align 1 dereferenceable(1), ptr noundef nonnull align 1 dereferenceable(1)) unnamed_addr #2

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE16_M_construct_auxIPcEEvT_S7_St12__false_type(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca %"struct.std::__false_type", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca %"struct.std::forward_iterator_tag", align 1
  %9 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = load ptr, ptr %6, align 8
  %12 = load ptr, ptr %7, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(32) %10, ptr noundef %11, ptr noundef %12)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructIPcEEvT_S7_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(32) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca %"struct.std::forward_iterator_tag", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = call noundef zeroext i1 @_ZN9__gnu_cxx17__is_null_pointerIcEEbPT_(ptr noundef %10)
  br i1 %11, label %12, label %17

12:                                               ; preds = %3
  %13 = load ptr, ptr %6, align 8
  %14 = load ptr, ptr %7, align 8
  %15 = icmp ne ptr %13, %14
  br i1 %15, label %16, label %17

16:                                               ; preds = %12
  call void @_ZSt19__throw_logic_errorPKc(ptr noundef @.str.7) #18
  unreachable

17:                                               ; preds = %12, %3
  %18 = load ptr, ptr %6, align 8
  %19 = load ptr, ptr %7, align 8
  %20 = call noundef i64 @_ZSt8distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_(ptr noundef %18, ptr noundef %19)
  store i64 %20, ptr %8, align 8
  %21 = load i64, ptr %8, align 8
  %22 = icmp ugt i64 %21, 15
  br i1 %22, label %23, label %26

23:                                               ; preds = %17
  %24 = call noundef ptr @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERmm(ptr noundef nonnull align 8 dereferenceable(32) %9, ptr noundef nonnull align 8 dereferenceable(8) %8, i64 noundef 0)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEPc(ptr noundef nonnull align 8 dereferenceable(32) %9, ptr noundef %24)
  %25 = load i64, ptr %8, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE11_M_capacityEm(ptr noundef nonnull align 8 dereferenceable(32) %9, i64 noundef %25)
  br label %26

26:                                               ; preds = %23, %17
  %27 = call noundef ptr @_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_M_dataEv(ptr noundef nonnull align 8 dereferenceable(32) %9)
  %28 = load ptr, ptr %6, align 8
  %29 = load ptr, ptr %7, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcS5_S5_(ptr noundef %27, ptr noundef %28, ptr noundef %29) #3
  %30 = load i64, ptr %8, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_M_set_lengthEm(ptr noundef nonnull align 8 dereferenceable(32) %9, i64 noundef %30)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef zeroext i1 @_ZN9__gnu_cxx17__is_null_pointerIcEEbPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = icmp eq ptr %3, null
  ret i1 %4
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZSt8distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"struct.std::random_access_iterator_tag", align 1
  %6 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = load ptr, ptr %4, align 8
  call void @_ZSt19__iterator_categoryIPcENSt15iterator_traitsIT_E17iterator_categoryERKS2_(ptr noundef nonnull align 8 dereferenceable(8) %3)
  %9 = call noundef i64 @_ZSt10__distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_St26random_access_iterator_tag(ptr noundef %7, ptr noundef %8)
  ret i64 %9
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE13_S_copy_charsEPcS5_S5_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = ptrtoint ptr %9 to i64
  %12 = ptrtoint ptr %10 to i64
  %13 = sub i64 %11, %12
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE7_S_copyEPcPKcm(ptr noundef %7, ptr noundef %8, i64 noundef %13)
          to label %14 unwind label %15

14:                                               ; preds = %3
  ret void

15:                                               ; preds = %3
  %16 = landingpad { ptr, i32 }
          catch ptr null
  %17 = extractvalue { ptr, i32 } %16, 0
  call void @__clang_call_terminate(ptr %17) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZSt10__distanceIPcENSt15iterator_traitsIT_E15difference_typeES2_S2_St26random_access_iterator_tag(ptr noundef %0, ptr noundef %1) #5 comdat {
  %3 = alloca %"struct.std::random_access_iterator_tag", align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = ptrtoint ptr %6 to i64
  %9 = ptrtoint ptr %7 to i64
  %10 = sub i64 %8, %9
  ret i64 %10
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZSt19__iterator_categoryIPcENSt15iterator_traitsIT_E17iterator_categoryERKS2_(ptr noundef nonnull align 8 dereferenceable(8) %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EEC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  invoke void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EEC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3)
          to label %4 unwind label %5

4:                                                ; preds = %1
  ret void

5:                                                ; preds = %1
  %6 = landingpad { ptr, i32 }
          catch ptr null
  %7 = extractvalue { ptr, i32 } %6, 0
  call void @__clang_call_terminate(ptr %7) #16
  unreachable
}

declare void @_ZN3adf8api_impl13collectParamsERSt6vectorINS0_7variantESaIS2_EE(ptr noundef nonnull align 8 dereferenceable(24)) #1

declare void @_ZN3adf8api_impl24setConstructorParametersERNS_6kernelERKSt6vectorINS0_7variantESaIS4_EE(ptr noundef nonnull align 8 dereferenceable(112), ptr noundef nonnull align 8 dereferenceable(24)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt6vectorIN3adf8api_impl7variantESaIS2_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPN3adf8api_impl7variantES2_EvT_S4_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EEC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implC2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf8api_impl7variantEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %3, i32 0, i32 0
  store ptr null, ptr %4, align 8
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %3, i32 0, i32 1
  store ptr null, ptr %5, align 8
  %6 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %3, i32 0, i32 2
  store ptr null, ptr %6, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf8api_impl7variantEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf8api_impl7variantES2_EvT_S4_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPN3adf8api_impl7variantEEvT_S4_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::api_impl::variant, std::allocator<adf::api_impl::variant>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 32
  invoke void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE13_M_deallocateEPS2_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIPN3adf8api_impl7variantEEvT_S4_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf8api_impl7variantEEEvT_S6_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Destroy_auxILb0EE9__destroyIPN3adf8api_impl7variantEEEvT_S6_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyIN3adf8api_impl7variantEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.adf::api_impl::variant", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !18

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZSt8_DestroyIN3adf8api_impl7variantEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl7variantD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl7variantD2Ev(ptr noundef nonnull align 8 dereferenceable(32) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.adf::api_impl::variant", ptr %3, i32 0, i32 2
  call void @_ZNSt6vectorIhSaIhEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt6vectorIhSaIhEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl", ptr %7, i32 0, i32 1
  %9 = load ptr, ptr %8, align 8
  %10 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIhSaIhEE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  invoke void @_ZSt8_DestroyIPhhEvT_S1_RSaIT0_E(ptr noundef %6, ptr noundef %9, ptr noundef nonnull align 1 dereferenceable(1) %10)
          to label %11 unwind label %12

11:                                               ; preds = %1
  call void @_ZNSt12_Vector_baseIhSaIhEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %3) #3
  ret void

12:                                               ; preds = %1
  %13 = landingpad { ptr, i32 }
          catch ptr null
  %14 = extractvalue { ptr, i32 } %13, 0
  call void @__clang_call_terminate(ptr %14) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPhhEvT_S1_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPhEvT_S1_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIhSaIhEE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIhSaIhEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned char, std::allocator<unsigned char>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  invoke void @_ZNSt12_Vector_baseIhSaIhEE13_M_deallocateEPhm(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %15)
          to label %16 unwind label %18

16:                                               ; preds = %1
  %17 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIhSaIhEE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %17) #3
  ret void

18:                                               ; preds = %1
  %19 = landingpad { ptr, i32 }
          catch ptr null
  %20 = extractvalue { ptr, i32 } %19, 0
  call void @__clang_call_terminate(ptr %20) #16
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPhEvT_S1_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb1EE9__destroyIPhEEvT_S3_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Destroy_auxILb1EE9__destroyIPhEEvT_S3_(ptr noundef %0, ptr noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIhSaIhEE13_M_deallocateEPhm(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.65", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIhEE10deallocateERS0_Phm(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIhSaIhEE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIhED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt16allocator_traitsISaIhEE10deallocateERS0_Phm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIhE10deallocateEPhm(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIhE10deallocateEPhm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaIhED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIhED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIhED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE13_M_deallocateEPS2_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.60", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIN3adf8api_impl7variantEEE10deallocateERS3_PS2_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12_Vector_baseIN3adf8api_impl7variantESaIS2_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIN3adf8api_impl7variantEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZNSt16allocator_traitsISaIN3adf8api_impl7variantEEE10deallocateERS3_PS2_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEE10deallocateEPS3_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEE10deallocateEPS3_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSaIN3adf8api_impl7variantEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZN9__gnu_cxx13new_allocatorIN3adf8api_impl7variantEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind noalias writable sret(%"class.adf::kernel") align 8 %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca i1, align 1
  %4 = alloca %"class.std::__cxx11::basic_string", align 8
  %5 = alloca %"class.std::allocator.9", align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i1 false, ptr %3, align 1
  call void @_ZN3adf6kernel6createEv(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %0)
  %8 = call noundef ptr @_ZNKSt9type_info4nameEv(ptr noundef nonnull align 8 dereferenceable(16) @_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %4, ptr noundef %8, ptr noundef nonnull align 1 dereferenceable(1) %5)
          to label %9 unwind label %15

9:                                                ; preds = %1
  invoke void @_ZN3adf8api_impl19RegisterKernelClass24setKernelForRegistrationERNS_6kernelENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(ptr noundef nonnull align 8 dereferenceable(112) %0, ptr noundef %4)
          to label %10 unwind label %19

10:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv()
          to label %11 unwind label %24

11:                                               ; preds = %10
  invoke void @_ZN3adf8api_impl19RegisterKernelClass20completeRegistrationEv()
          to label %12 unwind label %24

12:                                               ; preds = %11
  invoke void @_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_(ptr noundef nonnull align 8 dereferenceable(112) %0)
          to label %13 unwind label %24

13:                                               ; preds = %12
  store i1 true, ptr %3, align 1
  %14 = load i1, ptr %3, align 1
  br i1 %14, label %29, label %28

15:                                               ; preds = %1
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %6, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %7, align 4
  br label %23

19:                                               ; preds = %9
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %6, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %7, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  br label %23

23:                                               ; preds = %19, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  br label %30

24:                                               ; preds = %12, %11, %10
  %25 = landingpad { ptr, i32 }
          cleanup
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %6, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %7, align 4
  br label %30

28:                                               ; preds = %13
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %29

29:                                               ; preds = %28, %13
  ret void

30:                                               ; preds = %24, %23
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %6, align 8
  %33 = load i32, ptr %7, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi2E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj8ELj2ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"class.adf::kernel", align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %10 = load ptr, ptr %5, align 8
  %11 = getelementptr inbounds i32, ptr %10, i64 1
  store i32 4, ptr %11, align 4
  %12 = load ptr, ptr %6, align 8
  %13 = getelementptr inbounds i32, ptr %12, i64 1
  store i32 8, ptr %13, align 4
  call void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %7)
  %14 = load ptr, ptr %4, align 8
  %15 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %14, i64 0, i64 1
  %16 = invoke noundef nonnull align 8 dereferenceable(112) ptr @_ZN3adf6kernelaSERKS0_(ptr noundef nonnull align 8 dereferenceable(112) %15, ptr noundef nonnull align 8 dereferenceable(112) %7)
          to label %17 unwind label %21

17:                                               ; preds = %3
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  %18 = load ptr, ptr %4, align 8
  %19 = load ptr, ptr %5, align 8
  %20 = load ptr, ptr %6, align 8
  call void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi1E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj4ELj4ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %18, ptr noundef %19, ptr noundef %20)
  ret void

21:                                               ; preds = %3
  %22 = landingpad { ptr, i32 }
          cleanup
  %23 = extractvalue { ptr, i32 } %22, 0
  store ptr %23, ptr %8, align 8
  %24 = extractvalue { ptr, i32 } %22, 1
  store i32 %24, ptr %9, align 4
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  br label %25

25:                                               ; preds = %21
  %26 = load ptr, ptr %8, align 8
  %27 = load i32, ptr %9, align 4
  %28 = insertvalue { ptr, i32 } poison, ptr %26, 0
  %29 = insertvalue { ptr, i32 } %28, i32 %27, 1
  resume { ptr, i32 } %29
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv() #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %1 = alloca %"class.std::__cxx11::basic_string", align 8
  %2 = alloca %"class.std::allocator.9", align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.std::__cxx11::basic_string", align 8
  %6 = alloca %"class.std::allocator.9", align 1
  %7 = alloca { i64, i64 }, align 8
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef @.str.11, ptr noundef nonnull align 1 dereferenceable(1) %2)
          to label %8 unwind label %15

8:                                                ; preds = %0
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef @.str.12, ptr noundef nonnull align 1 dereferenceable(1) %6)
          to label %9 unwind label %19

9:                                                ; preds = %8
  store { i64, i64 } { i64 ptrtoint (ptr @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS5_NSA_3outESL_EE to i64), i64 0 }, ptr %7, align 8
  %10 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 1
  %13 = load i64, ptr %12, align 8
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %11, i64 %13, ptr noundef %1, ptr noundef %5, i32 noundef 320)
          to label %14 unwind label %23

14:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  ret void

15:                                               ; preds = %0
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  br label %28

19:                                               ; preds = %8
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %3, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %4, align 4
  br label %27

23:                                               ; preds = %9
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  br label %27

27:                                               ; preds = %23, %19
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  br label %28

28:                                               ; preds = %27, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  br label %29

29:                                               ; preds = %28
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = insertvalue { ptr, i32 } poison, ptr %30, 0
  %33 = insertvalue { ptr, i32 } %32, i32 %31, 1
  resume { ptr, i32 } %33
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %0, i64 %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %6 = alloca { i64, i64 }, align 8
  %7 = alloca { i64, i64 }, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca %"class.std::__cxx11::basic_string", align 8
  %12 = alloca %"class.std::__cxx11::basic_string", align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 0
  store i64 %0, ptr %15, align 8
  %16 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 1
  store i64 %1, ptr %16, align 8
  %17 = load { i64, i64 }, ptr %6, align 8
  store { i64, i64 } %17, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %18 = load ptr, ptr @_ZN3adf8api_impl19RegisterKernelClass9s_pKernelE, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_IS4_NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %18)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %2)
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %12, ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %19 unwind label %22

19:                                               ; preds = %5
  %20 = load i32, ptr %10, align 4
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_i(ptr noundef %11, ptr noundef %12, i32 noundef %20)
          to label %21 unwind label %26

21:                                               ; preds = %19
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  ret void

22:                                               ; preds = %5
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %13, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %14, align 4
  br label %30

26:                                               ; preds = %19
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %13, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %14, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  br label %30

30:                                               ; preds = %26, %22
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %13, align 8
  %33 = load i32, ptr %14, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

define internal void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj8ELj10ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS5_NSA_3outESL_EE(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 %1, ptr noundef nonnull align 1 %2) #1 {
entry:
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_IS4_NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::port_info", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind writable sret(%"struct.adf::api_impl::port_info") align 8 %3)
  invoke void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112) %6, ptr noundef %3)
          to label %7 unwind label %9

7:                                                ; preds = %1
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  %8 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %8)
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::port_info", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind writable sret(%"struct.adf::api_impl::port_info") align 8 %3)
  invoke void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112) %6, ptr noundef %3)
          to label %7 unwind label %9

7:                                                ; preds = %1
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  %8 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi0ENS0_8FuncTypeIFvvEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %8)
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind noalias writable sret(%"struct.adf::api_impl::port_info") align 8 %0) #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 0
  store i32 1, ptr %3, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 1
  store i32 59, ptr %4, align 4
  %5 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 2
  store i32 11, ptr %5, align 8
  %6 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 3
  store i32 13, ptr %6, align 4
  %7 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 4
  store i32 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 5
  store i32 0, ptr %8, align 4
  %9 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 6
  store i32 1, ptr %9, align 8
  %10 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 7
  call void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %10)
  %11 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 8
  store i8 0, ptr %11, align 8
  %12 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 9
  store i32 0, ptr %12, align 4
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::MapBufferPortDims", align 1
  store ptr %0, ptr %2, align 8
  call void @_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0, ptr noundef nonnull align 1 dereferenceable(1) %3)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S8_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind noalias writable sret(%"class.adf::kernel") align 8 %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca i1, align 1
  %4 = alloca %"class.std::__cxx11::basic_string", align 8
  %5 = alloca %"class.std::allocator.9", align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i1 false, ptr %3, align 1
  call void @_ZN3adf6kernel6createEv(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %0)
  %8 = call noundef ptr @_ZNKSt9type_info4nameEv(ptr noundef nonnull align 8 dereferenceable(16) @_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %4, ptr noundef %8, ptr noundef nonnull align 1 dereferenceable(1) %5)
          to label %9 unwind label %15

9:                                                ; preds = %1
  invoke void @_ZN3adf8api_impl19RegisterKernelClass24setKernelForRegistrationERNS_6kernelENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(ptr noundef nonnull align 8 dereferenceable(112) %0, ptr noundef %4)
          to label %10 unwind label %19

10:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv()
          to label %11 unwind label %24

11:                                               ; preds = %10
  invoke void @_ZN3adf8api_impl19RegisterKernelClass20completeRegistrationEv()
          to label %12 unwind label %24

12:                                               ; preds = %11
  invoke void @_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_(ptr noundef nonnull align 8 dereferenceable(112) %0)
          to label %13 unwind label %24

13:                                               ; preds = %12
  store i1 true, ptr %3, align 1
  %14 = load i1, ptr %3, align 1
  br i1 %14, label %29, label %28

15:                                               ; preds = %1
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %6, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %7, align 4
  br label %23

19:                                               ; preds = %9
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %6, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %7, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  br label %23

23:                                               ; preds = %19, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  br label %30

24:                                               ; preds = %12, %11, %10
  %25 = landingpad { ptr, i32 }
          cleanup
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %6, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %7, align 4
  br label %30

28:                                               ; preds = %13
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %29

29:                                               ; preds = %28, %13
  ret void

30:                                               ; preds = %24, %23
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %6, align 8
  %33 = load i32, ptr %7, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch24create_casc_kernel_recurILi1E6cint166cint32S5_Lj2048ELj1ELj11ELj4ELj4ELj4ELj0ELj2048ELj0ELj0ELj4ELj1ELj0EE6createERA4_N3adf6kernelEPiSC_(ptr noundef nonnull align 8 dereferenceable(448) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca %"class.adf::kernel", align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  call void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S8_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %7)
  %10 = load ptr, ptr %4, align 8
  %11 = getelementptr inbounds [4 x %"class.adf::kernel"], ptr %10, i64 0, i64 0
  %12 = invoke noundef nonnull align 8 dereferenceable(112) ptr @_ZN3adf6kernelaSERKS0_(ptr noundef nonnull align 8 dereferenceable(112) %11, ptr noundef nonnull align 8 dereferenceable(112) %7)
          to label %13 unwind label %18

13:                                               ; preds = %3
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  %14 = load ptr, ptr %5, align 8
  %15 = getelementptr inbounds i32, ptr %14, i64 0
  store i32 0, ptr %15, align 4
  %16 = load ptr, ptr %6, align 8
  %17 = getelementptr inbounds i32, ptr %16, i64 0
  store i32 4, ptr %17, align 4
  ret void

18:                                               ; preds = %3
  %19 = landingpad { ptr, i32 }
          cleanup
  %20 = extractvalue { ptr, i32 } %19, 0
  store ptr %20, ptr %8, align 8
  %21 = extractvalue { ptr, i32 } %19, 1
  store i32 %21, ptr %9, align 4
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %7) #3
  br label %22

22:                                               ; preds = %18
  %23 = load ptr, ptr %8, align 8
  %24 = load i32, ptr %9, align 4
  %25 = insertvalue { ptr, i32 } poison, ptr %23, 0
  %26 = insertvalue { ptr, i32 } %25, i32 %24, 1
  resume { ptr, i32 } %26
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv() #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %1 = alloca %"class.std::__cxx11::basic_string", align 8
  %2 = alloca %"class.std::allocator.9", align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.std::__cxx11::basic_string", align 8
  %6 = alloca %"class.std::allocator.9", align 1
  %7 = alloca { i64, i64 }, align 8
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef @.str.11, ptr noundef nonnull align 1 dereferenceable(1) %2)
          to label %8 unwind label %15

8:                                                ; preds = %0
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef @.str.12, ptr noundef nonnull align 1 dereferenceable(1) %6)
          to label %9 unwind label %19

9:                                                ; preds = %8
  store { i64, i64 } { i64 ptrtoint (ptr @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS5_NSA_3outESL_EE to i64), i64 0 }, ptr %7, align 8
  %10 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 1
  %13 = load i64, ptr %12, align 8
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %11, i64 %13, ptr noundef %1, ptr noundef %5, i32 noundef 320)
          to label %14 unwind label %23

14:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  ret void

15:                                               ; preds = %0
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  br label %28

19:                                               ; preds = %8
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %3, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %4, align 4
  br label %27

23:                                               ; preds = %9
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  br label %27

27:                                               ; preds = %23, %19
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  br label %28

28:                                               ; preds = %27, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  br label %29

29:                                               ; preds = %28
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = insertvalue { ptr, i32 } poison, ptr %30, 0
  %33 = insertvalue { ptr, i32 } %32, i32 %31, 1
  resume { ptr, i32 } %33
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S9_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_IS9_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %0, i64 %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %6 = alloca { i64, i64 }, align 8
  %7 = alloca { i64, i64 }, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca %"class.std::__cxx11::basic_string", align 8
  %12 = alloca %"class.std::__cxx11::basic_string", align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 0
  store i64 %0, ptr %15, align 8
  %16 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 1
  store i64 %1, ptr %16, align 8
  %17 = load { i64, i64 }, ptr %6, align 8
  store { i64, i64 } %17, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %18 = load ptr, ptr @_ZN3adf8api_impl19RegisterKernelClass9s_pKernelE, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_IS4_NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %18)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %2)
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %12, ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %19 unwind label %22

19:                                               ; preds = %5
  %20 = load i32, ptr %10, align 4
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_i(ptr noundef %11, ptr noundef %12, i32 noundef %20)
          to label %21 unwind label %26

21:                                               ; preds = %19
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  ret void

22:                                               ; preds = %5
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %13, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %14, align 4
  br label %30

26:                                               ; preds = %19
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %13, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %14, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  br label %30

30:                                               ; preds = %26, %22
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %13, align 8
  %33 = load i32, ptr %14, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

define internal void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint32S5_6cint16Lj2048ELj1ELj11ELj4ELj8ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS5_NSA_3outESL_EE(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 %1, ptr noundef nonnull align 1 %2) #1 {
entry:
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf6kernel13create_objectIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S8_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEJEEES0_DpT0_(ptr dead_on_unwind noalias writable sret(%"class.adf::kernel") align 8 %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca i1, align 1
  %4 = alloca %"class.std::__cxx11::basic_string", align 8
  %5 = alloca %"class.std::allocator.9", align 1
  %6 = alloca ptr, align 8
  %7 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  store i1 false, ptr %3, align 1
  call void @_ZN3adf6kernel6createEv(ptr dead_on_unwind writable sret(%"class.adf::kernel") align 8 %0)
  %8 = call noundef ptr @_ZNKSt9type_info4nameEv(ptr noundef nonnull align 8 dereferenceable(16) @_ZTIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEE) #3
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %4, ptr noundef %8, ptr noundef nonnull align 1 dereferenceable(1) %5)
          to label %9 unwind label %15

9:                                                ; preds = %1
  invoke void @_ZN3adf8api_impl19RegisterKernelClass24setKernelForRegistrationERNS_6kernelENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE(ptr noundef nonnull align 8 dereferenceable(112) %0, ptr noundef %4)
          to label %10 unwind label %19

10:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  invoke void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv()
          to label %11 unwind label %24

11:                                               ; preds = %10
  invoke void @_ZN3adf8api_impl19RegisterKernelClass20completeRegistrationEv()
          to label %12 unwind label %24

12:                                               ; preds = %11
  invoke void @_ZN3adf8api_impl20setConstructorParamsIJEEEvRNS_6kernelEDpT_(ptr noundef nonnull align 8 dereferenceable(112) %0)
          to label %13 unwind label %24

13:                                               ; preds = %12
  store i1 true, ptr %3, align 1
  %14 = load i1, ptr %3, align 1
  br i1 %14, label %29, label %28

15:                                               ; preds = %1
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %6, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %7, align 4
  br label %23

19:                                               ; preds = %9
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %6, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %7, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %4) #3
  br label %23

23:                                               ; preds = %19, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %5) #3
  br label %30

24:                                               ; preds = %12, %11, %10
  %25 = landingpad { ptr, i32 }
          cleanup
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %6, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %7, align 4
  br label %30

28:                                               ; preds = %13
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %29

29:                                               ; preds = %28, %13
  ret void

30:                                               ; preds = %24, %23
  call void @_ZN3adf6kernelD2Ev(ptr noundef nonnull align 8 dereferenceable(112) %0) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %6, align 8
  %33 = load i32, ptr %7, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE19registerKernelClassEv() #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %1 = alloca %"class.std::__cxx11::basic_string", align 8
  %2 = alloca %"class.std::allocator.9", align 1
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca %"class.std::__cxx11::basic_string", align 8
  %6 = alloca %"class.std::allocator.9", align 1
  %7 = alloca { i64, i64 }, align 8
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %1, ptr noundef @.str.11, ptr noundef nonnull align 1 dereferenceable(1) %2)
          to label %8 unwind label %15

8:                                                ; preds = %0
  call void @_ZNSaIcEC1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2IS3_EEPKcRKS3_(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef @.str.12, ptr noundef nonnull align 1 dereferenceable(1) %6)
          to label %9 unwind label %19

9:                                                ; preds = %8
  store { i64, i64 } { i64 ptrtoint (ptr @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS6_NSA_3outESL_EE to i64), i64 0 }, ptr %7, align 8
  %10 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 0
  %11 = load i64, ptr %10, align 8
  %12 = getelementptr inbounds nuw { i64, i64 }, ptr %7, i32 0, i32 1
  %13 = load i64, ptr %12, align 8
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S9_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %11, i64 %13, ptr noundef %1, ptr noundef %5, i32 noundef 320)
          to label %14 unwind label %23

14:                                               ; preds = %9
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  ret void

15:                                               ; preds = %0
  %16 = landingpad { ptr, i32 }
          cleanup
  %17 = extractvalue { ptr, i32 } %16, 0
  store ptr %17, ptr %3, align 8
  %18 = extractvalue { ptr, i32 } %16, 1
  store i32 %18, ptr %4, align 4
  br label %28

19:                                               ; preds = %8
  %20 = landingpad { ptr, i32 }
          cleanup
  %21 = extractvalue { ptr, i32 } %20, 0
  store ptr %21, ptr %3, align 8
  %22 = extractvalue { ptr, i32 } %20, 1
  store i32 %22, ptr %4, align 4
  br label %27

23:                                               ; preds = %9
  %24 = landingpad { ptr, i32 }
          cleanup
  %25 = extractvalue { ptr, i32 } %24, 0
  store ptr %25, ptr %3, align 8
  %26 = extractvalue { ptr, i32 } %24, 1
  store i32 %26, ptr %4, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %5) #3
  br label %27

27:                                               ; preds = %23, %19
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %1) #3
  br label %28

28:                                               ; preds = %27, %15
  call void @_ZNSaIcED1Ev(ptr noundef nonnull align 1 dereferenceable(1) %2) #3
  br label %29

29:                                               ; preds = %28
  %30 = load ptr, ptr %3, align 8
  %31 = load i32, ptr %4, align 4
  %32 = insertvalue { ptr, i32 } poison, ptr %30, 0
  %33 = insertvalue { ptr, i32 } %32, i32 %31, 1
  resume { ptr, i32 } %33
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionIN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S9_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EEEvJRNS_9io_bufferIS9_NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNSC_ISA_NSD_3outESO_EEEEEvMT_FT0_DpT1_ENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES15_i(i64 %0, i64 %1, ptr noundef %2, ptr noundef %3, i32 noundef %4) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %6 = alloca { i64, i64 }, align 8
  %7 = alloca { i64, i64 }, align 8
  %8 = alloca ptr, align 8
  %9 = alloca ptr, align 8
  %10 = alloca i32, align 4
  %11 = alloca %"class.std::__cxx11::basic_string", align 8
  %12 = alloca %"class.std::__cxx11::basic_string", align 8
  %13 = alloca ptr, align 8
  %14 = alloca i32, align 4
  %15 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 0
  store i64 %0, ptr %15, align 8
  %16 = getelementptr inbounds nuw { i64, i64 }, ptr %6, i32 0, i32 1
  store i64 %1, ptr %16, align 8
  %17 = load { i64, i64 }, ptr %6, align 8
  store { i64, i64 } %17, ptr %7, align 8
  store ptr %2, ptr %8, align 8
  store ptr %3, ptr %9, align 8
  store i32 %4, ptr %10, align 4
  %18 = load ptr, ptr @_ZN3adf8api_impl19RegisterKernelClass9s_pKernelE, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint32NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %18)
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %11, ptr noundef nonnull align 8 dereferenceable(32) %2)
  invoke void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %12, ptr noundef nonnull align 8 dereferenceable(32) %3)
          to label %19 unwind label %22

19:                                               ; preds = %5
  %20 = load i32, ptr %10, align 4
  invoke void @_ZN3adf8api_impl19RegisterKernelClass16registerFunctionENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_i(ptr noundef %11, ptr noundef %12, i32 noundef %20)
          to label %21 unwind label %26

21:                                               ; preds = %19
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  ret void

22:                                               ; preds = %5
  %23 = landingpad { ptr, i32 }
          cleanup
  %24 = extractvalue { ptr, i32 } %23, 0
  store ptr %24, ptr %13, align 8
  %25 = extractvalue { ptr, i32 } %23, 1
  store i32 %25, ptr %14, align 4
  br label %30

26:                                               ; preds = %19
  %27 = landingpad { ptr, i32 }
          cleanup
  %28 = extractvalue { ptr, i32 } %27, 0
  store ptr %28, ptr %13, align 8
  %29 = extractvalue { ptr, i32 } %27, 1
  store i32 %29, ptr %14, align 4
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %12) #3
  br label %30

30:                                               ; preds = %26, %22
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %11) #3
  br label %31

31:                                               ; preds = %30
  %32 = load ptr, ptr %13, align 8
  %33 = load i32, ptr %14, align 4
  %34 = insertvalue { ptr, i32 } poison, ptr %32, 0
  %35 = insertvalue { ptr, i32 } %34, i32 %33, 1
  resume { ptr, i32 } %35
}

define internal void @_ZN2xf3dsp3aie3fft7dit_1ch16fft_ifft_dit_1chI6cint166cint32S5_Lj2048ELj1ELj11ELj0ELj4ELj0ELj2048ELj0ELj0ELj0ELj4ELj1ELj0EE7fftMainERN3adf9io_bufferIS5_NS8_9direction2inENS8_16io_buffer_configINS8_7extentsIJLj4294967295EEEENS8_7locking4syncENS8_10addressing6linearENS8_6marginILj0EEEEEEERNS9_IS6_NSA_3outESL_EE(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 %1, ptr noundef nonnull align 1 %2) #1 {
entry:
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl11FuncArgIterILi2ENS0_8FuncTypeIFvRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEERNS3_I6cint32NS5_3outESG_EEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %0) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::port_info", align 8
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %6 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind writable sret(%"struct.adf::api_impl::port_info") align 8 %3)
  invoke void @_ZN3adf8api_impl7addPortERNS_6kernelENS0_9port_infoE(ptr noundef nonnull align 8 dereferenceable(112) %6, ptr noundef %3)
          to label %7 unwind label %9

7:                                                ; preds = %1
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  %8 = load ptr, ptr %2, align 8
  call void @_ZN3adf8api_impl11FuncArgIterILi1ENS0_8FuncTypeIFvRNS_9io_bufferI6cint32NS_9direction3outENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEEEE8addPortsERNS_6kernelE(ptr noundef nonnull align 8 dereferenceable(112) %8)
  ret void

9:                                                ; preds = %1
  %10 = landingpad { ptr, i32 }
          cleanup
  %11 = extractvalue { ptr, i32 } %10, 0
  store ptr %11, ptr %4, align 8
  %12 = extractvalue { ptr, i32 } %10, 1
  store i32 %12, ptr %5, align 4
  call void @_ZN3adf8api_impl9port_infoD2Ev(ptr noundef nonnull align 8 dereferenceable(64) %3) #3
  br label %13

13:                                               ; preds = %9
  %14 = load ptr, ptr %4, align 8
  %15 = load i32, ptr %5, align 4
  %16 = insertvalue { ptr, i32 } poison, ptr %14, 0
  %17 = insertvalue { ptr, i32 } %16, i32 %15, 1
  resume { ptr, i32 } %17
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl14portTypeToInfoIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEEENS0_9port_infoEv(ptr dead_on_unwind noalias writable sret(%"struct.adf::api_impl::port_info") align 8 %0) #4 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 0
  store i32 0, ptr %3, align 8
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 1
  store i32 59, ptr %4, align 4
  %5 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 2
  store i32 10, ptr %5, align 8
  %6 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 3
  store i32 13, ptr %6, align 4
  %7 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 4
  store i32 0, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 5
  store i32 0, ptr %8, align 4
  %9 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 6
  store i32 1, ptr %9, align 8
  %10 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 7
  call void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %10)
  %11 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 8
  store i8 0, ptr %11, align 8
  %12 = getelementptr inbounds nuw %"struct.adf::api_impl::port_info", ptr %0, i32 0, i32 9
  store i32 0, ptr %12, align 4
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl10tyPortTypeIRNS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEvE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  call void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr hidden void @_ZN3adf8api_impl13MapBufferPortINS_9io_bufferI6cint16NS_9direction2inENS_16io_buffer_configINS_7extentsIJLj4294967295EEEENS_7locking4syncENS_10addressing6linearENS_6marginILj0EEEEEEEE10dimensionsEv(ptr dead_on_unwind noalias writable sret(%"class.std::vector.38") align 8 %0) #4 comdat align 2 {
  %2 = alloca ptr, align 8
  %3 = alloca %"struct.adf::api_impl::MapBufferPortDims", align 1
  store ptr %0, ptr %2, align 8
  call void @_ZNK3adf8api_impl17MapBufferPortDimsINS_7extentsIJLj4294967295EEEEEcvSt6vectorIjSaIjEEEv(ptr dead_on_unwind writable sret(%"class.std::vector.38") align 8 %0, ptr noundef nonnull align 1 dereferenceable(1) %3)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf14ConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf14ConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf14ConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.44", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EEC2ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implC2ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_range_initializeIPKS5_EEvT_SB_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca %"struct.std::forward_iterator_tag", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = call noundef i64 @_ZSt8distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_(ptr noundef %10, ptr noundef %11)
  store i64 %12, ptr %8, align 8
  %13 = load i64, ptr %8, align 8
  %14 = call noundef ptr @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE11_M_allocateEm(ptr noundef nonnull align 8 dereferenceable(24) %9, i64 noundef %13)
  %15 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %9, i32 0, i32 0
  %16 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %15, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %9, i32 0, i32 0
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18, align 8
  %20 = load i64, ptr %8, align 8
  %21 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %19, i64 %20
  %22 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %9, i32 0, i32 0
  %23 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %22, i32 0, i32 2
  store ptr %21, ptr %23, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = load ptr, ptr %7, align 8
  %26 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %9, i32 0, i32 0
  %27 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %26, i32 0, i32 0
  %28 = load ptr, ptr %27, align 8
  %29 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %9) #3
  %30 = call noundef ptr @_ZSt22__uninitialized_copy_aIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_S5_ET0_T_SA_S9_RSaIT1_E(ptr noundef %24, ptr noundef %25, ptr noundef %28, ptr noundef nonnull align 1 dereferenceable(1) %29)
  %31 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %9, i32 0, i32 0
  %32 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %31, i32 0, i32 1
  store ptr %30, ptr %32, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::initializer_list.53", ptr %3, i32 0, i32 0
  %5 = load ptr, ptr %4, align 8
  ret ptr %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE3endEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call noundef ptr @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  %5 = call noundef i64 @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4sizeEv(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  %6 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %4, i64 %5
  ret ptr %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 32
  invoke void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE13_M_deallocateEPS5_m(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implC2ERKS6_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS5_(ptr noundef nonnull align 1 dereferenceable(1) %5, ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %5, i32 0, i32 0
  store ptr null, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %5, i32 0, i32 1
  store ptr null, ptr %8, align 8
  %9 = getelementptr inbounds nuw %"struct.std::_Vector_base<std::__cxx11::basic_string<char>, std::allocator<std::__cxx11::basic_string<char>>>::_Vector_impl", ptr %5, i32 0, i32 2
  store ptr null, ptr %9, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS5_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS7_(ptr noundef nonnull align 1 dereferenceable(1) %5, ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEC2ERKS7_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZSt8distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"struct.std::random_access_iterator_tag", align 1
  %6 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = load ptr, ptr %4, align 8
  call void @_ZSt19__iterator_categoryIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E17iterator_categoryERKS9_(ptr noundef nonnull align 8 dereferenceable(8) %3)
  %9 = call noundef i64 @_ZSt10__distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_St26random_access_iterator_tag(ptr noundef %7, ptr noundef %8)
  ret i64 %9
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE11_M_allocateEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = icmp ne i64 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %5, i32 0, i32 0
  %10 = load i64, ptr %4, align 8
  %11 = call noundef ptr @_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE8allocateERS6_m(ptr noundef nonnull align 1 dereferenceable(1) %9, i64 noundef %10)
  br label %13

12:                                               ; preds = %2
  br label %13

13:                                               ; preds = %12, %8
  %14 = phi ptr [ %11, %8 ], [ null, %12 ]
  ret ptr %14
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt22__uninitialized_copy_aIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_S5_ET0_T_SA_S9_RSaIT1_E(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef nonnull align 1 dereferenceable(1) %3) #4 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = call noundef ptr @_ZSt18uninitialized_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_ET0_T_SA_S9_(ptr noundef %9, ptr noundef %10, ptr noundef %11)
  ret ptr %12
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZSt10__distanceIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E15difference_typeES9_S9_St26random_access_iterator_tag(ptr noundef %0, ptr noundef %1) #5 comdat {
  %3 = alloca %"struct.std::random_access_iterator_tag", align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = ptrtoint ptr %6 to i64
  %9 = ptrtoint ptr %7 to i64
  %10 = sub i64 %8, %9
  %11 = sdiv exact i64 %10, 32
  ret i64 %11
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZSt19__iterator_categoryIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEENSt15iterator_traitsIT_E17iterator_categoryERKS9_(ptr noundef nonnull align 8 dereferenceable(8) %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE8allocateERS6_m(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = call noundef ptr @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %5, i64 noundef %6, ptr noundef null)
  ret ptr %7
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i64, ptr %5, align 8
  %9 = call noundef i64 @_ZNK9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  %10 = icmp ugt i64 %8, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @_ZSt17__throw_bad_allocv() #18
  unreachable

12:                                               ; preds = %3
  %13 = load i64, ptr %5, align 8
  %14 = mul i64 %13, 32
  %15 = call noalias noundef nonnull ptr @_Znwm(i64 noundef %14) #19
  ret ptr %15
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNK9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret i64 576460752303423487
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt18uninitialized_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS5_ET0_T_SA_S9_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i8 1, ptr %7, align 1
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = call noundef ptr @_ZNSt20__uninitialized_copyILb0EE13__uninit_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS7_EET0_T_SC_SB_(ptr noundef %8, ptr noundef %9, ptr noundef %10)
  ret ptr %11
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt20__uninitialized_copyILb0EE13__uninit_copyIPKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEPS7_EET0_T_SC_SB_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 personality ptr @__gxx_personality_v0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  %9 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %10 = load ptr, ptr %6, align 8
  store ptr %10, ptr %7, align 8
  br label %11

11:                                               ; preds = %19, %3
  %12 = load ptr, ptr %4, align 8
  %13 = load ptr, ptr %5, align 8
  %14 = icmp ne ptr %12, %13
  br i1 %14, label %15, label %34

15:                                               ; preds = %11
  %16 = load ptr, ptr %7, align 8
  %17 = load ptr, ptr %4, align 8
  invoke void @_ZSt10_ConstructINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEJRKS5_EEvPT_DpOT0_(ptr noundef %16, ptr noundef nonnull align 8 dereferenceable(32) %17)
          to label %18 unwind label %24

18:                                               ; preds = %15
  br label %19

19:                                               ; preds = %18
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %20, i32 1
  store ptr %21, ptr %4, align 8
  %22 = load ptr, ptr %7, align 8
  %23 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %22, i32 1
  store ptr %23, ptr %7, align 8
  br label %11, !llvm.loop !19

24:                                               ; preds = %15
  %25 = landingpad { ptr, i32 }
          catch ptr null
  %26 = extractvalue { ptr, i32 } %25, 0
  store ptr %26, ptr %8, align 8
  %27 = extractvalue { ptr, i32 } %25, 1
  store i32 %27, ptr %9, align 4
  br label %28

28:                                               ; preds = %24
  %29 = load ptr, ptr %8, align 8
  %30 = call ptr @__cxa_begin_catch(ptr %29) #3
  %31 = load ptr, ptr %6, align 8
  %32 = load ptr, ptr %7, align 8
  invoke void @_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvT_S7_(ptr noundef %31, ptr noundef %32)
          to label %33 unwind label %36

33:                                               ; preds = %28
  invoke void @__cxa_rethrow() #18
          to label %50 unwind label %36

34:                                               ; preds = %11
  %35 = load ptr, ptr %7, align 8
  ret ptr %35

36:                                               ; preds = %33, %28
  %37 = landingpad { ptr, i32 }
          cleanup
  %38 = extractvalue { ptr, i32 } %37, 0
  store ptr %38, ptr %8, align 8
  %39 = extractvalue { ptr, i32 } %37, 1
  store i32 %39, ptr %9, align 4
  invoke void @__cxa_end_catch()
          to label %40 unwind label %47

40:                                               ; preds = %36
  br label %42

41:                                               ; No predecessors!
  call void @llvm.trap()
  unreachable

42:                                               ; preds = %40
  %43 = load ptr, ptr %8, align 8
  %44 = load i32, ptr %9, align 4
  %45 = insertvalue { ptr, i32 } poison, ptr %43, 0
  %46 = insertvalue { ptr, i32 } %45, i32 %44, 1
  resume { ptr, i32 } %46

47:                                               ; preds = %36
  %48 = landingpad { ptr, i32 }
          catch ptr null
  %49 = extractvalue { ptr, i32 } %48, 0
  call void @__clang_call_terminate(ptr %49) #16
  unreachable

50:                                               ; preds = %33
  unreachable
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt10_ConstructINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEJRKS5_EEvPT_DpOT0_(ptr noundef %0, ptr noundef nonnull align 8 dereferenceable(32) %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC2ERKS4_(ptr noundef nonnull align 8 dereferenceable(32) %5, ptr noundef nonnull align 8 dereferenceable(32) %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvT_S7_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb0EE9__destroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEvT_S9_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt12_Destroy_auxILb0EE9__destroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEEvT_S9_(ptr noundef %0, ptr noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  br label %5

5:                                                ; preds = %11, %2
  %6 = load ptr, ptr %3, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = icmp ne ptr %6, %7
  br i1 %8, label %9, label %14

9:                                                ; preds = %5
  %10 = load ptr, ptr %3, align 8
  call void @_ZSt8_DestroyINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvPT_(ptr noundef %10)
  br label %11

11:                                               ; preds = %9
  %12 = load ptr, ptr %3, align 8
  %13 = getelementptr inbounds nuw %"class.std::__cxx11::basic_string", ptr %12, i32 1
  store ptr %13, ptr %3, align 8
  br label %5, !llvm.loop !20

14:                                               ; preds = %5
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZSt8_DestroyINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvPT_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev(ptr noundef nonnull align 8 dereferenceable(32) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNKSt16initializer_listINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE4sizeEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::initializer_list.53", ptr %3, i32 0, i32 1
  %5 = load i64, ptr %4, align 8
  ret i64 %5
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE13_M_deallocateEPS5_m(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.49", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE10deallocateERS6_PS5_m(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt16allocator_traitsISaINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE10deallocateERS6_PS5_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10deallocateEPS6_m(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEE10deallocateEPS6_m(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES5_EvT_S7_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEvT_S7_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf22LocationConstraintImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf22LocationConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf22LocationConstraintImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.56", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIjEC2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIjSaIjEEC2ERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %5, i32 0, i32 0
  %7 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Vector_baseIjSaIjEE12_Vector_implC2ERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %6, ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt6vectorIjSaIjEE19_M_range_initializeIPKjEEvT_S5_St20forward_iterator_tag(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca %"struct.std::forward_iterator_tag", align 1
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = call noundef i64 @_ZSt8distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_(ptr noundef %10, ptr noundef %11)
  store i64 %12, ptr %8, align 8
  %13 = load i64, ptr %8, align 8
  %14 = call noundef ptr @_ZNSt12_Vector_baseIjSaIjEE11_M_allocateEm(ptr noundef nonnull align 8 dereferenceable(24) %9, i64 noundef %13)
  %15 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %9, i32 0, i32 0
  %16 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %15, i32 0, i32 0
  store ptr %14, ptr %16, align 8
  %17 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %9, i32 0, i32 0
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %17, i32 0, i32 0
  %19 = load ptr, ptr %18, align 8
  %20 = load i64, ptr %8, align 8
  %21 = getelementptr inbounds nuw i32, ptr %19, i64 %20
  %22 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %9, i32 0, i32 0
  %23 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %22, i32 0, i32 2
  store ptr %21, ptr %23, align 8
  %24 = load ptr, ptr %6, align 8
  %25 = load ptr, ptr %7, align 8
  %26 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %9, i32 0, i32 0
  %27 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %26, i32 0, i32 0
  %28 = load ptr, ptr %27, align 8
  %29 = call noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIjSaIjEE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %9) #3
  %30 = call noundef ptr @_ZSt22__uninitialized_copy_aIPKjPjjET0_T_S4_S3_RSaIT1_E(ptr noundef %24, ptr noundef %25, ptr noundef %28, ptr noundef nonnull align 1 dereferenceable(1) %29)
  %31 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %9, i32 0, i32 0
  %32 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %31, i32 0, i32 1
  store ptr %30, ptr %32, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt16initializer_listIjE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %3, i32 0, i32 0
  %5 = load ptr, ptr %4, align 8
  ret ptr %5
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNKSt16initializer_listIjE3endEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = call noundef ptr @_ZNKSt16initializer_listIjE5beginEv(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  %5 = call noundef i64 @_ZNKSt16initializer_listIjE4sizeEv(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  %6 = getelementptr inbounds nuw i32, ptr %4, i64 %5
  ret ptr %6
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIjSaIjEED2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 personality ptr @__gxx_personality_v0 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %4, i32 0, i32 0
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %7, i32 0, i32 2
  %9 = load ptr, ptr %8, align 8
  %10 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %10, i32 0, i32 0
  %12 = load ptr, ptr %11, align 8
  %13 = ptrtoint ptr %9 to i64
  %14 = ptrtoint ptr %12 to i64
  %15 = sub i64 %13, %14
  %16 = sdiv exact i64 %15, 4
  invoke void @_ZNSt12_Vector_baseIjSaIjEE13_M_deallocateEPjm(ptr noundef nonnull align 8 dereferenceable(24) %3, ptr noundef %6, i64 noundef %16)
          to label %17 unwind label %19

17:                                               ; preds = %1
  %18 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  call void @_ZNSt12_Vector_baseIjSaIjEE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %18) #3
  ret void

19:                                               ; preds = %1
  %20 = landingpad { ptr, i32 }
          catch ptr null
  %21 = extractvalue { ptr, i32 } %20, 0
  call void @__clang_call_terminate(ptr %21) #16
  unreachable
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIjSaIjEE12_Vector_implC2ERKS0_(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSaIjEC2ERKS_(ptr noundef nonnull align 1 dereferenceable(1) %5, ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %5, i32 0, i32 0
  store ptr null, ptr %7, align 8
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %5, i32 0, i32 1
  store ptr null, ptr %8, align 8
  %9 = getelementptr inbounds nuw %"struct.std::_Vector_base<unsigned int, std::allocator<unsigned int>>::_Vector_impl", ptr %5, i32 0, i32 2
  store ptr null, ptr %9, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSaIjEC2ERKS_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIjEC2ERKS1_(ptr noundef nonnull align 1 dereferenceable(1) %5, ptr noundef nonnull align 1 dereferenceable(1) %6) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIjEC2ERKS1_(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef nonnull align 1 dereferenceable(1) %1) unnamed_addr #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef i64 @_ZSt8distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  %5 = alloca %"struct.std::random_access_iterator_tag", align 1
  %6 = alloca %"struct.std::random_access_iterator_tag", align 1
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %7 = load ptr, ptr %3, align 8
  %8 = load ptr, ptr %4, align 8
  call void @_ZSt19__iterator_categoryIPKjENSt15iterator_traitsIT_E17iterator_categoryERKS3_(ptr noundef nonnull align 8 dereferenceable(8) %3)
  %9 = call noundef i64 @_ZSt10__distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag(ptr noundef %7, ptr noundef %8)
  ret i64 %9
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt12_Vector_baseIjSaIjEE11_M_allocateEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = icmp ne i64 %6, 0
  br i1 %7, label %8, label %12

8:                                                ; preds = %2
  %9 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %5, i32 0, i32 0
  %10 = load i64, ptr %4, align 8
  %11 = call noundef ptr @_ZNSt16allocator_traitsISaIjEE8allocateERS0_m(ptr noundef nonnull align 1 dereferenceable(1) %9, i64 noundef %10)
  br label %13

12:                                               ; preds = %2
  br label %13

13:                                               ; preds = %12, %8
  %14 = phi ptr [ %11, %8 ], [ null, %12 ]
  ret ptr %14
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt22__uninitialized_copy_aIPKjPjjET0_T_S4_S3_RSaIT1_E(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef nonnull align 1 dereferenceable(1) %3) #4 comdat {
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %5, align 8
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store ptr %3, ptr %8, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = load ptr, ptr %7, align 8
  %12 = call noundef ptr @_ZSt18uninitialized_copyIPKjPjET0_T_S4_S3_(ptr noundef %9, ptr noundef %10, ptr noundef %11)
  ret ptr %12
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef nonnull align 1 dereferenceable(1) ptr @_ZNSt12_Vector_baseIjSaIjEE19_M_get_Tp_allocatorEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %3, i32 0, i32 0
  ret ptr %4
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZSt10__distanceIPKjENSt15iterator_traitsIT_E15difference_typeES3_S3_St26random_access_iterator_tag(ptr noundef %0, ptr noundef %1) #5 comdat {
  %3 = alloca %"struct.std::random_access_iterator_tag", align 1
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %6 = load ptr, ptr %5, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = ptrtoint ptr %6 to i64
  %9 = ptrtoint ptr %7 to i64
  %10 = sub i64 %8, %9
  %11 = sdiv exact i64 %10, 4
  ret i64 %11
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZSt19__iterator_categoryIPKjENSt15iterator_traitsIT_E17iterator_categoryERKS3_(ptr noundef nonnull align 8 dereferenceable(8) %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt16allocator_traitsISaIjEE8allocateERS0_m(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1) #4 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = call noundef ptr @_ZN9__gnu_cxx13new_allocatorIjE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %5, i64 noundef %6, ptr noundef null)
  ret ptr %7
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZN9__gnu_cxx13new_allocatorIjE8allocateEmPKv(ptr noundef nonnull align 1 dereferenceable(1) %0, i64 noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load i64, ptr %5, align 8
  %9 = call noundef i64 @_ZNK9__gnu_cxx13new_allocatorIjE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %7) #3
  %10 = icmp ugt i64 %8, %9
  br i1 %10, label %11, label %12

11:                                               ; preds = %3
  call void @_ZSt17__throw_bad_allocv() #18
  unreachable

12:                                               ; preds = %3
  %13 = load i64, ptr %5, align 8
  %14 = mul i64 %13, 4
  %15 = call noalias noundef nonnull ptr @_Znwm(i64 noundef %14) #19
  ret ptr %15
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNK9__gnu_cxx13new_allocatorIjE8max_sizeEv(ptr noundef nonnull align 1 dereferenceable(1) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret i64 4611686018427387903
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt18uninitialized_copyIPKjPjET0_T_S4_S3_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i8 1, ptr %7, align 1
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = call noundef ptr @_ZNSt20__uninitialized_copyILb1EE13__uninit_copyIPKjPjEET0_T_S6_S5_(ptr noundef %8, ptr noundef %9, ptr noundef %10)
  ret ptr %11
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZNSt20__uninitialized_copyILb1EE13__uninit_copyIPKjPjEET0_T_S6_S5_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %6, align 8
  %10 = call noundef ptr @_ZSt4copyIPKjPjET0_T_S4_S3_(ptr noundef %7, ptr noundef %8, ptr noundef %9)
  ret ptr %10
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt4copyIPKjPjET0_T_S4_S3_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = call noundef ptr @_ZSt12__miter_baseIPKjET_S2_(ptr noundef %7)
  %9 = load ptr, ptr %5, align 8
  %10 = call noundef ptr @_ZSt12__miter_baseIPKjET_S2_(ptr noundef %9)
  %11 = load ptr, ptr %6, align 8
  %12 = call noundef ptr @_ZSt14__copy_move_a2ILb0EPKjPjET1_T0_S4_S3_(ptr noundef %8, ptr noundef %10, ptr noundef %11)
  ret ptr %12
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt14__copy_move_a2ILb0EPKjPjET1_T0_S4_S3_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = call noundef ptr @_ZSt12__niter_baseIPKjET_S2_(ptr noundef %7)
  %9 = load ptr, ptr %5, align 8
  %10 = call noundef ptr @_ZSt12__niter_baseIPKjET_S2_(ptr noundef %9)
  %11 = load ptr, ptr %6, align 8
  %12 = call noundef ptr @_ZSt12__niter_baseIPjET_S1_(ptr noundef %11)
  %13 = call noundef ptr @_ZSt13__copy_move_aILb0EPKjPjET1_T0_S4_S3_(ptr noundef %8, ptr noundef %10, ptr noundef %12)
  ret ptr %13
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZSt12__miter_baseIPKjET_S2_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr noundef ptr @_ZSt13__copy_move_aILb0EPKjPjET1_T0_S4_S3_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i8 1, ptr %7, align 1
  %8 = load ptr, ptr %4, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load ptr, ptr %6, align 8
  %11 = call noundef ptr @_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_(ptr noundef %8, ptr noundef %9, ptr noundef %10)
  ret ptr %11
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZSt12__niter_baseIPKjET_S2_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZSt12__niter_baseIPjET_S1_(ptr noundef %0) #5 comdat {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret ptr %3
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef ptr @_ZNSt11__copy_moveILb0ELb1ESt26random_access_iterator_tagE8__copy_mIjEEPT_PKS3_S6_S4_(ptr noundef %0, ptr noundef %1, ptr noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load ptr, ptr %4, align 8
  %10 = ptrtoint ptr %8 to i64
  %11 = ptrtoint ptr %9 to i64
  %12 = sub i64 %10, %11
  %13 = sdiv exact i64 %12, 4
  store i64 %13, ptr %7, align 8
  %14 = load i64, ptr %7, align 8
  %15 = icmp ne i64 %14, 0
  br i1 %15, label %16, label %21

16:                                               ; preds = %3
  %17 = load ptr, ptr %6, align 8
  %18 = load ptr, ptr %4, align 8
  %19 = load i64, ptr %7, align 8
  %20 = mul i64 4, %19
  call void @llvm.memmove.p0.p0.i64(ptr align 4 %17, ptr align 4 %18, i64 %20, i1 false)
  br label %21

21:                                               ; preds = %16, %3
  %22 = load ptr, ptr %6, align 8
  %23 = load i64, ptr %7, align 8
  %24 = getelementptr inbounds i32, ptr %22, i64 %23
  ret ptr %24
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memmove.p0.p0.i64(ptr nocapture writeonly, ptr nocapture readonly, i64, i1 immarg) #10

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr noundef i64 @_ZNKSt16initializer_listIjE4sizeEv(ptr noundef nonnull align 8 dereferenceable(16) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::initializer_list", ptr %3, i32 0, i32 1
  %5 = load i64, ptr %4, align 8
  ret i64 %5
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIjSaIjEE13_M_deallocateEPjm(ptr noundef nonnull align 8 dereferenceable(24) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %14

10:                                               ; preds = %3
  %11 = getelementptr inbounds nuw %"struct.std::_Vector_base.39", ptr %7, i32 0, i32 0
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %6, align 8
  call void @_ZNSt16allocator_traitsISaIjEE10deallocateERS0_Pjm(ptr noundef nonnull align 1 dereferenceable(1) %11, ptr noundef %12, i64 noundef %13)
  br label %14

14:                                               ; preds = %10, %3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Vector_baseIjSaIjEE12_Vector_implD2Ev(ptr noundef nonnull align 8 dereferenceable(24) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSaIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZNSt16allocator_traitsISaIjEE10deallocateERS0_Pjm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #4 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  %9 = load i64, ptr %6, align 8
  call void @_ZN9__gnu_cxx13new_allocatorIjE10deallocateEPjm(ptr noundef nonnull align 1 dereferenceable(1) %7, ptr noundef %8, i64 noundef %9)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIjE10deallocateEPjm(ptr noundef nonnull align 1 dereferenceable(1) %0, ptr noundef %1, i64 noundef %2) #5 comdat align 2 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZdlPv(ptr noundef %8) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZN9__gnu_cxx13new_allocatorIjED2Ev(ptr noundef nonnull align 1 dereferenceable(1) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPjjEvT_S1_RSaIT0_E(ptr noundef %0, ptr noundef %1, ptr noundef nonnull align 1 dereferenceable(1) %2) #4 comdat {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  %7 = load ptr, ptr %4, align 8
  %8 = load ptr, ptr %5, align 8
  call void @_ZSt8_DestroyIPjEvT_S1_(ptr noundef %7, ptr noundef %8)
  ret void
}

; Function Attrs: mustprogress noinline optnone uwtable
define linkonce_odr void @_ZSt8_DestroyIPjEvT_S1_(ptr noundef %0, ptr noundef %1) #4 comdat {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load ptr, ptr %4, align 8
  call void @_ZNSt12_Destroy_auxILb1EE9__destroyIPjEEvT_S3_(ptr noundef %5, ptr noundef %6)
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr void @_ZNSt12_Destroy_auxILb1EE9__destroyIPjEEvT_S3_(ptr noundef %0, ptr noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca ptr, align 8
  store ptr %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf13ParameterImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf13ParameterImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf13ParameterImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.33", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf11ConnectImplEEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

declare void @_ZN3adf8api_impl24connectParameterToKernelERSt10shared_ptrINS_11ConnectImplEERS1_INS_13ParameterImplEERS1_INS_10KernelImplEE(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(16)) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf11ConnectImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.36", ptr %3, i32 0, i32 0
  store ptr null, ptr %4, align 8
  %5 = getelementptr inbounds nuw %"class.std::__shared_ptr.36", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EEC2Ev(ptr noundef nonnull align 8 dereferenceable(8) %5) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf11ConnectImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr.36", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

declare void @_ZN3adf8api_impl12connectPortsERSt10shared_ptrINS_11ConnectImplEERS1_INS_8PortImplEES7_NS0_24ConnectTemplateParameterES8_(ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(16), ptr noundef nonnull align 8 dereferenceable(16), i64, i32, ptr noundef byval(%"struct.adf::api_impl::ConnectTemplateParameter") align 8) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden { i64, i32 } @_ZN3adf8api_impl20connectTemplateParamINS_5blankEEENS0_24ConnectTemplateParameterEv() #5 comdat {
  %1 = alloca %"struct.adf::api_impl::ConnectTemplateParameter", align 4
  %2 = alloca { i64, i32 }, align 8
  %3 = getelementptr inbounds nuw %"struct.adf::api_impl::ConnectTemplateParameter", ptr %1, i32 0, i32 0
  store i32 -1, ptr %3, align 4
  %4 = getelementptr inbounds nuw %"struct.adf::api_impl::ConnectTemplateParameter", ptr %1, i32 0, i32 1
  store i32 -1, ptr %4, align 4
  %5 = getelementptr inbounds nuw %"struct.adf::api_impl::ConnectTemplateParameter", ptr %1, i32 0, i32 2
  store i32 0, ptr %5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %2, ptr align 4 %1, i64 12, i1 false)
  %6 = load { i64, i32 }, ptr %2, align 8
  ret { i64, i32 } %6
}

declare void @_ZN3adf8api_impl17checkVectorAccessEmm(i64 noundef, i64 noundef) #1

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef i64 @_ZNKSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %4, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  %10 = ptrtoint ptr %6 to i64
  %11 = ptrtoint ptr %9 to i64
  %12 = sub i64 %10, %11
  %13 = sdiv exact i64 %12, 16
  ret i64 %13
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt6vectorIN3adf4portINS0_9direction3outEEESaIS4_EEixEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::_Vector_base.5", ptr %5, i32 0, i32 0
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::out>, std::allocator<adf::port<adf::direction::out>>>::_Vector_impl", ptr %6, i32 0, i32 0
  %8 = load ptr, ptr %7, align 8
  %9 = load i64, ptr %4, align 8
  %10 = getelementptr inbounds nuw %"class.adf::port.16", ptr %8, i64 %9
  ret ptr %10
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt14__array_traitsIN3adf4portINS0_9direction2inEEELm1EE6_S_refERA1_KS4_m(ptr noundef nonnull align 8 dereferenceable(16) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = getelementptr inbounds nuw [1 x %"class.adf::port"], ptr %5, i64 0, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt14__array_traitsIN3adf4portINS0_9direction3outEEELm1EE6_S_refERA1_KS4_m(ptr noundef nonnull align 8 dereferenceable(16) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = getelementptr inbounds nuw [1 x %"class.adf::port.16"], ptr %5, i64 0, i64 %6
  ret ptr %7
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef i64 @_ZNKSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EE4sizeEv(ptr noundef nonnull align 8 dereferenceable(24) %0) #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %5 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %4, i32 0, i32 1
  %6 = load ptr, ptr %5, align 8
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %3, i32 0, i32 0
  %8 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %7, i32 0, i32 0
  %9 = load ptr, ptr %8, align 8
  %10 = ptrtoint ptr %6 to i64
  %11 = ptrtoint ptr %9 to i64
  %12 = sub i64 %10, %11
  %13 = sdiv exact i64 %12, 16
  ret i64 %13
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden noundef nonnull align 8 dereferenceable(16) ptr @_ZNSt6vectorIN3adf4portINS0_9direction2inEEESaIS4_EEixEm(ptr noundef nonnull align 8 dereferenceable(24) %0, i64 noundef %1) #5 comdat align 2 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds nuw %"struct.std::_Vector_base", ptr %5, i32 0, i32 0
  %7 = getelementptr inbounds nuw %"struct.std::_Vector_base<adf::port<adf::direction::in>, std::allocator<adf::port<adf::direction::in>>>::_Vector_impl", ptr %6, i32 0, i32 0
  %8 = load ptr, ptr %7, align 8
  %9 = load i64, ptr %4, align 8
  %10 = getelementptr inbounds nuw %"class.adf::port", ptr %8, i64 %9
  ret ptr %10
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt10shared_ptrIN3adf9GraphImplEED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  call void @_ZNSt12__shared_ptrIN3adf9GraphImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %3) #3
  ret void
}

; Function Attrs: mustprogress noinline nounwind optnone uwtable
define linkonce_odr hidden void @_ZNSt12__shared_ptrIN3adf9GraphImplELN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(16) %0) unnamed_addr #5 comdat align 2 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %3 = load ptr, ptr %2, align 8
  %4 = getelementptr inbounds nuw %"class.std::__shared_ptr", ptr %3, i32 0, i32 1
  call void @_ZNSt14__shared_countILN9__gnu_cxx12_Lock_policyE2EED2Ev(ptr noundef nonnull align 8 dereferenceable(8) %4) #3
  ret void
}

; Function Attrs: noinline uwtable
define internal void @_GLOBAL__sub_I_wrap_graph.cpp() #0 section ".text.startup" {
  call void @__cxx_global_var_init()
  call void @__cxx_global_var_init.1()
  ret void
}

declare extern_weak void @_ZTH13fft_4096_tmp2() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull) #15

declare extern_weak void @_ZTH13fft_2048_tmp2() #1

declare extern_weak void @_ZTH13fft_1024_tmp2() #1

declare extern_weak void @_ZTH12fft_512_tmp2() #1

declare extern_weak void @_ZTH12fft_256_tmp2() #1

declare extern_weak void @_ZTH12fft_128_tmp2() #1

declare extern_weak void @_ZTH13fft_4096_tmp1() #1

declare extern_weak void @_ZTH13fft_2048_tmp1() #1

declare extern_weak void @_ZTH13fft_1024_tmp1() #1

declare extern_weak void @_ZTH12fft_512_tmp1() #1

declare extern_weak void @_ZTH12fft_256_tmp1() #1

declare extern_weak void @_ZTH12fft_128_tmp1() #1

attributes #0 = { noinline uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #3 = { nounwind }
attributes #4 = { mustprogress noinline optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #5 = { mustprogress noinline nounwind optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #6 = { mustprogress noinline norecurse optnone uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #7 = { noreturn "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #8 = { noinline noreturn nounwind uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #9 = { nobuiltin allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #10 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #11 = { nobuiltin nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #12 = { convergent nocallback nofree nosync nounwind willreturn memory(none) }
attributes #13 = { cold noreturn nounwind memory(inaccessiblemem: write) }
attributes #14 = { noinline uwtable "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #15 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #16 = { noreturn nounwind }
attributes #17 = { builtin nounwind }
attributes #18 = { noreturn }
attributes #19 = { allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3}
!llvm.ident = !{!4}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"uwtable", i32 2}
!3 = !{i32 7, !"frame-pointer", i32 2}
!4 = !{!"clang version 20.1.8 (https://gitenterprise.xilinx.com/FaaSApps/cardano_llvm dab417b0bd375a93356f196783e65d43dff6c25a)"}
!5 = distinct !{!5, !6}
!6 = !{!"llvm.loop.mustprogress"}
!7 = distinct !{!7, !6}
!8 = distinct !{!8, !6}
!9 = distinct !{!9, !6}
!10 = distinct !{!10, !6}
!11 = distinct !{!11, !6}
!12 = distinct !{!12, !6}
!13 = distinct !{!13, !6}
!14 = distinct !{!14, !6}
!15 = distinct !{!15, !6}
!16 = distinct !{!16, !6}
!17 = distinct !{!17, !6}
!18 = distinct !{!18, !6}
!19 = distinct !{!19, !6}
!20 = distinct !{!20, !6}
