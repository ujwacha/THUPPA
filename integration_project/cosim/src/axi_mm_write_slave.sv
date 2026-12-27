`timescale 1ps / 1ps

// Simple AXI4 write-only slave model. Supports INCR/FIXED bursts and one
// outstanding transaction at a time. The underlying memory is an array of
// 32-bit words; DATA_WIDTH=512 writes 16 words per beat using WSTRB.
module axi_mm_write_slave #(
  parameter int ADDR_WIDTH = 64,
  parameter int DATA_WIDTH = 32,
  parameter int DEPTH = 8192,
  parameter logic [ADDR_WIDTH-1:0] BASE_ADDR = 64'h0000_0800_0000_0000
) (
  input  logic                    aclk,
  input  logic                    aresetn,

  input  logic [ADDR_WIDTH-1:0]   awaddr,
  input  logic [1:0]              awburst,
  input  logic [0:0]              awid,
  input  logic [7:0]              awlen,
  input  logic [2:0]              awsize,
  input  logic                    awvalid,
  output logic                    awready,

  input  logic [DATA_WIDTH-1:0]   wdata,
  input  logic [DATA_WIDTH/8-1:0] wstrb,
  input  logic                    wlast,
  input  logic                    wvalid,
  output logic                    wready,

  output logic [0:0]              bid,
  output logic [1:0]              bresp,
  output logic                    bvalid,
  input  logic                    bready,

  output logic [31:0]             wr_beats
);

  localparam int LANES = DATA_WIDTH / 32; // 32-bit words per AXI beat

  logic [31:0] mem [0:DEPTH-1];

  typedef enum logic [1:0] {
    ST_IDLE,
    ST_DATA,
    ST_RESP
  } state_t;

  state_t      state_q;
  logic [7:0]  beat_q;
  logic [7:0]  len_q;
  logic [0:0]  id_q;
  logic [1:0]  burst_q;
  logic [31:0] wbase_q;

  assign awready = (state_q == ST_IDLE);
  assign wready  = (state_q == ST_DATA);
  assign bvalid  = (state_q == ST_RESP);
  assign bresp   = 2'b00;
  assign bid     = id_q;

  // awsize is unused: this model always accepts full-width beats.
  logic unused_awsize;
  assign unused_awsize = ^awsize;

  always_ff @(posedge aclk) begin
    if (!aresetn) begin
      state_q  <= ST_IDLE;
      beat_q   <= 8'd0;
      len_q    <= 8'd0;
      id_q     <= 1'b0;
      burst_q  <= 2'b00;
      wbase_q  <= 32'd0;
      wr_beats <= 32'd0;
    end else begin
      case (state_q)
        ST_IDLE: begin
          if (awvalid) begin
            len_q    <= awlen;
            beat_q   <= 8'd0;
            id_q     <= awid;
            burst_q  <= awburst;
            wbase_q  <= (awaddr - BASE_ADDR) >> 2;
            state_q  <= ST_DATA;
          end
        end

        ST_DATA: begin
          if (wvalid) begin
            for (int lane = 0; lane < LANES; lane++) begin
              if (wstrb[lane*4 +: 4] != 4'b0000) begin
                for (int b = 0; b < 4; b++) begin
                  if (wstrb[lane*4 + b]) begin
                    if ((wbase_q + lane) < DEPTH)
                      mem[wbase_q + lane][b*8 +: 8] <= wdata[lane*32 + b*8 +: 8];
                  end
                end
              end
            end

            wr_beats <= wr_beats + 32'd1;

            if (wlast || (beat_q == len_q)) begin
              state_q <= ST_RESP;
            end else begin
              beat_q <= beat_q + 8'd1;
              if (burst_q != 2'b00)
                wbase_q <= wbase_q + LANES;
            end
          end
        end

        ST_RESP: begin
          if (bready)
            state_q <= ST_IDLE;
        end

        default: begin
          state_q <= ST_IDLE;
        end
      endcase
    end
  end

endmodule
