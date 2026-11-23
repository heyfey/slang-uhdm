module sub #(parameter int W = 4, parameter type T = logic [W-1:0], parameter int N = 3)
  (input T [N*2-1:0] d, output T [N*2-1:0] q);
  T [N*2-1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input logic [47:0] d, output logic [47:0] q);
  sub #(.W(8)) u(.d(d), .q(q));
endmodule
