package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic clk, input logic [3:0] a, b, output logic f);
  import pex::*;
  always_ff @(posedge clk)
    if (sum2(a, b) > 5'd7) f <= 1'b1;
    else f <= 1'b0;
endmodule
