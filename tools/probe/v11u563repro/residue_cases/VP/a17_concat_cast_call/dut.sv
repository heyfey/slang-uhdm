package pex;
  let sum2(x, y) = x + y;
endpackage
module top(input logic [3:0] a, b, output logic [8:0] o1, o2);
  import pex::*;
  function automatic logic [3:0] f(input logic [3:0] v); return ~v; endfunction
  assign o1 = sum2({a, b}, 8'(a));
  assign o2 = sum2(f(a), b);
endmodule
