module top(output [7:0] o);
  parameter P = 4'b1x0x;
  assign o[7:0] = P;
endmodule
