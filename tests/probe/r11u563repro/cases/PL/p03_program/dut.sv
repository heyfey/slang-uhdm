package pex;
  let sum2(x, y) = x + y;
endpackage
program prg(input logic [3:0] a, b);
  import pex::*;
  initial $display("%0d", sum2(a, b));
endprogram
module top(input logic [3:0] a, b);
  prg u(a, b);
endmodule
