package pkg;
  typedef struct packed { logic [3:0] en; } cfg_t;
  typedef struct packed { logic [1:0] phase; cfg_t cfg; } attr_t;
  typedef struct packed { logic v; attr_t at; } top_t;
  parameter attr_t A = '{ phase: 2'd1, cfg: '{ en: 4'h6 } };
  parameter attr_t B = '{ phase: 2'd2, cfg: '{ default: '1 } };
  parameter top_t D = '{ v: 1'b1, at: '{ phase: 2'd3, cfg: '{ en: 4'h9 } } };
  parameter cfg_t F = '{ en: 4'h3 };
  parameter attr_t R [2] = '{ '{ phase: 2'd0, cfg: '{ en: 4'h1 } }, '{ phase: 2'd1, cfg: '{ en: 4'h2 } } };
  parameter attr_t U = '{ phase: 2'd0, cfg: '{ en: 4'h0 } };
endpackage
module leaf #(parameter pkg::attr_t P = pkg::A) (input pkg::attr_t i, output pkg::attr_t o);
  assign o = i ^ P;
endmodule
module dut import pkg::*; (output attr_t o0, o1, o2, o3, output top_t od, output logic [3:0] om, output cfg_t of);
  localparam attr_t LA = A;
  attr_t w;
  assign o0 = A;
  assign o1 = B;
  assign od = D;
  assign om = A.cfg.en ^ D.at.cfg.en;
  assign of = F;
  assign w = R[1];
  leaf u0 (.i(A), .o(o2));
  leaf #(.P(B)) u1 (.i(w), .o(o3));
endmodule
module top(output logic [5:0] a0, a1, a2, a3, b0, b1, b2, b3, output logic [6:0] ad, bd, output logic [3:0] am, bm, af, bf);
  dut x0(a0, a1, a2, a3, ad, am, af);
  dut x1(b0, b1, b2, b3, bd, bm, bf);
endmodule
