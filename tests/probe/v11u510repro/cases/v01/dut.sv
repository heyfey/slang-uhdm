module sub #(parameter type T = logic [3:0]) (input T [1:0] d, output T [1:0] q);
  T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
module top(input bit [7:0] d, output bit [7:0] q);
  sub #(.T(bit [3:0])) u(.d(d), .q(q));
endmodule
