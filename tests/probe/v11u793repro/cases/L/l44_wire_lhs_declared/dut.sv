module top(output [7:0] o);
  parameter P = 4'b1x0x;
  wire [7:0] w;
  assign w = P;
  assign o = w;
endmodule
