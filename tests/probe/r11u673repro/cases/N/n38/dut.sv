function automatic void g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endfunction
function automatic logic [3:0] h(input logic [3:0] i);
  return i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  logic [3:0] t;
  int k;
  logic [1:0] x, y;
  x = a[1:0]; y = a[3:2]; g(t, {2{x}});
  r = t;
endfunction
module top(input logic [3:0] a, output logic [3:0] r);
  always_comb f(r, a);
endmodule
