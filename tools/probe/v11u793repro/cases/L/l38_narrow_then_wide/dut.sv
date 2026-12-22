module top(output [1:0] o, output [7:0] q);
  parameter P = 4'b1x0x;
  assign o = P;
  assign q = P;
endmodule
