package pkg;
   typedef logic [15:0] s_t;
endpackage
module child #(parameter type T = logic) (input T i, output logic [15:0] o);
   assign o = i;
endmodule
module dut (input logic [15:0] x, output logic [15:0] o [3]);
   typedef pkg::s_t r_t;
   for (genvar k = 0; k < 3; k++) begin : g
     child #(.T(r_t)) u (.i(x), .o(o[k]));
   end
endmodule
