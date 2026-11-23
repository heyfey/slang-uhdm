module sub #(parameter int W = 16, parameter type T = logic [3:0]) (input T [$clog2(W)-1:0] d, output T [$clog2(W)-1:0] q);
  T [$clog2(W)-1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [15:0] d, output logic [15:0] q);
  sub u(.d(d), .q(q));
endmodule
