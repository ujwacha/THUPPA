#pragma GCC diagnostic ignored "-Wdeprecated-declarations" 
#include "xsim.dir/tb_top_behav/obj/sysc_interface.h"
#include <map>
#include <list>


extern "C" { std::vector<void*> *_glb_hdl_sc_channel_map; } 



extern "C"
    void call_HDL_SC_WRITE_bv_1(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<1, sc_dt::sc_bv<1> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_1(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<1, sc_dt::sc_uint<1> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_1(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<1, sc_dt::sc_bigint<1> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_1(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<1, sc_dt::sc_biguint<1> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_2(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<2, sc_dt::sc_bv<2> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_2(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<2, sc_dt::sc_uint<2> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_2(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<2, sc_dt::sc_bigint<2> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_2(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<2, sc_dt::sc_biguint<2> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_3(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<3, sc_dt::sc_bv<3> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_3(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<3, sc_dt::sc_uint<3> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_3(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<3, sc_dt::sc_bigint<3> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_3(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<3, sc_dt::sc_biguint<3> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_4(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<4, sc_dt::sc_bv<4> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_4(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<4, sc_dt::sc_uint<4> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_4(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<4, sc_dt::sc_bigint<4> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_4(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<4, sc_dt::sc_biguint<4> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_8(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<8, sc_dt::sc_bv<8> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_8(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<8, sc_dt::sc_uint<8> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_8(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<8, sc_dt::sc_bigint<8> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_8(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<8, sc_dt::sc_biguint<8> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_16(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<16, sc_dt::sc_bv<16> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_16(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<16, sc_dt::sc_uint<16> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_16(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<16, sc_dt::sc_bigint<16> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_16(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<16, sc_dt::sc_biguint<16> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_17(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<17, sc_dt::sc_bv<17> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_17(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<17, sc_dt::sc_uint<17> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_17(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<17, sc_dt::sc_bigint<17> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_17(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<17, sc_dt::sc_biguint<17> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_64(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<64, sc_dt::sc_bv<64> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_64(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<64, sc_dt::sc_uint<64> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_64(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<64, sc_dt::sc_bigint<64> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_64(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<64, sc_dt::sc_biguint<64> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_bv_128(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<128, sc_dt::sc_bv<128> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_uint_128(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<128, sc_dt::sc_uint<128> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_bigint_128(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<128, sc_dt::sc_bigint<128> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_sc_biguint_128(unsigned int sc_net_index, char* pval)
    {
          ((xsim_sc_channel<128, sc_dt::sc_biguint<128> >*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(pval);
    } 


extern "C"
    void call_HDL_SC_WRITE_int(unsigned int sc_net_index, char* pval)
    {
          int val = *((int*)(pval));
          ((xsim_sc_channel<0, int>*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(val);
    } 



extern "C"
    void call_HDL_SC_WRITE_bit(unsigned int sc_net_index, char* pval)
    {
            sc_dt::sc_bit val  =  (sc_dt::sc_bit)((*((int*)(pval)) & 0x1));
          ((xsim_sc_channel<0, sc_dt::sc_bit>*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(val);
    } 



extern "C"
    void call_HDL_SC_WRITE_logic(unsigned int sc_net_index, char* pval)
    {
          sc_dt::sc_logic val  =  (sc_dt::sc_logic_value_t) (((*((int*)(pval)+1) & 0x1) << 1) | (*((int*)(pval)) & 0x1));
          ((xsim_sc_channel<0, sc_dt::sc_logic>*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(val);
    } 



extern "C"
    void call_HDL_SC_WRITE_bool(unsigned int sc_net_index, char* pval)
    {
          bool val = *((bool*)(pval));
          ((xsim_sc_channel<0, bool>*)(*_glb_hdl_sc_channel_map)[sc_net_index])->update_from_hdl(val);
    } 



extern "C"
    void implicit_HDL_SCinstantiate()
    {
        _glb_hdl_sc_channel_map = new std::vector<void*> ();
        sc_inst_1 = new integration_platform_ai_engine_0_0(".tb_top.DUT.integration_platform_i.ai_engine_0");
        sc_inst_1->xsim_set_dbg_index(153);
        sc_inst_1->xsim_set_dbg_parent_index(111);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_S00_AXI_awid = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->S00_AXI_awid.bind(*p_1_S00_AXI_awid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awid);
        p_1_S00_AXI_awid->set_sv_net_offsetfromdp(15751480);
        xsim_sc_channel<64, sc_dt::sc_bv<64> > *p_1_S00_AXI_awaddr = new xsim_sc_channel<64, sc_dt::sc_bv<64> >();
        sc_inst_1->S00_AXI_awaddr.bind(*p_1_S00_AXI_awaddr);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awaddr);
        p_1_S00_AXI_awaddr->set_sv_net_offsetfromdp(15761376);
        xsim_sc_channel<8, sc_dt::sc_bv<8> > *p_1_S00_AXI_awlen = new xsim_sc_channel<8, sc_dt::sc_bv<8> >();
        sc_inst_1->S00_AXI_awlen.bind(*p_1_S00_AXI_awlen);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awlen);
        p_1_S00_AXI_awlen->set_sv_net_offsetfromdp(15761960);
        xsim_sc_channel<3, sc_dt::sc_bv<3> > *p_1_S00_AXI_awsize = new xsim_sc_channel<3, sc_dt::sc_bv<3> >();
        sc_inst_1->S00_AXI_awsize.bind(*p_1_S00_AXI_awsize);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awsize);
        p_1_S00_AXI_awsize->set_sv_net_offsetfromdp(15763112);
        xsim_sc_channel<2, sc_dt::sc_bv<2> > *p_1_S00_AXI_awburst = new xsim_sc_channel<2, sc_dt::sc_bv<2> >();
        sc_inst_1->S00_AXI_awburst.bind(*p_1_S00_AXI_awburst);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awburst);
        p_1_S00_AXI_awburst->set_sv_net_offsetfromdp(15761576);
        xsim_sc_channel<0, bool > *p_1_S00_AXI_awlock = new xsim_sc_channel<0, bool >();
        sc_inst_1->S00_AXI_awlock.bind(*p_1_S00_AXI_awlock);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awlock);
        p_1_S00_AXI_awlock->set_sv_net_offsetfromdp(15762152);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_awcache = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_awcache.bind(*p_1_S00_AXI_awcache);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awcache);
        p_1_S00_AXI_awcache->set_sv_net_offsetfromdp(15761768);
        xsim_sc_channel<3, sc_dt::sc_bv<3> > *p_1_S00_AXI_awprot = new xsim_sc_channel<3, sc_dt::sc_bv<3> >();
        sc_inst_1->S00_AXI_awprot.bind(*p_1_S00_AXI_awprot);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awprot);
        p_1_S00_AXI_awprot->set_sv_net_offsetfromdp(15762344);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_awregion = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_awregion.bind(*p_1_S00_AXI_awregion);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awregion);
        p_1_S00_AXI_awregion->set_sv_net_offsetfromdp(15762920);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_awqos = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_awqos.bind(*p_1_S00_AXI_awqos);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awqos);
        p_1_S00_AXI_awqos->set_sv_net_offsetfromdp(15762536);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_awvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_awvalid.bind(*p_1_S00_AXI_awvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_awvalid);
        p_1_S00_AXI_awvalid->set_sv_net_offsetfromdp(15763304);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_awready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_awready.bind(*p_1_S00_AXI_awready);
        p_1_S00_AXI_awready->set_sv_netview_offsetfromdp(40119000);
        p_1_S00_AXI_awready->set_sv_net_offsetfromdp(15762728);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S00_AXI_wdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S00_AXI_wdata.bind(*p_1_S00_AXI_wdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_wdata);
        p_1_S00_AXI_wdata->set_sv_net_offsetfromdp(15765632);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_S00_AXI_wstrb = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->S00_AXI_wstrb.bind(*p_1_S00_AXI_wstrb);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_wstrb);
        p_1_S00_AXI_wstrb->set_sv_net_offsetfromdp(15766232);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_wlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_wlast.bind(*p_1_S00_AXI_wlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_wlast);
        p_1_S00_AXI_wlast->set_sv_net_offsetfromdp(15765848);
        xsim_sc_channel<17, sc_dt::sc_bv<17> > *p_1_S00_AXI_wuser = new xsim_sc_channel<17, sc_dt::sc_bv<17> >();
        sc_inst_1->S00_AXI_wuser.bind(*p_1_S00_AXI_wuser);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_wuser);
        p_1_S00_AXI_wuser->set_sv_net_offsetfromdp(15766424);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_wvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_wvalid.bind(*p_1_S00_AXI_wvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_wvalid);
        p_1_S00_AXI_wvalid->set_sv_net_offsetfromdp(15766616);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_wready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_wready.bind(*p_1_S00_AXI_wready);
        p_1_S00_AXI_wready->set_sv_netview_offsetfromdp(40119336);
        p_1_S00_AXI_wready->set_sv_net_offsetfromdp(15766040);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_S00_AXI_bid = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->S00_AXI_bid.bind(*p_1_S00_AXI_bid);
        p_1_S00_AXI_bid->set_sv_netview_offsetfromdp(40119392);
        p_1_S00_AXI_bid->set_sv_net_offsetfromdp(15763496);
        xsim_sc_channel<2, sc_dt::sc_bv<2> > *p_1_S00_AXI_bresp = new xsim_sc_channel<2, sc_dt::sc_bv<2> >();
        sc_inst_1->S00_AXI_bresp.bind(*p_1_S00_AXI_bresp);
        p_1_S00_AXI_bresp->set_sv_netview_offsetfromdp(40119448);
        p_1_S00_AXI_bresp->set_sv_net_offsetfromdp(15763880);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_bvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_bvalid.bind(*p_1_S00_AXI_bvalid);
        p_1_S00_AXI_bvalid->set_sv_netview_offsetfromdp(40119504);
        p_1_S00_AXI_bvalid->set_sv_net_offsetfromdp(15764072);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_bready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_bready.bind(*p_1_S00_AXI_bready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_bready);
        p_1_S00_AXI_bready->set_sv_net_offsetfromdp(15763688);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_S00_AXI_arid = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->S00_AXI_arid.bind(*p_1_S00_AXI_arid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arid);
        p_1_S00_AXI_arid->set_sv_net_offsetfromdp(15751672);
        xsim_sc_channel<64, sc_dt::sc_bv<64> > *p_1_S00_AXI_araddr = new xsim_sc_channel<64, sc_dt::sc_bv<64> >();
        sc_inst_1->S00_AXI_araddr.bind(*p_1_S00_AXI_araddr);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_araddr);
        p_1_S00_AXI_araddr->set_sv_net_offsetfromdp(15759256);
        xsim_sc_channel<8, sc_dt::sc_bv<8> > *p_1_S00_AXI_arlen = new xsim_sc_channel<8, sc_dt::sc_bv<8> >();
        sc_inst_1->S00_AXI_arlen.bind(*p_1_S00_AXI_arlen);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arlen);
        p_1_S00_AXI_arlen->set_sv_net_offsetfromdp(15759840);
        xsim_sc_channel<3, sc_dt::sc_bv<3> > *p_1_S00_AXI_arsize = new xsim_sc_channel<3, sc_dt::sc_bv<3> >();
        sc_inst_1->S00_AXI_arsize.bind(*p_1_S00_AXI_arsize);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arsize);
        p_1_S00_AXI_arsize->set_sv_net_offsetfromdp(15760992);
        xsim_sc_channel<2, sc_dt::sc_bv<2> > *p_1_S00_AXI_arburst = new xsim_sc_channel<2, sc_dt::sc_bv<2> >();
        sc_inst_1->S00_AXI_arburst.bind(*p_1_S00_AXI_arburst);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arburst);
        p_1_S00_AXI_arburst->set_sv_net_offsetfromdp(15759456);
        xsim_sc_channel<0, bool > *p_1_S00_AXI_arlock = new xsim_sc_channel<0, bool >();
        sc_inst_1->S00_AXI_arlock.bind(*p_1_S00_AXI_arlock);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arlock);
        p_1_S00_AXI_arlock->set_sv_net_offsetfromdp(15760032);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_arcache = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_arcache.bind(*p_1_S00_AXI_arcache);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arcache);
        p_1_S00_AXI_arcache->set_sv_net_offsetfromdp(15759648);
        xsim_sc_channel<3, sc_dt::sc_bv<3> > *p_1_S00_AXI_arprot = new xsim_sc_channel<3, sc_dt::sc_bv<3> >();
        sc_inst_1->S00_AXI_arprot.bind(*p_1_S00_AXI_arprot);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arprot);
        p_1_S00_AXI_arprot->set_sv_net_offsetfromdp(15760224);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_arregion = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_arregion.bind(*p_1_S00_AXI_arregion);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arregion);
        p_1_S00_AXI_arregion->set_sv_net_offsetfromdp(15760800);
        xsim_sc_channel<4, sc_dt::sc_bv<4> > *p_1_S00_AXI_arqos = new xsim_sc_channel<4, sc_dt::sc_bv<4> >();
        sc_inst_1->S00_AXI_arqos.bind(*p_1_S00_AXI_arqos);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arqos);
        p_1_S00_AXI_arqos->set_sv_net_offsetfromdp(15760416);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_arvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_arvalid.bind(*p_1_S00_AXI_arvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_arvalid);
        p_1_S00_AXI_arvalid->set_sv_net_offsetfromdp(15761184);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_arready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_arready.bind(*p_1_S00_AXI_arready);
        p_1_S00_AXI_arready->set_sv_netview_offsetfromdp(40120232);
        p_1_S00_AXI_arready->set_sv_net_offsetfromdp(15760608);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_S00_AXI_rid = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->S00_AXI_rid.bind(*p_1_S00_AXI_rid);
        p_1_S00_AXI_rid->set_sv_netview_offsetfromdp(40120288);
        p_1_S00_AXI_rid->set_sv_net_offsetfromdp(15764480);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S00_AXI_rdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S00_AXI_rdata.bind(*p_1_S00_AXI_rdata);
        p_1_S00_AXI_rdata->set_sv_netview_offsetfromdp(40120344);
        p_1_S00_AXI_rdata->set_sv_net_offsetfromdp(15764264);
        xsim_sc_channel<2, sc_dt::sc_bv<2> > *p_1_S00_AXI_rresp = new xsim_sc_channel<2, sc_dt::sc_bv<2> >();
        sc_inst_1->S00_AXI_rresp.bind(*p_1_S00_AXI_rresp);
        p_1_S00_AXI_rresp->set_sv_netview_offsetfromdp(40120400);
        p_1_S00_AXI_rresp->set_sv_net_offsetfromdp(15765056);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_rlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_rlast.bind(*p_1_S00_AXI_rlast);
        p_1_S00_AXI_rlast->set_sv_netview_offsetfromdp(40120456);
        p_1_S00_AXI_rlast->set_sv_net_offsetfromdp(15764672);
        xsim_sc_channel<17, sc_dt::sc_bv<17> > *p_1_S00_AXI_ruser = new xsim_sc_channel<17, sc_dt::sc_bv<17> >();
        sc_inst_1->S00_AXI_ruser.bind(*p_1_S00_AXI_ruser);
        p_1_S00_AXI_ruser->set_sv_netview_offsetfromdp(40120512);
        p_1_S00_AXI_ruser->set_sv_net_offsetfromdp(15765248);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_rvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_rvalid.bind(*p_1_S00_AXI_rvalid);
        p_1_S00_AXI_rvalid->set_sv_netview_offsetfromdp(40120568);
        p_1_S00_AXI_rvalid->set_sv_net_offsetfromdp(15765440);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXI_rready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXI_rready.bind(*p_1_S00_AXI_rready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXI_rready);
        p_1_S00_AXI_rready->set_sv_net_offsetfromdp(15764864);
        xsim_sc_channel<0, bool > *p_1_s00_axi_aclk = new xsim_sc_channel<0, bool >();
        sc_inst_1->s00_axi_aclk.bind(*p_1_s00_axi_aclk);
        p_1_s00_axi_aclk->set_sv_netview_offsetfromdp(40120680);
        p_1_s00_axi_aclk->set_sv_net_offsetfromdp(15773192);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M00_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M00_AXIS_tdata.bind(*p_1_M00_AXIS_tdata);
        p_1_M00_AXIS_tdata->set_sv_netview_offsetfromdp(40120736);
        p_1_M00_AXIS_tdata->set_sv_net_offsetfromdp(15752056);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M00_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M00_AXIS_tkeep.bind(*p_1_M00_AXIS_tkeep);
        p_1_M00_AXIS_tkeep->set_sv_netview_offsetfromdp(40120792);
        p_1_M00_AXIS_tkeep->set_sv_net_offsetfromdp(15773384);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M00_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M00_AXIS_tlast.bind(*p_1_M00_AXIS_tlast);
        p_1_M00_AXIS_tlast->set_sv_netview_offsetfromdp(40120848);
        p_1_M00_AXIS_tlast->set_sv_net_offsetfromdp(15773576);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M00_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M00_AXIS_tvalid.bind(*p_1_M00_AXIS_tvalid);
        p_1_M00_AXIS_tvalid->set_sv_netview_offsetfromdp(40120904);
        p_1_M00_AXIS_tvalid->set_sv_net_offsetfromdp(15752464);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M00_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M00_AXIS_tready.bind(*p_1_M00_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M00_AXIS_tready);
        p_1_M00_AXIS_tready->set_sv_net_offsetfromdp(15752272);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M01_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M01_AXIS_tdata.bind(*p_1_M01_AXIS_tdata);
        p_1_M01_AXIS_tdata->set_sv_netview_offsetfromdp(40121016);
        p_1_M01_AXIS_tdata->set_sv_net_offsetfromdp(15752656);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M01_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M01_AXIS_tkeep.bind(*p_1_M01_AXIS_tkeep);
        p_1_M01_AXIS_tkeep->set_sv_netview_offsetfromdp(40121072);
        p_1_M01_AXIS_tkeep->set_sv_net_offsetfromdp(15773768);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M01_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M01_AXIS_tlast.bind(*p_1_M01_AXIS_tlast);
        p_1_M01_AXIS_tlast->set_sv_netview_offsetfromdp(40121128);
        p_1_M01_AXIS_tlast->set_sv_net_offsetfromdp(15773960);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M01_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M01_AXIS_tvalid.bind(*p_1_M01_AXIS_tvalid);
        p_1_M01_AXIS_tvalid->set_sv_netview_offsetfromdp(40121184);
        p_1_M01_AXIS_tvalid->set_sv_net_offsetfromdp(15753064);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M01_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M01_AXIS_tready.bind(*p_1_M01_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M01_AXIS_tready);
        p_1_M01_AXIS_tready->set_sv_net_offsetfromdp(15752872);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M02_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M02_AXIS_tdata.bind(*p_1_M02_AXIS_tdata);
        p_1_M02_AXIS_tdata->set_sv_netview_offsetfromdp(40121296);
        p_1_M02_AXIS_tdata->set_sv_net_offsetfromdp(15753256);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M02_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M02_AXIS_tkeep.bind(*p_1_M02_AXIS_tkeep);
        p_1_M02_AXIS_tkeep->set_sv_netview_offsetfromdp(40121352);
        p_1_M02_AXIS_tkeep->set_sv_net_offsetfromdp(15774152);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M02_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M02_AXIS_tlast.bind(*p_1_M02_AXIS_tlast);
        p_1_M02_AXIS_tlast->set_sv_netview_offsetfromdp(40121408);
        p_1_M02_AXIS_tlast->set_sv_net_offsetfromdp(15774344);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M02_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M02_AXIS_tvalid.bind(*p_1_M02_AXIS_tvalid);
        p_1_M02_AXIS_tvalid->set_sv_netview_offsetfromdp(40121464);
        p_1_M02_AXIS_tvalid->set_sv_net_offsetfromdp(15753664);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M02_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M02_AXIS_tready.bind(*p_1_M02_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M02_AXIS_tready);
        p_1_M02_AXIS_tready->set_sv_net_offsetfromdp(15753472);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M03_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M03_AXIS_tdata.bind(*p_1_M03_AXIS_tdata);
        p_1_M03_AXIS_tdata->set_sv_netview_offsetfromdp(40121576);
        p_1_M03_AXIS_tdata->set_sv_net_offsetfromdp(15753856);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M03_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M03_AXIS_tkeep.bind(*p_1_M03_AXIS_tkeep);
        p_1_M03_AXIS_tkeep->set_sv_netview_offsetfromdp(40121632);
        p_1_M03_AXIS_tkeep->set_sv_net_offsetfromdp(15774536);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M03_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M03_AXIS_tlast.bind(*p_1_M03_AXIS_tlast);
        p_1_M03_AXIS_tlast->set_sv_netview_offsetfromdp(40121688);
        p_1_M03_AXIS_tlast->set_sv_net_offsetfromdp(15774728);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M03_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M03_AXIS_tvalid.bind(*p_1_M03_AXIS_tvalid);
        p_1_M03_AXIS_tvalid->set_sv_netview_offsetfromdp(40121744);
        p_1_M03_AXIS_tvalid->set_sv_net_offsetfromdp(15754264);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M03_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M03_AXIS_tready.bind(*p_1_M03_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M03_AXIS_tready);
        p_1_M03_AXIS_tready->set_sv_net_offsetfromdp(15754072);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M04_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M04_AXIS_tdata.bind(*p_1_M04_AXIS_tdata);
        p_1_M04_AXIS_tdata->set_sv_netview_offsetfromdp(40121856);
        p_1_M04_AXIS_tdata->set_sv_net_offsetfromdp(15754456);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M04_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M04_AXIS_tkeep.bind(*p_1_M04_AXIS_tkeep);
        p_1_M04_AXIS_tkeep->set_sv_netview_offsetfromdp(40121912);
        p_1_M04_AXIS_tkeep->set_sv_net_offsetfromdp(15774920);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M04_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M04_AXIS_tlast.bind(*p_1_M04_AXIS_tlast);
        p_1_M04_AXIS_tlast->set_sv_netview_offsetfromdp(40121968);
        p_1_M04_AXIS_tlast->set_sv_net_offsetfromdp(15775112);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M04_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M04_AXIS_tvalid.bind(*p_1_M04_AXIS_tvalid);
        p_1_M04_AXIS_tvalid->set_sv_netview_offsetfromdp(40122024);
        p_1_M04_AXIS_tvalid->set_sv_net_offsetfromdp(15754864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M04_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M04_AXIS_tready.bind(*p_1_M04_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M04_AXIS_tready);
        p_1_M04_AXIS_tready->set_sv_net_offsetfromdp(15754672);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M05_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M05_AXIS_tdata.bind(*p_1_M05_AXIS_tdata);
        p_1_M05_AXIS_tdata->set_sv_netview_offsetfromdp(40122136);
        p_1_M05_AXIS_tdata->set_sv_net_offsetfromdp(15755056);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M05_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M05_AXIS_tkeep.bind(*p_1_M05_AXIS_tkeep);
        p_1_M05_AXIS_tkeep->set_sv_netview_offsetfromdp(40122192);
        p_1_M05_AXIS_tkeep->set_sv_net_offsetfromdp(15775304);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M05_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M05_AXIS_tlast.bind(*p_1_M05_AXIS_tlast);
        p_1_M05_AXIS_tlast->set_sv_netview_offsetfromdp(40122248);
        p_1_M05_AXIS_tlast->set_sv_net_offsetfromdp(15775496);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M05_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M05_AXIS_tvalid.bind(*p_1_M05_AXIS_tvalid);
        p_1_M05_AXIS_tvalid->set_sv_netview_offsetfromdp(40122304);
        p_1_M05_AXIS_tvalid->set_sv_net_offsetfromdp(15755464);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M05_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M05_AXIS_tready.bind(*p_1_M05_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M05_AXIS_tready);
        p_1_M05_AXIS_tready->set_sv_net_offsetfromdp(15755272);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M06_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M06_AXIS_tdata.bind(*p_1_M06_AXIS_tdata);
        p_1_M06_AXIS_tdata->set_sv_netview_offsetfromdp(40122416);
        p_1_M06_AXIS_tdata->set_sv_net_offsetfromdp(15755656);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M06_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M06_AXIS_tkeep.bind(*p_1_M06_AXIS_tkeep);
        p_1_M06_AXIS_tkeep->set_sv_netview_offsetfromdp(40122472);
        p_1_M06_AXIS_tkeep->set_sv_net_offsetfromdp(15775688);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M06_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M06_AXIS_tlast.bind(*p_1_M06_AXIS_tlast);
        p_1_M06_AXIS_tlast->set_sv_netview_offsetfromdp(40122528);
        p_1_M06_AXIS_tlast->set_sv_net_offsetfromdp(15775880);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M06_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M06_AXIS_tvalid.bind(*p_1_M06_AXIS_tvalid);
        p_1_M06_AXIS_tvalid->set_sv_netview_offsetfromdp(40122584);
        p_1_M06_AXIS_tvalid->set_sv_net_offsetfromdp(15756064);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M06_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M06_AXIS_tready.bind(*p_1_M06_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M06_AXIS_tready);
        p_1_M06_AXIS_tready->set_sv_net_offsetfromdp(15755872);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M07_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M07_AXIS_tdata.bind(*p_1_M07_AXIS_tdata);
        p_1_M07_AXIS_tdata->set_sv_netview_offsetfromdp(40122696);
        p_1_M07_AXIS_tdata->set_sv_net_offsetfromdp(15756256);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M07_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M07_AXIS_tkeep.bind(*p_1_M07_AXIS_tkeep);
        p_1_M07_AXIS_tkeep->set_sv_netview_offsetfromdp(40122752);
        p_1_M07_AXIS_tkeep->set_sv_net_offsetfromdp(15776072);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M07_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M07_AXIS_tlast.bind(*p_1_M07_AXIS_tlast);
        p_1_M07_AXIS_tlast->set_sv_netview_offsetfromdp(40122808);
        p_1_M07_AXIS_tlast->set_sv_net_offsetfromdp(15776264);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M07_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M07_AXIS_tvalid.bind(*p_1_M07_AXIS_tvalid);
        p_1_M07_AXIS_tvalid->set_sv_netview_offsetfromdp(40122864);
        p_1_M07_AXIS_tvalid->set_sv_net_offsetfromdp(15756664);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M07_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M07_AXIS_tready.bind(*p_1_M07_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M07_AXIS_tready);
        p_1_M07_AXIS_tready->set_sv_net_offsetfromdp(15756472);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M08_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M08_AXIS_tdata.bind(*p_1_M08_AXIS_tdata);
        p_1_M08_AXIS_tdata->set_sv_netview_offsetfromdp(40122976);
        p_1_M08_AXIS_tdata->set_sv_net_offsetfromdp(15756856);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M08_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M08_AXIS_tkeep.bind(*p_1_M08_AXIS_tkeep);
        p_1_M08_AXIS_tkeep->set_sv_netview_offsetfromdp(40123032);
        p_1_M08_AXIS_tkeep->set_sv_net_offsetfromdp(15776456);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M08_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M08_AXIS_tlast.bind(*p_1_M08_AXIS_tlast);
        p_1_M08_AXIS_tlast->set_sv_netview_offsetfromdp(40123088);
        p_1_M08_AXIS_tlast->set_sv_net_offsetfromdp(15776648);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M08_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M08_AXIS_tvalid.bind(*p_1_M08_AXIS_tvalid);
        p_1_M08_AXIS_tvalid->set_sv_netview_offsetfromdp(40123144);
        p_1_M08_AXIS_tvalid->set_sv_net_offsetfromdp(15757264);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M08_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M08_AXIS_tready.bind(*p_1_M08_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M08_AXIS_tready);
        p_1_M08_AXIS_tready->set_sv_net_offsetfromdp(15757072);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M09_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M09_AXIS_tdata.bind(*p_1_M09_AXIS_tdata);
        p_1_M09_AXIS_tdata->set_sv_netview_offsetfromdp(40123256);
        p_1_M09_AXIS_tdata->set_sv_net_offsetfromdp(15757456);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M09_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M09_AXIS_tkeep.bind(*p_1_M09_AXIS_tkeep);
        p_1_M09_AXIS_tkeep->set_sv_netview_offsetfromdp(40123312);
        p_1_M09_AXIS_tkeep->set_sv_net_offsetfromdp(15776840);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M09_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M09_AXIS_tlast.bind(*p_1_M09_AXIS_tlast);
        p_1_M09_AXIS_tlast->set_sv_netview_offsetfromdp(40123368);
        p_1_M09_AXIS_tlast->set_sv_net_offsetfromdp(15777032);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M09_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M09_AXIS_tvalid.bind(*p_1_M09_AXIS_tvalid);
        p_1_M09_AXIS_tvalid->set_sv_netview_offsetfromdp(40123424);
        p_1_M09_AXIS_tvalid->set_sv_net_offsetfromdp(15757864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M09_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M09_AXIS_tready.bind(*p_1_M09_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M09_AXIS_tready);
        p_1_M09_AXIS_tready->set_sv_net_offsetfromdp(15757672);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_M10_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->M10_AXIS_tdata.bind(*p_1_M10_AXIS_tdata);
        p_1_M10_AXIS_tdata->set_sv_netview_offsetfromdp(40123536);
        p_1_M10_AXIS_tdata->set_sv_net_offsetfromdp(15758056);
        xsim_sc_channel<16, sc_dt::sc_bv<16> > *p_1_M10_AXIS_tkeep = new xsim_sc_channel<16, sc_dt::sc_bv<16> >();
        sc_inst_1->M10_AXIS_tkeep.bind(*p_1_M10_AXIS_tkeep);
        p_1_M10_AXIS_tkeep->set_sv_netview_offsetfromdp(40123592);
        p_1_M10_AXIS_tkeep->set_sv_net_offsetfromdp(15777224);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M10_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M10_AXIS_tlast.bind(*p_1_M10_AXIS_tlast);
        p_1_M10_AXIS_tlast->set_sv_netview_offsetfromdp(40123648);
        p_1_M10_AXIS_tlast->set_sv_net_offsetfromdp(15777416);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M10_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M10_AXIS_tvalid.bind(*p_1_M10_AXIS_tvalid);
        p_1_M10_AXIS_tvalid->set_sv_netview_offsetfromdp(40123704);
        p_1_M10_AXIS_tvalid->set_sv_net_offsetfromdp(15758464);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_M10_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->M10_AXIS_tready.bind(*p_1_M10_AXIS_tready);
        (*_glb_hdl_sc_channel_map).push_back(p_1_M10_AXIS_tready);
        p_1_M10_AXIS_tready->set_sv_net_offsetfromdp(15758272);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S00_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S00_AXIS_tdata.bind(*p_1_S00_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXIS_tdata);
        p_1_S00_AXIS_tdata->set_sv_net_offsetfromdp(15758656);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXIS_tlast.bind(*p_1_S00_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXIS_tlast);
        p_1_S00_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXIS_tvalid.bind(*p_1_S00_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S00_AXIS_tvalid);
        p_1_S00_AXIS_tvalid->set_sv_net_offsetfromdp(15759064);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S00_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S00_AXIS_tready.bind(*p_1_S00_AXIS_tready);
        p_1_S00_AXIS_tready->set_sv_netview_offsetfromdp(40123984);
        p_1_S00_AXIS_tready->set_sv_net_offsetfromdp(15758872);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S01_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S01_AXIS_tdata.bind(*p_1_S01_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S01_AXIS_tdata);
        p_1_S01_AXIS_tdata->set_sv_net_offsetfromdp(15766808);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S01_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S01_AXIS_tlast.bind(*p_1_S01_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S01_AXIS_tlast);
        p_1_S01_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S01_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S01_AXIS_tvalid.bind(*p_1_S01_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S01_AXIS_tvalid);
        p_1_S01_AXIS_tvalid->set_sv_net_offsetfromdp(15767216);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S01_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S01_AXIS_tready.bind(*p_1_S01_AXIS_tready);
        p_1_S01_AXIS_tready->set_sv_netview_offsetfromdp(40124208);
        p_1_S01_AXIS_tready->set_sv_net_offsetfromdp(15767024);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S02_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S02_AXIS_tdata.bind(*p_1_S02_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S02_AXIS_tdata);
        p_1_S02_AXIS_tdata->set_sv_net_offsetfromdp(15767408);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S02_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S02_AXIS_tlast.bind(*p_1_S02_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S02_AXIS_tlast);
        p_1_S02_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S02_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S02_AXIS_tvalid.bind(*p_1_S02_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S02_AXIS_tvalid);
        p_1_S02_AXIS_tvalid->set_sv_net_offsetfromdp(15767816);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S02_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S02_AXIS_tready.bind(*p_1_S02_AXIS_tready);
        p_1_S02_AXIS_tready->set_sv_netview_offsetfromdp(40124432);
        p_1_S02_AXIS_tready->set_sv_net_offsetfromdp(15767624);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S03_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S03_AXIS_tdata.bind(*p_1_S03_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S03_AXIS_tdata);
        p_1_S03_AXIS_tdata->set_sv_net_offsetfromdp(15768008);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S03_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S03_AXIS_tlast.bind(*p_1_S03_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S03_AXIS_tlast);
        p_1_S03_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S03_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S03_AXIS_tvalid.bind(*p_1_S03_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S03_AXIS_tvalid);
        p_1_S03_AXIS_tvalid->set_sv_net_offsetfromdp(15768416);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S03_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S03_AXIS_tready.bind(*p_1_S03_AXIS_tready);
        p_1_S03_AXIS_tready->set_sv_netview_offsetfromdp(40124656);
        p_1_S03_AXIS_tready->set_sv_net_offsetfromdp(15768224);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S04_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S04_AXIS_tdata.bind(*p_1_S04_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S04_AXIS_tdata);
        p_1_S04_AXIS_tdata->set_sv_net_offsetfromdp(15768608);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S04_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S04_AXIS_tlast.bind(*p_1_S04_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S04_AXIS_tlast);
        p_1_S04_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S04_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S04_AXIS_tvalid.bind(*p_1_S04_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S04_AXIS_tvalid);
        p_1_S04_AXIS_tvalid->set_sv_net_offsetfromdp(15769016);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S04_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S04_AXIS_tready.bind(*p_1_S04_AXIS_tready);
        p_1_S04_AXIS_tready->set_sv_netview_offsetfromdp(40124880);
        p_1_S04_AXIS_tready->set_sv_net_offsetfromdp(15768824);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S05_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S05_AXIS_tdata.bind(*p_1_S05_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S05_AXIS_tdata);
        p_1_S05_AXIS_tdata->set_sv_net_offsetfromdp(15769208);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S05_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S05_AXIS_tlast.bind(*p_1_S05_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S05_AXIS_tlast);
        p_1_S05_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S05_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S05_AXIS_tvalid.bind(*p_1_S05_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S05_AXIS_tvalid);
        p_1_S05_AXIS_tvalid->set_sv_net_offsetfromdp(15769616);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S05_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S05_AXIS_tready.bind(*p_1_S05_AXIS_tready);
        p_1_S05_AXIS_tready->set_sv_netview_offsetfromdp(40125104);
        p_1_S05_AXIS_tready->set_sv_net_offsetfromdp(15769424);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S06_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S06_AXIS_tdata.bind(*p_1_S06_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S06_AXIS_tdata);
        p_1_S06_AXIS_tdata->set_sv_net_offsetfromdp(15769808);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S06_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S06_AXIS_tlast.bind(*p_1_S06_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S06_AXIS_tlast);
        p_1_S06_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S06_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S06_AXIS_tvalid.bind(*p_1_S06_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S06_AXIS_tvalid);
        p_1_S06_AXIS_tvalid->set_sv_net_offsetfromdp(15770216);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S06_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S06_AXIS_tready.bind(*p_1_S06_AXIS_tready);
        p_1_S06_AXIS_tready->set_sv_netview_offsetfromdp(40125328);
        p_1_S06_AXIS_tready->set_sv_net_offsetfromdp(15770024);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S07_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S07_AXIS_tdata.bind(*p_1_S07_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S07_AXIS_tdata);
        p_1_S07_AXIS_tdata->set_sv_net_offsetfromdp(15770408);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S07_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S07_AXIS_tlast.bind(*p_1_S07_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S07_AXIS_tlast);
        p_1_S07_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S07_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S07_AXIS_tvalid.bind(*p_1_S07_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S07_AXIS_tvalid);
        p_1_S07_AXIS_tvalid->set_sv_net_offsetfromdp(15770816);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S07_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S07_AXIS_tready.bind(*p_1_S07_AXIS_tready);
        p_1_S07_AXIS_tready->set_sv_netview_offsetfromdp(40125552);
        p_1_S07_AXIS_tready->set_sv_net_offsetfromdp(15770624);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S08_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S08_AXIS_tdata.bind(*p_1_S08_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S08_AXIS_tdata);
        p_1_S08_AXIS_tdata->set_sv_net_offsetfromdp(15771008);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S08_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S08_AXIS_tlast.bind(*p_1_S08_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S08_AXIS_tlast);
        p_1_S08_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S08_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S08_AXIS_tvalid.bind(*p_1_S08_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S08_AXIS_tvalid);
        p_1_S08_AXIS_tvalid->set_sv_net_offsetfromdp(15771416);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S08_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S08_AXIS_tready.bind(*p_1_S08_AXIS_tready);
        p_1_S08_AXIS_tready->set_sv_netview_offsetfromdp(40125776);
        p_1_S08_AXIS_tready->set_sv_net_offsetfromdp(15771224);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S09_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S09_AXIS_tdata.bind(*p_1_S09_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S09_AXIS_tdata);
        p_1_S09_AXIS_tdata->set_sv_net_offsetfromdp(15771608);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S09_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S09_AXIS_tlast.bind(*p_1_S09_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S09_AXIS_tlast);
        p_1_S09_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S09_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S09_AXIS_tvalid.bind(*p_1_S09_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S09_AXIS_tvalid);
        p_1_S09_AXIS_tvalid->set_sv_net_offsetfromdp(15772016);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S09_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S09_AXIS_tready.bind(*p_1_S09_AXIS_tready);
        p_1_S09_AXIS_tready->set_sv_netview_offsetfromdp(40126000);
        p_1_S09_AXIS_tready->set_sv_net_offsetfromdp(15771824);
        xsim_sc_channel<128, sc_dt::sc_bv<128> > *p_1_S10_AXIS_tdata = new xsim_sc_channel<128, sc_dt::sc_bv<128> >();
        sc_inst_1->S10_AXIS_tdata.bind(*p_1_S10_AXIS_tdata);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S10_AXIS_tdata);
        p_1_S10_AXIS_tdata->set_sv_net_offsetfromdp(15772208);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S10_AXIS_tlast = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S10_AXIS_tlast.bind(*p_1_S10_AXIS_tlast);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S10_AXIS_tlast);
        p_1_S10_AXIS_tlast->set_sv_net_offsetfromdp(15751864);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S10_AXIS_tvalid = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S10_AXIS_tvalid.bind(*p_1_S10_AXIS_tvalid);
        (*_glb_hdl_sc_channel_map).push_back(p_1_S10_AXIS_tvalid);
        p_1_S10_AXIS_tvalid->set_sv_net_offsetfromdp(15772616);
        xsim_sc_channel<1, sc_dt::sc_bv<1> > *p_1_S10_AXIS_tready = new xsim_sc_channel<1, sc_dt::sc_bv<1> >();
        sc_inst_1->S10_AXIS_tready.bind(*p_1_S10_AXIS_tready);
        p_1_S10_AXIS_tready->set_sv_netview_offsetfromdp(40126224);
        p_1_S10_AXIS_tready->set_sv_net_offsetfromdp(15772424);
        xsim_sc_channel<0, bool > *p_1_aclk0 = new xsim_sc_channel<0, bool >();
        sc_inst_1->aclk0.bind(*p_1_aclk0);
        (*_glb_hdl_sc_channel_map).push_back(p_1_aclk0);
        p_1_aclk0->set_sv_net_offsetfromdp(15772808);
        xsim_sc_channel<0, bool > *p_1_aresetn0 = new xsim_sc_channel<0, bool >();
        sc_inst_1->aresetn0.bind(*p_1_aresetn0);
        (*_glb_hdl_sc_channel_map).push_back(p_1_aresetn0);
        p_1_aresetn0->set_sv_net_offsetfromdp(15773000);
    }


extern "C"
    void implicit_HDL_SCcleanup()
    {
        delete sc_inst_1;
    }
