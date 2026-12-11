package pk;
  function automatic void g(output logic [3:0] o, input logic [3:0] i);
    o = i;
  endfunction
  function automatic void f(output logic [3:0] r, input logic [3:0] a);
    logic [3:0] u;
    g(u, a);
    r = u;
  endfunction
endpackage
class C;
  function void g(output logic [3:0] o, input logic [3:0] i);
    o = i;
  endfunction
  function void f(output logic [3:0] r, input logic [3:0] a);
    logic [3:0] u;
    g(u, a);
    r = u;
  endfunction
endclass
module top(input logic [3:0] a, output logic [3:0] r, output logic [3:0] q);
  function automatic void mg(output logic [3:0] o, input logic [3:0] i);
    o = i;
  endfunction
  function automatic void mf(output logic [3:0] o, input logic [3:0] i);
    logic [3:0] u;
    mg(u, i);
    o = u;
  endfunction
  always_comb pk::f(r, a);
  always_comb mf(q, a);
endmodule
