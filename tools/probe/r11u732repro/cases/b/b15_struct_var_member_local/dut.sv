package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
   typedef struct packed { int unsigned A; int unsigned N; } cfg_t;
endpackage
module dut (input logic [31:0] x, output logic [31:0] o);
   localparam pkg::cfg_t Cfg = '{A: 3, N: 2};
   pkg::s_t [Cfg.N-1:0] v;
   assign v = x;
   assign o = v;
endmodule
