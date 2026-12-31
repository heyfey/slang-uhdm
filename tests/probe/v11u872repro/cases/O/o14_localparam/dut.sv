module top;
  localparam int A = 1;
`include "lp.vh"
  localparam int C = 3;
  logic [A+B+C:0] v;
endmodule
