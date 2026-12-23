package pkg;
   typedef enum logic [1:0] {A, B, C} s_t;
endpackage
module child #(parameter type T = logic) (input T [1:0] i, output logic [3:0] o);
   assign o = i;
endmodule
module dut (input logic [3:0] x, output logic [3:0] o);
   typedef pkg::s_t r_t;
   child #(.T(r_t)) u (.i(x), .o(o));
endmodule
