package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o);
  import sp::*;
  function automatic logic [2:0] g(logic [2:0] v);
    return ~v;
  endfunction
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  assign o = f(g(x), y);
endmodule
