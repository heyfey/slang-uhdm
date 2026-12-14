package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
   typedef struct packed { int unsigned A; int unsigned N; } cfg_t;
endpackage
module child #(parameter pkg::cfg_t Cfg = '{A: 3, N: 1}, parameter type T = logic) (input T [Cfg.N+0:0] i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o);
   localparam pkg::cfg_t Cfg = '{A: 3, N: 1};
   child #(.Cfg(Cfg), .T(pkg::s_t)) u (.i(x), .o(o));
endmodule
