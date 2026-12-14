package pkg;
   typedef logic [15:0] s_t;
endpackage
module child #(parameter type T = logic) (input T [1:0] i, output logic [31:0] o);
   T [1:0] tv;
   assign tv = i;
   assign o = tv;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o);
   typedef pkg::s_t r_t;
   child #(.T(r_t)) u (.i(x), .o(o));
endmodule
