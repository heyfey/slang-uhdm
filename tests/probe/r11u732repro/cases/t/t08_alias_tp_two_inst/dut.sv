package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module child #(parameter type T = logic) (input T [1:0] i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o, output logic [31:0] o2);
   typedef pkg::s_t r_t;
   child #(.T(r_t)) u (.i(x), .o(o));
   child #(.T(r_t)) u2 (.i(x), .o(o2));
endmodule
