module sub #(parameter type T = logic [3:0]) (d, q);
  input T [1:0] d;
  output T [1:0] q;
  assign q = d;
endmodule
module top(input logic [7:0] d, output logic [7:0] q);
  sub u(.d(d), .q(q));
endmodule
