module sub(input [7:0] i, output [7:0] a);
  assign a = i;
endmodule
module top(output [7:0] o);
  parameter P = 4'b1x0x;
  sub s(.i(P), .a(o));
endmodule
