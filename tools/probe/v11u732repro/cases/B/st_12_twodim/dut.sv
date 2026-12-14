package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
   typedef struct packed { int unsigned A; int unsigned N; } cfg_t;
   typedef struct packed { cfg_t in; int unsigned K; } deep_t;
   localparam cfg_t PC = '{A: 3, N: 2};
   localparam int unsigned PN = 2;
endpackage
module child #(parameter pkg::cfg_t Cfg = '{A: 3, N: 2}, parameter pkg::deep_t Dp = '{in: '{A: 3, N: 2}, K: 5}, parameter int N = 2, parameter type T = logic) (input pkg::s_t [Cfg.N-1:0][Cfg.A-2:0] i, output logic [63:0] o);
   assign o = 64'(i);
endmodule
module dut (input logic [63:0] x, output logic [63:0] o);
   child #(.T(pkg::s_t)) u (.i(x), .o(o));
endmodule
