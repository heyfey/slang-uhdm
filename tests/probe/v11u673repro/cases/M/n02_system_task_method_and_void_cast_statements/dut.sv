class C;
  function void m(input logic [3:0] i);
  endfunction
endclass
function automatic logic [3:0] h(input logic [3:0] i, input logic [3:0] j = 4'h1);
  return i ^ j;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  C c;
  logic [3:0] u;
  u = a;
  $display("%0d %0d", a, u);
  c = new;
  c.m(u);
  void'(h(a));
  void'(h(a, u));
  r = u;
endfunction
module top(input logic [3:0] a, output logic [3:0] r);
  always_comb f(r, a);
endmodule
