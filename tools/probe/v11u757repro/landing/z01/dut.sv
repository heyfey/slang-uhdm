package cfg_pkg;
  typedef struct packed { logic [3:0] a; logic [7:0] b; } req_t;
  typedef struct packed { logic r; } rsp_t;
  parameter req_t REQ_DEFAULT = '0;
  parameter rsp_t RSP_DEFAULT = '0;
  parameter logic [5:0] VEC_DEFAULT = '0;
  parameter logic [2:0] ONES_DEFAULT = '1;
  parameter int unsigned Depth = 4;
  function automatic logic [3:0] low(req_t r);
    return r.a;
  endfunction
endpackage
module inner import cfg_pkg::*; #(parameter int W = 4) (input req_t cfg_i, output logic [W-1:0] o);
  assign o = low(cfg_i);
endmodule
module never import cfg_pkg::*; #(parameter int Width = 8) (
  input  logic [Width-1:0] d,
  input  req_t             cfg_i,
  output rsp_t             cfg_o,
  output logic [5:0]       v,
  output logic [2:0]       w,
  output logic [3:0]       lo
);
  req_t cfg_q;
  assign cfg_o = RSP_DEFAULT;
  assign v     = VEC_DEFAULT;
  assign w     = ONES_DEFAULT;
  assign cfg_q = cfg_i;
  inner #(.W(4)) u_inner (.cfg_i(REQ_DEFAULT), .o(lo));
endmodule
module once import cfg_pkg::*; #(parameter int Width = 8) (
  input  logic [Width-1:0] d,
  output rsp_t             cfg_o,
  output logic [5:0]       v
);
  assign cfg_o = RSP_DEFAULT;
  assign v     = VEC_DEFAULT;
endmodule
module top #(parameter bit UseNever = 1'b0) (
  input  logic [7:0]      d,
  input  cfg_pkg::req_t   c,
  output cfg_pkg::rsp_t   r,
  output logic [5:0]      v,
  output logic [2:0]      w,
  output logic [3:0]      lo
);
  if (UseNever) begin : g_never
    never u_never (.d, .cfg_i(c), .cfg_o(r), .v, .w, .lo);
  end else begin : g_once
    once u_once (.d, .cfg_o(r), .v);
    assign w  = '0;
    assign lo = '0;
  end
endmodule
