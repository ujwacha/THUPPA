`timescale 1ps / 1ps

// Single-outstanding AXI4-Lite master used by the VSS co-simulation testbench.
// The testbench issues one command at a time and waits for the response pulse.
module axi_lite_master #(
  parameter int ADDR_WIDTH = 32,
  parameter int DATA_WIDTH = 32
) (
  input  logic                    aclk,
  input  logic                    aresetn,

  // Simple command interface
  input  logic                    cmd_valid,
  input  logic                    cmd_write,
  input  logic [ADDR_WIDTH-1:0]   cmd_addr,
  input  logic [DATA_WIDTH-1:0]   cmd_wdata,
  output logic                    cmd_ready,
  output logic                    resp_valid,
  output logic [DATA_WIDTH-1:0]   resp_rdata,
  output logic [1:0]              resp_resp,

  // AXI4-Lite master interface (no AWPROT/ARPROT; HLS controls use HAS_PROT=0)
  output logic [ADDR_WIDTH-1:0]   m_axi_awaddr,
  output logic                    m_axi_awvalid,
  input  logic                    m_axi_awready,
  output logic [DATA_WIDTH-1:0]   m_axi_wdata,
  output logic [DATA_WIDTH/8-1:0] m_axi_wstrb,
  output logic                    m_axi_wvalid,
  input  logic                    m_axi_wready,
  input  logic [1:0]              m_axi_bresp,
  input  logic                    m_axi_bvalid,
  output logic                    m_axi_bready,
  output logic [ADDR_WIDTH-1:0]   m_axi_araddr,
  output logic                    m_axi_arvalid,
  input  logic                    m_axi_arready,
  input  logic [DATA_WIDTH-1:0]   m_axi_rdata,
  input  logic [1:0]              m_axi_rresp,
  input  logic                    m_axi_rvalid,
  output logic                    m_axi_rready
);

  typedef enum logic [2:0] {
    ST_IDLE,
    ST_W_ADDR_DATA,
    ST_W_RESP,
    ST_R_ADDR,
    ST_R_DATA,
    ST_RESP
  } state_t;

  state_t state_q;
  logic [ADDR_WIDTH-1:0] addr_q;
  logic [DATA_WIDTH-1:0] wdata_q;
  logic [DATA_WIDTH-1:0] resp_rdata_q;
  logic [1:0]            resp_resp_q;
  logic                  awvalid_q;
  logic                  wvalid_q;
  logic                  bready_q;
  logic                  arvalid_q;
  logic                  rready_q;
  logic                  resp_valid_q;

  assign cmd_ready  = (state_q == ST_IDLE);
  assign resp_valid = resp_valid_q;
  assign resp_rdata = resp_rdata_q;
  assign resp_resp  = resp_resp_q;

  assign m_axi_awaddr  = addr_q;
  assign m_axi_awvalid = awvalid_q;
  assign m_axi_wdata   = wdata_q;
  assign m_axi_wstrb   = {DATA_WIDTH/8{1'b1}};
  assign m_axi_wvalid  = wvalid_q;
  assign m_axi_bready  = bready_q;
  assign m_axi_araddr  = addr_q;
  assign m_axi_arvalid = arvalid_q;
  assign m_axi_rready  = rready_q;

  always_ff @(posedge aclk) begin
    if (!aresetn) begin
      state_q      <= ST_IDLE;
      addr_q       <= '0;
      wdata_q      <= '0;
      resp_rdata_q <= '0;
      resp_resp_q  <= 2'b00;
      awvalid_q    <= 1'b0;
      wvalid_q     <= 1'b0;
      bready_q     <= 1'b0;
      arvalid_q    <= 1'b0;
      rready_q     <= 1'b0;
      resp_valid_q <= 1'b0;
    end else begin
      case (state_q)
        ST_IDLE: begin
          resp_valid_q <= 1'b0;
          if (cmd_valid) begin
            addr_q  <= cmd_addr;
            wdata_q <= cmd_wdata;
            if (cmd_write) begin
              awvalid_q <= 1'b1;
              wvalid_q  <= 1'b1;
              state_q   <= ST_W_ADDR_DATA;
            end else begin
              arvalid_q <= 1'b1;
              state_q   <= ST_R_ADDR;
            end
          end
        end

        ST_W_ADDR_DATA: begin
          if (awvalid_q && m_axi_awready)
            awvalid_q <= 1'b0;
          if (wvalid_q && m_axi_wready)
            wvalid_q <= 1'b0;
          if ((!awvalid_q || m_axi_awready) && (!wvalid_q || m_axi_wready)) begin
            bready_q <= 1'b1;
            state_q  <= ST_W_RESP;
          end
        end

        ST_W_RESP: begin
          if (m_axi_bvalid) begin
            bready_q     <= 1'b0;
            resp_rdata_q <= '0;
            resp_resp_q  <= m_axi_bresp;
            resp_valid_q <= 1'b1;
            state_q      <= ST_RESP;
          end
        end

        ST_R_ADDR: begin
          if (m_axi_arready) begin
            arvalid_q <= 1'b0;
            rready_q  <= 1'b1;
            state_q   <= ST_R_DATA;
          end
        end

        ST_R_DATA: begin
          if (m_axi_rvalid) begin
            rready_q     <= 1'b0;
            resp_rdata_q <= m_axi_rdata;
            resp_resp_q  <= m_axi_rresp;
            resp_valid_q <= 1'b1;
            state_q      <= ST_RESP;
          end
        end

        ST_RESP: begin
          resp_valid_q <= 1'b0;
          state_q      <= ST_IDLE;
        end

        default: begin
          state_q      <= ST_IDLE;
          awvalid_q    <= 1'b0;
          wvalid_q     <= 1'b0;
          bready_q     <= 1'b0;
          arvalid_q    <= 1'b0;
          rready_q     <= 1'b0;
          resp_valid_q <= 1'b0;
        end
      endcase
    end
  end

endmodule
