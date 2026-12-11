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
module ch(input logic d, output logic q);
  assign q = d;
endmodule
module top (input logic [2:0] a, output logic [2:0] o);
  ch c0 (.d(pk::g(a[0])), .q(o[0]));
  for (genvar i = 1; i < 3; i++) begin : l
    import pk::*;
    ch c (.d(g(a[i])), .q(o[i]));
  end
endmodule
