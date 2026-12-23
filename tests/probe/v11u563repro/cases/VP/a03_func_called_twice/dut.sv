package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, c, output logic [4:0] o1, o2);
  import pex::*;
  function automatic logic [4:0] f(input logic [3:0] p, q);
    return sum2(p, q);
  endfunction
  assign o1 = f(a, b);
  assign o2 = f(b, c);
endmodule
