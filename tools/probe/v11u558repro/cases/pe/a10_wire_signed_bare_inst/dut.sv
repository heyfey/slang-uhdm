module sub(.a(b), d);
  input wire signed [3:0] b;
  output d;
  assign d = b[3];
endmodule
module top(input logic signed [3:0] x, output logic o);
  sub u(.a(x), .d(o));
endmodule
