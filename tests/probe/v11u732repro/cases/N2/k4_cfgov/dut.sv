package ps;
  typedef struct packed { int unsigned N; int unsigned M; } cfg_t;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter ps::cfg_t Cfg = '{N: 4, M: 2}, parameter type T = logic)
  (input T [Cfg.N-1:0] a_i, output logic [63:0] o);
  assign o = 64'(a_i);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
  typedef ps::s_t sa_t;
  localparam ps::cfg_t Cfg = '{N: 4, M: 2};
  m #(.Cfg(Cfg), .T(sa_t)) u0 (.a_i(x[31:0]), .o(o));
endmodule
