package top_cfg;
  import mid_cfg::*;
  localparam int W = MW * 2;
  typedef struct packed { logic [MW-1:0] m; logic [low_cfg::LW-1:0] l; } pair_t;
  localparam pair_t P = '{m: MV, l: low_cfg::LV};
  parameter int Q = W + low_cfg::LW;
endpackage
package mid_cfg;
  import low_cfg::LW;
  localparam int MW = LW + 1;
  localparam logic [MW-1:0] MV = '1;
endpackage
package low_cfg;
  localparam int LW = 3;
  localparam logic [LW-1:0] LV = 3'b101;
endpackage
module leaf2 #(parameter int N = top_cfg::W, parameter top_cfg::pair_t D = top_cfg::P)
  (input logic [N-1:0] a, output logic [N-1:0] b);
  assign b = a ^ {D.m, D.l, 1'b0};
endmodule
module y02 (input logic [7:0] a, output logic [7:0] b, output logic [10:0] c);
  leaf2 u0 (.a(a), .b(b));
  leaf2 #(.N(top_cfg::Q)) u1 (.a({3'b0, a}), .b(c));
endmodule
