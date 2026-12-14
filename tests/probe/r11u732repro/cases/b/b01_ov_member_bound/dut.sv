package pkg;
   typedef struct packed { int unsigned A; int unsigned N; } cfg_t;
endpackage
module child #(parameter pkg::cfg_t Cfg = '{A: 3, N: 2}) (input logic [Cfg.N-1:0] i, output logic [7:0] o);
   assign o = i;
endmodule
module dut (input logic [7:0] x, output logic [7:0] o);
   localparam pkg::cfg_t Cfg = '{A: 3, N: 2};
   child #(.Cfg(Cfg)) u (.i(x), .o(o));
endmodule
