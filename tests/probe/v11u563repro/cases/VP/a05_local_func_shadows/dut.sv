package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  function automatic logic [4:0] sum2(input logic [3:0] x, y);
    return x - y;
  endfunction
  assign o = sum2(a, b);
endmodule
