/*  (c) Copyright 1995 - 2018 AMD, Inc. All rights reserved.

 This file contains confidential and proprietary information
 of AMD, Inc. and is protected under U.S. and
 international copyright and other intellectual property
 laws.

 DISCLAIMER
 This disclaimer is not a license and does not grant any
 rights to the materials distributed herewith. Except as
 otherwise provided in a valid license issued to you by
 AMD, and to the maximum extent permitted by applicable
 law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
 WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
 AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
 BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
 INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
 (2) AMD shall not be liable (whether in contract or tort,
 including negligence, or under any other theory of
 liability) for any loss or damage of any kind or nature
 related to, arising under or in connection with these
 materials, including for any direct, or any indirect,
 special, incidental, or consequential loss or damage
 (including loss of data, profits, goodwill, or any type of
 loss or damage suffered as a result of any action brought
 by a third party) even if such damage or loss was
 reasonably foreseeable or AMD had been advised of the
 possibility of the same.

 CRITICAL APPLICATIONS
 AMD products are not designed or intended to be fail-
 safe, or for use in any application requiring fail-safe
 performance, such as life-support or safety devices or
 systems, Class III medical devices, nuclear facilities,
 applications related to the deployment of airbags, or any
 other applications that could lead to death, personal
 injury, or severe property or environmental damage
 (individually and collectively, "Critical
 Applications"). Customer assumes the sole risk and
 liability of any use of AMD products in Critical
 Applications, subject only to applicable laws and
 regulations governing limitations on product liability.

 THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
 PART OF THIS FILE AT ALL TIMES.                       */



#include "aie_extra_defines.h"
#include "ai_engine.h"
#include <sstream>

