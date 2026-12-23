package rp_pkg;
  typedef struct packed { logic       test; logic [3:0] cfg; } req_t;
  typedef struct packed { logic       done; } rsp_t;
  parameter req_t   REQ_DEFAULT  = '0;
  parameter rsp_t   RSP_DEFAULT  = '0;
  parameter req_t   REQ_PAT      = '{test: 1'b1, cfg: 4'h3};
  parameter int     DEPTH        = 5;
  parameter logic [7:0] MASK     = 8'hA5;
  parameter logic [3:0] ZERO4    = '0;
endpackage
module top import rp_pkg::*; #(parameter bit HasRam = 1'b0, parameter int N = 2) (
  input  logic [7:0] a,
  output rsp_t [1:0] rsp_o,
  output req_t       req_o,
  output req_t       req_p,
  output logic [7:0] m,
  output logic [3:0] z,
  output logic [7:0] dsel,
  output logic       mbit,
  output rsp_t       top_rsp
);
  assign top_rsp = rp_pkg::RSP_DEFAULT;
  if (!HasRam) begin : g_noram
    assign rsp_o = '{default: rp_pkg::RSP_DEFAULT};
    assign req_o = rp_pkg::REQ_DEFAULT;
    assign req_p = rp_pkg::REQ_PAT;
    assign m     = a & rp_pkg::MASK;
    assign z     = rp_pkg::ZERO4;
    assign dsel  = a >> rp_pkg::DEPTH;
    assign mbit  = a[rp_pkg::DEPTH];
  end else begin : g_ram
    assign rsp_o = '{default: RSP_DEFAULT};
    assign req_o = REQ_DEFAULT;
    assign req_p = REQ_PAT;
    assign m     = a & MASK;
    assign z     = ZERO4;
    assign dsel  = a >> DEPTH;
    assign mbit  = a[DEPTH];
  end
  for (genvar i = 0; i < N; i++) begin : g_n
    logic [3:0] w;
    logic       t;
    assign w = rp_pkg::REQ_PAT.cfg ^ rp_pkg::ZERO4;
    assign t = rp_pkg::REQ_DEFAULT.test;
  end
endmodule
