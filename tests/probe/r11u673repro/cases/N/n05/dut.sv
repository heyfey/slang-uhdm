function automatic logic [3:0] g(input logic [3:0] i);
  return i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  logic [3:0] t;
  t = g(a);
  r = t;
endfunction
module top(input logic [3:0] a, output logic [3:0] r);
  always_comb f(r, a);
endmodule
