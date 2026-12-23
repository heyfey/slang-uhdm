module top(output [7:0] o, output [1:0] q);
  parameter P = 4'b1x0x;
  assign o = P;
  assign q = P;
endmodule
