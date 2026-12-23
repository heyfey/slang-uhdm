package pex;
  let sum2(x, y) = x + y;
endpackage
import pex::*;
function automatic logic [4:0] uf(input logic [3:0] p, q);
  return sum2(p, q);
endfunction
module top(input logic [3:0] a, b, output logic [4:0] o);
  assign o = uf(a, b);
endmodule
