package ps;
  typedef struct packed { logic [7:0] a; } s_t;
endpackage
module m #(parameter type T = logic)
  (input T [3:0] a_i, output T [1:0] q);
  assign q = a_i;
endmodule
module dut (input logic [63:0] x, output logic [15:0] o);
  typedef ps::s_t sa_tttt;
  m #(.T(sa_tttt)) u0 (.a_i(x[31:0]), .q(o));
endmodule
