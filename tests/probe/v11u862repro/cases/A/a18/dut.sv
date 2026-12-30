module sub(input [3:0] x, output [3:0] z);
  assign z = x;
endmodule
module m(input [3:0] a, output [3:0] y);
  wire [3:0] a;
  sub s(.x(a), .z(y));
endmodule
