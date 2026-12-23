package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function automatic s_t f(input logic [3:0] p, input logic [3:0] q);
    s_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  parameter logic [7:0] PP = 8'hA5;
  function automatic logic g(input logic v);
    return ~v;
  endfunction
endpackage
module top(input logic [3:0] x, input logic [3:0] y, output logic [7:0] o, output logic [7:0] o2);
  import pk::*;
  assign o = f(x, y);
  assign o2 = pk::f(y, x);
endmodule
