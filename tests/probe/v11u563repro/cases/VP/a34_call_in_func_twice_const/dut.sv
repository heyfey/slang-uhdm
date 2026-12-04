package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [4:0] o1, o2);
  import pex::*;
  function automatic logic [4:0] f(input logic [3:0] p);
    return sum2(p, 4'd3);
  endfunction
  assign o1 = f(a);
  assign o2 = f(b);
endmodule