namespace cips_tlm {
    void __attribute__((weak)) export_simulation();
}

    ai_engine::ai_engine(sc_module_name nm, xsc::common_cpp::properties& me_properties)
       :me_core_clk("me_core_clk", 1.0/1250, SC_US),
        aie_cfg(false) 
    {
        if(!std::getenv("AIE_WORK_DIR") && !std::getenv("AIESIM_CONFIG")){
            std::cerr<< " ERROR: Neither AIE_WORK_DIR(AIE work directory) is set nor AIESIM_CONFIG."
            << " AIE simulation won't run without setting any one of these. Exiting simulation." 
            << " Please set AIE_WORK_DIR=NONE if you don't have any Work directory."
            << std::endl;
            exit(1);
        }
        check_aie_sim_options();
        process_AP_FT();
        if(cips_tlm::export_simulation) {
            cips_tlm::export_simulation();
        }
        aie_cfg.set_fast_pm_dm(
                me_properties.getBool("fast_pm_write"), 
                me_properties.getBool("fast_dm_write")); 

        if(std::getenv("AIE_WORK_DIR") && !std::getenv("COSIM_MACHINE_PATH")) {
            setenv("VITIS_EMU_DISABLE_AIE_NPI","true",1);
        }


        set_sim_config();
        aie_cfg.set_noc2aie_mm_cfg(1);

        //AXIS stream out ports width
        m_axis_width_map[0] =  128;
        m_axis_width_map[1] =  128;
        m_axis_width_map[2] =  128;
        m_axis_width_map[3] =  128;
        m_axis_width_map[4] =  128;
        m_axis_width_map[5] =  128;
        m_axis_width_map[6] =  128;
        m_axis_width_map[7] =  128;
        m_axis_width_map[8] =  128;
        m_axis_width_map[9] =  128;
        m_axis_width_map[10] =  128;

        //AXIS stream in ports width
        s_axis_width_map[0] =  128;
        s_axis_width_map[1] =  128;
        s_axis_width_map[2] =  128;
        s_axis_width_map[3] =  128;
        s_axis_width_map[4] =  128;
        s_axis_width_map[5] =  128;
        s_axis_width_map[6] =  128;
        s_axis_width_map[7] =  128;
        s_axis_width_map[8] =  128;
        s_axis_width_map[9] =  128;
        s_axis_width_map[10] =  128;

        for(unsigned int indx = 0; indx < s_axis_width_map.size(); indx++) {
            aie_cfg.set_pl2aie_stream_width(indx, s_axis_width_map.at(indx));
        }

        for(unsigned int indx = 0; indx < m_axis_width_map.size(); indx++) {
            aie_cfg.set_aie2pl_stream_width(indx,  m_axis_width_map.at(indx));
        }
        aie_cfg.config_aie2pl_freq("M00_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M01_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M02_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M03_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M04_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M05_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M06_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M07_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M08_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M09_AXIS",300000000);
        aie_cfg.config_aie2pl_freq("M10_AXIS",300000000);

        aie_cfg.config_pl2aie_freq("S00_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S01_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S02_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S03_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S04_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S05_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S06_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S07_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S08_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S09_AXIS",300000000);
        aie_cfg.config_pl2aie_freq("S10_AXIS",300000000);

        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            aie_logical_inst = nullptr;
        } else {
            aie_logical_inst = new xsc::aie::aie_logical("aie_logical", aie_cfg);
            aie_logical_inst->clk(me_core_clk);
        }

        //if( (getenv("AIE_WORK_DIR") != NULL) ) {        
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S00_AXI_tlm_aximm_write_socket = new xtlm::xtlm_aximm_target_socket("S00_AXI_tlm_aximm_write_socket",128);
            S00_AXI_tlm_aximm_read_socket = new xtlm::xtlm_aximm_target_socket("S00_AXI_tlm_aximm_read_socket",128);
            aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("S00_AXI_tlm_aximm_write_socket_stub", 128));                
            S00_AXI_tlm_aximm_write_socket->bind(aximm_slave_stub.back()->target_socket);        
            aximm_slave_stub.push_back(new xtlm::xtlm_aximm_target_stub("S00_AXI_tlm_aximm_read_socket_stub", 128));                
            S00_AXI_tlm_aximm_read_socket->bind(aximm_slave_stub.back()->target_socket);
        }
        else if(std::getenv("AIE_WORK_DIR") && !std::getenv("COSIM_MACHINE_PATH")) {
            m_S00_multiplex_adaptor = new S00_multiplex_adaptor("m_S00_multiplex_adaptor");
            //S00_Aximm_wr_util = new xtlm::xtlm_aximm_target_wr_socket_util("S00_Aximm_wr_util", xtlm::aximm::TRANSACTION, 128); 
            //S00_Aximm_rd_util = new xtlm::xtlm_aximm_target_rd_socket_util("S00_Aximm_rd_util", xtlm::aximm::TRANSACTION, 128); 
            S00_AXI_tlm_aximm_read_socket = new xtlm::xtlm_aximm_target_socket("S00_AXI_tlm_aximm_read_socket",128);
            S00_AXI_tlm_aximm_write_socket = new xtlm::xtlm_aximm_target_socket("S00_AXI_tlm_aximm_write_socket",128);
            //S00_AXI_tlm_aximm_write_socket->bind(S00_Aximm_wr_util->wr_socket);
            //S00_AXI_tlm_aximm_read_socket->bind(S00_Aximm_rd_util->rd_socket);
            S00_AXI_tlm_aximm_read_socket->bind(*m_S00_multiplex_adaptor->Pl_in_rd_interface);
            S00_AXI_tlm_aximm_write_socket->bind(*m_S00_multiplex_adaptor->Pl_in_wr_interface);
            m_aie_ps = new aie_ps("aie_ps");
            m_aie_ps->M0_AXI_rd_socket->bind(*m_S00_multiplex_adaptor->Ps_in_rd_interface);
            m_aie_ps->M0_AXI_wr_socket->bind(*m_S00_multiplex_adaptor->Ps_in_wr_interface);
            m_S00_multiplex_adaptor->out_rd_interface->bind(*aie_logical_inst->S_AXIMM_rd_socket[0]);
            m_S00_multiplex_adaptor->out_wr_interface->bind(*aie_logical_inst->S_AXIMM_wr_socket[0]);
            m_aie_ps->m0_axi_aclk.bind(s00_axi_aclk);
            m_aie_ps->m0_axi_aresetn(aie_ps_reset);
        } else {
            S00_AXI_tlm_aximm_read_socket =  aie_logical_inst->S_AXIMM_rd_socket[0];
            S00_AXI_tlm_aximm_write_socket = aie_logical_inst->S_AXIMM_wr_socket[0];
            m_aie_ps = 0;
            S00_Aximm_rd_util = 0;
            S00_Aximm_wr_util = 0;
        }

        //AXIS stream out ports
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M00_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M00_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M00_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M00_AXIS_tlm_axis_socket);
        } else {
            M00_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[0];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M01_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M01_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M01_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M01_AXIS_tlm_axis_socket);
        } else {
            M01_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[1];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M02_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M02_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M02_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M02_AXIS_tlm_axis_socket);
        } else {
            M02_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[2];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M03_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M03_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M03_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M03_AXIS_tlm_axis_socket);
        } else {
            M03_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[3];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M04_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M04_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M04_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M04_AXIS_tlm_axis_socket);
        } else {
            M04_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[4];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M05_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M05_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M05_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M05_AXIS_tlm_axis_socket);
        } else {
            M05_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[5];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M06_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M06_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M06_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M06_AXIS_tlm_axis_socket);
        } else {
            M06_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[6];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M07_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M07_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M07_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M07_AXIS_tlm_axis_socket);
        } else {
            M07_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[7];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M08_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M08_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M08_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M08_AXIS_tlm_axis_socket);
        } else {
            M08_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[8];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M09_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M09_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M09_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M09_AXIS_tlm_axis_socket);
        } else {
            M09_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[9];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            M10_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_initiator_socket("M10_AXIS_tlm_axis_socket",32);
            axis_master_stub.push_back(new xtlm::xtlm_axis_initiator_stub("M10_AXIS_tlm_axis_socket_stub", 32));                
            axis_master_stub.back()->initiator_socket(*M10_AXIS_tlm_axis_socket);
        } else {
            M10_AXIS_tlm_axis_socket = aie_logical_inst->M_AXIS_socket[10];
        }

        //AXIS stream in ports
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S00_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S00_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S00_AXIS_tlm_axis_socket_stub", 32));                
            S00_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S00_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[0];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S01_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S01_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S01_AXIS_tlm_axis_socket_stub", 32));                
            S01_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S01_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[1];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S02_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S02_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S02_AXIS_tlm_axis_socket_stub", 32));                
            S02_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S02_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[2];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S03_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S03_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S03_AXIS_tlm_axis_socket_stub", 32));                
            S03_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S03_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[3];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S04_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S04_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S04_AXIS_tlm_axis_socket_stub", 32));                
            S04_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S04_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[4];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S05_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S05_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S05_AXIS_tlm_axis_socket_stub", 32));                
            S05_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S05_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[5];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S06_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S06_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S06_AXIS_tlm_axis_socket_stub", 32));                
            S06_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S06_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[6];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S07_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S07_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S07_AXIS_tlm_axis_socket_stub", 32));                
            S07_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S07_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[7];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S08_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S08_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S08_AXIS_tlm_axis_socket_stub", 32));                
            S08_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S08_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[8];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S09_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S09_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S09_AXIS_tlm_axis_socket_stub", 32));                
            S09_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S09_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[9];
        }
        if((std::getenv("AIE_WORK_DIR") != 0) && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0) {
            S10_AXIS_tlm_axis_socket = new xtlm::xtlm_axis_target_socket("S10_AXIS_tlm_axis_socket",32);
            axis_slave_stub.push_back(new xtlm::xtlm_axis_target_stub("S10_AXIS_tlm_axis_socket_stub", 32));                
            S10_AXIS_tlm_axis_socket->bind(axis_slave_stub.back()->target_socket);
        } else {
            S10_AXIS_tlm_axis_socket = aie_logical_inst->S_AXIS_socket[10];
        }



        //! Set NOC Stream Clock periods

        //! Set NOC Slave AXIMM Clock periods
        s00_axi_aclk_period = sc_time(1.0/1250000000, SC_SEC);

        //! Set NOC Master AXIMM Clock periods

        //! Register Clock Generation sc_methods
        SC_METHOD(s00_axi_aclk_gen);
        //if( (getenv("AIE_WORK_DIR") != NULL) ) {        
        if(std::getenv("AIE_WORK_DIR") && !std::getenv("COSIM_MACHINE_PATH")) {
            SC_METHOD(set_aie_ps_reset);        
        }
    }
    void ai_engine::set_aie_ps_reset() {
        aie_ps_reset.write(true);
    }    

    void ai_engine::set_sim_config()
    {
        if(!(std::getenv("AIE_WORK_DIR") && std::strcmp(std::getenv("AIE_WORK_DIR"),"NONE") == 0)) {
        aie_cfg.set_device_file(xsc::aie::env::get_device_file());
        aie_cfg.set_aie_shim_sol_file(xsc::aie::env::get_shim_sol_file());
        aie_cfg.set_vcd_trace(xsc::aie::env::is_vcd_trace_enabled());
        aie_cfg.set_debug_trace(xsc::aie::env::is_debug_trace_enabled());
        aie_cfg.set_aie_profiling(xsc::aie::env::is_aie_profiling_enabled());
        }
    }

    //! NOC Stream Clock generation methods

    //! NOC Slave AXIMM Clock generation methods
     void ai_engine::s00_axi_aclk_gen()
     {
         s00_axi_aclk = !s00_axi_aclk;
         next_trigger(s00_axi_aclk_period);
     }

    //! NOC Master AXIMM Clock generation methods

    ai_engine::~ai_engine() {
        //if( (getenv("AIE_WORK_DIR") != NULL) ) {        
        if(std::getenv("AIE_WORK_DIR") && !std::getenv("COSIM_MACHINE_PATH")) {
            delete m_aie_ps;
        }
        if(!m_S00_multiplex_adaptor){
            delete m_S00_multiplex_adaptor;
            m_S00_multiplex_adaptor = nullptr;
        }
        if(axis_slave_stub.size() != 0){
            delete axis_slave_stub.back();
            axis_slave_stub.pop_back();
        }
        if(axis_master_stub.size() != 0){
            delete axis_master_stub.back();
            axis_master_stub.pop_back();
        }
        if(aximm_slave_stub.size() != 0){
            delete aximm_slave_stub.back();
            aximm_slave_stub.pop_back();
        }
        if(aximm_master_stub.size() != 0){
            delete aximm_master_stub.back();
            aximm_master_stub.pop_back();
        }
        if(!std::getenv("AIE_WORK_DIR") && !std::getenv("COSIM_MACHINE_PATH")) {
            delete S00_AXI_tlm_aximm_read_socket;
            S00_AXI_tlm_aximm_read_socket = nullptr;
            delete S00_AXI_tlm_aximm_write_socket;
            S00_AXI_tlm_aximm_write_socket = nullptr;
            delete M00_AXIS_tlm_axis_socket;
            M00_AXIS_tlm_axis_socket = nullptr;
            delete M01_AXIS_tlm_axis_socket;
            M01_AXIS_tlm_axis_socket = nullptr;
            delete M02_AXIS_tlm_axis_socket;
            M02_AXIS_tlm_axis_socket = nullptr;
            delete M03_AXIS_tlm_axis_socket;
            M03_AXIS_tlm_axis_socket = nullptr;
            delete M04_AXIS_tlm_axis_socket;
            M04_AXIS_tlm_axis_socket = nullptr;
            delete M05_AXIS_tlm_axis_socket;
            M05_AXIS_tlm_axis_socket = nullptr;
            delete M06_AXIS_tlm_axis_socket;
            M06_AXIS_tlm_axis_socket = nullptr;
            delete M07_AXIS_tlm_axis_socket;
            M07_AXIS_tlm_axis_socket = nullptr;
            delete M08_AXIS_tlm_axis_socket;
            M08_AXIS_tlm_axis_socket = nullptr;
            delete M09_AXIS_tlm_axis_socket;
            M09_AXIS_tlm_axis_socket = nullptr;
            delete M10_AXIS_tlm_axis_socket;
            M10_AXIS_tlm_axis_socket = nullptr;
            delete S00_AXIS_tlm_axis_socket;
            S00_AXIS_tlm_axis_socket = nullptr;
            delete S01_AXIS_tlm_axis_socket;
            S01_AXIS_tlm_axis_socket = nullptr;
            delete S02_AXIS_tlm_axis_socket;
            S02_AXIS_tlm_axis_socket = nullptr;
            delete S03_AXIS_tlm_axis_socket;
            S03_AXIS_tlm_axis_socket = nullptr;
            delete S04_AXIS_tlm_axis_socket;
            S04_AXIS_tlm_axis_socket = nullptr;
            delete S05_AXIS_tlm_axis_socket;
            S05_AXIS_tlm_axis_socket = nullptr;
            delete S06_AXIS_tlm_axis_socket;
            S06_AXIS_tlm_axis_socket = nullptr;
            delete S07_AXIS_tlm_axis_socket;
            S07_AXIS_tlm_axis_socket = nullptr;
            delete S08_AXIS_tlm_axis_socket;
            S08_AXIS_tlm_axis_socket = nullptr;
            delete S09_AXIS_tlm_axis_socket;
            S09_AXIS_tlm_axis_socket = nullptr;
            delete S10_AXIS_tlm_axis_socket;
            S10_AXIS_tlm_axis_socket = nullptr;

        }
    }
    void ai_engine::process_AP_FT() {
        
        std::stringstream ap_m("M00_AXIS{AUTO_PIPELINE 0}:M01_AXIS{AUTO_PIPELINE 0}:M02_AXIS{AUTO_PIPELINE 0}:M03_AXIS{AUTO_PIPELINE 0}:M04_AXIS{AUTO_PIPELINE 0}:M05_AXIS{AUTO_PIPELINE 0}:M06_AXIS{AUTO_PIPELINE 0}:M07_AXIS{AUTO_PIPELINE 0}:M08_AXIS{AUTO_PIPELINE 0}:M09_AXIS{AUTO_PIPELINE 0}:M10_AXIS{AUTO_PIPELINE 0}");
        std::stringstream ap_s("S00_AXIS{AUTO_PIPELINE 0}:S01_AXIS{AUTO_PIPELINE 0}:S02_AXIS{AUTO_PIPELINE 0}:S03_AXIS{AUTO_PIPELINE 0}:S04_AXIS{AUTO_PIPELINE 0}:S05_AXIS{AUTO_PIPELINE 0}:S06_AXIS{AUTO_PIPELINE 0}:S07_AXIS{AUTO_PIPELINE 0}:S08_AXIS{AUTO_PIPELINE 0}:S09_AXIS{AUTO_PIPELINE 0}:S10_AXIS{AUTO_PIPELINE 0}");
        std::stringstream ft_m("M00_AXIS{FIFO_TYPE 0}:M01_AXIS{FIFO_TYPE 0}:M02_AXIS{FIFO_TYPE 0}:M03_AXIS{FIFO_TYPE 0}:M04_AXIS{FIFO_TYPE 0}:M05_AXIS{FIFO_TYPE 0}:M06_AXIS{FIFO_TYPE 0}:M07_AXIS{FIFO_TYPE 0}:M08_AXIS{FIFO_TYPE 0}:M09_AXIS{FIFO_TYPE 0}:M10_AXIS{FIFO_TYPE 0}");
        std::stringstream ft_s("S00_AXIS{FIFO_TYPE 0}:S01_AXIS{FIFO_TYPE 0}:S02_AXIS{FIFO_TYPE 0}:S03_AXIS{FIFO_TYPE 0}:S04_AXIS{FIFO_TYPE 0}:S05_AXIS{FIFO_TYPE 0}:S06_AXIS{FIFO_TYPE 0}:S07_AXIS{FIFO_TYPE 0}:S08_AXIS{FIFO_TYPE 0}:S09_AXIS{FIFO_TYPE 0}:S10_AXIS{FIFO_TYPE 0}");  
        map_AUTOPIPE_LINE_MI = new std::map<int,bool>;
        map_AUTOPIPE_LINE_SI = new std::map<int,bool>;
        map_FIFOTYPE_MI      = new std::map<int,int>;
        map_FIFOTYPE_SI      = new std::map<int,int>;
        map_is_registered_MI = new std::map<int,bool>;
        map_is_registered_SI = new std::map<int,bool>;
        int indx,value;

        int counter=0;
        //processing AUTO PIPE LINE for Master stream Interfaces
        while(counter < ap_m.str().size()) {
            ap_m.ignore(1,'M');
            ap_m >> indx;
            ap_m.ignore(20,' ');
            ap_m >> value;
            ap_m.ignore(2,':');
            (*map_AUTOPIPE_LINE_MI)[indx] = value == 0 ? false : true;
            counter +=26;
        }
        //processing AUTO PIPE LINE for Slave stream Interfaces
        counter = 0;
        while(counter <ap_s.str().size()) {
            ap_s.ignore(1,'S');
            ap_s >> indx;
            ap_s.ignore(20,' ');
            ap_s >> value;
            ap_s.ignore(2,':');
            (*map_AUTOPIPE_LINE_SI)[indx] = value == 0 ? false : true;
            counter+=26;
        }

        //processing FIFOTYPE for Master stream Interfaces
        counter = 0;
        while(counter <ft_m.str().size()) {
            ft_m.ignore(1,'M');
            ft_m >> indx;
            ft_m.ignore(16,' ');
            ft_m >> value;
            ft_m.ignore(2,':');
            (*map_FIFOTYPE_MI)[indx] = value;
            counter+=22;
        }
        //processing FIFOTYPE for Slave stream Interfaces
        counter = 0;
        while(counter <ft_s.str().size()) {
            ft_s.ignore(1,'S');
            ft_s >> indx;
            ft_s.ignore(16,' ');
            ft_s >> value;
            (*map_FIFOTYPE_SI)[indx] = value;
            ft_s.ignore(2,':');
            counter+=22;
        }
        //fetching BLI(IS_REGISTERED) Interface property
        (*map_is_registered_MI)[0] = true;
        (*map_is_registered_MI)[1] = true;
        (*map_is_registered_MI)[2] = true;
        (*map_is_registered_MI)[3] = true;
        (*map_is_registered_MI)[4] = true;
        (*map_is_registered_MI)[5] = true;
        (*map_is_registered_MI)[6] = true;
        (*map_is_registered_MI)[7] = true;
        (*map_is_registered_MI)[8] = true;
        (*map_is_registered_MI)[9] = true;
        (*map_is_registered_MI)[10] = true;

        (*map_is_registered_SI)[0] = true;
        (*map_is_registered_SI)[1] = true;
        (*map_is_registered_SI)[2] = true;
        (*map_is_registered_SI)[3] = true;
        (*map_is_registered_SI)[4] = true;
        (*map_is_registered_SI)[5] = true;
        (*map_is_registered_SI)[6] = true;
        (*map_is_registered_SI)[7] = true;
        (*map_is_registered_SI)[8] = true;
        (*map_is_registered_SI)[9] = true;
        (*map_is_registered_SI)[10] = true;

      aie_cfg.set_map_AUTOPIPE_LINE_MI(map_AUTOPIPE_LINE_MI);
      aie_cfg.set_map_AUTOPIPE_LINE_SI(map_AUTOPIPE_LINE_SI);
      aie_cfg.set_map_FIFOTYPE_MI(map_FIFOTYPE_MI);
      aie_cfg.set_map_FIFOTYPE_SI(map_FIFOTYPE_SI);
      aie_cfg.set_map_is_registered_MI(map_is_registered_MI);
      aie_cfg.set_map_is_registered_SI(map_is_registered_SI);

    }

    void ai_engine::check_aie_sim_options() {
        char* envar = getenv("AIESIM_OPTIONS");
        if ( envar == NULL )
            return;
        
        std::string file_path = envar;

        std::ifstream file(file_path);
        if (!file) {
           return;
        }
        std::string line;

        while (std::getline(file, line)) {
           std::istringstream linestream(line);
           std::string token;
           while (std::getline(linestream, token, '=')) {
              if (std::strcmp(token.c_str(),"MTMODEL") == 0) {
                 std::getline(linestream, token, '=');
                 if (std::strcmp(token.c_str(),"true") == 0)
                     aie_cfg.set_is_msm_en(true);
                 break;
              }
           }
        }
        file.close();
    }

    void ai_engine::end_of_simulation() {
#ifndef __XSIM__
        const char* aie_work_dir = std::getenv("AIE_WORK_DIR");
        if (aie_work_dir && std::strcmp(aie_work_dir, "NONE") != 0) {
            const char* vitis_path = std::getenv("XILINX_VITIS");
            if (vitis_path) {
                std::string bin_path = std::string(vitis_path) + "/bin/genaiesummary";
                std::ifstream bin_file(bin_path);
                if (bin_file.good()) {
                    bin_file.close();
                    std::ifstream json_file("runSummaryMetadata.json");
                    if (json_file.good()) {
                        json_file.close();
                        std::string cmd = bin_path + " runSummaryMetadata.json";
                        std::cout << " Generating Summary file by running \""<< cmd<<"\""<<std::endl; 
                        std::system(cmd.c_str());
                    }
                }
            }
        }
#endif
    }

