package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
   localparam int N = 2;
endpackage
module child #(parameter type T = logic) (input T [pkg::N-1:0] i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o);
   child #(.T(pkg::s_t)) u (.i(x), .o(o));
endmodule
