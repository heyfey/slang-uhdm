module sub #(parameter int N = 2, parameter type T = logic [3:0]) (input logic [4*N-1:0] d, output logic [4*N-1:0] q);
  typedef T [N-1:0] arr_t;
  arr_t x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [11:0] d, output logic [11:0] q);
  sub #(.N(3)) u(.d(d), .q(q));
endmodule
