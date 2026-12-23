module sub(.a(b), d);
  input [1:0] b [2];
  output d;
  assign d = ^b[0];
endmodule
module top(input logic [1:0] x [2], output logic o);
  sub u(.a(x), .d(o));
endmodule
