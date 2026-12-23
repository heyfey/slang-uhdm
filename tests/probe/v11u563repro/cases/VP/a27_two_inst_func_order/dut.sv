package pex;
  let sum2(x, y) = x + y;
endpackage
module m(input logic [3:0] a, b, output logic [4:0] o1, o2);
  import pex::*;
  function automatic logic [4:0] f(input logic [3:0] p, q);
    return sum2(p, q);
  endfunction
  always_comb begin
    o1 = f(a, b);
    o2 = f(b, a);
  end
endmodule
module top(input logic [3:0] a, b, output logic [4:0] o1, o2, o3, o4);
  m u1(a, b, o1, o2);
  m u2(b, a, o3, o4);
endmodule
