module wrap #(parameter type T = logic) (input T p, output logic [7:0] w);
  localparam int A = $bits(p.m);
  assign w = A[3:0] * A[3:0];
endmodule
module dut (input logic [5:0] a, output logic [7:0] w);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  t_t x;
  assign x = a;
  wrap #(.T(t_t)) u (.p(x), .w(w));
endmodule
