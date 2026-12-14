package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
   typedef struct packed { int unsigned A; int unsigned N; } cfg_t;
endpackage
module child #(parameter pkg::cfg_t Cfg = '{A: 3, N: 2}) (input pkg::s_t [Cfg.N-1:0] i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o, output logic [31:0] o2);
   localparam pkg::cfg_t Cfg = '{A: 3, N: 2};
   child #(.Cfg(Cfg)) u (.i(x), .o(o));
   child u2 (.i(x), .o(o2));
endmodule
