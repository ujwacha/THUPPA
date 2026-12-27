`timescale 1ps / 1ps

// Simple AXI4 read-only slave model. Supports INCR/FIXED bursts and one
// outstanding transaction at a time. Memory is addressed as 32-bit words
// relative to BASE_ADDR.
module axi_mm_read_slave #(
  parameter int ADDR_WIDTH = 64,
  parameter int DATA_WIDTH = 32,
  parameter int DEPTH = 786432,
  parameter logic [ADDR_WIDTH-1:0] BASE_ADDR = 64'h0000_0800_0000_0000
) (
  input  logic                  aclk,
  input  logic                  aresetn,

  input  logic [ADDR_WIDTH-1:0] araddr,
  input  logic [1:0]            arburst,
  input  logic [0:0]            arid,
  input  logic [7:0]            arlen,
  input  logic [2:0]            arsize,
  input  logic                  arvalid,
  output logic                  arready,

  output logic [DATA_WIDTH-1:0] rdata,
  output logic [0:0]            rid,
  output logic                  rlast,
  input  logic                  rready,
  output logic [1:0]            rresp,
  output logic                  rvalid,

  output logic [31:0]           rd_beats
);

  logic [DATA_WIDTH-1:0] mem [0:DEPTH-1];

  logic        busy_q;
  logic [7:0]  beat_q;
  logic [7:0]  len_q;
  logic [0:0]  id_q;
  logic [1:0]  burst_q;
  logic [31:0] word_q;

  assign arready = !busy_q;
  assign rvalid  = busy_q;
  assign rlast   = busy_q && (beat_q == len_q);
  assign rid     = id_q;
  assign rresp   = 2'b00;

  always_comb begin
    if (busy_q && (word_q < DEPTH))
      rdata = mem[word_q];
    else
      rdata = '0;
  end

  // arsize is unused: this model always returns one 32-bit word per beat.
  logic unused_arsize;
  assign unused_arsize = ^arsize;

  always_ff @(posedge aclk) begin
    if (!aresetn) begin
      busy_q   <= 1'b0;
      beat_q   <= 8'd0;
      len_q    <= 8'd0;
      id_q     <= 1'b0;
      burst_q  <= 2'b00;
      word_q   <= 32'd0;
      rd_beats <= 32'd0;
    end else begin
      if (arready && arvalid) begin
        busy_q  <= 1'b1;
        beat_q  <= 8'd0;
        len_q   <= arlen;
        id_q    <= arid;
        burst_q <= arburst;
        word_q  <= (araddr - BASE_ADDR) >> 2;
      end else if (busy_q && rready) begin
        rd_beats <= rd_beats + 32'd1;
        if (beat_q == len_q) begin
          busy_q <= 1'b0;
        end else begin
          beat_q <= beat_q + 8'd1;
          if (burst_q != 2'b00)
            word_q <= word_q + 32'd1;
        end
      end
    end
  end

endmodule
