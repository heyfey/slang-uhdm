package pkg;
   typedef int unsigned s_t;
endpackage
module child #(parameter type T = logic) (input T i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [31:0] o);
   typedef pkg::s_t r_t;
   child #(.T(r_t)) u (.i(x), .o(o));
endmodule
