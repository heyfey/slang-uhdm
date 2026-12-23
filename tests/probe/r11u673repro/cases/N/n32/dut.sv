function automatic void g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endfunction
function automatic logic [3:0] h(input logic [3:0] i);
  return i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a);
  logic [3:0] t;
  g(t, a);
  r = t;
endfunction
module sub(input logic [3:0] a, output logic [3:0] r);
  always_comb f(r, a);
endmodule
module top(input logic [3:0] a, output logic [3:0] r, output logic [3:0] r2);
  sub u1(a, r);
  sub u2(a, r2);
endmodule
