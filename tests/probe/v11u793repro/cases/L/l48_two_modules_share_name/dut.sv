module a1(output [7:0] o);
  parameter P = 4'b1x0x;
  assign o = P;
endmodule
module top(output [7:0] o, output [15:0] q);
  a1 u(.o(o));
  parameter P = 4'bz0z1;
  assign q = P;
endmodule
