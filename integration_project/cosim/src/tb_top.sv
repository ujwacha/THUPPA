`timescale 1ps / 1ps

// VSS PL+AIE co-simulation testbench for the THUPPA/integration_platform VSS.
//
// Smoke mode (no +FULL):
//   - exercises AXI-Lite registers and MM pointer registers on all five kernels
//   - does not start any kernel
//
// Full mode (+FULL):
//   - loads mem_input.hex into the 32-bit AXI-MM read memory
//   - programs the AXI-MM base address registers (mm_1/mm_2) on the three MM kernels
//   - enables interrupts, starts consumers before producers, polls CTRL[1] done bits
//   - dumps pair_out.hex and angle_out.hex into COSIM_OUT_DIR
//   - writes timings.txt with per-kernel cycle timestamps and AXI-MM beat counts
module tb_top;

  // -------------------------------------------------------------------------
  // Control/address and testbench constants
  // -------------------------------------------------------------------------
  localparam logic [31:0] BASE_ANGLE = 32'h44A1_0000;
  localparam logic [31:0] BASE_MEM   = 32'h44A2_0000;
  localparam logic [31:0] BASE_PAIR  = 32'h44A3_0000;
  localparam logic [31:0] BASE_RANGE = 32'h44A4_0000;
  localparam logic [31:0] BASE_SINK  = 32'h44A5_0000;
  localparam logic [63:0] BASE_MM    = 64'h0000_0800_0000_0000;

  localparam logic [31:0] ADDR_CTRL = 32'h00;
  localparam logic [31:0] ADDR_GIER = 32'h04;
  localparam logic [31:0] ADDR_IER  = 32'h08;
  localparam logic [31:0] ADDR_MM_1 = 32'h10;
  localparam logic [31:0] ADDR_MM_2 = 32'h14;

  localparam logic [31:0] MM_BASE_LO = 32'h0000_0000;
  localparam logic [31:0] MM_BASE_HI = 32'h0000_0800;

  localparam int unsigned MEM_TOTAL_WORDS = 786432;
  localparam int unsigned PAIR_MAX_PAIRS  = 2048;
  localparam int unsigned PAIR_MAX_WORDS  = 1 + 2 * PAIR_MAX_PAIRS;
  localparam int unsigned ANGLE_OUT_WORDS = 540672;
  localparam int unsigned PAIR_MEM_DEPTH  = 8192;
  localparam int unsigned ANGLE_MEM_DEPTH = ANGLE_OUT_WORDS;

  localparam int unsigned AXI_LITE_TIMEOUT_CYCLES = 20000;
  localparam int unsigned POLL_INTERVAL_CYCLES    = 64;

  localparam int K_SINK  = 0;
  localparam int K_RANGE = 1;
  localparam int K_ANGLE = 2;
  localparam int K_PAIR  = 3;
  localparam int K_MEM   = 4;

  // -------------------------------------------------------------------------
  // Testbench state and AXI-Lite master signals
  // -------------------------------------------------------------------------
  logic        cmd_valid;
  logic        cmd_write;
  logic [31:0] cmd_addr;
  logic [31:0] cmd_wdata;
  logic        cmd_ready;
  logic        resp_valid;
  logic [31:0] resp_rdata;
  logic [1:0]  resp_resp;

  logic [31:0] lite_awaddr;
  logic        lite_awvalid;
  logic        lite_awready;
  logic [31:0] lite_wdata;
  logic [3:0]  lite_wstrb;
  logic        lite_wvalid;
  logic        lite_wready;
  logic [1:0]  lite_bresp;
  logic        lite_bvalid;
  logic        lite_bready;
  logic [31:0] lite_araddr;
  logic        lite_arvalid;
  logic        lite_arready;
  logic [31:0] lite_rdata;
  logic [1:0]  lite_rresp;
  logic        lite_rvalid;
  logic        lite_rready;

  logic [31:0] mem_rd_beats;
  logic [31:0] pair_wr_beats;
  logic [31:0] angle_wr_beats;

  integer          error_count;
  bit              full_mode;
  string           input_hex;
  string           out_dir;
  longint unsigned max_cycles;
  longint unsigned cycle_count;
  longint unsigned frame_start_cycle;
  longint unsigned start_cycle [0:4];
  longint unsigned poll_done_cycle [0:4];
  logic            poll_done_seen [0:4];
  longint unsigned irq_done_cycle [0:4];
  logic            irq_done_seen [0:4];
  logic [4:0]      irq_now;
  logic [4:0]      irq_prev;

// --- DUT interface signals (generated from the built VSS BD) ---
logic [63:0] angle_mm_araddr;
logic [1:0] angle_mm_arburst;
logic [3:0] angle_mm_arcache;
logic [0:0] angle_mm_arid;
logic [7:0] angle_mm_arlen;
logic [1:0] angle_mm_arlock;
logic [2:0] angle_mm_arprot;
logic [3:0] angle_mm_arqos;
logic angle_mm_arready;
logic [3:0] angle_mm_arregion;
logic [2:0] angle_mm_arsize;
logic angle_mm_arvalid;
logic [63:0] angle_mm_awaddr;
logic [1:0] angle_mm_awburst;
logic [3:0] angle_mm_awcache;
logic [0:0] angle_mm_awid;
logic [7:0] angle_mm_awlen;
logic [1:0] angle_mm_awlock;
logic [2:0] angle_mm_awprot;
logic [3:0] angle_mm_awqos;
logic angle_mm_awready;
logic [3:0] angle_mm_awregion;
logic [2:0] angle_mm_awsize;
logic angle_mm_awvalid;
logic [0:0] angle_mm_bid;
logic angle_mm_bready;
logic [1:0] angle_mm_bresp;
logic angle_mm_bvalid;
logic [511:0] angle_mm_rdata;
logic [0:0] angle_mm_rid;
logic angle_mm_rlast;
logic angle_mm_rready;
logic [1:0] angle_mm_rresp;
logic angle_mm_rvalid;
logic [511:0] angle_mm_wdata;
logic [0:0] angle_mm_wid;
logic angle_mm_wlast;
logic angle_mm_wready;
logic [63:0] angle_mm_wstrb;
logic angle_mm_wvalid;
logic [4:0] angle_ctl_araddr;
logic angle_ctl_arready;
logic angle_ctl_arvalid;
logic [4:0] angle_ctl_awaddr;
logic angle_ctl_awready;
logic angle_ctl_awvalid;
logic angle_ctl_bready;
logic [1:0] angle_ctl_bresp;
logic angle_ctl_bvalid;
logic [31:0] angle_ctl_rdata;
logic angle_ctl_rready;
logic [1:0] angle_ctl_rresp;
logic angle_ctl_rvalid;
logic [31:0] angle_ctl_wdata;
logic angle_ctl_wready;
logic [3:0] angle_ctl_wstrb;
logic angle_ctl_wvalid;
logic [63:0] mem_mm_araddr;
logic [1:0] mem_mm_arburst;
logic [3:0] mem_mm_arcache;
logic [0:0] mem_mm_arid;
logic [7:0] mem_mm_arlen;
logic [1:0] mem_mm_arlock;
logic [2:0] mem_mm_arprot;
logic [3:0] mem_mm_arqos;
logic mem_mm_arready;
logic [3:0] mem_mm_arregion;
logic [2:0] mem_mm_arsize;
logic mem_mm_arvalid;
logic [63:0] mem_mm_awaddr;
logic [1:0] mem_mm_awburst;
logic [3:0] mem_mm_awcache;
logic [0:0] mem_mm_awid;
logic [7:0] mem_mm_awlen;
logic [1:0] mem_mm_awlock;
logic [2:0] mem_mm_awprot;
logic [3:0] mem_mm_awqos;
logic mem_mm_awready;
logic [3:0] mem_mm_awregion;
logic [2:0] mem_mm_awsize;
logic mem_mm_awvalid;
logic [0:0] mem_mm_bid;
logic mem_mm_bready;
logic [1:0] mem_mm_bresp;
logic mem_mm_bvalid;
logic [31:0] mem_mm_rdata;
logic [0:0] mem_mm_rid;
logic mem_mm_rlast;
logic mem_mm_rready;
logic [1:0] mem_mm_rresp;
logic mem_mm_rvalid;
logic [31:0] mem_mm_wdata;
logic [0:0] mem_mm_wid;
logic mem_mm_wlast;
logic mem_mm_wready;
logic [3:0] mem_mm_wstrb;
logic mem_mm_wvalid;
logic [4:0] mem_ctl_araddr;
logic mem_ctl_arready;
logic mem_ctl_arvalid;
logic [4:0] mem_ctl_awaddr;
logic mem_ctl_awready;
logic mem_ctl_awvalid;
logic mem_ctl_bready;
logic [1:0] mem_ctl_bresp;
logic mem_ctl_bvalid;
logic [31:0] mem_ctl_rdata;
logic mem_ctl_rready;
logic [1:0] mem_ctl_rresp;
logic mem_ctl_rvalid;
logic [31:0] mem_ctl_wdata;
logic mem_ctl_wready;
logic [3:0] mem_ctl_wstrb;
logic mem_ctl_wvalid;
logic [63:0] pair_mm_araddr;
logic [1:0] pair_mm_arburst;
logic [3:0] pair_mm_arcache;
logic [0:0] pair_mm_arid;
logic [7:0] pair_mm_arlen;
logic [1:0] pair_mm_arlock;
logic [2:0] pair_mm_arprot;
logic [3:0] pair_mm_arqos;
logic pair_mm_arready;
logic [3:0] pair_mm_arregion;
logic [2:0] pair_mm_arsize;
logic pair_mm_arvalid;
logic [63:0] pair_mm_awaddr;
logic [1:0] pair_mm_awburst;
logic [3:0] pair_mm_awcache;
logic [0:0] pair_mm_awid;
logic [7:0] pair_mm_awlen;
logic [1:0] pair_mm_awlock;
logic [2:0] pair_mm_awprot;
logic [3:0] pair_mm_awqos;
logic pair_mm_awready;
logic [3:0] pair_mm_awregion;
logic [2:0] pair_mm_awsize;
logic pair_mm_awvalid;
logic [0:0] pair_mm_bid;
logic pair_mm_bready;
logic [1:0] pair_mm_bresp;
logic pair_mm_bvalid;
logic [31:0] pair_mm_rdata;
logic [0:0] pair_mm_rid;
logic pair_mm_rlast;
logic pair_mm_rready;
logic [1:0] pair_mm_rresp;
logic pair_mm_rvalid;
logic [31:0] pair_mm_wdata;
logic [0:0] pair_mm_wid;
logic pair_mm_wlast;
logic pair_mm_wready;
logic [3:0] pair_mm_wstrb;
logic pair_mm_wvalid;
logic [4:0] pair_ctl_araddr;
logic pair_ctl_arready;
logic pair_ctl_arvalid;
logic [4:0] pair_ctl_awaddr;
logic pair_ctl_awready;
logic pair_ctl_awvalid;
logic pair_ctl_bready;
logic [1:0] pair_ctl_bresp;
logic pair_ctl_bvalid;
logic [31:0] pair_ctl_rdata;
logic pair_ctl_rready;
logic [1:0] pair_ctl_rresp;
logic pair_ctl_rvalid;
logic [31:0] pair_ctl_wdata;
logic pair_ctl_wready;
logic [3:0] pair_ctl_wstrb;
logic pair_ctl_wvalid;
logic [3:0] range_ctl_araddr;
logic range_ctl_arready;
logic range_ctl_arvalid;
logic [3:0] range_ctl_awaddr;
logic range_ctl_awready;
logic range_ctl_awvalid;
logic range_ctl_bready;
logic [1:0] range_ctl_bresp;
logic range_ctl_bvalid;
logic [31:0] range_ctl_rdata;
logic range_ctl_rready;
logic [1:0] range_ctl_rresp;
logic range_ctl_rvalid;
logic [31:0] range_ctl_wdata;
logic range_ctl_wready;
logic [3:0] range_ctl_wstrb;
logic range_ctl_wvalid;
logic [3:0] sink_ctl_araddr;
logic sink_ctl_arready;
logic sink_ctl_arvalid;
logic [3:0] sink_ctl_awaddr;
logic sink_ctl_awready;
logic sink_ctl_awvalid;
logic sink_ctl_bready;
logic [1:0] sink_ctl_bresp;
logic sink_ctl_bvalid;
logic [31:0] sink_ctl_rdata;
logic sink_ctl_rready;
logic [1:0] sink_ctl_rresp;
logic sink_ctl_rvalid;
logic [31:0] sink_ctl_wdata;
logic sink_ctl_wready;
logic [3:0] sink_ctl_wstrb;
logic sink_ctl_wvalid;
logic aclk;
logic aresetn;
logic angle_irq;
logic mem_irq;
logic pair_irq;
logic range_irq;
logic sink_irq;

// --- DUT wrapper instance ---
integration_platform_wrapper DUT (
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_araddr                    (angle_mm_araddr),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arburst                   (angle_mm_arburst),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arcache                   (angle_mm_arcache),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arid                      (angle_mm_arid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arlen                     (angle_mm_arlen),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arlock                    (angle_mm_arlock),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arprot                    (angle_mm_arprot),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arqos                     (angle_mm_arqos),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arready                   (angle_mm_arready),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arregion                  (angle_mm_arregion),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arsize                    (angle_mm_arsize),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_arvalid                   (angle_mm_arvalid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awaddr                    (angle_mm_awaddr),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awburst                   (angle_mm_awburst),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awcache                   (angle_mm_awcache),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awid                      (angle_mm_awid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awlen                     (angle_mm_awlen),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awlock                    (angle_mm_awlock),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awprot                    (angle_mm_awprot),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awqos                     (angle_mm_awqos),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awready                   (angle_mm_awready),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awregion                  (angle_mm_awregion),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awsize                    (angle_mm_awsize),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_awvalid                   (angle_mm_awvalid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_bid                       (angle_mm_bid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_bready                    (angle_mm_bready),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_bresp                     (angle_mm_bresp),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_bvalid                    (angle_mm_bvalid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rdata                     (angle_mm_rdata),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rid                       (angle_mm_rid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rlast                     (angle_mm_rlast),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rready                    (angle_mm_rready),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rresp                     (angle_mm_rresp),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_rvalid                    (angle_mm_rvalid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wdata                     (angle_mm_wdata),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wid                       (angle_mm_wid),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wlast                     (angle_mm_wlast),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wready                    (angle_mm_wready),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wstrb                     (angle_mm_wstrb),
  .ANGLE_FFT_KERNEL_1_M_AXI_GMEM_wvalid                    (angle_mm_wvalid),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_araddr                 (angle_ctl_araddr),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_arready                (angle_ctl_arready),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_arvalid                (angle_ctl_arvalid),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_awaddr                 (angle_ctl_awaddr),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_awready                (angle_ctl_awready),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_awvalid                (angle_ctl_awvalid),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_bready                 (angle_ctl_bready),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_bresp                  (angle_ctl_bresp),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_bvalid                 (angle_ctl_bvalid),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_rdata                  (angle_ctl_rdata),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_rready                 (angle_ctl_rready),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_rresp                  (angle_ctl_rresp),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_rvalid                 (angle_ctl_rvalid),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_wdata                  (angle_ctl_wdata),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_wready                 (angle_ctl_wready),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_wstrb                  (angle_ctl_wstrb),
  .ANGLE_FFT_KERNEL_1_S_AXI_CONTROL_wvalid                 (angle_ctl_wvalid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_araddr                (mem_mm_araddr),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arburst               (mem_mm_arburst),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arcache               (mem_mm_arcache),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arid                  (mem_mm_arid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arlen                 (mem_mm_arlen),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arlock                (mem_mm_arlock),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arprot                (mem_mm_arprot),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arqos                 (mem_mm_arqos),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arready               (mem_mm_arready),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arregion              (mem_mm_arregion),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arsize                (mem_mm_arsize),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_arvalid               (mem_mm_arvalid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awaddr                (mem_mm_awaddr),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awburst               (mem_mm_awburst),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awcache               (mem_mm_awcache),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awid                  (mem_mm_awid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awlen                 (mem_mm_awlen),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awlock                (mem_mm_awlock),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awprot                (mem_mm_awprot),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awqos                 (mem_mm_awqos),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awready               (mem_mm_awready),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awregion              (mem_mm_awregion),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awsize                (mem_mm_awsize),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_awvalid               (mem_mm_awvalid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_bid                   (mem_mm_bid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_bready                (mem_mm_bready),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_bresp                 (mem_mm_bresp),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_bvalid                (mem_mm_bvalid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rdata                 (mem_mm_rdata),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rid                   (mem_mm_rid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rlast                 (mem_mm_rlast),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rready                (mem_mm_rready),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rresp                 (mem_mm_rresp),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_rvalid                (mem_mm_rvalid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wdata                 (mem_mm_wdata),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wid                   (mem_mm_wid),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wlast                 (mem_mm_wlast),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wready                (mem_mm_wready),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wstrb                 (mem_mm_wstrb),
  .MEM_TO_STREAM_KERNEL_1_M_AXI_GMEM_wvalid                (mem_mm_wvalid),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_araddr             (mem_ctl_araddr),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_arready            (mem_ctl_arready),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_arvalid            (mem_ctl_arvalid),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_awaddr             (mem_ctl_awaddr),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_awready            (mem_ctl_awready),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_awvalid            (mem_ctl_awvalid),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_bready             (mem_ctl_bready),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_bresp              (mem_ctl_bresp),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_bvalid             (mem_ctl_bvalid),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_rdata              (mem_ctl_rdata),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_rready             (mem_ctl_rready),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_rresp              (mem_ctl_rresp),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_rvalid             (mem_ctl_rvalid),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_wdata              (mem_ctl_wdata),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_wready             (mem_ctl_wready),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_wstrb              (mem_ctl_wstrb),
  .MEM_TO_STREAM_KERNEL_1_S_AXI_CONTROL_wvalid             (mem_ctl_wvalid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_araddr               (pair_mm_araddr),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arburst              (pair_mm_arburst),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arcache              (pair_mm_arcache),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arid                 (pair_mm_arid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arlen                (pair_mm_arlen),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arlock               (pair_mm_arlock),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arprot               (pair_mm_arprot),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arqos                (pair_mm_arqos),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arready              (pair_mm_arready),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arregion             (pair_mm_arregion),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arsize               (pair_mm_arsize),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_arvalid              (pair_mm_arvalid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awaddr               (pair_mm_awaddr),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awburst              (pair_mm_awburst),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awcache              (pair_mm_awcache),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awid                 (pair_mm_awid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awlen                (pair_mm_awlen),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awlock               (pair_mm_awlock),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awprot               (pair_mm_awprot),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awqos                (pair_mm_awqos),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awready              (pair_mm_awready),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awregion             (pair_mm_awregion),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awsize               (pair_mm_awsize),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_awvalid              (pair_mm_awvalid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_bid                  (pair_mm_bid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_bready               (pair_mm_bready),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_bresp                (pair_mm_bresp),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_bvalid               (pair_mm_bvalid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rdata                (pair_mm_rdata),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rid                  (pair_mm_rid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rlast                (pair_mm_rlast),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rready               (pair_mm_rready),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rresp                (pair_mm_rresp),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_rvalid               (pair_mm_rvalid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wdata                (pair_mm_wdata),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wid                  (pair_mm_wid),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wlast                (pair_mm_wlast),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wready               (pair_mm_wready),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wstrb                (pair_mm_wstrb),
  .PAIR_PROCESSOR_KERNEL_1_M_AXI_GMEM_wvalid               (pair_mm_wvalid),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_araddr            (pair_ctl_araddr),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_arready           (pair_ctl_arready),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_arvalid           (pair_ctl_arvalid),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_awaddr            (pair_ctl_awaddr),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_awready           (pair_ctl_awready),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_awvalid           (pair_ctl_awvalid),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_bready            (pair_ctl_bready),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_bresp             (pair_ctl_bresp),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_bvalid            (pair_ctl_bvalid),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_rdata             (pair_ctl_rdata),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_rready            (pair_ctl_rready),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_rresp             (pair_ctl_rresp),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_rvalid            (pair_ctl_rvalid),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_wdata             (pair_ctl_wdata),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_wready            (pair_ctl_wready),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_wstrb             (pair_ctl_wstrb),
  .PAIR_PROCESSOR_KERNEL_1_S_AXI_CONTROL_wvalid            (pair_ctl_wvalid),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_araddr                 (range_ctl_araddr),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_arready                (range_ctl_arready),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_arvalid                (range_ctl_arvalid),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_awaddr                 (range_ctl_awaddr),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_awready                (range_ctl_awready),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_awvalid                (range_ctl_awvalid),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_bready                 (range_ctl_bready),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_bresp                  (range_ctl_bresp),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_bvalid                 (range_ctl_bvalid),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_rdata                  (range_ctl_rdata),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_rready                 (range_ctl_rready),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_rresp                  (range_ctl_rresp),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_rvalid                 (range_ctl_rvalid),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_wdata                  (range_ctl_wdata),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_wready                 (range_ctl_wready),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_wstrb                  (range_ctl_wstrb),
  .RANGE_FFT_KERNEL_1_S_AXI_CONTROL_wvalid                 (range_ctl_wvalid),
  .SINK_KERNEL_1_S_AXI_CONTROL_araddr                      (sink_ctl_araddr),
  .SINK_KERNEL_1_S_AXI_CONTROL_arready                     (sink_ctl_arready),
  .SINK_KERNEL_1_S_AXI_CONTROL_arvalid                     (sink_ctl_arvalid),
  .SINK_KERNEL_1_S_AXI_CONTROL_awaddr                      (sink_ctl_awaddr),
  .SINK_KERNEL_1_S_AXI_CONTROL_awready                     (sink_ctl_awready),
  .SINK_KERNEL_1_S_AXI_CONTROL_awvalid                     (sink_ctl_awvalid),
  .SINK_KERNEL_1_S_AXI_CONTROL_bready                      (sink_ctl_bready),
  .SINK_KERNEL_1_S_AXI_CONTROL_bresp                       (sink_ctl_bresp),
  .SINK_KERNEL_1_S_AXI_CONTROL_bvalid                      (sink_ctl_bvalid),
  .SINK_KERNEL_1_S_AXI_CONTROL_rdata                       (sink_ctl_rdata),
  .SINK_KERNEL_1_S_AXI_CONTROL_rready                      (sink_ctl_rready),
  .SINK_KERNEL_1_S_AXI_CONTROL_rresp                       (sink_ctl_rresp),
  .SINK_KERNEL_1_S_AXI_CONTROL_rvalid                      (sink_ctl_rvalid),
  .SINK_KERNEL_1_S_AXI_CONTROL_wdata                       (sink_ctl_wdata),
  .SINK_KERNEL_1_S_AXI_CONTROL_wready                      (sink_ctl_wready),
  .SINK_KERNEL_1_S_AXI_CONTROL_wstrb                       (sink_ctl_wstrb),
  .SINK_KERNEL_1_S_AXI_CONTROL_wvalid                      (sink_ctl_wvalid),
  .pl_300mhz_aclk                                          (aclk),
  .pl_300mhz_aresetn                                       (aresetn),
  .angle_fft_kernel_1_interrupt                            (angle_irq),
  .mem_to_stream_kernel_1_interrupt                        (mem_irq),
  .pair_processor_kernel_1_interrupt                       (pair_irq),
  .range_fft_kernel_1_interrupt                            (range_irq),
  .sink_kernel_1_interrupt                                 (sink_irq)
);

  // -------------------------------------------------------------------------
  // AXI-Lite master: single outstanding command/response interface
  // -------------------------------------------------------------------------
  axi_lite_master #(
    .ADDR_WIDTH(32),
    .DATA_WIDTH(32)
  ) u_lite_master (
    .aclk        (aclk),
    .aresetn     (aresetn),
    .cmd_valid   (cmd_valid),
    .cmd_write   (cmd_write),
    .cmd_addr    (cmd_addr),
    .cmd_wdata   (cmd_wdata),
    .cmd_ready   (cmd_ready),
    .resp_valid  (resp_valid),
    .resp_rdata  (resp_rdata),
    .resp_resp   (resp_resp),
    .m_axi_awaddr  (lite_awaddr),
    .m_axi_awvalid (lite_awvalid),
    .m_axi_awready (lite_awready),
    .m_axi_wdata   (lite_wdata),
    .m_axi_wstrb   (lite_wstrb),
    .m_axi_wvalid  (lite_wvalid),
    .m_axi_wready  (lite_wready),
    .m_axi_bresp   (lite_bresp),
    .m_axi_bvalid  (lite_bvalid),
    .m_axi_bready  (lite_bready),
    .m_axi_araddr  (lite_araddr),
    .m_axi_arvalid (lite_arvalid),
    .m_axi_arready (lite_arready),
    .m_axi_rdata   (lite_rdata),
    .m_axi_rresp   (lite_rresp),
    .m_axi_rvalid  (lite_rvalid),
    .m_axi_rready  (lite_rready)
  );

  // -------------------------------------------------------------------------
  // AXI-Lite address decode and response mux for the five HLS controls
  // -------------------------------------------------------------------------
  wire sel_angle_w = (lite_awaddr[31:16] == BASE_ANGLE[31:16]);
  wire sel_mem_w   = (lite_awaddr[31:16] == BASE_MEM[31:16]);
  wire sel_pair_w  = (lite_awaddr[31:16] == BASE_PAIR[31:16]);
  wire sel_range_w = (lite_awaddr[31:16] == BASE_RANGE[31:16]);
  wire sel_sink_w  = (lite_awaddr[31:16] == BASE_SINK[31:16]);

  wire sel_angle_r = (lite_araddr[31:16] == BASE_ANGLE[31:16]);
  wire sel_mem_r   = (lite_araddr[31:16] == BASE_MEM[31:16]);
  wire sel_pair_r  = (lite_araddr[31:16] == BASE_PAIR[31:16]);
  wire sel_range_r = (lite_araddr[31:16] == BASE_RANGE[31:16]);
  wire sel_sink_r  = (lite_araddr[31:16] == BASE_SINK[31:16]);

  // angle_fft (5-bit address)
  assign angle_ctl_awaddr  = lite_awaddr[4:0];
  assign angle_ctl_wdata   = lite_wdata;
  assign angle_ctl_wstrb   = lite_wstrb;
  assign angle_ctl_awvalid = lite_awvalid && sel_angle_w;
  assign angle_ctl_wvalid  = lite_wvalid  && sel_angle_w;
  assign angle_ctl_bready  = lite_bready  && sel_angle_w;
  assign angle_ctl_araddr  = lite_araddr[4:0];
  assign angle_ctl_arvalid = lite_arvalid && sel_angle_r;
  assign angle_ctl_rready  = lite_rready  && sel_angle_r;

  // mem_to_stream (5-bit address)
  assign mem_ctl_awaddr  = lite_awaddr[4:0];
  assign mem_ctl_wdata   = lite_wdata;
  assign mem_ctl_wstrb   = lite_wstrb;
  assign mem_ctl_awvalid = lite_awvalid && sel_mem_w;
  assign mem_ctl_wvalid  = lite_wvalid  && sel_mem_w;
  assign mem_ctl_bready  = lite_bready  && sel_mem_w;
  assign mem_ctl_araddr  = lite_araddr[4:0];
  assign mem_ctl_arvalid = lite_arvalid && sel_mem_r;
  assign mem_ctl_rready  = lite_rready  && sel_mem_r;

  // pair_processor (5-bit address)
  assign pair_ctl_awaddr  = lite_awaddr[4:0];
  assign pair_ctl_wdata   = lite_wdata;
  assign pair_ctl_wstrb   = lite_wstrb;
  assign pair_ctl_awvalid = lite_awvalid && sel_pair_w;
  assign pair_ctl_wvalid  = lite_wvalid  && sel_pair_w;
  assign pair_ctl_bready  = lite_bready  && sel_pair_w;
  assign pair_ctl_araddr  = lite_araddr[4:0];
  assign pair_ctl_arvalid = lite_arvalid && sel_pair_r;
  assign pair_ctl_rready  = lite_rready  && sel_pair_r;

  // range_fft (4-bit address)
  assign range_ctl_awaddr  = lite_awaddr[3:0];
  assign range_ctl_wdata   = lite_wdata;
  assign range_ctl_wstrb   = lite_wstrb;
  assign range_ctl_awvalid = lite_awvalid && sel_range_w;
  assign range_ctl_wvalid  = lite_wvalid  && sel_range_w;
  assign range_ctl_bready  = lite_bready  && sel_range_w;
  assign range_ctl_araddr  = lite_araddr[3:0];
  assign range_ctl_arvalid = lite_arvalid && sel_range_r;
  assign range_ctl_rready  = lite_rready  && sel_range_r;

  // sink (4-bit address)
  assign sink_ctl_awaddr  = lite_awaddr[3:0];
  assign sink_ctl_wdata   = lite_wdata;
  assign sink_ctl_wstrb   = lite_wstrb;
  assign sink_ctl_awvalid = lite_awvalid && sel_sink_w;
  assign sink_ctl_wvalid  = lite_wvalid  && sel_sink_w;
  assign sink_ctl_bready  = lite_bready  && sel_sink_w;
  assign sink_ctl_araddr  = lite_araddr[3:0];
  assign sink_ctl_arvalid = lite_arvalid && sel_sink_r;
  assign sink_ctl_rready  = lite_rready  && sel_sink_r;

  always_comb begin
    lite_awready = 1'b0;
    lite_wready  = 1'b0;
    lite_bresp   = 2'b00;
    lite_bvalid  = 1'b0;
    case (lite_awaddr[31:16])
      16'h44A1: begin
        lite_awready = angle_ctl_awready;
        lite_wready  = angle_ctl_wready;
        lite_bresp   = angle_ctl_bresp;
        lite_bvalid  = angle_ctl_bvalid;
      end
      16'h44A2: begin
        lite_awready = mem_ctl_awready;
        lite_wready  = mem_ctl_wready;
        lite_bresp   = mem_ctl_bresp;
        lite_bvalid  = mem_ctl_bvalid;
      end
      16'h44A3: begin
        lite_awready = pair_ctl_awready;
        lite_wready  = pair_ctl_wready;
        lite_bresp   = pair_ctl_bresp;
        lite_bvalid  = pair_ctl_bvalid;
      end
      16'h44A4: begin
        lite_awready = range_ctl_awready;
        lite_wready  = range_ctl_wready;
        lite_bresp   = range_ctl_bresp;
        lite_bvalid  = range_ctl_bvalid;
      end
      16'h44A5: begin
        lite_awready = sink_ctl_awready;
        lite_wready  = sink_ctl_wready;
        lite_bresp   = sink_ctl_bresp;
        lite_bvalid  = sink_ctl_bvalid;
      end
      default: begin
      end
    endcase
  end

  always_comb begin
    lite_arready = 1'b0;
    lite_rdata   = 32'd0;
    lite_rresp   = 2'b00;
    lite_rvalid  = 1'b0;
    case (lite_araddr[31:16])
      16'h44A1: begin
        lite_arready = angle_ctl_arready;
        lite_rdata   = angle_ctl_rdata;
        lite_rresp   = angle_ctl_rresp;
        lite_rvalid  = angle_ctl_rvalid;
      end
      16'h44A2: begin
        lite_arready = mem_ctl_arready;
        lite_rdata   = mem_ctl_rdata;
        lite_rresp   = mem_ctl_rresp;
        lite_rvalid  = mem_ctl_rvalid;
      end
      16'h44A3: begin
        lite_arready = pair_ctl_arready;
        lite_rdata   = pair_ctl_rdata;
        lite_rresp   = pair_ctl_rresp;
        lite_rvalid  = pair_ctl_rvalid;
      end
      16'h44A4: begin
        lite_arready = range_ctl_arready;
        lite_rdata   = range_ctl_rdata;
        lite_rresp   = range_ctl_rresp;
        lite_rvalid  = range_ctl_rvalid;
      end
      16'h44A5: begin
        lite_arready = sink_ctl_arready;
        lite_rdata   = sink_ctl_rdata;
        lite_rresp   = sink_ctl_rresp;
        lite_rvalid  = sink_ctl_rvalid;
      end
      default: begin
      end
    endcase
  end

  // -------------------------------------------------------------------------
  // AXI-MM memory models
  //   mem_to_stream  : 32-bit read-only  (input frame, 786432 words)
  //   pair_processor : 32-bit write-only (output buffer, up to 4097 words)
  //   angle_fft      : 512-bit write-only (output buffer, 540672 words)
  // -------------------------------------------------------------------------
  axi_mm_read_slave #(
    .ADDR_WIDTH(64),
    .DATA_WIDTH(32),
    .DEPTH(MEM_TOTAL_WORDS),
    .BASE_ADDR(BASE_MM)
  ) u_mem_read (
    .aclk     (aclk),
    .aresetn  (aresetn),
    .araddr   (mem_mm_araddr),
    .arburst  (mem_mm_arburst),
    .arid     (mem_mm_arid),
    .arlen    (mem_mm_arlen),
    .arsize   (mem_mm_arsize),
    .arvalid  (mem_mm_arvalid),
    .arready  (mem_mm_arready),
    .rdata    (mem_mm_rdata),
    .rid      (mem_mm_rid),
    .rlast    (mem_mm_rlast),
    .rready   (mem_mm_rready),
    .rresp    (mem_mm_rresp),
    .rvalid   (mem_mm_rvalid),
    .rd_beats (mem_rd_beats)
  );

  axi_mm_write_slave #(
    .ADDR_WIDTH(64),
    .DATA_WIDTH(32),
    .DEPTH(PAIR_MEM_DEPTH),
    .BASE_ADDR(BASE_MM)
  ) u_pair_write (
    .aclk     (aclk),
    .aresetn  (aresetn),
    .awaddr   (pair_mm_awaddr),
    .awburst  (pair_mm_awburst),
    .awid     (pair_mm_awid),
    .awlen    (pair_mm_awlen),
    .awsize   (pair_mm_awsize),
    .awvalid  (pair_mm_awvalid),
    .awready  (pair_mm_awready),
    .wdata    (pair_mm_wdata),
    .wstrb    (pair_mm_wstrb),
    .wlast    (pair_mm_wlast),
    .wvalid   (pair_mm_wvalid),
    .wready   (pair_mm_wready),
    .bid      (pair_mm_bid),
    .bresp    (pair_mm_bresp),
    .bvalid   (pair_mm_bvalid),
    .bready   (pair_mm_bready),
    .wr_beats (pair_wr_beats)
  );

  axi_mm_write_slave #(
    .ADDR_WIDTH(64),
    .DATA_WIDTH(512),
    .DEPTH(ANGLE_MEM_DEPTH),
    .BASE_ADDR(BASE_MM)
  ) u_angle_write (
    .aclk     (aclk),
    .aresetn  (aresetn),
    .awaddr   (angle_mm_awaddr),
    .awburst  (angle_mm_awburst),
    .awid     (angle_mm_awid),
    .awlen    (angle_mm_awlen),
    .awsize   (angle_mm_awsize),
    .awvalid  (angle_mm_awvalid),
    .awready  (angle_mm_awready),
    .wdata    (angle_mm_wdata),
    .wstrb    (angle_mm_wstrb),
    .wlast    (angle_mm_wlast),
    .wvalid   (angle_mm_wvalid),
    .wready   (angle_mm_wready),
    .bid      (angle_mm_bid),
    .bresp    (angle_mm_bresp),
    .bvalid   (angle_mm_bvalid),
    .bready   (angle_mm_bready),
    .wr_beats (angle_wr_beats)
  );

  // Unused write channel on the read-only mem_to_stream AXI-MM master
  assign mem_mm_awready = 1'b0;
  assign mem_mm_wready  = 1'b0;
  assign mem_mm_bid     = 1'b0;
  assign mem_mm_bresp   = 2'b00;
  assign mem_mm_bvalid  = 1'b0;

  // Unused read channel on the write-only pair_processor AXI-MM master
  assign pair_mm_arready = 1'b0;
  assign pair_mm_rid     = 1'b0;
  assign pair_mm_rlast   = 1'b0;
  assign pair_mm_rresp   = 2'b00;
  assign pair_mm_rvalid  = 1'b0;

  // Unused read channel on the write-only angle_fft AXI-MM master
  assign angle_mm_arready = 1'b0;
  assign angle_mm_rid     = 1'b0;
  assign angle_mm_rlast   = 1'b0;
  assign angle_mm_rresp   = 2'b00;
  assign angle_mm_rvalid  = 1'b0;

  // -------------------------------------------------------------------------
  // Cycle counter and interrupt timestamps
  // -------------------------------------------------------------------------
  assign irq_now = {mem_irq, pair_irq, angle_irq, range_irq, sink_irq};

  always @(posedge aclk) begin
    if (!aresetn)
      cycle_count <= 64'd0;
    else
      cycle_count <= cycle_count + 64'd1;
  end

  always @(posedge aclk) begin
    if (!aresetn) begin
      irq_prev <= 5'b00000;
      for (int k = 0; k < 5; k = k + 1) begin
        irq_done_cycle[k] <= 64'd0;
        irq_done_seen[k]  <= 1'b0;
      end
    end else begin
      irq_prev <= irq_now;
      for (int k = 0; k < 5; k = k + 1) begin
        if (irq_now[k] && !irq_prev[k]) begin
          irq_done_cycle[k] <= cycle_count;
          irq_done_seen[k]  <= 1'b1;
          $display("[TB] IRQ rise: %s at cycle %0d", kernel_name(k), cycle_count);
        end
      end
    end
  end

  // -------------------------------------------------------------------------
  // Helper functions/tasks
  // -------------------------------------------------------------------------
  function automatic string kernel_name(input int k);
    begin
      case (k)
        K_SINK:  kernel_name = "sink";
        K_RANGE: kernel_name = "range_fft";
        K_ANGLE: kernel_name = "angle_fft";
        K_PAIR:  kernel_name = "pair_processor";
        K_MEM:   kernel_name = "mem_to_stream";
        default: kernel_name = "unknown";
      endcase
    end
  endfunction

  task automatic parse_plusargs;
    begin
      full_mode = 1'b0;
      input_hex = "data/mem_input.hex";
      out_dir   = ".";
      max_cycles = 64'd5000000;

      if ($test$plusargs("FULL") || $test$plusargs("+FULL"))
        full_mode = 1'b1;

      if (!$value$plusargs("COSIM_INPUT_HEX=%s", input_hex)) begin
        if (!$value$plusargs("+COSIM_INPUT_HEX=%s", input_hex))
          input_hex = "data/mem_input.hex";
      end
      if (!$value$plusargs("COSIM_MAX_CYCLES=%d", max_cycles)) begin
        if (!$value$plusargs("+COSIM_MAX_CYCLES=%d", max_cycles))
          max_cycles = 64'd5000000;
      end
      if (!$value$plusargs("COSIM_OUT_DIR=%s", out_dir)) begin
        if (!$value$plusargs("+COSIM_OUT_DIR=%s", out_dir))
          out_dir = ".";
      end

      $display("[TB] Mode: %s", full_mode ? "FULL" : "SMOKE");
      if (full_mode) begin
        $display("[TB] input_hex=%s", input_hex);
        $display("[TB] out_dir=%s", out_dir);
        $display("[TB] max_cycles=%0d", max_cycles);
      end
    end
  endtask

  task automatic expect_eq32(input string what, input logic [31:0] got, input logic [31:0] expected);
    begin
      if (got !== expected) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] %s: got 0x%08x expected 0x%08x", what, got, expected);
      end
    end
  endtask

  task automatic lite_write(input logic [31:0] addr, input logic [31:0] data);
    int unsigned guard;
    begin
      @(negedge aclk);
      cmd_write = 1'b1;
      cmd_addr  = addr;
      cmd_wdata = data;
      cmd_valid = 1'b1;

      guard = 0;
      @(posedge aclk);
      while (!cmd_ready) begin
        guard = guard + 1;
        if (guard > AXI_LITE_TIMEOUT_CYCLES) begin
          $display("[TB][FATAL] AXI-Lite write command timeout addr=0x%08x data=0x%08x", addr, data);
          $fatal(1, "AXI-Lite write command timeout");
        end
        @(posedge aclk);
      end
      @(negedge aclk);
      cmd_valid = 1'b0;

      guard = 0;
      while (!resp_valid) begin
        guard = guard + 1;
        if (guard > AXI_LITE_TIMEOUT_CYCLES) begin
          $display("[TB][FATAL] AXI-Lite write response timeout addr=0x%08x data=0x%08x", addr, data);
          $fatal(1, "AXI-Lite write response timeout");
        end
        @(negedge aclk);
      end
      if (resp_resp !== 2'b00) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] AXI-Lite write SLVERR addr=0x%08x bresp=%b", addr, resp_resp);
      end
    end
  endtask

  task automatic lite_read(input logic [31:0] addr, output logic [31:0] data);
    int unsigned guard;
    begin
      @(negedge aclk);
      cmd_write = 1'b0;
      cmd_addr  = addr;
      cmd_wdata = 32'd0;
      cmd_valid = 1'b1;

      guard = 0;
      @(posedge aclk);
      while (!cmd_ready) begin
        guard = guard + 1;
        if (guard > AXI_LITE_TIMEOUT_CYCLES) begin
          $display("[TB][FATAL] AXI-Lite read command timeout addr=0x%08x", addr);
          $fatal(1, "AXI-Lite read command timeout");
        end
        @(posedge aclk);
      end
      @(negedge aclk);
      cmd_valid = 1'b0;

      guard = 0;
      while (!resp_valid) begin
        guard = guard + 1;
        if (guard > AXI_LITE_TIMEOUT_CYCLES) begin
          $display("[TB][FATAL] AXI-Lite read response timeout addr=0x%08x", addr);
          $fatal(1, "AXI-Lite read response timeout");
        end
        @(negedge aclk);
      end
      data = resp_rdata;
      if (resp_resp !== 2'b00) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] AXI-Lite read SLVERR addr=0x%08x rresp=%b", addr, resp_resp);
      end
    end
  endtask

  task automatic check_kernel_lite(input string name, input logic [31:0] base);
    logic [31:0] rd;
    begin
      lite_read(base + ADDR_CTRL, rd);
      if (rd[2] !== 1'b1) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] %s CTRL idle bit not set: ctrl=0x%08x", name, rd);
      end
      if (rd[1] !== 1'b0) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] %s CTRL done bit unexpectedly set: ctrl=0x%08x", name, rd);
      end
      if (rd[0] !== 1'b0) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] %s CTRL start bit unexpectedly set: ctrl=0x%08x", name, rd);
      end

      lite_write(base + ADDR_GIER, 32'h1);
      lite_read(base + ADDR_GIER, rd);
      expect_eq32($sformatf("%s GIER=1 readback", name), rd & 32'h1, 32'h1);
      lite_write(base + ADDR_GIER, 32'h0);
      lite_read(base + ADDR_GIER, rd);
      expect_eq32($sformatf("%s GIER=0 readback", name), rd & 32'h1, 32'h0);

      lite_write(base + ADDR_IER, 32'h3);
      lite_read(base + ADDR_IER, rd);
      expect_eq32($sformatf("%s IP_IER=3 readback", name), rd & 32'h3, 32'h3);
      lite_write(base + ADDR_IER, 32'h0);
      lite_read(base + ADDR_IER, rd);
      expect_eq32($sformatf("%s IP_IER=0 readback", name), rd & 32'h3, 32'h0);
    end
  endtask

  task automatic program_mm_base(input string name, input logic [31:0] base);
    logic [31:0] rd;
    begin
      lite_write(base + ADDR_MM_1, MM_BASE_LO);
      lite_write(base + ADDR_MM_2, MM_BASE_HI);
      lite_read(base + ADDR_MM_1, rd);
      expect_eq32($sformatf("%s mm_1 base", name), rd, MM_BASE_LO);
      lite_read(base + ADDR_MM_2, rd);
      expect_eq32($sformatf("%s mm_2 base", name), rd, MM_BASE_HI);
    end
  endtask

  task automatic enable_interrupts(input string name, input logic [31:0] base);
    logic [31:0] rd;
    begin
      lite_write(base + ADDR_GIER, 32'h1);
      lite_write(base + ADDR_IER, 32'h1);
      lite_read(base + ADDR_GIER, rd);
      expect_eq32($sformatf("%s GIER enabled", name), rd & 32'h1, 32'h1);
      lite_read(base + ADDR_IER, rd);
      expect_eq32($sformatf("%s IER done enabled", name), rd & 32'h1, 32'h1);
    end
  endtask

  task automatic run_smoke;
    logic [31:0] rd;
    begin
      $display("[TB] Running AXI-Lite smoke checks...");
      check_kernel_lite("angle_fft", BASE_ANGLE);
      check_kernel_lite("mem_to_stream", BASE_MEM);
      check_kernel_lite("pair_processor", BASE_PAIR);
      check_kernel_lite("range_fft", BASE_RANGE);
      check_kernel_lite("sink", BASE_SINK);

      // Cross-talk check: distinct values on all MM pointer registers at once.
      lite_write(BASE_ANGLE + ADDR_MM_1, 32'h1111_0001);
      lite_write(BASE_ANGLE + ADDR_MM_2, 32'hAAAA_0001);
      lite_write(BASE_MEM   + ADDR_MM_1, 32'h2222_0002);
      lite_write(BASE_MEM   + ADDR_MM_2, 32'hBBBB_0002);
      lite_write(BASE_PAIR  + ADDR_MM_1, 32'h3333_0003);
      lite_write(BASE_PAIR  + ADDR_MM_2, 32'hCCCC_0003);

      lite_read(BASE_ANGLE + ADDR_MM_1, rd);
      expect_eq32("angle_fft mm_1 pattern", rd, 32'h1111_0001);
      lite_read(BASE_ANGLE + ADDR_MM_2, rd);
      expect_eq32("angle_fft mm_2 pattern", rd, 32'hAAAA_0001);
      lite_read(BASE_MEM + ADDR_MM_1, rd);
      expect_eq32("mem_to_stream mm_1 pattern", rd, 32'h2222_0002);
      lite_read(BASE_MEM + ADDR_MM_2, rd);
      expect_eq32("mem_to_stream mm_2 pattern", rd, 32'hBBBB_0002);
      lite_read(BASE_PAIR + ADDR_MM_1, rd);
      expect_eq32("pair_processor mm_1 pattern", rd, 32'h3333_0003);
      lite_read(BASE_PAIR + ADDR_MM_2, rd);
      expect_eq32("pair_processor mm_2 pattern", rd, 32'hCCCC_0003);

      // Leave the data base address programmed for any later full run.
      program_mm_base("angle_fft", BASE_ANGLE);
      program_mm_base("mem_to_stream", BASE_MEM);
      program_mm_base("pair_processor", BASE_PAIR);

      if ({mem_irq, pair_irq, angle_irq, range_irq, sink_irq} !== 5'b00000) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] Unexpected IRQ state after smoke: mem=%b pair=%b angle=%b range=%b sink=%b",
                 mem_irq, pair_irq, angle_irq, range_irq, sink_irq);
      end

      $display("[TB] Smoke checks finished with %0d error(s)", error_count);
    end
  endtask

  task automatic wait_kernel_done(input int k, input logic [31:0] base, input longint unsigned deadline);
    logic [31:0] ctrl;
    bit done;
    begin
      done = 1'b0;
      while (!done) begin
        lite_read(base + ADDR_CTRL, ctrl);
        if (ctrl[1] === 1'b1) begin
          done = 1'b1;
          poll_done_cycle[k] = cycle_count;
          poll_done_seen[k]  = 1'b1;
          $display("[TB] Kernel %s CTRL done at cycle %0d (ctrl=0x%08x)", kernel_name(k), cycle_count, ctrl);
        end else if (cycle_count >= deadline) begin
          $display("[TB][FATAL] Timeout waiting for %s done after %0d cycles (ctrl=0x%08x)",
                   kernel_name(k), max_cycles, ctrl);
          $fatal(1, "kernel done timeout");
        end else begin
          repeat (POLL_INTERVAL_CYCLES) @(posedge aclk);
        end
      end
    end
  endtask

  task automatic dump_outputs;
    integer fd;
    string path;
    string kname;
    int unsigned pair_count;
    int unsigned pair_words;
    int unsigned unknown_count;
    logic [31:0] word;
    begin
      // PairProcessor: mm[0] = count, then 2 words per accepted pair
      path = $sformatf("%s/pair_out.hex", out_dir);
      if ((^u_pair_write.mem[0]) === 1'bx) begin
        error_count = error_count + 1;
        pair_count = 0;
        $display("[TB][ERROR] PairProcessor count word is unknown");
      end else begin
        pair_count = u_pair_write.mem[0];
      end
      if (pair_count > PAIR_MAX_PAIRS) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] PairProcessor count %0d exceeds max %0d", pair_count, PAIR_MAX_PAIRS);
        pair_count = PAIR_MAX_PAIRS;
      end
      pair_words = 1 + 2 * pair_count;
      fd = $fopen(path, "w");
      if (fd == 0) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] Cannot open %s for writing", path);
      end else begin
        unknown_count = 0;
        for (int i = 0; i < pair_words; i = i + 1) begin
          word = u_pair_write.mem[i];
          if ((^word) === 1'bx)
            unknown_count = unknown_count + 1;
          $fwrite(fd, "%08x\n", word);
        end
        $fclose(fd);
        if (unknown_count != 0) begin
          error_count = error_count + 1;
          $display("[TB][ERROR] pair_out.hex contains %0d unknown word(s)", unknown_count);
        end
        $display("[TB] Wrote %s (%0d words, count=%0d)", path, pair_words, pair_count);
      end

      // AngleFFT: buffer_up (262144) + buffer_down (262144) + mask_up (8192) + mask_down (8192)
      path = $sformatf("%s/angle_out.hex", out_dir);
      fd = $fopen(path, "w");
      if (fd == 0) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] Cannot open %s for writing", path);
      end else begin
        unknown_count = 0;
        for (int i = 0; i < ANGLE_OUT_WORDS; i = i + 1) begin
          word = u_angle_write.mem[i];
          if ((^word) === 1'bx)
            unknown_count = unknown_count + 1;
          $fwrite(fd, "%08x\n", word);
        end
        $fclose(fd);
        if (unknown_count != 0) begin
          error_count = error_count + 1;
          $display("[TB][ERROR] angle_out.hex contains %0d unknown word(s)", unknown_count);
        end
        $display("[TB] Wrote %s (%0d words)", path, ANGLE_OUT_WORDS);
      end
    end
  endtask

  task automatic write_timings;
    integer fd;
    string path;
    string kname;
    longint unsigned eff_done;
    longint unsigned max_done;
    longint unsigned elapsed;
    longint unsigned total_cycles;
    real elapsed_us;
    real total_us;
    begin
      path = $sformatf("%s/timings.txt", out_dir);
      fd = $fopen(path, "w");
      if (fd == 0) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] Cannot open %s for writing", path);
      end else begin
        $fwrite(fd, "# THUPPA integration_platform VSS co-simulation timing report\n");
        $fwrite(fd, "# Clock: nominal 300 MHz (testbench half-period 1667 ps, period 3334 ps)\n");
        $fwrite(fd, "# Cycle counts are functional-simulation latencies, not static timing closure.\n");
        $fwrite(fd, "# Done timestamps use the kernel IRQ rising edge when seen, else CTRL[1] poll time.\n");
        $fwrite(fd, "# Start timestamps are taken when the AXI-Lite start write returns.\n");
        $fwrite(fd, "# name             start_cycle  done_cycle  elapsed_cycles  elapsed_us\n");
        max_done = 64'd0;
        for (int k = 0; k < 5; k = k + 1) begin
          eff_done = irq_done_seen[k] ? irq_done_cycle[k] : poll_done_cycle[k];
          if (eff_done > max_done)
            max_done = eff_done;
          elapsed = eff_done - start_cycle[k];
          elapsed_us = elapsed / 300.0;
          kname = kernel_name(k);
          $fwrite(fd, "%-16s %12d %12d %14d %14.3f\n",
                  kname, start_cycle[k], eff_done, elapsed, elapsed_us);
        end
        total_cycles = max_done - frame_start_cycle;
        total_us = total_cycles / 300.0;
        $fwrite(fd, "\n# frame_start_cycle %0d\n", frame_start_cycle);
        $fwrite(fd, "# frame_all_done_cycle %0d\n", max_done);
        $fwrite(fd, "# frame_total_cycles %0d\n", total_cycles);
        $fwrite(fd, "# frame_total_us %0.3f\n", total_us);
        $fwrite(fd, "# mem_to_stream_rd_beats %0d\n", mem_rd_beats);
        $fwrite(fd, "# pair_processor_wr_beats %0d\n", pair_wr_beats);
        $fwrite(fd, "# angle_fft_wr_beats %0d\n", angle_wr_beats);
        $fclose(fd);
        $display("[TB] Wrote timing report: %s", path);
        $display("[TB] Frame cycles: %0d (%.3f us at 300 MHz)", total_cycles, total_us);
      end
    end
  endtask

  task automatic run_full;
    integer fd;
    longint unsigned deadline;
    begin
      $display("[TB] FULL mode: loading input hex %s", input_hex);
      fd = $fopen(input_hex, "r");
      if (fd == 0) begin
        $display("[TB][FATAL] Cannot open input hex: %s", input_hex);
        $fatal(1, "input hex missing");
      end
      $fclose(fd);

      $readmemh(input_hex, u_mem_read.mem);
      if (((^u_mem_read.mem[0]) === 1'bx) ||
          ((^u_mem_read.mem[MEM_TOTAL_WORDS-1]) === 1'bx)) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] Input hex is missing/insufficient or has X in first/last word");
      end

      program_mm_base("angle_fft", BASE_ANGLE);
      program_mm_base("mem_to_stream", BASE_MEM);
      program_mm_base("pair_processor", BASE_PAIR);

      enable_interrupts("angle_fft", BASE_ANGLE);
      enable_interrupts("mem_to_stream", BASE_MEM);
      enable_interrupts("pair_processor", BASE_PAIR);
      enable_interrupts("range_fft", BASE_RANGE);
      enable_interrupts("sink", BASE_SINK);

      $display("[TB] Starting kernels consumer-first: sink, range_fft, angle_fft, pair_processor, mem_to_stream");
      frame_start_cycle = cycle_count;

      lite_write(BASE_SINK + ADDR_CTRL, 32'h1);
      start_cycle[K_SINK] = cycle_count;

      lite_write(BASE_RANGE + ADDR_CTRL, 32'h1);
      start_cycle[K_RANGE] = cycle_count;

      lite_write(BASE_ANGLE + ADDR_CTRL, 32'h1);
      start_cycle[K_ANGLE] = cycle_count;

      lite_write(BASE_PAIR + ADDR_CTRL, 32'h1);
      start_cycle[K_PAIR] = cycle_count;

      lite_write(BASE_MEM + ADDR_CTRL, 32'h1);
      start_cycle[K_MEM] = cycle_count;

      deadline = frame_start_cycle + max_cycles;

      wait_kernel_done(K_SINK,  BASE_SINK,  deadline);
      wait_kernel_done(K_RANGE, BASE_RANGE, deadline);
      wait_kernel_done(K_ANGLE, BASE_ANGLE, deadline);
      wait_kernel_done(K_PAIR,  BASE_PAIR,  deadline);
      wait_kernel_done(K_MEM,   BASE_MEM,   deadline);

      // Allow the last IRQ output to settle after its CTRL-done read.
      repeat (10) @(posedge aclk);

      if (mem_rd_beats !== MEM_TOTAL_WORDS[31:0]) begin
        error_count = error_count + 1;
        $display("[TB][ERROR] mem_to_stream read %0d beats, expected %0d",
                 mem_rd_beats, MEM_TOTAL_WORDS);
      end

      dump_outputs();
      write_timings();

      // ap_ctrl_chain: pulse ap_continue (bit 4, self clearing) to release the kernels.
      lite_write(BASE_SINK  + ADDR_CTRL, 32'h10);
      lite_write(BASE_RANGE + ADDR_CTRL, 32'h10);
      lite_write(BASE_ANGLE + ADDR_CTRL, 32'h10);
      lite_write(BASE_PAIR  + ADDR_CTRL, 32'h10);
      lite_write(BASE_MEM   + ADDR_CTRL, 32'h10);

      $display("[TB] Full co-simulation finished at cycle %0d", cycle_count);
    end
  endtask

  // -------------------------------------------------------------------------
  // Clocks, reset, and main test sequence
  // -------------------------------------------------------------------------
  initial begin
    aclk = 1'b0;
    forever #1667 aclk = ~aclk; // ~300 MHz (3334 ps period; 1 ps timescale)
  end

  initial begin
    aresetn    = 1'b0;
    cmd_valid  = 1'b0;
    cmd_write  = 1'b0;
    cmd_addr   = 32'd0;
    cmd_wdata  = 32'd0;
    error_count = 0;
    full_mode   = 1'b0;
    input_hex   = "data/mem_input.hex";
    out_dir     = ".";
    max_cycles  = 64'd5000000;
    frame_start_cycle = 64'd0;
    for (int k = 0; k < 5; k = k + 1) begin
      start_cycle[k] = 64'd0;
      poll_done_cycle[k] = 64'd0;
      poll_done_seen[k] = 1'b0;
    end

    parse_plusargs();

    // Hold PL reset low for ~1 us before releasing; wait for idle state.
    repeat (300) @(posedge aclk);
    @(negedge aclk);
    aresetn = 1'b1;
    repeat (20) @(posedge aclk);

    run_smoke();
    if (error_count != 0) begin
      $display("[TB][FAIL] Smoke checks failed with %0d error(s)", error_count);
      $fatal(1, "smoke checks failed");
    end
    $display("[TB][PASS] Smoke checks passed");

    if (full_mode) begin
      run_full();
      if (error_count != 0) begin
        $display("[TB][FAIL] Full co-sim finished with %0d error(s)", error_count);
        $fatal(1, "full co-simulation failed");
      end
      $display("[TB][PASS] Full co-simulation completed");
    end else begin
      $display("[TB] Smoke mode complete; run with +FULL for full-frame co-simulation");
    end

    $finish;
  end

endmodule
