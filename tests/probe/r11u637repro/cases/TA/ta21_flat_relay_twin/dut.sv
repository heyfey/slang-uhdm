module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module mid #(parameter type T = logic) (input T [1:0] i, output T [1:0] o);
  leaf #(.T(T)) u0 (.i(i[0]), .o(o[0]));
  leaf #(.T(T)) u1 (.i(i[1]), .o(o[1]));
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  mid #(.T(s_t)) m (.i(i), .o(o));
endmodule
