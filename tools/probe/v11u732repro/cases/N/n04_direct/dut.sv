package ps;
  typedef struct packed { int unsigned N; int unsigned M; } cfg_t;
  typedef struct packed { cfg_t in; int unsigned K; } deep_t;
  typedef struct packed { logic [7:0] a; } s_t;
  localparam cfg_t PC = '{N: 3, M: 2};
endpackage
module m #(parameter ps::cfg_t Cfg = '{N: 4, M: 2}, parameter ps::deep_t Dp = '{in: '{N: 2, M: 1}, K: 5}, parameter type T = logic)
  (input T [Cfg.N-1:0] a_i,
   input logic [Cfg.N-1:0] b_i,
   input logic [Cfg.M:0] c_i,
   input logic [Cfg.N+Cfg.M-1:0] d_i,
   input logic [2*Cfg.N-1:0] e_i,
   input logic [Dp.in.N-1:0] f_i,
   input logic [0:Cfg.N-1] g_i,
   input logic [ps::PC.N-1:0] h_i,
   input T [Cfg.N-1:0][Cfg.M-1:0] i_i,
   output logic [63:0] o);
  logic [Cfg.N-1:0] v;
  wire [Cfg.M-1:0] w = c_i[Cfg.M-1:0];
  T [Cfg.M-1:0] tv;
  assign v = b_i;
  assign tv = a_i[Cfg.M-1:0];
  assign o = 64'(a_i) ^ 64'(v) ^ 64'(w) ^ 64'(d_i) ^ 64'(e_i) ^ 64'(f_i) ^ 64'(g_i) ^ 64'(h_i) ^ 64'(i_i) ^ 64'(tv);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o, o2);
  typedef ps::s_t sa_t;
  localparam ps::cfg_t Cfg = '{N: 4, M: 2};
  m #(.Cfg(Cfg), .T(ps::s_t)) u0 (.a_i(x[31:0]), .b_i(x[3:0]), .c_i(x[2:0]), .d_i(x[5:0]), .e_i(x[7:0]), .f_i(x[1:0]), .g_i(x[3:0]), .h_i(x[2:0]), .i_i(x), .o(o));
  m #(.T(logic [1:0])) u1 (.a_i(x[7:0]), .b_i(x[3:0]), .c_i(x[2:0]), .d_i(x[5:0]), .e_i(x[7:0]), .f_i(x[1:0]), .g_i(x[3:0]), .h_i(x[2:0]), .i_i(x[15:0]), .o(o2));
endmodule
