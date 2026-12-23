package cq;
  typedef struct packed { int unsigned XLEN; logic FLAG; } cfg_t;
  localparam cfg_t C16 = '{XLEN: 32'd16, FLAG: 1'b1};
  localparam cfg_t C8 = '{XLEN: 32'd8, FLAG: 1'b0};
endpackage
module child #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [63:0] o);
  assign o = 64'(INT);
endmodule
module relay #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [63:0] o);
  child #(.it_t(it_t), .INT(INT)) inner (.o(o));
endmodule
module par import cq::*; #(parameter cfg_t Cfg = C16) (output logic [63:0] o [5]);
  localparam type T = struct packed { logic [Cfg.XLEN-1:0] S_SW; logic [Cfg.XLEN-1:0] M_SW; };
  localparam T P = '{S_SW: Cfg.XLEN'(1), M_SW: Cfg.XLEN'(2)};
  child #(.it_t(T), .INT(P)) u0 (.o(o[0]));
  child #(.it_t(T), .INT(P)) u1 (.o(o[1]));
  for (genvar i = 0; i < 2; i++) begin : g
    child #(.it_t(T), .INT(P)) ug (.o(o[2+i]));
  end
  relay #(.it_t(T), .INT(P)) r (.o(o[4]));
endmodule
module one (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] S_SW; logic [7:0] M_SW; };
  localparam T P = '{S_SW: 8'd1, M_SW: 8'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module top (output logic [63:0] x [5], y [5], z [3]);
  par a (.o(x));
  par #(.Cfg(cq::C8)) b (.o(y));
  one p (.o(z[0]));
  one q (.o(z[1]));
  one s (.o(z[2]));
endmodule
