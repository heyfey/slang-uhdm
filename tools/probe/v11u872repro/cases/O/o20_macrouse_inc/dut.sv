`include "m.vh"
module top;
  localparam int A = 1;
  `LP(B, 2)
  localparam int C = 3;
  logic [A+B+C:0] v;
endmodule
