module sub(.a(b), d);
  input [3:0] b;
  output d;
  assign d = ^b;
endmodule
module top(input logic [3:0] x, output logic o);
  sub u(.a(x), .d(o));
endmodule
