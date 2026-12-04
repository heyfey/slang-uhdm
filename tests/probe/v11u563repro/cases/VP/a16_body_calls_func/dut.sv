package pex;
  function automatic logic [4:0] inc(input logic [4:0] v);
    return v + 1;
  endfunction
  let incsum(x, y) = inc(x + y);
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o);
  import pex::*;
  assign o = incsum(a, b);
endmodule
