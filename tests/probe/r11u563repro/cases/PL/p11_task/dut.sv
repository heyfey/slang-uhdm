package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b);
  import pex::*;
  logic [4:0] r;
  task automatic t();
    r = sum2(a, b);
  endtask
  initial t();
endmodule
