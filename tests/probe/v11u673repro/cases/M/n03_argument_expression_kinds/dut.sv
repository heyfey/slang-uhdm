parameter logic [3:0] UP = 4'h3;
typedef struct packed { logic [3:0] f; logic g; } s_t;
function automatic logic [3:0] h(input logic [3:0] i);
  return i;
endfunction
function automatic void g(output logic [3:0] o, input logic [3:0] i);
  o = i;
endfunction
function automatic void f(output logic [3:0] r, input logic [3:0] a, input s_t s, input int k);
  logic [3:0] u;
  g(u, s.f);
  g(u, {3'b0, a[k]});
  g(u, s.g ? a : ~a);
  g(u, -a);
  g(u, h(h(a)));
  g(u, a + UP);
  g(u, {2{a[1:0]}});
  r = u;
endfunction
module top(input logic [3:0] a, input s_t s, output logic [3:0] r);
  always_comb f(r, a, s, 1);
endmodule
