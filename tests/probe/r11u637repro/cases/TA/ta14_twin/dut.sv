module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u0 (.i(i[3:0]), .o(o[3:0]));
  leaf #(.T(s_t)) u1 (.i(i[7:4]), .o(o[7:4]));
endmodule
