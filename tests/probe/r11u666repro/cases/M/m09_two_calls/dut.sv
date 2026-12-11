package sp;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } t_t;
endpackage
module dut(input logic [2:0] x, y, output logic [5:0] o, o2);
  import sp::*;
  function automatic t_t f(logic [2:0] p, logic [2:0] q);
    t_t r;
    r.a = p;
    r.b = q;
    return r;
  endfunction
  t_t w, w2;
  assign w = f(x, y);
  assign w2 = f(y, x);
  assign o = w;
  assign o2 = w2;
endmodule
