module sub(b, .a(b), o);
  input [3:0] b;
  output o;
  assign o = ^b;
endmodule
module top(input logic [3:0] x, input logic [3:0] y, output logic o);
  sub u(.b(x), .a(y), .o(o));
endmodule
