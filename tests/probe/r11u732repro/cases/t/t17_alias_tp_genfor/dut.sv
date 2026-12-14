package pkg;
   typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
module child #(parameter type T = logic) (input T [1:0] i, output logic [31:0] o);
   assign o = i;
endmodule
module dut (input logic [31:0] x, output logic [95:0] o);
   typedef pkg::s_t r_t;
   for (genvar k = 0; k < 3; k++) begin : g
      child #(.T(r_t)) u (.i(x), .o(o[k*32 +: 32]));
   end
endmodule
