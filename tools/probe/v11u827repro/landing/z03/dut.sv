package top_pkg;
  parameter int TL_AW = 32;
  parameter int TL_DW = 32;
  parameter int TL_DBW = (TL_DW >> 3);
  parameter int TL_SZW = $clog2($clog2(TL_DBW) + 1);
endpackage
package tl_pkg;
  import top_pkg::*;
  typedef enum logic [2:0] { PutFull = 3'h0, PutPart = 3'h1, Get = 3'h4 } op_e;
  typedef struct packed {
    logic                 valid;
    op_e                  opcode;
    logic [TL_SZW-1:0]    size;
    logic [TL_AW-1:0]     address;
    logic [TL_DBW-1:0]    mask;
  } h2d_t;
  parameter h2d_t H2D_DEFAULT = '{
    opcode: op_e'('0),
    mask:   {TL_DBW{1'b1}},
    default: '0
  };
  localparam int unsigned DataMaxWidth = TL_DW + (TL_DW / 8) - 1;
endpackage
package lone_pkg;
  parameter int unsigned Depth = 2 ** 3;
  typedef logic [$clog2(Depth)-1:0] ptr_t;
endpackage
module fifo #(
  parameter int unsigned Width = 16,
  parameter int unsigned Depth = 4,
  localparam int unsigned DepthW = $clog2(Depth + 1)
) (
  input                     clk_i,
  input                     rst_ni,
  input  [Width-1:0]        wdata_i,
  output logic [DepthW-1:0] depth_o,
  output logic [Width-1:0]  rdata_o
);
  typedef enum logic [DepthW-1:0] { Empty = '0, Full = DepthW'(Depth) } lvl_e;
  lvl_e lvl;
  if (Depth > 1) begin : gen_normal
    logic [Depth-1:0][Width-1:0] storage;
    logic [DepthW-2:0] wptr;
    assign lvl = lvl_e'(wptr);
    always_ff @(posedge clk_i or negedge rst_ni)
      if (!rst_ni) wptr <= '0;
      else begin
        storage[wptr] <= wdata_i;
        wptr <= wptr + 1'b1;
      end
    assign rdata_o = storage[0];
  end else begin : gen_single
    assign lvl = Empty;
    assign rdata_o = wdata_i;
  end
  assign depth_o = lvl;
endmodule
module top import tl_pkg::*; #(
  parameter int unsigned ReqDepth = 2,
  localparam int unsigned ReqW = $bits(h2d_t)
) (
  input        clk_i,
  input        rst_ni,
  input  h2d_t tl_i,
  output h2d_t tl_o,
  output logic [top_pkg::TL_DBW-1:0] strb_o
);
  h2d_t tl_q;
  logic [$clog2(ReqDepth + 1)-1:0] depth;
  fifo #(.Width(ReqW), .Depth(ReqDepth)) u_fifo (
    .clk_i, .rst_ni,
    .wdata_i(tl_i),
    .depth_o(depth),
    .rdata_o(tl_q)
  );
  assign tl_o = (depth != '0) ? tl_q : H2D_DEFAULT;
  assign strb_o = tl_q.mask & {top_pkg::TL_DBW{tl_q.opcode != Get}};
endmodule
