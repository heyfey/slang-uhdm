module sub #(parameter type T = logic [3:0]) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [3:0] a, output logic [3:0] b, input logic [11:0] c, output logic [11:0] e);
  sub #(.T(logic [1:0])) u1(.d(a), .q(b));
  sub #(.T(logic [5:0])) u2(.d(c), .q(e));
endmodule
