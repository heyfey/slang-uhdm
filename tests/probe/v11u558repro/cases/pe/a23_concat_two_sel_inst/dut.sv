module sub(.a({b[3:2], b[1]}), o);
  input [3:0] b;
  output o;
  assign o = ^b;
endmodule
module top(input logic [2:0] x, output logic o);
  sub u(.a(x), .o(o));
endmodule
