module top;
  wire a;
`include "w.vh"
  wire c;
  assign a = 1'b0;
  assign b = a;
  assign c = b;
endmodule
